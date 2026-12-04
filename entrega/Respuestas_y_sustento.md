# Examen práctico Unidad III

2022073896 - WALTER EMMANUEL SALAS JIMENEZ

## PT-01

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó el servicio de resultados mediante las dos cuentas autorizadas y los 21 427 accesos disponibles del 01/04/2026 al 30/09/2026, entregados por WebSur S.A.C. en datos/accesos_resultados_2026-04_a_2026-09.csv. La evidencia quedó en evidencias/P01_resultados.txt. No se dispuso de registros de enero a marzo.

**¿Qué obtuviste? Escribe las cifras**

La consulta sin sesión recibió HTTP 401. La cuenta A consultó su propia orden y también la de B. En los registros se identificaron 47 accesos a 42 órdenes ajenas de 42 pacientes, desde seis sesiones y en ocho fechas. Hubo un acceso ajeno el 08/09/2026 y 24 el 19/07/2026.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión contó 47 excepciones, una por cada acceso en el que la sesión no correspondió al titular de la orden. Esos accesos involucraron 42 órdenes, 42 pacientes y seis sesiones; estas cantidades describieron el alcance de las excepciones y no se sumaron al total.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que el control de autorización no fue efectivo, porque una sesión válida permitió consultar la orden de otro titular. Los 47 accesos ajenos, distribuidos en ocho fechas, no sustentaron la explicación de un incidente aislado de caché. Los registros no permitieron establecer la intención de quienes utilizaron las sesiones.

**¿Qué hallazgo origina?**

H-01.

## PT-02

**¿Qué revisaste y de dónde salieron los datos?**

La comisión analizó las 12 400 cuentas de datos/cuentas_pacientes.csv, entregadas por la clínica, y la información del portal sobre la contraseña inicial. La evidencia principal quedó en evidencias/P02_cuentas.txt y el conteo de coincidencias en evidencias/AUX_conteos.txt.

**¿Qué obtuviste? Escribe las cifras**

Se encontraron 9 796 cuentas con contraseña inicial sin cambiar, equivalentes al 79,0 %. Se identificaron 57 cuentas con diez o más fallos seguidos sin bloqueo, con un máximo de 412 intentos. Ninguna cuenta figuró bloqueada. El portal indicó que la contraseña inicial fue la fecha de nacimiento. De las 57 cuentas, 46 también conservaron esa contraseña.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión identificó 9 796 cuentas con contraseña inicial y 57 con diez o más fallos seguidos sin bloqueo. Las 46 cuentas que cumplieron ambas condiciones se descontaron al consolidar la población, por lo que se obtuvieron 9 807 cuentas distintas con excepción.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que los controles no fueron efectivos. El 79,0 % de las cuentas conservó una contraseña inicial basada en la fecha de nacimiento y 57 cuentas acumularon diez o más fallos sin bloqueo, con un máximo de 412. La evaluación se sustentó en los registros y no incluyó pruebas de acceso con contraseñas.

**¿Qué hallazgo origina?**

H-06 por contraseñas iniciales y H-07 por ausencia de bloqueo.

## PT-03

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó las respuestas HTTP y HTTPS previstas en P-03, el método del formulario de citas y las 3 850 solicitudes de agosto de datos/citas_access_2026-08.log. El registro fue entregado por WebSur S.A.C. La evidencia agregada quedó en evidencias/P03_canal.txt, sin copiar datos de pacientes.

**¿Qué obtuviste? Escribe las cifras**

La comisión obtuvo HTTP 200 sin redirección a HTTPS. La conexión al puerto 8443 terminó con código de curl 000, sin respuesta HTTP. El formulario utilizó GET y un destino HTTP. Las 3 850 solicitudes incluyeron los parámetros dni y motivo_consulta; el DNI estuvo parcialmente oculto en el archivo entregado. De esas solicitudes, 334 indicaron Psiquiatría.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión contó 3 850 solicitudes con excepción por incluir datos personales o de salud en la dirección web. Las 334 solicitudes de Psiquiatría formaron parte de ese total. La unidad de conteo fue la solicitud, sin sumar por separado sus parámetros ni las debilidades del canal.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que el control no fue efectivo. El formulario utilizó una dirección HTTP y el método GET, mientras el registro conservó el motivo de consulta en la URL. El ocultamiento parcial del DNI en el archivo entregado no eliminó la exposición del dato de salud. Las pruebas no determinaron si hubo interceptación.

