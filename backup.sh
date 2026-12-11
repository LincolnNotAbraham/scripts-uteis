#!/bin/bash
# backup.sh - Cria um backup compactado da pasta ~/Documents.
#
# Uso:
#   ./backup.sh
#
# O arquivo gerado (backup_AAAAMMDD_HHMMSS.tar.gz) e gravado no diretorio
# atual de execucao. A pasta de origem nao e alterada.
DATE=$(date +%Y%m%d_%H%M%S)
tar -czf "backup_$DATE.tar.gz" ~/Documents
echo "Backup criado: backup_$DATE.tar.gz"
