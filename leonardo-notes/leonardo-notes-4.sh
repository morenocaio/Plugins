#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 Caio Moreno. Developed with assistance from ChatGPT (OpenAI).
set -euo pipefail
APP="$HOME/.local/share/leonardo-notes"
mkdir -p "$APP" "$HOME/.local/share/applications" "$HOME/.config/autostart"
/usr/bin/python3 -c 'import PyQt6' || sudo apt-get install -y python3-pyqt6
BACKUP="$APP.backup-$(date +%Y%m%d-%H%M%S)"
cp -a "$APP" "$BACKUP"
cat > "$APP/notes.py.new" <<'PY'
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 Caio Moreno
import sys, json, uuid, os, time, copy
from pathlib import Path
from PyQt6.QtCore import Qt, QTimer, QDate, QLocale, QLockFile, QByteArray
from PyQt6.QtGui import (QColor, QFont, QKeySequence, QShortcut, QTextCharFormat,
                         QTextBlockFormat, QTextListFormat, QTextCursor, QPainter, QPen)
from PyQt6.QtWidgets import (QApplication, QWidget, QDialog, QVBoxLayout, QHBoxLayout,
    QLabel, QPushButton, QLineEdit, QCheckBox, QTextEdit, QFrame, QScrollArea,
    QFontComboBox, QSpinBox, QComboBox, QSlider, QColorDialog, QMenu, QSystemTrayIcon,
    QStyle, QTabWidget, QFormLayout, QSizeGrip, QMessageBox)
from PyQt6.QtNetwork import QLocalServer, QLocalSocket

app = QApplication(sys.argv)
app.setApplicationName('Leonardo Notes')
app.setApplicationVersion('4.0')
app.setQuitOnLastWindowClosed(False)
ROOT = Path.home()/'.local/share/leonardo-notes'
ROOT.mkdir(parents=True, exist_ok=True)
DATA = ROOT/'notes-v4.json'
SERVER = 'leonardo-notes-v4-'+str(os.getuid())
lock = QLockFile(str(ROOT/'instance.lock'))
if not lock.tryLock(0):
    s = QLocalSocket(); s.connectToServer(SERVER)
    if s.waitForConnected(500):
        if '--autostart' not in sys.argv:
            s.write(b'open'); s.waitForBytesWritten(500)
    sys.exit(0)
server = QLocalServer(); QLocalServer.removeServer(SERVER); server.listen(SERVER)
DEFAULT = dict(title='Estudar hoje.', subtitle='', background='#FFF2BF', foreground='#30291A',
    font='Noto Sans', size=13, glass=False, opacity=76, pinned=True, width=380, height=465,
    visible=True, focus_minutes=25, tasks=[dict(text=x,done=False) for x in
    ['Matemática','Física','Programação','Revisão ativa']],
    body='<p><i>Não confunda dificuldade com incapacidade.</i></p>')

def load():
    for path in (DATA, ROOT/'notes-v3.json'):
        if path.exists():
            try:
                obj=json.loads(path.read_text(encoding='utf-8'))
                if not isinstance(obj,dict) or not all(isinstance(v,dict) for v in obj.values()):
                    raise ValueError('Formato inválido')
                return {k:dict(copy.deepcopy(DEFAULT),**v) for k,v in obj.items()}
            except (ValueError,OSError) as e:
                print(f'Não foi possível ler {path}: {e}',file=sys.stderr)
                if path==DATA:
                    # Do not overwrite a corrupt database.
                    raise SystemExit(1)
    return {'principal':copy.deepcopy(DEFAULT)}
NOTES=load(); WINDOWS={}; dirty=False

def persist():
    global dirty
    if not dirty: return
    try:
        tmp=DATA.with_suffix('.tmp')
        with tmp.open('w',encoding='utf-8') as f:
            json.dump(NOTES,f,ensure_ascii=False,indent=2); f.flush(); os.fsync(f.fileno())
        os.replace(tmp,DATA); dirty=False
    except OSError as e:
        print('Erro ao salvar:',e,file=sys.stderr)
        for w in WINDOWS.values(): w.status.setText('Erro ao salvar — tente Ctrl+S')