**¿Qué hallazgo origina?**

H-02.

## PT-04

**¿Qué revisaste y de dónde salieron los datos?**

La comisión inspeccionó el único entorno de pruebas incluido en el paquete, su descripción en /estado.json y la respuesta de la orden de prueba 20413 sin sesión. La evidencia quedó en evidencias/P04_pruebas.txt. La réplica representó el estado del canal al 10/11/2026.

**¿Qué obtuviste? Escribe las cifras**

El entorno declaró una restauración completa de producción del 12/09/2026, con 12 400 pacientes y 58 230 resultados, sin enmascaramiento y sin autenticación. La consulta de la orden autorizada sin sesión recibió HTTP 200. El acta informó que el entorno fue apagado y la copia eliminada el 21/11/2026, con acta de borrado verificada por la comisión.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión identificó un entorno con excepción por el uso declarado de datos reales fuera de producción y la ausencia de autenticación. Los 12 400 pacientes y 58 230 resultados correspondieron a la población declarada por el entorno; la prueba de acceso se limitó a la orden autorizada 20413.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que el control no fue efectivo en el estado reproducido al 10/11/2026. El entorno declaró datos de producción sin enmascaramiento y atendió la consulta autorizada sin sesión. El acta de validación sustentó el apagado y la eliminación de la copia el 21/11/2026, por lo que la condición se informó como corregida después del trabajo de campo.

**¿Qué hallazgo origina?**

H-03.

## PT-05

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó las cinco copias de datos/inventario_respaldos.csv y las seis cuentas de datos/usuarios_admin.csv, entregadas por la clínica y WebSur S.A.C. También listó /respaldos/ y comprobó la respuesta de /admin/. La evidencia quedó en evidencias/P05_respaldos_admin.txt y el conteo por elemento en evidencias/AUX_conteos.txt. No descargó respaldos ni probó credenciales.

**¿Qué obtuviste? Escribe las cifras**

El listado mostró cuatro archivos en la raíz web. Las cinco copias inventariadas carecieron de cifrado y tres respaldos no tuvieron prueba de restauración. El panel respondió HTTP 200. Sus seis cuentas carecieron de doble factor; tres fueron genéricas y una correspondió a una persona cesada el 31/05/2026, con último acceso el 14/08/2026.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión contó cinco copias distintas con excepción por ubicación o falta de cifrado y seis cuentas distintas con excepción por ausencia de doble factor, uso genérico o cese. Las condiciones concurrentes de una misma copia o cuenta se contaron una sola vez. La falta de pruebas de restauración en tres respaldos se informó por separado, al no integrar la definición de excepción de P-05.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que los controles no fueron efectivos. Cuatro copias estuvieron listadas en la raíz web y las cinco carecieron de cifrado. Las seis cuentas administrativas no tuvieron doble factor y una registró un acceso posterior al cese. La respuesta HTTP 200 solo confirmó la disponibilidad del panel. La capacidad de recuperación de tres respaldos no quedó validada mediante pruebas registradas.

**¿Qué hallazgo origina?**

H-04 por copias expuestas y sin cifrar, H-05 por cuentas administrativas y H-09 por falta de pruebas de restauración.

## PT-06

**¿Qué revisaste y de dónde salieron los datos?**

La comisión contrastó los siete componentes de datos/componentes_instalados.csv con datos/referencia_vulnerabilidades.csv, ambos entregados por WebSur S.A.C. El resultado quedó en evidencias/P06_componentes.txt y la población en evidencias/AUX_conteos.txt. La comparación fue documental y no incluyó explotación.

**¿Qué obtuviste? Escribe las cifras**

PHP 7.4.3 y nginx 1.20.2 figuraron sin soporte. La referencia identificó vulnerabilidades corregidas en versiones posteriores de WordPress, WP File Manager, Contact Form 7 y jQuery, con puntuaciones CVSS de 7,5, 9,8, 10,0 y 6,1, respectivamente. MedicalPro no contó con una referencia comparativa en el archivo entregado y su situación quedó sin determinar.

**¿Cuántas excepciones hay según la definición del plan?**

La comisión identificó seis componentes distintos con excepción, dos sin soporte y cuatro con vulnerabilidades conocidas según la referencia entregada. Ambos grupos correspondieron a componentes diferentes. MedicalPro quedó sin evaluación comparativa y no se contó como una vulnerabilidad confirmada.

