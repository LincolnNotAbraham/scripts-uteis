#!/bin/bash
# organize.sh - Organiza os arquivos de ~/Downloads por tipo.
#
# Uso:
#   ./organize.sh
#
# Cria as subpastas Documents, Images, Videos, Music, Archives e Code em
# ~/Downloads e move cada arquivo para a pasta correspondente a sua extensao.
# Arquivos com extensoes nao listadas permanecem no lugar.
#
# Atencao: a movimentacao nao possui modo de simulacao (dry-run) nem desfazer.
# Revise o conteudo da pasta antes de executar.
cd ~/Downloads
mkdir -p {Documents,Images,Videos,Music,Archives,Code}
for f in *; do
    case "$f" in
        *.pdf|*.doc*|*.txt) mv "$f" Documents/ ;;
        *.jpg|*.png|*.gif|*.svg) mv "$f" Images/ ;;
        *.mp4|*.avi|*.mkv) mv "$f" Videos/ ;;
        *.mp3|*.flac|*.wav) mv "$f" Music/ ;;
        *.zip|*.tar*|*.gz|*.rar) mv "$f" Archives/ ;;
        *.py|*.js|*.html|*.css) mv "$f" Code/ ;;
    esac
done
echo "Downloads organizado!"
