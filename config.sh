#!/bin/bash

echo "Criando diretórios..."

cd /
mkdir /publico 
mkdir /adm 
mkdir /ven 
mkdir /sec

echo "Diretórios /publico, /adm, /ven e /sec criados!"


echo "Criando usuários do administrativo..."

useradd carlos -c "Carlos Eduardo" -m -s /bin/bash -g GRP_ADM -N -p $(openssl passwd -crypt Senha123)
passwd carlos -e

useradd maria -c "Maria Alice" -m -s /bin/bash -g GRP_ADM -N -p $(openssl passwd -crypt Senha123)
passwd maria -e

useradd jose -c "Jose Josias" -m -s /bin/bash -g GRP_ADM -N -p $(openssl passwd -crypt Senha123)
passwd jose -e

echo "Criando usuários do time de vendas"

useradd debora -c "Debora Oliveira" -m -s /bin/bash -g GRP_VEN -N -p $(openssl passwd -crypt Senha123)
passwd debora -e

useradd sebastiana -c "Sebastiana Silva" -m -s /bin/bash -g GRP_VEN -N -p $(openssl passwd -crypt Senha123)
passwd sebastiana -e

useradd roberto -c "Roberto Fagundes" -m -s /bin/bash -g GRP_VEN -N -p $(openssl passwd -crypt Senha123)
passwd roberto -e

echo "Criando usuários do time de secretariado"

useradd josefina -c "Josefina Silva" -m -s /bin/bash -g GRP_SEC -N -p $(openssl passwd -crypt Senha123)
passwd josefina -e

useradd amanda -c "Amanda Eduarda" -m -s /bin/bash -g GRP_SEC -N -p $(openssl passwd -crypt Senha123)
passwd amanda -e

useradd rogerio -c "Rogerio Roger" -m -s /bin/bash -g GRP_SEC -N -p $(openssl passwd -crypt Senha123)
passwd rogerio -e

echo "Ajustando permissões dos arquivos"

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Permissões dos diretórios atualizadas "

echo "Criando grupos..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Grupos criados!"

echo "Ajustando permissões dos diretórios..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

echo "permissões dos diretórios atualizadas..."
