#!/bin/bash

# =====================================================
# Script de criação de usuários, grupos e diretórios
# Autor: Anderson
# Objetivo: Preparar ambiente Linux automaticamente
# =====================================================

# Verifica se está sendo executado como root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Este script deve ser executado como root."
  exit 1
fi

echo "📁 Criando diretórios..."

mkdir -p /publico /adm /ven /sec

echo "👥 Criando grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "👤 Criando usuários..."

# Usuários do grupo ADM
for user in carlos maria joao
do
  useradd "$user" -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -aG GRP_ADM
done

# Usuários do grupo VEN
for user in debora sebastiana roberto
do
  useradd "$user" -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -aG GRP_VEN
done

# Usuários do grupo SEC
for user in josefina amanda rogerio
do
  useradd "$user" -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -aG GRP_SEC
done

echo "🔐 Ajustando permissões dos diretórios..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "✅ Infraestrutura criada com sucesso!"
