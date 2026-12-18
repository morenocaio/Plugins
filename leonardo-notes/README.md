# Leonardo Notes 4.0 — Liquid Glass Edition

Post-it desktop para estudos, produtividade e concentração. Interface compacta inspirada em materiais translúcidos e controles de janela estilo macOS, desenvolvida para Linux.

**Autor e mantenedor:** Caio Moreno (@morenocaio). Desenvolvimento assistido por ChatGPT. Licença GPL-3.0-or-later.

## Funcionalidades
- Notas independentes com títulos, subtítulos, editor rico e checklists.
- Personalização de fontes, tamanhos, cores e transparência.
- Focus Mode com Pomodoro e progresso de tarefas.
- Janela sempre no topo, minimizar, maximizar, mover e redimensionar.
- Bandeja do sistema, inicialização automática, armazenamento local e migração de notas anteriores.
- Continuidade de tarefas e estilos de texto no editor, sujeita à validação da versão.

## Requisitos
Debian 13 com KDE Plasma (ambiente testado pelo autor), Python 3 do sistema, PyQt6, Bash e procps. Outras distribuições não foram validadas. A transparência depende do compositor; refração e desfoque óptico idênticos ao Liquid Glass da Apple não estão implementados.

## Instalação
```bash
git clone https://github.com/morenocaio/Plugins.git
cd Plugins/leonardo-notes
# Revise o instalador antes de executá-lo.
bash -n leonardo-notes-4.sh
bash leonardo-notes-4.sh
```
Execute como usuário normal. O script instala PyQt6 via apt se necessário, cria backup da instalação anterior e adiciona atalhos ao menu e à inicialização. Se já estiver usando o aplicativo, salve e encerre pela bandeja antes de atualizar.

## Como usar
Abra Leonardo Notes no menu de aplicativos. Use os controles coloridos da janela para fechar, minimizar e maximizar. A barra inferior oferece tipografia, formatação, tarefas, preferências e Focus Mode. Clique com o botão direito no ícone da bandeja para reabrir notas ou sair completamente. O conteúdo é salvo localmente.

## Desinstalação
Encerre pela bandeja. Remova os atalhos abaixo para desativar o lançamento e a inicialização automática:
```bash
rm -f ~/.config/autostart/leonardo-notes.desktop ~/.local/share/applications/leonardo-notes.desktop
```
Preserve ~/.local/share/leonardo-notes e os diretórios de backup se quiser manter as notas. A remoção desses diretórios apaga dados pessoais.

## Status e limitações
Versão 4.0 aprovada em uso inicial pelo autor. Não houve auditoria independente nem testes completos em múltiplas distribuições. Melhorias futuras incluem seletor HEX avançado, refinamento do material de vidro e revisão de tipografia e Enter inteligente.

## Privacidade, contribuições e licença
Consulte [SECURITY.md](SECURITY.md), [NOTICE.md](NOTICE.md) e [LICENSE](LICENSE). Não inclua dados pessoais ou segredos em contribuições. O código é fornecido sem garantias, conforme a licença.
