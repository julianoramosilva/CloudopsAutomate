import os
import platform
import getpass
import psutil
import subprocess
import json

def get_os_info():
    """Retorna informações sobre o sistema operacional."""
    info = {
        "Sistema": platform.system(),
        "Versao": platform.version(),
        "Release": platform.release(),
        "Arquitetura": platform.machine(),
        "Detalhes": platform.platform()
    }
    return info

def get_user_info():
    """Retorna informações sobre o usuário atual."""
    user = getpass.getuser()
    
    try:
        groups = os.getgroups() if hasattr(os, "getgroups") else "Não disponível no Windows"
    except Exception:
        groups = "Indisponível"
    
    return {
        "Usuario_Atual": user,
        "UID": os.getuid() if hasattr(os, "getuid") else "Windows não usa UID",
        "Grupos": groups
    }

def get_permissions():
    """Verifica permissões básicas no diretório atual."""
    path = os.getcwd()
    
    return {
        "Diretorio_Atual": path,
        "Pode_Ler": os.access(path, os.R_OK),
        "Pode_Gravar": os.access(path, os.W_OK),
        "Pode_Executar": os.access(path, os.X_OK),
    }

def get_firewall_status():
    """Verifica status básico do firewall."""
    sistema = platform.system()

    if sistema == "Windows":
        cmd = ["netsh", "advfirewall", "show", "allprofiles"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Firewall_Status": result.stdout[:500]}

    elif sistema == "Linux":
        cmd = ["ufw", "status"]
        result = subprocess.run(cmd, capture_output=True, text=True)
        return {"Firewall_Status": result.stdout}

    else:
        return {"Firewall_Status": "Sistema não suportado"}

def get_running_services():
    """Lista serviços/processos em execução."""
    services = []
    for proc in psutil.process_iter(["pid", "name", "username"]):
        services.append(proc.info)
    return services[:20]  # retorna só os primeiros 20 para evitar excesso

if __name__ == "__main__":
    resultado = {
        "Sistema_Operacional": get_os_info(),
        "Usuario": get_user_info(),
        "Permissoes": get_permissions(),
        "Firewall": get_firewall_status(),
        "Servicos_Exemplo": get_running_services()
    }

    print(json.dumps(resultado, indent=4, ensure_ascii=False))