**¿El control es efectivo? ¿Por qué?**

La comisión concluyó que el control de actualización no fue efectivo, porque seis de los siete componentes inventariados presentaron condiciones de excepción. La comparación documental no incluyó pruebas de explotación ni permitió determinar la situación de MedicalPro. Tampoco permitió confirmar que el inventario comprendiera todos los activos expuestos del alcance.

**¿Qué hallazgo origina?**

H-08.

## H-01

**Título**

Acceso a resultados de laboratorio de otros pacientes

**Papel de trabajo**

PT-01 y evidencias/P01_resultados.txt.

**Severidad y su justificación**

Crítica. La comisión acreditó una falla de autorización y 47 accesos a resultados de otros titulares. La afectación de la confidencialidad de datos de salud incumplió el deber de seguridad del artículo 16 de la Ley 29733, establecido como criterio en el plan, y generó una posible consecuencia sancionadora.

**Condición**

La comisión comprobó que la cuenta A accedió a la orden de B pese a no ser su titular. En los 21 427 accesos disponibles de abril a septiembre encontró 47 accesos ajenos, que involucraron 42 órdenes de 42 pacientes, seis sesiones y ocho fechas, incluida la del incidente del 08/09/2026.

**Criterio**

La comisión aplicó los criterios del plan aprobado, OWASP ASVS 4.0.3, V4.2.1; OWASP WSTG 4.2, WSTG-ATHZ-04; NTP-ISO/IEC 27001:2022, A.8.3; y Ley 29733, artículo 16. El requisito evaluado fue restringir la consulta de cada resultado al titular autorizado y proteger la confidencialidad de sus datos.

**Causa**

La falla de control identificada fue la ausencia de una validación efectiva de titularidad entre la sesión y la orden solicitada. La prueba con la cuenta A demostró que exigir una sesión no impidió acceder a la orden de B. La comisión no revisó el código fuente ni obtuvo respaldo para la explicación de caché presentada por el proveedor.

**Efecto**

Los registros mostraron 47 accesos a resultados correspondientes a 42 pacientes desde sesiones de otros titulares. Esta afectación de la confidencialidad requirió gestionar el incidente y notificar a los afectados, conforme al encargo registrado en el acta. La documentación disponible no permitió cuantificar un daño económico.

**Recomendación**

La comisión recomendó implantar una comprobación de titularidad en el servidor para cada solicitud de resultados, con denegación por defecto y pruebas de acceso cruzado antes de aceptar el cambio.

**Responsable y plazo**

La Gerencia General comprometió la corrección en 30 días, según el acta del 25/11/2026. La comisión propuso que la jefatura de Sistemas coordinara la implementación con WebSur S.A.C. y verificara su cumplimiento. El acta asignó a la jefatura de Sistemas la notificación a los pacientes afectados.

**Verificación de cierre**

La comisión propuso repetir las consultas con las dos cuentas autorizadas y conservar sus respuestas y los registros del servidor. El criterio de cierre fue que cada cuenta consultara su propia orden y que toda consulta cruzada fuera rechazada. La corrección quedó pendiente de verificación con esas pruebas.

**Respuesta de la administración**

La Gerencia General aceptó la observación y se comprometió a incorporar la verificación de titularidad en 30 días. Encargó a la jefatura de Sistemas notificar a los afectados. El Jefe de Proyectos de WebSur S.A.C. atribuyó el incidente a la caché y negó el acceso cruzado, sin aportar registros ni configuración que lo respaldaran.

## H-02

**Título**

Datos de citas transmitidos por HTTP y registrados en la dirección web

**Papel de trabajo**

PT-03 y evidencias/P03_canal.txt.

**Severidad y su justificación**

Crítica. La comisión identificó motivos de consulta en las URL de 3 850 solicitudes y un formulario con destino HTTP. La falta de protección de esos datos de salud incumplió el deber de seguridad del artículo 16 de la Ley 29733, establecido como criterio en el plan, y generó una posible consecuencia sancionadora.

**Condición**

La comisión obtuvo HTTP 200 sin redirección a HTTPS y no recibió respuesta HTTP del puerto 8443. El formulario utilizó GET y un destino HTTP. Las 3 850 solicitudes de agosto incluyeron los parámetros dni y motivo_consulta; el DNI estuvo parcialmente oculto en el archivo entregado. De esas solicitudes, 334 correspondieron a Psiquiatría.

