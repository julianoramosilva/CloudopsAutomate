import os
import platform
import getpass
import psutil
import subprocess
import json
from datetime import datetime
import socket
import hashlib

# ---------------------------------------------------------------------------
# SISTEMA OPERACIONAL
# ---------------------------------------------------------------------------

def get_os_info():
    return {
        "Sistema": platform.system(),
        "Versão": platform.version(),
        "Release": platform.release(),
        "Arquitetura": platform.machine(),
        "Plataforma": platform.platform()
    }

# ---------------------------------------------------------------------------
# USUÁRIO E PERMISSÕES
# ---------------------------------------------------------------------------

def get_user_info():
    user = getpass.getuser()
    return {
        "Usuario": user,
        "UID": os.getuid() if hasattr(os, "getuid") else "Windows",
        "Grupos": os.getgroups() if hasattr(os, "getgroups") else "Não disponível (Windows)"
    }

def get_permissions():
    path = os.getcwd()
    return {
        "Diretório Atual": path,
        "Pode Ler": os.access(path, os.R_OK),
        "Pode Gravar": os.access(path, os.W_OK),
        "Pode Executar": os.access(path, os.X_OK)
    }

# ---------------------------------------------------------------------------
# FIREWALL
# ---------------------------------------------------------------------------

def get_firewall_status():
    sistema = platform.system()

    if sistema == "Windows":
        cmd = ["netsh", "advfirewall", "show", "allprofiles"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Firewall": result.stdout}

    elif sistema == "Linux":
        cmd = ["ufw", "status"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Firewall": result.stdout}

    return {"Firewall": "Não suportado"}

# ---------------------------------------------------------------------------
# ANTIVÍRUS E DOMÍNIO
# ---------------------------------------------------------------------------

def get_antivirus():
    if platform.system() != "Windows":
        return {"Antivirus": "Apenas Windows"}

    try:
        cmd = ["powershell", "-Command",
               "Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntivirusProduct | Select-Object displayName"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Antivirus": result.stdout}
    except:
        return {"Antivirus": "Falha ao consultar"}

def get_domain_status():
    if platform.system() != "Windows":
        return {"Dominio": "Apenas Windows"}

    cmd = ["powershell", "-Command", "(Get-WmiObject Win32_ComputerSystem).Domain"]
    result = subprocess.run(cmd, capture_output=True, text=True)
    return {"Dominio": result.stdout.strip()}

# ---------------------------------------------------------------------------
# PATCHES DO WINDOWS (UPDATES)
# ---------------------------------------------------------------------------

def get_windows_updates():
    if platform.system() != "Windows":
        return {"Updates": "Apenas Windows"}

    cmd = ["powershell", "-Command",
           "Get-HotFix | Select-Object Description, HotFixID, InstalledOn"]
    result = subprocess.run(cmd, capture_output=True, text=True)
    return {"Updates": result.stdout}

# ---------------------------------------------------------------------------
# VERIFICAÇÃO DE INTEGRIDADE (HASHES)
# ---------------------------------------------------------------------------

def hash_file(filepath):
    """Calcula SHA-256 de um arquivo autorizado."""
    sha = hashlib.sha256()
    try:
        with open(filepath, "rb") as f:
            while chunk := f.read(8192):
                sha.update(chunk)
        return sha.hexdigest()
    except:
        return None

def verify_integrity(paths=None):
    """Recebe uma lista de arquivos autorizados para checar integridade."""
    if not paths:
        # Arquivos de exemplo (você pode personalizar)
        paths = [
            "C:\\Windows\\System32\\notepad.exe",
            "C:\\Windows\\System32\\cmd.exe"
        ] if platform.system() == "Windows" else ["/bin/bash"]

    integridade = {}

    for file in paths:
        integridade[file] = hash_file(file)

    return integridade

# ---------------------------------------------------------------------------
# REDE — ADAPTERS, CONECTIVIDADE E SCANNER AUTORIZADO
# ---------------------------------------------------------------------------

def get_network_info():
    adapters = psutil.net_if_addrs()
    conexoes = {}

    for nome, addrs in adapters.items():
        conexoes[nome] = []
        for addr in addrs:
            conexoes[nome].append({
                "Tipo": str(addr.family),
                "Endereço": addr.address
            })
    return conexoes

def test_connectivity(hosts=None):
    """Testes de ping e DNS para servidores internos."""
    if not hosts:
        hosts = ["8.8.8.8", "1.1.1.1", "google.com"]

    resultados = {}

    for host in hosts:
        try:
            # Teste de DNS
            try:
                dns = socket.gethostbyname(host)
            except:
                dns = "Falha DNS"

            # Teste de ping
            cmd = ["ping", "-n" if platform.system() == "Windows" else "-c", "1", host]
            result = subprocess.run(cmd, capture_output=True, text=True)

            resultados[host] = {
                "DNS": dns,
                "Ping_OK": (result.returncode == 0)
            }

        except Exception as e:
            resultados[host] = str(e)

    return resultados

def authorized_network_scan(base_ip="192.168.0.", start=1, end=20):
    """Scanner seguro: apenas PING em uma faixa permitida."""
    encontrados = []

    for i in range(start, end + 1):
        ip = f"{base_ip}{i}"
        cmd = ["ping", "-n" if platform.system() == "Windows" else "-c", "1", ip]
        proc = subprocess.run(cmd, capture_output=True)

        if proc.returncode == 0:
            encontrados.append(ip)

    return {"Hosts Ativos": encontrados}

# ---------------------------------------------------------------------------
# LOGS
# ---------------------------------------------------------------------------

def get_logs():
    if platform.system() == "Windows":
        cmd = ["powershell", "-Command", "Get-EventLog -LogName System -Newest 10 | Format-List"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Logs": result.stdout}

    elif platform.system() == "Linux":
        cmd = ["journalctl", "-n", "20"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Logs": result.stdout}

    return {"Logs": "Não suportado"}

# ---------------------------------------------------------------------------
# GERAÇÃO DE RELATÓRIO HTML
# ---------------------------------------------------------------------------

def save_html_report(data):
    html = f"""
    <html>
    <head>
        <title>Relatório de Diagnóstico</title>
        <style>
            body {{ font-family: Arial; margin: 20px; }}
            h2 {{ background-color: #1a73e8; color: white; padding: 8px; }}
            pre {{ background-color: #f0f0f0; padding: 12px; border-radius: 6px; }}
        </style>
    </head>
    <body>
        <h1>Relatório de Diagnóstico</h1>
        <p>Gerado em {datetime.now()}</p>
    """

    for secao, conteudo in data.items():
        html += f"<h2>{secao}</h2><pre>{json.dumps(conteudo, indent=4, ensure_ascii=False)}</pre>"

    html += "</body></html>"

    with open("relatorio_diagnostico.html", "w", encoding="utf-8") as f:
        f.write(html)

    print("📄 Relatório salvo como: relatorio_diagnostico.html")

# ---------------------------------------------------------------------------
# EXECUÇÃO
# ---------------------------------------------------------------------------

if __name__ == "__main__":
    resultado = {
        "Sistema Operacional": get_os_info(),
        "Usuário": get_user_info(),
        "Permissões": get_permissions(),
        "Firewall": get_firewall_status(),
        "Antivírus": get_antivirus(),
        "Domínio AD": get_domain_status(),
        "Updates Windows": get_windows_updates(),
        "Integridade (Hash SHA-256)": verify_integrity(),
        "Adaptadores de Rede": get_network_info(),
        "Testes de Conectividade": test_connectivity(["google.com", "8.8.8.8", "192.168.0.1"]),
        "Scanner Autorizado (Ping Range)": authorized_network_scan("192.168.0.", 1, 10),
        "Logs do Sistema": get_logs()
    }

    save_html_report(resultado)

    print("\n✔ Diagnóstico avançado concluído com sucesso!")
