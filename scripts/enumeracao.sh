#!/usr/bin/env bash
# =============================================================================
#  enumeracao.sh — Fase de reconhecimento do laboratório
# =============================================================================
#  Uso educacional em ambiente isolado e autorizado (DIO - Cybersecurity).
#  Descobre serviços ativos no alvo e enumera usuários/compartilhamentos SMB.
#
#  Uso:   ./enumeracao.sh <IP_DO_ALVO>
#  Ex.:   ./enumeracao.sh 192.168.56.102
# =============================================================================

set -euo pipefail

# ---- Validação do argumento -------------------------------------------------
if [ "$#" -ne 1 ]; then
    echo "Uso: $0 <IP_DO_ALVO>"
    echo "Ex.: $0 192.168.56.102"
    exit 1
fi

ALVO="$1"
SAIDA="nmap_${ALVO}.txt"

echo "[*] Verificando conectividade com o alvo ${ALVO}..."
# -c 2 => envia apenas 2 pacotes ICMP; falha cedo se o host estiver offline.
if ! ping -c 2 "${ALVO}" >/dev/null 2>&1; then
    echo "[!] Alvo ${ALVO} inacessivel. Verifique a rede interna/host-only das VMs."
    exit 1
fi
echo "[+] Alvo respondendo."

# ---- Varredura de portas e serviços -----------------------------------------
echo "[*] Rodando Nmap (todas as portas + deteccao de versao + scripts NSE)..."
# -sV  => detecta a versao dos servicos
# -sC  => executa os scripts padrao do NSE
# -p-  => varre as 65535 portas TCP
# -oN  => salva saida em formato legivel
nmap -sV -sC -p- "${ALVO}" -oN "${SAIDA}"
echo "[+] Resultado salvo em ${SAIDA}"

# ---- Enumeracao SMB (usuarios e shares) -------------------------------------
echo "[*] Enumerando usuarios SMB com enum4linux..."
# -U => lista os usuarios do alvo
enum4linux -U "${ALVO}" || echo "[!] enum4linux nao encontrado ou sem resultado."

echo "[*] Listando compartilhamentos SMB (sessao anonima)..."
# -L => lista shares | -N => sem senha (sessao nula)
smbclient -L "//${ALVO}" -N || echo "[!] smbclient nao encontrado ou sem shares."

echo "[+] Enumeracao concluida. Use os usuarios encontrados em wordlists/usuarios.txt"