**Criterio**

La comisión aplicó los criterios del plan aprobado, OWASP ASVS 4.0.3, V8.3.1 y V9.1.1; OWASP WSTG 4.2, WSTG-CRYP-01 y WSTG-CRYP-03; NTP-ISO/IEC 27001:2022, A.8.24; y Ley 29733, artículo 16. Los requisitos evaluados fueron evitar datos sensibles en las URL y proteger las comunicaciones mediante TLS.

**Causa**

La configuración del flujo de citas incorporó los datos del formulario a la dirección web mediante GET y los dirigió a un destino HTTP. El registro del servidor conservó esos parámetros. Esta configuración explicó la exposición observada; la documentación no permitió determinar quién aprobó el diseño ni los controles de revisión que se aplicaron.

**Efecto**

El registro conservó motivos de consulta en 3 850 solicitudes, incluidas 334 de Psiquiatría, lo que dejó información de salud accesible a quienes pudieran consultar esos registros. El uso de HTTP añadió riesgo de interceptación. El número de solicitudes no permitió determinar pacientes únicos y no se obtuvo evidencia de una interceptación efectiva.

**Recomendación**

La comisión recomendó rediseñar y validar el flujo de citas para que los datos sensibles viajaran únicamente en el cuerpo de solicitudes sobre TLS y quedaran excluidos de las URL y de los registros operativos.

**Responsable y plazo**

WebSur S.A.C. comprometió la instalación de TLS y el cambio del formulario a POST en 30 días, según el acta del 25/11/2026. La comisión propuso que la jefatura de Sistemas verificara el funcionamiento y la protección de los datos antes de aceptar la corrección.

**Verificación de cierre**

La comisión propuso validar el flujo con datos ficticios, previa autorización para enviar formularios. El criterio de cierre incluyó redirección a HTTPS, certificado válido y ausencia de datos sensibles en URL y registros. Esta comprobación quedó pendiente, porque la autorización del examen solo permitió solicitudes GET y HEAD y prohibió enviar formularios.

**Respuesta de la administración**

La Gerencia General aceptó la observación. WebSur S.A.C. se comprometió a instalar un certificado TLS y cambiar el formulario de citas al método POST en 30 días. El acta no acreditó la ejecución de esas medidas al momento de la reunión.

## H-03

**Título**

Copia de producción publicada en pruebas sin enmascaramiento ni autenticación

**Papel de trabajo**

PT-04, evidencias/P04_pruebas.txt y documentos/ACTA-DE-VALIDACION.md.

**Severidad y su justificación**

Crítica para el estado examinado. El entorno declaró una copia de producción con 12 400 pacientes y 58 230 resultados sin enmascaramiento y atendió la consulta autorizada sin sesión. Esta exposición incumplió el deber de seguridad de los datos de salud recogido en el criterio del plan, con posible consecuencia sancionadora. La corrección posterior quedó documentada.

**Condición**

La comisión encontró un entorno de pruebas que declaró una restauración completa de producción del 12/09/2026, con 12 400 pacientes y 58 230 resultados, sin enmascaramiento ni autenticación. La consulta de la orden de prueba sin sesión recibió HTTP 200. La condición correspondió al estado reproducido al 10/11/2026.

**Criterio**

La comisión aplicó los criterios del plan aprobado, OWASP WSTG 4.2, WSTG-CONF-02; OWASP ASVS 4.0.3, V14.1; y NTP-ISO/IEC 27001:2022, A.8.31 y A.8.33. El requisito evaluado fue separar y proteger los entornos y sus datos de prueba. Para la información de salud, consideró además el deber de seguridad del artículo 16 de la Ley 29733.

**Causa**

La falla de control identificada fue habilitar el entorno con una copia declarada de producción sin enmascaramiento ni autenticación. Esa configuración permitió consultar la orden autorizada sin sesión. La comisión no contó con documentación sobre el proceso de aprobación del despliegue que permitiera atribuir una causa organizativa.

**Efecto**

La población declarada expuesta comprendió 12 400 pacientes y 58 230 resultados. La consulta autorizada confirmó el acceso sin sesión a una orden de prueba; los totales provinieron de la descripción del entorno. La comisión no contó con registros que permitieran cuantificar consultas de terceros ni descargas de la base.

