# Scripts Úteis

![Shell](https://img.shields.io/badge/language-shell-89e051)
![License](https://img.shields.io/badge/license-MIT-blue)
![Platform](https://img.shields.io/badge/platform-linux-lightgrey)

Coleção de scripts em Bash para automatizar tarefas do dia a dia no Linux:
backup de documentos e organização da pasta de downloads.

## Descrição

Os scripts são independentes entre si, sem dependências externas além de
ferramentas padrão do sistema (`bash`, `tar`, `date`, `mkdir`, `mv`). Cada um
pode ser executado manualmente ou agendado no `cron`.

## Estrutura

```
scripts-uteis/
├── backup.sh     # Backup compactado da pasta ~/Documents
├── organize.sh   # Organização da pasta ~/Downloads por tipo de arquivo
└── README.md
```

## Requisitos

- Bash 4 ou superior
- Utilitários padrão: `tar`, `mkdir`, `mv`, `date` (presentes na maioria das
  distribuições Linux)

## Uso

Torne os scripts executáveis antes da primeira execução:

```bash
chmod +x backup.sh organize.sh
```

### backup.sh

Cria um arquivo `backup_AAAAMMDD_HHMMSS.tar.gz` com o conteúdo de
`~/Documents`. O arquivo é gravado no diretório em que o script foi executado,
e nada é removido da origem.

```bash
./backup.sh
# Backup criado: backup_20260101_120000.tar.gz
```

### organize.sh

Cria as subpastas `Documents`, `Images`, `Videos`, `Music`, `Archives` e `Code`
dentro de `~/Downloads` e move os arquivos para a pasta correspondente à
extensão:

- `Documents`: `.pdf`, `.doc`, `.docx`, `.txt`
- `Images`: `.jpg`, `.png`, `.gif`, `.svg`
- `Videos`: `.mp4`, `.avi`, `.mkv`
- `Music`: `.mp3`, `.flac`, `.wav`
- `Archives`: `.zip`, `.tar`, `.tar.gz`, `.gz`, `.rar`
- `Code`: `.py`, `.js`, `.html`, `.css`

```bash
./organize.sh
# Downloads organizado!
```

Arquivos com extensões não listadas permanecem em `~/Downloads`.

## Avisos

- `organize.sh` **move** arquivos de verdade: não há modo de simulação
  (*dry-run*) nem desfazer. Revise o conteúdo de `~/Downloads` antes de rodar.
- `backup.sh` grava o arquivo no diretório atual; execute de uma pasta com
  espaço disponível e, de preferência, fora de `~/Documents` para não incluir
  o próprio backup em execuções futuras.

## Licença

Distribuído sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais
detalhes.