def schedule():
    global dirty
    dirty=True; disk_timer.start(500)
disk_timer=QTimer(); disk_timer.setSingleShot(True); disk_timer.timeout.connect(persist)

class Editor(QTextEdit):
    def __init__(self, note):
        super().__init__(); self.note=note
    def style_block(self,name):
        sizes={'Título':2.0,'Subtítulo':1.35,'H1':1.65,'H2':1.4,'H3':1.2,'P1 · Parágrafo':1,'Citação':1,'Código':0.95}
        c=self.textCursor(); c.beginEditBlock()
        b=QTextBlockFormat(); b.setHeadingLevel({'Título':1,'Subtítulo':2,'H1':1,'H2':2,'H3':3}.get(name,0))
        b.setTopMargin(5 if name!='P1 · Parágrafo' else 0); b.setBottomMargin(4)
        if name=='Citação': b.setLeftMargin(15)
        c.setBlockFormat(b)
        c.select(QTextCursor.SelectionType.BlockUnderCursor)
        fmt=QTextCharFormat(); fmt.setFontFamily('Monospace' if name=='Código' else self.note.data['font'])
        fmt.setFontPointSize(self.note.data['size']*sizes[name]); fmt.setFontWeight(700 if name in ('Título','H1','H2','H3') else 400)
        fmt.setFontItalic(name=='Citação'); fmt.setFontUnderline(False)
        c.mergeCharFormat(fmt); c.clearSelection(); c.endEditBlock(); self.setTextCursor(c); self.mergeCurrentCharFormat(fmt); self.setFocus()
    def keyPressEvent(self,e):
        if e.key() in (Qt.Key.Key_Return,Qt.Key.Key_Enter) and e.modifiers()==Qt.KeyboardModifier.NoModifier:
            c=self.textCursor(); heading=c.blockFormat().headingLevel()>0
            if heading:
                super().keyPressEvent(e); self.style_block('P1 · Parágrafo'); return
        super().keyPressEvent(e)

class DragBar(QWidget):
    def mousePressEvent(self,e):
        if e.button()==Qt.MouseButton.LeftButton:
            self.window().windowHandle().startSystemMove()
    def mouseDoubleClickEvent(self,e): self.window().maximize()

class TaskEdit(QLineEdit):
    def __init__(self,note,text):
        super().__init__(text); self.note=note
    def keyPressEvent(self,e):
        if e.key() in (Qt.Key.Key_Return,Qt.Key.Key_Enter):
            self.note.task_after(self); return
        super().keyPressEvent(e)

class TaskCheck(QCheckBox):
    def __init__(self,note):
        super().__init__(); self.note=note
    def keyPressEvent(self,e):
        if e.key() in (Qt.Key.Key_Return,Qt.Key.Key_Enter):
            for _,check,edit in self.note.rows:
                if check is self:
                    self.note.task_after(edit); return
        super().keyPressEvent(e)

