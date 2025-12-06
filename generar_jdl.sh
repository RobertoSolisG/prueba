#!/bin/bash

echo "======================================="
echo " Generando JDLs + Ejecutando Importación"
echo "======================================="


# ---------------------------
# PACIENTESMS
# ---------------------------
echo "🟩 Generando pacientesms.jdl"

cat > pacientesms/pacientesms.jdl << 'EOF'
entity Paciente {
  nombre String required,
  apellidoPaterno String required,
  apellidoMaterno String,
  edad Integer required,
  fechaHospitalizacion Instant required,
  camaAsignada String,
  diagnostico String
}

dto * with mapstruct
service * with serviceImpl
paginate * with pagination
EOF

echo "▶️ Importando JDL en pacientesms..."
cd pacientesms && jhipster jdl pacientesms.jdl --no-insight --skip-install --force && cd ..


# ---------------------------
# DOCTORESMS
# ---------------------------
echo "🟧 Generando doctoresms.jdl"

cat > doctoresms/doctoresms.jdl << 'EOF'
entity Doctor {
  nombre String required,
  apellidoPaterno String required,
  apellidoMaterno String,
  especialidad String required,
  edad Integer
}

dto * with mapstruct
service * with serviceImpl
paginate * with pagination
EOF

echo "▶️ Importando JDL en doctoresms..."
cd doctoresms && jhipster jdl doctoresms.jdl --no-insight --skip-install --force && cd ..


# ---------------------------
# INSUMOSQMS
# ---------------------------
echo "🟪 Generando insumosqms.jdl"

cat > insumosqms/insumosqms.jdl << 'EOF'
entity InsumoQ {
  nombreInsumo String required,
  tipo String,
  cantidad Integer required
}

dto * with mapstruct
service * with serviceImpl
paginate * with pagination
EOF

echo "▶️ Importando JDL en insumosqms..."
cd insumosqms && jhipster jdl insumosqms.jdl --no-insight --skip-install --force && cd ..


# ---------------------------
# QUIROFANOSMS
# ---------------------------
echo "🟨 Generando quirofanosms.jdl"

cat > quirofanosms/quirofanosms.jdl << 'EOF'
entity Quirofano {
  tipo String required,
  disponible Boolean,
  fechaAsignacion Instant
}

dto * with mapstruct
service * with serviceImpl
paginate * with pagination
EOF

echo "▶️ Importando JDL en quirofanosms..."
cd quirofanosms && jhipster jdl quirofanosms.jdl --no-insight --skip-install --force && cd ..


# ---------------------------
# PROGRAMACIONMS
# ---------------------------
echo "🟫 Generando programacionms.jdl"

cat > programacionms/programacionms.jdl << 'EOF'
entity Programacion {
  fechaProgramada Instant required,
  pacienteId Long required,
  doctorId Long required,
  quirofanoId Long required,
  insumoId Long required,
  notas String
}

dto * with mapstruct
service * with serviceImpl
paginate * with pagination
EOF

echo "▶️ Importando JDL en programacionms..."
cd programacionms && jhipster jdl programacionms.jdl --no-insight --skip-install --force && cd ..



echo "======================================="
echo " 🎉 Todos los JDL generados e importados"
echo "======================================="
