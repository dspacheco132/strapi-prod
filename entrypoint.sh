#!/bin/sh

# Configuração do domínio - altere apenas aqui para mudar o domínio
DOMAIN="strapi.example.pt"

# Garantir que estamos no diretório correto
cd /srv/app || exit 1

# Verificar se o Strapi já foi inicializado
if [ ! -f "/srv/app/package.json" ]; then
    echo "Inicializando Strapi..."
    
    # Criar o projeto Strapi usando expect com delays
    # Criar em um diretório temporário primeiro
    cd /tmp || exit 1
    expect << 'EOF'
set timeout 30
spawn npx create-strapi-app@latest
expect "Ok to proceed?"
send "y\r"
sleep 2
expect "What is the name of your project?"
send "strapi-prj\r"
sleep 3
expect "Please log in or sign up."
send "\033\[B\r"
sleep 1
send "\r"
sleep 2
expect "Do you want to use the default database (sqlite) ?"
send "Y\r"
sleep 1
expect "Start with an example structure & data?"
send "Y\r"
sleep 2
expect "Start with Typescript?"
send "\r"
sleep 2
expect "Install dependencies with npm?"
send "Y\r"
sleep 2
expect "Initialize a git repository?"
send "N\r"
sleep 2
expect eof
EOF
    
    # Voltar para /srv/app e mover o conteúdo
    cd /srv/app || exit 1
    # Mover o conteúdo para o diretório correto se foi criado num subdiretório
    if [ -d "/tmp/strapi-prj" ]; then
        mv /tmp/strapi-prj/* /srv/app/
        mv /tmp/strapi-prj/.* /srv/app/ 2>/dev/null || true
        rm -rf /tmp/strapi-prj
    fi
    
    echo "Strapi inicializado com sucesso!"
else
    echo "Strapi já está inicializado."
fi

# Instalar dependências se necessário
if [ -f "/srv/app/package.json" ]; then
    echo "Instalando dependências..."
    cd /srv/app && npm install
fi

# Criar ou atualizar o arquivo vite.config.js para permitir o domínio
echo "Configurando Vite para permitir o domínio $DOMAIN..."
if [ ! -f "/srv/app/src/admin/vite.config.js" ]; then
    cat > /srv/app/src/admin/vite.config.js << EOF
const { mergeConfig } = require('vite');

module.exports = (config) => {
  // Important: always return the modified config
  return mergeConfig(config, {
    resolve: {
      alias: {
        '@': '/src',
      },
    },
    server: {
      allowedHosts: ['$DOMAIN', 'localhost', '127.0.0.1'],
    },
  });
};
EOF
    echo "Arquivo vite.config.js criado com sucesso!"
else
    echo "Arquivo vite.config.js já existe. Atualizando configuração..."
    # Verificar se o domínio já está configurado
    if ! grep -q "$DOMAIN" /srv/app/src/admin/vite.config.js; then
        # Atualizar o arquivo existente para incluir o domínio
        sed -i "/allowedHosts:/,/],/c\      allowedHosts: ['$DOMAIN', 'localhost', '127.0.0.1']," /srv/app/src/admin/vite.config.js
        echo "Domínio $DOMAIN adicionado ao vite.config.js!"
    else
        echo "Domínio $DOMAIN já está configurado no vite.config.js!"
    fi
fi

# Add content to Strapi in the container
# echo "Adding content to Strapi in the container"
# cp -r /srv/app/api/* src/api/
# echo "Content added to Strapi in the container"

# Iniciar o Strapi
echo "Iniciando Strapi..."
cd /srv/app && npm run develop 