**Recomendación**

La comisión recomendó establecer como condición de publicación de pruebas el uso de datos sintéticos o previamente anonimizados y la comprobación de accesos restringidos, dejando evidencia de su aprobación antes de habilitar el entorno.

**Responsable y plazo**

WebSur S.A.C. informó que apagó el entorno y eliminó la copia el 21/11/2026. El Jefe de Proyectos y la jefatura de Sistemas suscribieron el acta de borrado verificada por la comisión. Para prevenir la recurrencia, la comisión propuso que ambos cargos validaran los controles antes de una nueva habilitación; el acta no fijó un plazo para esa medida.

**Verificación de cierre**

La comisión reconoció el cierre de la condición puntual con base en el acta de borrado verificada y el apagado consignados en la validación. Propuso conservar ese sustento y comprobar el uso de datos sintéticos o anonimizados y la restricción de accesos antes de una nueva habilitación del entorno.

**Respuesta de la administración**

WebSur S.A.C. informó que apagó el entorno el 21/11/2026 y eliminó la copia de producción. Entregó un acta de borrado firmada por el Jefe de Proyectos y la jefatura de Sistemas, que la comisión verificó. La corrección se registró como una actuación posterior a la condición examinada.

## Resumen de hallazgos

H-01 - Se registraron 47 accesos a resultados ajenos de 42 pacientes. - PT-01 - Crítica. Accesos a datos de salud de otros titulares e incumplimiento del deber de seguridad, con posible consecuencia sancionadora.

H-02 - El formulario utilizó HTTP y el registro conservó motivos de consulta en las URL de 3 850 solicitudes. - PT-03 - Crítica. Datos de salud en URL y flujo HTTP, en incumplimiento del deber de seguridad, con posible consecuencia sancionadora.

H-03 - El entorno declaró 12 400 pacientes y 58 230 resultados sin enmascaramiento ni autenticación; la corrección posterior quedó documentada. - PT-04 - Crítica en el estado examinado. Datos de producción declarados sin protección de acceso; condición corregida según el acta.

H-04 - Las cinco copias inventariadas carecieron de cifrado y cuatro figuraron en la raíz web. - PT-05 - Alta. La ubicación web y la falta de cifrado generaron un riesgo significativo de acceso a las copias.

H-05 - Las seis cuentas administrativas carecieron de doble factor, tres fueron genéricas y una registró acceso posterior al cese. - PT-05 - Alta. La ausencia de doble factor y el acceso posterior al cese elevaron el riesgo de uso indebido del panel.

H-06 - Se conservaron contraseñas iniciales basadas en fecha de nacimiento en 9 796 cuentas. - PT-02 - Alta. La contraseña predecible se conservó en el 79,0 % de las cuentas y facilitó intentos de suplantación.

H-07 - Se detectaron 57 cuentas con diez o más fallos seguidos sin bloqueo, con máximo de 412. - PT-02 - Alta. Los fallos reiterados sin bloqueo facilitaron la repetición de intentos contra las cuentas.

H-08 - Dos componentes carecieron de soporte y cuatro tuvieron vulnerabilidades conocidas según la referencia. - PT-06 - Alta. Las versiones sin soporte y las vulnerabilidades de la referencia elevaron el riesgo de compromiso.

H-09 - Tres respaldos carecieron de pruebas de restauración registradas. - PT-05 - Alta. La falta de pruebas en tres respaldos dejó sin validar la recuperación necesaria ante una interrupción.

## Asuntos que debía declarar el informe

**Ausencia de registros de enero a marzo**
Acta de validación, limitación 1; PT-01.
La comisión examinó únicamente los accesos de abril a septiembre. El acta indicó que los registros de enero a marzo no existieron por la retención de 180 días. El informe debía declarar esta limitación, porque impidió evaluar el primer trimestre y determinar el total de accesos ajenos del periodo auditado.

**API de citas sin evaluar**
Acta de validación, limitación 2; P-07 del plan.
La comisión no ejecutó P-07 porque la API fue apagada el 05/11/2026 sin conservar configuración ni registros. El informe debía declarar esa limitación y excluir una conclusión sobre su autorización de acceso, pues la falta de evidencia no permitió calificar el control como efectivo.

