#!/bin/bash
#escreva um script par sistema ubuntu instalando as seguintes ferramentas de rede wireshark, nmap, DNSenum, nessus, Cisco-torch, Nikto2, OWASP ZAP, hidra, vega, Aircrack-ng, Fern Wifi Cracker, Bully, Metasploit, Dumpzilla, Dradis
# Atualizar lista de pacotes
sudo apt update

# Instalar Wireshark
sudo apt install -y wireshark

# Instalar nmap
sudo apt install -y nmap

# Instalar DNSenum
sudo apt install -y dnsenum

# Instalar Nessus
# Você precisará baixar e instalar manualmente o Nessus Professional ou Home edition a partir do site da Tenable.

# Instalar Cisco-torch
sudo apt install -y cisco-torch

# Instalar Nikto2
sudo apt install -y nikto

# Instalar OWASP ZAP
sudo apt install -y zaproxy

# Instalar Hydra
sudo apt install -y hydra

# Instalar Vega
# Você precisará baixar e instalar manualmente o Vega a partir do site oficial.

# Instalar Aircrack-ng
sudo apt install -y aircrack-ng

# Instalar Fern Wifi Cracker
sudo apt install -y fern-wifi-cracker

# Instalar Bully
sudo apt install -y bully

# Instalar Metasploit
# Você precisará baixar e instalar manualmente o Metasploit a partir do site oficial.

# Instalar Dumpzilla
# Você precisará baixar e instalar manualmente o Dumpzilla a partir do site oficial.

# Instalar Dradis
# Você precisará baixar e instalar manualmente o Dradis a partir do site oficial.


#escreva um script para o ubuntu capaz de instalar todas as ferramentas hackers para deixa-lo similiar ao kali linux

#!/bin/bash

# Atualizar e atualizar o sistema
sudo apt-get update && sudo apt-get upgrade -y

# Adicionar repositório do Kali Linux
echo "deb http://http.kali.org/kali kali-rolling main contrib non-free" | sudo tee /etc/apt/sources.list.d/kali.list

# Adicionar a chave do repositório do Kali Linux
wget -q -O - https://archive.kali.org/archive-key.asc | sudo apt-key add -

# Atualizar os repositórios novamente para incluir o Kali
sudo apt-get update

# Instalar ferramentas de hacking e pentesting
sudo apt-get install -y \
    aircrack-ng \
    nmap \
    wireshark \
    metasploit-framework \
    john \
    hashcat \
    hydra \
    sqlmap \
    burpsuite \
    nikto \
    dirb \
    gobuster \
    netcat \
    nikto \
    tcpdump \
    ettercap-common \
    ettercap-graphical \
    openvas \
    wpscan \
    dnsenum \
    enum4linux \
    smbclient \
    amap \
    arp-scan \
    thc-ipv6 \
    set \
    medusa \
    maltego \
    yersinia

# Limpar pacotes não necessários
sudo apt-get autoremove -y

# Finalização
echo "Instalação concluída. Por favor, reinicie seu sistema para aplicar todas as mudanças."

exit 0

echo "Instalação concluída."


#escreva um script shell linux capaz de instalar antivirus avira, configurar compartilhamentos de rede, configurar vpn e entrar num dominio de um criado na cloud aws
#!/bin/bash

# Atualiza os pacotes do sistema
sudo apt update
sudo apt upgrade -y

# Instalação do Antivírus Avira (Exemplo: usando wget para baixar o instalador)
wget http://download.ap.avira.com/package/avira-antivirus/scanner/linux/en/avira_antivirus_en.deb
sudo dpkg -i avira_antivirus_en.deb
sudo apt install -f -y

# Configuração de compartilhamentos de rede (Exemplo: montagem de um compartilhamento de rede)
sudo mkdir /mnt/network_share
sudo mount -t cifs //server/share /mnt/network_share -o username=user,password=pass

# Configuração da VPN (Exemplo: usando OpenVPN como cliente)
# Certifique-se de ter os arquivos de configuração necessários
sudo apt install openvpn -y
sudo cp /path/to/openvpn/config.ovpn /etc/openvpn/client.conf
sudo systemctl start openvpn-client@client
sudo systemctl enable openvpn-client@client

# Entrar em um domínio AWS (Exemplo: usando SSSD para integração de domínio)
sudo apt install sssd sssd-tools realmd adcli -y
sudo realm discover your_domain.com
sudo realm join your_domain.com -U your_admin_user

# Reinicia o serviço SSSD para aplicar as configurações
sudo systemctl restart sssd

# Notificação de conclusão
echo "Instalação e configuração concluídas."

# escreva um script linux capaz de realizar a instalacao de servicos de desenvolvimento como docker, python, jenkins, ansible, git, kubernetes, grafana, graylog, openstack e terraform e demais atualizacoes para que tudo de certo nesse ambiente ubuntu.

#!/bin/bash

# Atualiza a lista de pacotes
sudo apt update

# Instalação do Docker
sudo apt install -y docker.io

# Instalação do Python
sudo apt install -y python3 python3-pip

# Instalação do Jenkins
sudo apt install -y openjdk-11-jdk
wget -q -O - https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo apt-key add -
sudo sh -c 'echo deb https://pkg.jenkins.io/debian-stable binary/ > /etc/apt/sources.list.d/jenkins.list'
sudo apt update
sudo apt install -y jenkins

# Instalação do Ansible
sudo apt install -y ansible

# Instalação do Git
sudo apt install -y git

# Instalação do Kubernetes
sudo apt install -y kubectl

# Instalação do Grafana
sudo apt install -y software-properties-common
sudo add-apt-repository "deb https://packages.grafana.com/oss/deb stable main"
wget -q -O - https://packages.grafana.com/gpg.key | sudo apt-key add -
sudo apt update
sudo apt install -y grafana

# Instalação do Graylog
sudo apt install -y apt-transport-https openjdk-11-jre-headless uuid-runtime pwgen
wget https://packages.graylog2.org/repo/packages/graylog-4.2-repository_latest.deb
sudo dpkg -i graylog-4.2-repository_latest.deb
sudo apt update
sudo apt install -y graylog-server

# Instalação do OpenStack
## Aqui você deve seguir as instruções específicas para a instalação do OpenStack em Ubuntu.
## Dependendo da versão do OpenStack que você deseja instalar, os passos podem variar.
## Recomenda-se consultar a documentação oficial do OpenStack para obter as instruções corretas.

# Instalação do Terraform
sudo apt-get install -y unzip
TERRAFORM_VERSION=$(curl -s https://checkpoint.hashicorp.com/terraform | jq -r -M '.current_version')
wget https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip
unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip
sudo mv terraform /usr/local/bin/
rm terraform_${TERRAFORM_VERSION}_linux_amd64.zip

# Atualizações adicionais do sistema
sudo apt upgrade -y

echo "Instalação concluída."

