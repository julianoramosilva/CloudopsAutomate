import os
import platform
import getpass
import psutil
import subprocess
import json
from datetime import datetime
import socket

# ------------- COLETA DE INFORMAÇÕES BÁSICAS ------------- #

def get_os_info():
    return {
        "Sistema": platform.system(),
        "Versao": platform.version(),
        "Release": platform.release(),
        "Arquitetura": platform.machine(),
        "Platforma": platform.platform()
    }

def get_user_info():
    user = getpass.getuser()
    return {
        "Usuario": user,
        "UID": os.getuid() if hasattr(os, "getuid") else "Windows",
        "Grupos": os.getgroups() if hasattr(os, "getgroups") else "Não disponível no Windows"
    }

def get_permissions():
    path = os.getcwd()
    return {
        "Diretorio": path,
        "Leitura": os.access(path, os.R_OK),
        "Gravacao": os.access(path, os.W_OK),
        "Execucao": os.access(path, os.X_OK)
    }

# ------------- FIREWALL ------------- #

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

    else:
        return {"Firewall": "Não suportado"}

# ------------- ANTIVÍRUS (WINDOWS) ------------- #

def get_antivirus():
    if platform.system() != "Windows":
        return {"Antivirus": "Apenas Windows"}

    try:
        cmd = ["powershell", "-Command",
               "Get-WmiObject -Namespace root/SecurityCenter2 -Class AntivirusProduct | Select displayName"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Antivirus": result.stdout.strip()}
    except:
        return {"Antivirus": "Não foi possível consultar"}

# ------------- STATUS DO DOMÍNIO (WINDOWS) ------------- #

def get_domain_status():
    if platform.system() != "Windows":
        return {"Dominio": "Apenas Windows"}

    cmd = ["powershell", "-Command", "(Get-WmiObject Win32_ComputerSystem).Domain"]
    result = subprocess.run(cmd, capture_output=True, text=True)
    return {"Dominio": result.stdout.strip()}

# ------------- REDE E ADAPTERS ------------- #

def get_network_info():
    adapters = psutil.net_if_addrs()
    conexoes = {}

    for nome, addrs in adapters.items():
        conexoes[nome] = []
        for addr in addrs:
            conexoes[nome].append({
                "Tipo": addr.family.name if hasattr(addr.family, "name") else str(addr.family),
                "Endereco": addr.address
            })

    return conexoes

# ------------- LOGS SIMPLES ------------- #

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

# ------------- SERVIÇOS EM EXECUÇÃO ------------- #

def get_services():
    lista = []
    for proc in psutil.process_iter(["pid", "name", "username"]):
        lista.append(proc.info)
    return lista[:30]  # evita gerar um relatório gigantesco

# ------------- GERAR RELATÓRIO HTML ------------- #

def save_html_report(data):
    html = f"""
    <html>
    <head>
        <title>Relatório de Diagnóstico</title>
        <style>
            body {{
                font-family: Arial;
                margin: 20px;
            }}
            h2 {{
                background-color: #0066cc;
                color: white;
                padding: 10px;
            }}
            pre {{
                background-color: #f3f3f3;
                padding: 10px;
                border-radius: 5px;
            }}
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

# ------------- EXECUÇÃO PRINCIPAL ------------- #

if __name__ == "__main__":
    resultado = {
        "Sistema Operacional": get_os_info(),
        "Usuário": get_user_info(),
        "Permissões": get_permissions(),
        "Firewall": get_firewall_status(),
        "Antivírus": get_antivirus(),
        "Domínio": get_domain_status(),
        "Rede": get_network_info(),
        "Logs do Sistema": get_logs(),
        "Serviços em Execução": get_services()
    }

    save_html_report(resultado)

    print("\n✔ Diagnóstico concluído com sucesso!")