class Note(QWidget):
    def __init__(self,key):
        super().__init__(); self.key=key; self.data=NOTES[key]; self.ready=False; self.rows=[]; self.deadline=None; self.remaining=0
        self.setWindowTitle('Leonardo Notes'); self.setWindowFlags(Qt.WindowType.Window|Qt.WindowType.FramelessWindowHint)
        self.setWindowFlag(Qt.WindowType.WindowStaysOnTopHint,self.data['pinned']); self.setAttribute(Qt.WidgetAttribute.WA_TranslucentBackground)
        self.setMinimumSize(320,330); self.resize(self.data['width'],self.data['height'])
        outer=QVBoxLayout(self); outer.setContentsMargins(1,1,1,1); outer.setSpacing(0)
        bar=DragBar(); bar.setFixedHeight(35); bar.setObjectName('bar'); top=QHBoxLayout(bar); top.setContentsMargins(13,0,13,0); top.setSpacing(7)
        for color,tip,fn in [('#FF5F57','Fechar',self.close),('#FEBC2E','Minimizar',self.showMinimized),('#28C840','Maximizar',self.maximize)]:
            b=QPushButton(); b.setFixedSize(13,13); b.setToolTip(tip); b.setStyleSheet(f'background:{color};border:1px solid rgba(0,0,0,25);border-radius:6px;'); b.clicked.connect(fn); top.addWidget(b)
        top.addStretch(); title=QLabel('Leonardo Notes'); title.setAttribute(Qt.WidgetAttribute.WA_TransparentForMouseEvents); top.addWidget(title); top.addStretch(); top.addWidget(self.button('⚙','Configurações',self.preferences)); outer.addWidget(bar)
        content=QVBoxLayout(); content.setContentsMargins(23,14,23,8); content.setSpacing(8); outer.addLayout(content,1)
        brand=QLabel('L E O N A R D O   /   F O C U S'); brand.setObjectName('muted'); content.addWidget(brand)
        self.title=QLineEdit(self.data['title']); self.title.setObjectName('heading'); content.addWidget(self.title)
        self.subtitle=QLineEdit(self.data.get('subtitle','')); self.subtitle.setPlaceholderText('Adicionar subtítulo…'); self.subtitle.setObjectName('subtitle'); content.addWidget(self.subtitle); self.subtitle.setVisible(self.data.get('show_subtitle',bool(self.subtitle.text())))
        date=QLabel(QLocale(QLocale.Language.Portuguese,QLocale.Country.Brazil).toString(QDate.currentDate(),"dddd, d 'de' MMMM").capitalize()); date.setObjectName('muted'); content.addWidget(date)
        content.addWidget(self.line())
        self.scroll=QScrollArea(); self.scroll.setWidgetResizable(True); self.scroll.setFrameShape(QFrame.Shape.NoFrame); self.scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        taskbox=QWidget(); self.tasklayout=QVBoxLayout(taskbox); self.tasklayout.setContentsMargins(0,0,0,0); self.tasklayout.setSpacing(5); self.tasklayout.addStretch(); self.scroll.setWidget(taskbox); content.addWidget(self.scroll)
        for t in self.data['tasks']: self.add_task(t.get('text',''),t.get('done',False))
        self.editor=Editor(self); self.editor.document().setDefaultFont(QFont(self.data['font'],self.data['size'])); self.editor.setHtml(self.data['body']); self.editor.setPlaceholderText('Escreva suas anotações…'); self.editor.setMinimumHeight(45); content.addWidget(self.editor,1)
        self.progress=QLabel(); self.progress.setObjectName('muted'); content.addWidget(self.progress)
        self.track=QFrame(); self.track.setFixedHeight(4); self.track.setObjectName('track'); self.fill=QFrame(self.track); self.fill.setObjectName('fill'); content.addWidget(self.track)
        self.focuslabel=QLabel(); self.focuslabel.setObjectName('muted'); self.focuslabel.hide(); content.addWidget(self.focuslabel)
        content.addWidget(self.line()); footer=QHBoxLayout(); footer.setSpacing(2)
        for txt,tip,fn in [('Aa','Estilos de texto',self.styles),('B','Negrito',self.bold),('I','Itálico',lambda:self.editor.setFontItalic(not self.editor.fontItalic())),('U','Sublinhado',lambda:self.editor.setFontUnderline(not self.editor.fontUnderline())),('☷','Lista',self.bullets),('☑','Nova tarefa',lambda:self.add_task('',False,focus=True)),('◷','Focus Mode',self.focus_menu),('···','Mais opções',self.menu)]: footer.addWidget(self.button(txt,tip,fn))
        content.addLayout(footer); bottom=QHBoxLayout(); self.status=QLabel('Salvamento automático'); self.status.setObjectName('muted'); bottom.addWidget(self.status); bottom.addStretch(); grip=QSizeGrip(self); grip.setFixedSize(14,14); bottom.addWidget(grip); outer.addLayout(bottom)
        self.timer=QTimer(self); self.timer.setSingleShot(True); self.timer.timeout.connect(self.capture); self.timer.setInterval(300)
        self.clock=QTimer(self); self.clock.setInterval(250); self.clock.timeout.connect(self.tick)
        self.title.textChanged.connect(self.changed); self.subtitle.textChanged.connect(self.changed); self.editor.textChanged.connect(self.changed)
        for keyseq,fn in [('Ctrl+B',self.bold),('Ctrl+I',lambda:self.editor.setFontItalic(not self.editor.fontItalic())),('Ctrl+U',lambda:self.editor.setFontUnderline(not self.editor.fontUnderline())),('Ctrl+N',new_note),('Ctrl+T',lambda:self.add_task('',False,focus=True)),('Ctrl+,',self.preferences),('Ctrl+S',self.flush),('Ctrl+M',self.showMinimized)]:
            sc=QShortcut(QKeySequence(keyseq),self); sc.activated.connect(fn)
        self.theme(); self.update_progress(); self.ready=True
        if 'x' in self.data and 'y' in self.data: self.move(self.data['x'],self.data['y'])
    def button(self,text,tip,fn):
        b=QPushButton(text); b.setObjectName('tool'); b.setToolTip(tip); b.setFixedHeight(27); b.setMinimumWidth(25); b.setFocusPolicy(Qt.FocusPolicy.NoFocus); b.clicked.connect(fn); return b
    def line(self):
        f=QFrame(); f.setObjectName('line'); f.setFixedHeight(1); return f
    def paintEvent(self,e):
        p=QPainter(self); p.setRenderHint(QPainter.RenderHint.Antialiasing); c=QColor(self.data['background']); c.setAlpha(round(255*self.data['opacity']/100) if self.data['glass'] else 255); p.setBrush(c); p.setPen(QPen(QColor(120,120,120,90),1)); p.drawRoundedRect(self.rect().adjusted(1,1,-1,-1),15,15)
    def theme(self):
        d=self.data; fg=d['foreground']; family=d['font'].replace('"',''); size=d['size']; dark=QColor(d['background']).lightness()<120
        muted='#C6C6C6' if dark else '#766B50'; line='rgba(255,255,255,45)' if dark else 'rgba(75,60,30,45)'
        self.setStyleSheet(f'''QWidget {{color:{fg}; font-family:"{family}"; background:transparent;}} QLabel#muted {{color:{muted};font-size:10px;}} QLineEdit {{border:none;padding:1px;background:transparent;font-size:{size}pt;}} QLineEdit#heading {{font-size:27px;font-weight:700;}} QLineEdit#subtitle {{font-size:16px;color:{muted};}} QTextEdit {{border:none;background:transparent;font-size:{size}pt;}} QPushButton#tool {{border:none;padding:2px 5px;border-radius:6px;font-size:15px;}} QPushButton#tool:hover {{background:{line};}} QFrame#line,QFrame#track {{background:{line};}} QFrame#fill {{background:#849568;border-radius:2px;}} QScrollArea {{border:none;}} QMenu {{background:{d['background']};color:{fg};border:1px solid {line};}} QMenu::item {{padding:6px 18px;}} QMenu::item:selected {{background:{line};}}'''); self.update()
    def add_task(self,text='',done=False,index=None,focus=False):
        row=QWidget(); lay=QHBoxLayout(row); lay.setContentsMargins(0,0,0,0); lay.setSpacing(7); check=TaskCheck(self); check.setChecked(done); edit=TaskEdit(self,text); edit.setPlaceholderText('Nova tarefa…'); lay.addWidget(check); lay.addWidget(edit,1); delete=self.button('×','Excluir tarefa',lambda:self.remove_task(row)); lay.addWidget(delete)
        item=(row,check,edit); index=len(self.rows) if index is None else index; self.rows.insert(index,item); self.tasklayout.insertWidget(index,row)
        def toggle():
            f=edit.font(); f.setStrikeOut(check.isChecked()); edit.setFont(f); self.update_progress(); self.changed()
        check.toggled.connect(toggle); edit.textChanged.connect(self.changed); toggle()
        if focus: edit.setFocus()
    def task_after(self,edit):
        index=next(i for i,r in enumerate(self.rows) if r[2] is edit); self.add_task('',False,index+1,True)
    def remove_task(self,row):
        self.rows=[r for r in self.rows if r[0] is not row]; self.tasklayout.removeWidget(row); row.deleteLater(); self.update_progress(); self.changed()
    def update_progress(self):
        n=len(self.rows); done=sum(c.isChecked() for _,c,_ in self.rows); self.scroll.setFixedHeight(min(175,max(2,n*32+4)))
        if hasattr(self,'progress'):
            self.progress.setText(f'{done} de {n} tarefas concluídas'); self.fill.setGeometry(0,0,round(self.track.width()*done/max(1,n)),4)
    def styles(self):
        m=QMenu(self)
        for name in ['Título','Subtítulo','H1','H2','H3','P1 · Parágrafo','Citação','Código']:
            m.addAction(name,lambda checked=False,n=name:self.editor.style_block(n))
        m.exec(self.cursor().pos())
    def bold(self): self.editor.setFontWeight(400 if self.editor.fontWeight()>=700 else 700); self.editor.setFocus()
    def bullets(self):
        f=QTextListFormat(); f.setStyle(QTextListFormat.Style.ListDisc); self.editor.textCursor().createList(f); self.editor.setFocus()
    def preferences(self):
        dlg=QDialog(self); dlg.setWindowTitle('Leonardo · Configurações'); dlg.setMinimumWidth(340); dlg.setStyleSheet('QDialog {background:#f6f5f2;color:#262626;} QWidget {color:#262626;} QLineEdit,QComboBox,QSpinBox {background:#ffffff;color:#262626;border:1px solid #cccccc;padding:4px;} QPushButton {background:#e9e7e2;color:#262626;padding:6px;border-radius:5px;} QTabBar::tab {background:#e9e7e2;padding:8px;color:#262626;} QTabBar::tab:selected {background:#ffffff;}'); layout=QVBoxLayout(dlg); tabs=QTabWidget(); layout.addWidget(tabs)
        appearance=QWidget(); form=QFormLayout(appearance); tabs.addTab(appearance,'Aparência')
        fonts=QFontComboBox(); fonts.setCurrentFont(QFont(self.data['font'])); form.addRow('Fonte',fonts); size=QSpinBox(); size.setRange(9,32); size.setValue(self.data['size']); form.addRow('Tamanho (pt)',size)
        palette=QComboBox(); colors={'Amarelo Apple':'#FFF2BF','Creme':'#F5ECD8','Rosa':'#F4D0DC','Lavanda':'#DED5F5','Sálvia':'#DCE7CB','Branco':'#FAFAFA','Escuro':'#292929'}; palette.addItem('Atual / personalizada',self.data['background']); [palette.addItem(k,v) for k,v in colors.items()]; form.addRow('Tema',palette)
        custom=QPushButton('Escolher cor…'); form.addRow('Fundo',custom); fg=QPushButton('Escolher cor…'); form.addRow('Texto',fg)
        glass=QCheckBox('Ativar vidro translúcido'); glass.setChecked(self.data['glass']); form.addRow(glass); alpha=QSlider(Qt.Orientation.Horizontal); alpha.setRange(35,100); alpha.setValue(self.data['opacity']); form.addRow('Opacidade do fundo',alpha)
        opts=QWidget(); other=QFormLayout(opts); tabs.addTab(opts,'Editor e foco'); sub=QCheckBox('Exibir subtítulo da nota'); sub.setChecked(self.subtitle.isVisible()); other.addRow(sub); pin=QCheckBox('Manter acima das janelas'); pin.setChecked(self.data['pinned']); other.addRow(pin); minutes=QSpinBox(); minutes.setRange(1,180); minutes.setValue(self.data['focus_minutes']); other.addRow('Foco (minutos)',minutes); style=QComboBox(); style.addItems(['P1 · Parágrafo','Título','Subtítulo','H1','H2','H3','Citação','Código']); other.addRow('Estilo do parágrafo',style); apply=QPushButton('Aplicar ao editor'); other.addRow(apply)
        def font_change():
            old_size=self.data['size']; self.data['font']=fonts.currentFont().family(); self.data['size']=size.value(); f=QFont(self.data['font'],self.data['size']); doc=self.editor.document(); edits=[]; block=doc.begin()
            while block.isValid():
                it=block.begin()
                while not it.atEnd():
                    frag=it.fragment()
                    if frag.isValid():
                        fmt=frag.charFormat(); changefmt=QTextCharFormat(); changefmt.setFontFamily(f.family()); changefmt.setFontPointSize((fmt.fontPointSize() or old_size)*size.value()/old_size); edits.append((frag.position(),frag.length(),changefmt))
                    it+=1
                block=block.next()
            cur=QTextCursor(doc); cur.beginEditBlock()
            for pos,length,fmt in edits:
                cur.setPosition(pos); cur.setPosition(pos+length,QTextCursor.MoveMode.KeepAnchor); cur.mergeCharFormat(fmt)
            cur.endEditBlock(); doc.setDefaultFont(f); self.theme(); self.changed()
        def color_change(c):
            self.data['background']=c; self.data['foreground']='#F5F5F5' if QColor(c).lightness()<120 else '#30291A'; self.theme(); self.changed()
        def choose(which):
            c=QColorDialog.getColor(QColor(self.data[which]),dlg)
            if c.isValid():
                if which=='background': color_change(c.name())
                else: self.data[which]=c.name(); self.theme(); self.changed()
        def change(k,v): self.data[k]=v; self.theme(); self.changed()
        fonts.currentFontChanged.connect(lambda _:font_change()); size.valueChanged.connect(lambda _:font_change()); palette.currentIndexChanged.connect(lambda _:color_change(palette.currentData())); custom.clicked.connect(lambda:choose('background')); fg.clicked.connect(lambda:choose('foreground')); glass.toggled.connect(lambda v:change('glass',v)); alpha.valueChanged.connect(lambda v:change('opacity',v)); sub.toggled.connect(lambda v:(self.subtitle.setVisible(v),change('show_subtitle',v))); pin.toggled.connect(self.pin); minutes.valueChanged.connect(lambda v:change('focus_minutes',v)); apply.clicked.connect(lambda:self.editor.style_block(style.currentText()))
        close=QPushButton('Concluído'); close.clicked.connect(dlg.accept); layout.addWidget(close); dlg.exec(); self.flush()
    def focus_menu(self):
        m=QMenu(self); m.addAction('Iniciar foco',self.start_focus); m.addAction('Pausar / continuar',self.pause_focus); m.addAction('Encerrar',self.stop_focus); m.exec(self.cursor().pos())
    def start_focus(self):
        self.remaining=self.data['focus_minutes']*60; self.deadline=time.monotonic()+self.remaining; self.focuslabel.show(); self.clock.start(); self.tick()
    def tick(self):
        if self.deadline is not None: self.remaining=max(0,int(self.deadline-time.monotonic()+0.999))
        self.focuslabel.setText(f'FOCUS  ·  {self.remaining//60:02d}:{self.remaining%60:02d}'+('  · pausado' if self.deadline is None else ''))
        if self.remaining==0:
            self.stop_focus(); self.focuslabel.setText('Sessão concluída. Hora de descansar.'); self.focuslabel.show(); QApplication.beep(); tray.showMessage('Leonardo Focus','Sessão de foco concluída!')
    def pause_focus(self):
        if self.remaining<=0:return
        if self.deadline is None: self.deadline=time.monotonic()+self.remaining; self.clock.start()
        else: self.tick(); self.deadline=None; self.clock.stop(); self.tick()
    def stop_focus(self): self.clock.stop(); self.deadline=None; self.remaining=0; self.focuslabel.hide()
    def pin(self,v): self.data['pinned']=v; self.setWindowFlag(Qt.WindowType.WindowStaysOnTopHint,v); self.show(); self.changed()
    def maximize(self): self.showNormal() if self.isMaximized() else self.showMaximized()
    def position(self,k):
        self.showNormal(); g=self.screen().availableGeometry(); w,h=self.width(),self.height(); x=g.left()+12 if k[1]=='l' else g.right()-w-12; y=g.top()+12 if k[0]=='t' else g.bottom()-h-12; self.move(x,y)
    def menu(self):
        m=QMenu(self); m.addAction('Configurações',self.preferences); m.addAction('Nova nota',new_note); m.addAction('Salvar',self.flush); p=m.addMenu('Posição')
        for name,k in [('Superior esquerdo','tl'),('Superior direito','tr'),('Inferior esquerdo','bl'),('Inferior direito','br')]:p.addAction(name,lambda checked=False,k=k:self.position(k))
        m.addAction('Fechar nota',self.close); m.exec(self.cursor().pos())
    def changed(self):
        if self.ready:self.timer.start()
    def capture(self):
        if not self.ready:return
        self.data.update(title=self.title.text(),subtitle=self.subtitle.text(),body=self.editor.toHtml(),tasks=[dict(text=e.text(),done=c.isChecked()) for _,c,e in self.rows]);
        if not self.isMaximized() and not self.isMinimized():self.data.update(x=self.x(),y=self.y(),width=self.width(),height=self.height())
        schedule()
    def flush(self):self.timer.stop();self.capture();persist()
    def moveEvent(self,e):super().moveEvent(e);self.changed()
    def resizeEvent(self,e):super().resizeEvent(e);self.changed();QTimer.singleShot(0,self.update_progress)
    def closeEvent(self,e):self.data['visible']=False;self.flush();self.stop_focus();e.accept();refresh_tray()

