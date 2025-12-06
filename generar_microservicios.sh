#!/bin/bash

echo "=========================================="
echo " Generando Gateway y Microservicios JHipster"
echo "=========================================="

# --- Crear carpetas ---
mkdir -p gateway pacientesms doctoresms insumosqms quirofanosms programacionms

# --- GATEWAY ---
echo "🟦 Generando configuración: GATEWAY"
cat > gateway/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "gateway",
    "baseName": "Gateway",
    "packageName": "com.quirofanos.gateway",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "searchEngine": false,
    "serviceDiscoveryType": "consul",
    "serverPort": "8080",
    "clientFramework": "vue",
    "clientTheme": "cosmo",
    "clientThemeVariant": "primary",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "enableMicrofrontend": false,
    "withAdminUi": true,
    "testFrameworks": []
  }
}
EOF

# --- PACIENTESMS ---
echo "🟩 Generando configuración: PACIENTESMS"
cat > pacientesms/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "microservice",
    "baseName": "pacientesms",
    "packageName": "com.quirofanos.pacientesms",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "reactive": true,
    "serviceDiscoveryType": "consul",
    "serverPort": "8081",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "clientFramework": "no",
    "testFrameworks": []
  }
}
EOF

# --- DOCTORESMS ---
echo "🟧 Generando configuración: DOCTORESMS"
cat > doctoresms/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "microservice",
    "baseName": "doctoresms",
    "packageName": "com.quirofanos.doctoresms",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "reactive": true,
    "serviceDiscoveryType": "consul",
    "serverPort": "8082",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "clientFramework": "no",
    "testFrameworks": []
  }
}
EOF

# --- INSUMOSQMS ---
echo "🟪 Generando configuración: INSUMOSQMS"
cat > insumosqms/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "microservice",
    "baseName": "insumosqms",
    "packageName": "com.quirofanos.insumosqms",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "reactive": true,
    "serviceDiscoveryType": "consul",
    "serverPort": "8083",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "clientFramework": "no",
    "testFrameworks": []
  }
}
EOF

# --- QUIROFANOSMS ---
echo "🟨 Generando configuración: QUIROFANOSMS"
cat > quirofanosms/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "microservice",
    "baseName": "quirofanosms",
    "packageName": "com.quirofanos.quirofanosms",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "reactive": true,
    "serviceDiscoveryType": "consul",
    "serverPort": "8084",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "clientFramework": "no",
    "testFrameworks": []
  }
}
EOF

# --- PROGRAMACIONMS ---
echo "🟫 Generando configuración: PROGRAMACIONMS"
cat > programacionms/.yo-rc.json << 'EOF'
{
  "generator-jhipster": {
    "applicationType": "microservice",
    "baseName": "programacionms",
    "packageName": "com.quirofanos.programacionms",
    "authenticationType": "jwt",
    "cacheProvider": "no",
    "enableHibernateCache": false,
    "databaseType": "sql",
    "devDatabaseType": "postgresql",
    "prodDatabaseType": "postgresql",
    "buildTool": "maven",
    "reactive": true,
    "serviceDiscoveryType": "consul",
    "serverPort": "8085",
    "enableTranslation": true,
    "nativeLanguage": "es",
    "languages": ["es","en"],
    "clientFramework": "no",
    "testFrameworks": []
  }
}
EOF

echo "=========================================="
echo " ⚙️ Generando proyectos con JHipster"
echo "=========================================="

cd gateway && jhipster --no-insight --skip-install && cd ..
cd pacientesms && jhipster --no-insight --skip-install && cd ..
cd doctoresms && jhipster --no-insight --skip-install && cd ..
cd insumosqms && jhipster --no-insight --skip-install && cd ..
cd quirofanosms && jhipster --no-insight --skip-install && cd ..
cd programacionms && jhipster --no-insight --skip-install && cd ..

echo "=========================================="
echo " 🎉 ¡Todos los microservicios generados!"
echo "=========================================="
