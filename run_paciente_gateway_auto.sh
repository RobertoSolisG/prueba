#!/bin/bash

# Ir a la carpeta del gateway
cd /home/roberto/prueba/gateway || {
  echo "❌ No se pudo entrar a /home/roberto/prueba/gateway"
  exit 1
}

# Ejecutar jhipster entity Paciente respondiendo todas las preguntas automáticamente
jhipster entity Paciente << 'EOF'
Yes
/home/roberto/prueba/pacientesms
Y
Y
y
Y
y
y
y
EOF
