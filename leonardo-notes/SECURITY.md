# Segurança e privacidade

## Versão mantida
4.0, experimental. Não há garantia de ausência de vulnerabilidades.

## Instalação segura
Leia o instalador antes de executar. Execute como usuário comum, nunca como root. O sudo só é solicitado para instalar python3-pyqt6 se necessário. Use os repositórios confiáveis do Debian. Encerre a versão anterior pela bandeja e faça backup antes de atualizar. Não execute scripts enviados por terceiros sem revisão.

## Dados locais
O aplicativo não implementa telemetria, sincronização em nuvem ou chamadas de rede externas. Usa IPC local para evitar instâncias duplicadas. Notas, HTML legado, preferências, logs e backups são armazenados em ~/.local/share/leonardo-notes e diretórios irmãos de backup. Arquivos não são criptografados; não utilize como cofre de senhas. A proteção depende das permissões da conta e da segurança do sistema. Transparência pode expor conteúdo visualmente.

## Contribuições
Não publique dados reais, logs, capturas privadas, tokens, chaves, arquivos de configuração pessoal ou backups. Use exemplos sintéticos. O .gitignore reduz o risco, mas não remove arquivos já rastreados. Antes de commit, examine git status, git diff --cached e os arquivos adicionados. Se um segredo for exposto, revogue-o imediatamente; apagá-lo em um commit não basta.

## Relatar problemas
Use a opção privada de relatório de vulnerabilidade do GitHub, se habilitada. Caso contrário, abra uma issue sem detalhes exploráveis ou dados pessoais e solicite um canal privado ao mantenedor.