def open_note(k):
    if k not in WINDOWS: WINDOWS[k]=Note(k)
    w=WINDOWS[k];w.data['visible']=True;w.showNormal();w.raise_();w.activateWindow();w.flush();refresh_tray()
def new_note():
    k=str(uuid.uuid4()); NOTES[k]=dict(copy.deepcopy(DEFAULT),title='Nova nota',tasks=[],body='');open_note(k)
def reopen():
    if NOTES:open_note(next(iter(NOTES)))
    else:new_note()
def quit_app():
    for w in WINDOWS.values():w.flush()
    persist();app.quit()
tray=QSystemTrayIcon(app.style().standardIcon(QStyle.StandardPixmap.SP_FileDialogDetailedView));tray.setToolTip('Leonardo Notes');traymenu=QMenu()
def refresh_tray():
    traymenu.clear();traymenu.addAction('Nova nota',new_note);traymenu.addSeparator()
    for k,d in NOTES.items():traymenu.addAction(d['title'] or 'Nota',lambda checked=False,k=k:open_note(k))
    traymenu.addSeparator();traymenu.addAction('Sair completamente',quit_app)
tray.setContextMenu(traymenu);tray.activated.connect(lambda r:reopen() if r==QSystemTrayIcon.ActivationReason.Trigger else None);refresh_tray();tray.show()
def incoming():
    s=server.nextPendingConnection()
    if s:
        s.readyRead.connect(lambda: (s.readAll(),reopen(),s.disconnectFromServer()))
        if s.bytesAvailable():s.readAll();reopen();s.disconnectFromServer()