**Desacuerdo del proveedor sobre el incidente**
Acta de validación, P-01; PT-01.
El proveedor atribuyó el incidente a la caché sin aportar registros ni configuración. El informe debía recoger ese desacuerdo y explicar que la consulta cruzada y las excepciones en ocho fechas sustentaron H-01. Esos resultados no determinaron la causa técnica de cada acceso histórico.

**Corrección posterior del entorno de pruebas**
Acta de validación, P-04; PT-04.
El acta sustentó el apagado del entorno y la eliminación de la copia el 21/11/2026, mediante el acta de borrado verificada. El informe debía mantener el hallazgo histórico y reconocer esa corrección. La réplica del estado al 10/11/2026 no permitió establecer que la exposición hubiera continuado después del cierre.

**Aceptación del riesgo por falta de doble factor**
Acta de validación, P-05; PT-05.
La Gerencia General asumió el riesgo de operar sin doble factor hasta su implementación en el primer trimestre de 2027. El informe debía registrar esa aceptación sin considerarla una corrección del control. El retiro de copias de la raíz web en siete días y la baja inmediata de la cuenta cesada quedaron como compromisos pendientes de verificación.

**Observación sobre el laboratorio fuera del alcance**
Nota de campo del 12/11/2026; exclusiones del plan.
La nota registró un servidor sin soporte, una cuenta compartida y una contraseña visible en el monitor del laboratorio. El informe debía comunicar la observación por separado y proponer una revisión específica autorizada. El sistema quedó fuera del alcance y no fue probado, por lo que esa observación no sustentó una conclusión sobre toda la red clínica.

**Estado histórico de la réplica y fecha real de ejecución**
Examen, descripción de la réplica; evidencias/SELLADO.txt.
La réplica representó el estado al 10/11/2026, mientras la ejecución técnica y el sellado del ejercicio se realizaron el 04/12/2026. El informe debía distinguir ambas fechas para evitar que los resultados se interpretaran como una evaluación actual de producción.

**Seguimiento de contraseñas y actualizaciones**
Acta de validación, P-02 y P-06; PT-02 y PT-06.
La jefatura de Sistemas propuso el cambio inicial de contraseña y el bloqueo tras cinco fallos en 60 días; WebSur S.A.C. comprometió las actualizaciones en 15 días. El informe debía diferenciar la propuesta del compromiso y prever su seguimiento. El acta no incluyó evidencia de su ejecución.

## Conclusiones

La comisión concluyó que el canal digital no protegió adecuadamente la confidencialidad de los datos de salud en el estado examinado. Los registros mostraron 47 accesos a resultados ajenos de 42 pacientes y motivos de consulta en 3 850 solicitudes. El entorno de pruebas declaró datos de 12 400 pacientes sin enmascaramiento y atendió una consulta autorizada sin sesión. También se identificaron deficiencias en cuentas, respaldos y componentes. La corrección posterior del entorno quedó documentada. La conclusión se limitó por la falta de registros de enero a marzo y la imposibilidad de evaluar la API de citas. El sistema interno de laboratorio y la red clínica quedaron fuera del alcance.

La comisión concluyó que el control de actualización no fue efectivo. Identificó seis componentes con excepción entre siete inventariados, dos sin soporte y cuatro con vulnerabilidades conocidas según la referencia. El entorno de pruebas declaró 12 400 pacientes sin enmascaramiento; su corrección posterior quedó documentada. La revisión no permitió confirmar que el inventario comprendiera todos los activos expuestos ni determinar la situación de MedicalPro, por falta de referencia comparativa.

La comisión concluyó que los controles evaluados de autenticación y autorización no fueron efectivos. Identificó 47 accesos ajenos de 42 pacientes, 9 796 cuentas con contraseña inicial y 57 con diez o más fallos sin bloqueo. Las seis cuentas administrativas carecieron de doble factor y una registró acceso posterior al cese. La conclusión no comprendió la API de citas, cuyo procedimiento no pudo ejecutarse.

La comisión concluyó que las medidas de transmisión y almacenamiento fueron insuficientes para proteger la información de salud. El formulario utilizó HTTP y las URL conservaron motivos de consulta en 3 850 solicitudes, incluidas 334 de Psiquiatría. Las cinco copias inventariadas carecieron de cifrado, cuatro estuvieron en la raíz web y tres respaldos no tuvieron pruebas de restauración registradas. La evaluación no incluyó descargas de copias ni acreditó una interceptación.
