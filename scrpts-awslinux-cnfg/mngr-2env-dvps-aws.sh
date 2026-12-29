sudo yum install ruby wget -y
cd /home/ec2-user
# Baixa o instalador do CodeDeploy (substitua 'us-east-1' pela sua região da AWS se for diferente)
wget https://aws-codedeploy-us-east-1.s3.us-east-1.amazonaws.com/latest/install
chmod +x ./install
sudo ./install auto