server.newConnection.connect(incoming)
for k,d in list(NOTES.items()):
    if d.get('visible',True):open_note(k)
if not WINDOWS and '--autostart' not in sys.argv:reopen()
app.aboutToQuit.connect(persist)
sys.exit(app.exec())
PY
/usr/bin/python3 -m py_compile "$APP/notes.py.new"
# Stop only the existing Leonardo Notes process, after the user has closed/saved it.
if pgrep -f "^/usr/bin/python3 $APP/notes.py( --autostart)?$" >/dev/null; then
  pkill -TERM -f "^/usr/bin/python3 $APP/notes.py( --autostart)?$" || true
  sleep 1
fi
mv "$APP/notes.py.new" "$APP/notes.py"
for target in "$HOME/.local/share/applications/leonardo-notes.desktop" "$HOME/.config/autostart/leonardo-notes.desktop"; do
  args=""; [[ "$target" == */autostart/* ]] && args=" --autostart"
  cat > "$target" <<EOF
[Desktop Entry]
Name=Leonardo Notes
Comment=Liquid Glass Edition
Exec=/usr/bin/python3 "$APP/notes.py"$args
Icon=accessories-text-editor
Type=Application
Terminal=false
Categories=Utility;Education;
EOF
done
nohup /usr/bin/python3 "$APP/notes.py" > "$APP/app.log" 2>&1 < /dev/null &
sleep 2
if pgrep -f "^/usr/bin/python3 $APP/notes.py( --autostart)?$" >/dev/null; then echo 'Leonardo Notes 4.0 iniciado.'; else cat "$APP/app.log"; exit 1; fi
echo "Backup: $BACKUP"
