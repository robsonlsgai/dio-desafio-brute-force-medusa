# 📷 Evidências (capturas de tela)

Esta pasta guarda as **capturas de tela** que comprovam a execução do laboratório.
As imagens **ainda não foram geradas** — você (Robson) deve tirar os prints no seu
ambiente e salvá-los aqui com os nomes indicados abaixo. O `README.md` principal já
referencia esses arquivos nos pontos certos.

## Prints sugeridos

| Arquivo | O que capturar |
|---|---|
| `00-ambiente-virtualbox.png` | As duas VMs (Kali e Metasploitable) rodando no VirtualBox + config de rede interna. |
| `00-conectividade-ping.png` | O `ping` do Kali para o Metasploitable com 0% de perda. |
| `00-nmap.png` | A saída do Nmap mostrando as portas 21, 80, 139/445 abertas. |
| `01-ftp-medusa.png` | O Medusa encontrando a credencial de FTP (`ACCOUNT FOUND ... [SUCCESS]`). |
| `02-dvwa-webform.png` | O Medusa quebrando o login do DVWA via módulo `web-form`. |
| `03-smb-spraying.png` | A enumeração de usuários (enum4linux) + o password spraying no SMB. |
| `04-validacao-acessos.png` | A validação: login real no FTP/SMB ou tela autenticada do DVWA. |

## Dicas para bons prints

- Deixe visível o **IP do alvo** e o **comando completo** executado.
- Mostre a linha `ACCOUNT FOUND: ... [SUCCESS]` por inteiro.
- Use o terminal em tela cheia e com fonte legível.
- Formatos recomendados: `.png` (telas) ou `.jpg` (fotos).

> ⚠️ Não invente ou edite evidências. Os prints devem refletir a **sua** execução real no laboratório.
