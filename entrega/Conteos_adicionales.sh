#!/usr/bin/env bash
# Reproduce los conteos auxiliares sin modificar las evidencias selladas.
# Ejecutar desde la carpeta principal del proyecto.
set -eu
awk -F, 'NR>1 {if($3=="N") a++; if($4+0>=10 && $5!="S") b++; if($3=="N" && $4+0>=10 && $5!="S") c++; if($3=="N" || ($4+0>=10 && $5!="S")) u++} END {print "P02 cuentas con contraseña inicial",a;print "P02 cuentas con 10 o más fallos sin bloqueo",b;print "P02 intersección",c+0;print "P02 cuentas distintas con excepción",u}' datos/cuentas_pacientes.csv
awk -F, 'NR>1 {n++;if($2=="raiz_web_del_portal" || $4=="no") e++} END {print "P05 copias inventariadas",n;print "P05 copias distintas con excepción",e}' datos/inventario_respaldos.csv
awk -F, 'NR>1 {n++;if($3=="no" || $4=="si" || $5!="-") e++} END {print "P05 cuentas revisadas",n;print "P05 cuentas distintas con excepción",e}' datos/usuarios_admin.csv
awk -F, 'NR>1{n++} END{print "P06 componentes inventariados",n}' datos/componentes_instalados.csv
