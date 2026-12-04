# Examen práctico Unidad III

2022073896 - WALTER EMMANUEL SALAS JIMENEZ

## PT-01

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó el servicio de resultados mediante las dos cuentas autorizadas y los 21 427 accesos disponibles del 01/04/2026 al 30/09/2026, entregados por WebSur S.A.C. en datos/accesos_resultados_2026-04_a_2026-09.csv. La evidencia quedó en evidencias/P01_resultados.txt. No se dispuso de registros de enero a marzo.

**¿Qué obtuviste? Escribe las cifras**

La consulta sin sesión recibió HTTP 401. La cuenta A consultó su propia orden y también la de B. En los registros se identificaron 47 accesos a 42 órdenes ajenas de 42 pacientes, desde seis sesiones y en ocho fechas. Hubo un acceso ajeno el 08/09/2026 y 24 el 19/07/2026.

**¿Cuántas excepciones hay según la definición del plan?**

Se contaron 47 excepciones, una por cada acceso cuya sesión no perteneció al titular de la orden. Las 42 órdenes, los 42 pacientes y las seis sesiones describieron esos mismos accesos y no se sumaron como excepciones adicionales.

**¿El control es efectivo? ¿Por qué?**

El control de autorización no fue efectivo. Exigir una sesión no impidió consultar resultados de otro paciente. La repetición de accesos ajenos en ocho fechas no respaldó la explicación de un incidente puntual de caché. Los registros no permitieron determinar la intención de quienes realizaron los accesos.

**¿Qué hallazgo origina?**

H-01.

## PT-02

**¿Qué revisaste y de dónde salieron los datos?**

La comisión analizó las 12 400 cuentas de datos/cuentas_pacientes.csv, entregadas por la clínica, y la información del portal sobre la contraseña inicial. La evidencia principal quedó en evidencias/P02_cuentas.txt y el conteo de coincidencias en evidencias/AUX_conteos.txt.

**¿Qué obtuviste? Escribe las cifras**

Se encontraron 9 796 cuentas con contraseña inicial sin cambiar, equivalentes al 79,0 %. Se identificaron 57 cuentas con diez o más fallos seguidos sin bloqueo, con un máximo de 412 intentos. Ninguna cuenta figuró bloqueada. El portal indicó que la contraseña inicial fue la fecha de nacimiento. De las 57 cuentas, 46 también conservaron esa contraseña.

**¿Cuántas excepciones hay según la definición del plan?**

Se identificaron 9 796 excepciones por contraseña inicial y 57 por fallos sin bloqueo. Como 46 cuentas cumplieron ambas condiciones, la población distinta con excepción fue de 9 807 cuentas. Se evitó contar dos veces esas coincidencias.

**¿El control es efectivo? ¿Por qué?**

Los controles no fueron efectivos. La contraseña inicial basada en un dato personal permaneció vigente para el 79,0 % de las cuentas y el registro mostró secuencias de hasta 412 fallos sin bloqueo. No se ejecutaron intentos de contraseña ni se probó la toma de una cuenta.

**¿Qué hallazgo origina?**

H-06 por contraseñas iniciales y H-07 por ausencia de bloqueo.

## PT-03

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó las respuestas HTTP y HTTPS previstas en P-03, el método del formulario de citas y las 3 850 solicitudes de agosto de datos/citas_access_2026-08.log. El registro fue entregado por WebSur S.A.C. La evidencia agregada quedó en evidencias/P03_canal.txt, sin copiar datos de pacientes.

**¿Qué obtuviste? Escribe las cifras**

El portal respondió HTTP 200 sin redirección a HTTPS y no devolvió la cabecera HSTS en la respuesta inspeccionada. La conexión HTTPS al puerto 8443 terminó con código 000, sin respuesta HTTP. El formulario empleó GET y una dirección HTTP. Las 3 850 solicitudes incluyeron DNI y motivo de consulta en la URL; 334 indicaron Psiquiatría.

**¿Cuántas excepciones hay según la definición del plan?**

Se contaron 3 850 solicitudes con excepción. Cada solicitud se contó una sola vez aunque incluyera distintos datos sensibles o presentara simultáneamente transmisión sin cifrar. Las 334 solicitudes de Psiquiatría fueron un subconjunto y no se añadieron al total.

**¿El control es efectivo? ¿Por qué?**

El control de transmisión y protección de datos en la URL no fue efectivo. El formulario expuso datos personales y de salud en direcciones HTTP y el registro conservó esos parámetros. No se acreditó una interceptación ni se calculó una cantidad de pacientes únicos a partir del número de solicitudes.

**¿Qué hallazgo origina?**

H-02.

## PT-04

**¿Qué revisaste y de dónde salieron los datos?**

La comisión inspeccionó el único entorno de pruebas incluido en el paquete, su descripción en /estado.json y la respuesta de la orden de prueba 20413 sin sesión. La evidencia quedó en evidencias/P04_pruebas.txt. La réplica representó el estado del canal al 10/11/2026.

**¿Qué obtuviste? Escribe las cifras**

El entorno declaró una restauración completa de producción del 12/09/2026, con 12 400 pacientes y 58 230 resultados, sin enmascaramiento y sin autenticación. La consulta de la orden autorizada sin sesión recibió HTTP 200. El acta informó que el entorno fue apagado y la copia eliminada el 21/11/2026, con acta de borrado verificada por la comisión.

**¿Cuántas excepciones hay según la definición del plan?**

Se identificó un entorno con excepción por dos condiciones concurrentes, uso de datos reales fuera de producción y acceso sin autenticación. No se sumaron pacientes y resultados como si fueran entornos adicionales ni se afirmó que todos los registros fueron descargados.

**¿El control es efectivo? ¿Por qué?**

El control no fue efectivo en el estado examinado. La copia de producción quedó disponible en pruebas sin enmascaramiento ni autenticación. La corrección posterior documentada debía comunicarse por separado, sin borrar el hallazgo histórico ni atribuirle vigencia después del cierre verificado.

**¿Qué hallazgo origina?**

H-03.

## PT-05

**¿Qué revisaste y de dónde salieron los datos?**

La comisión revisó las cinco copias de datos/inventario_respaldos.csv y las seis cuentas de datos/usuarios_admin.csv, entregadas por la clínica y WebSur S.A.C. También listó /respaldos/ y comprobó la respuesta de /admin/. La evidencia quedó en evidencias/P05_respaldos_admin.txt y el conteo por elemento en evidencias/AUX_conteos.txt. No descargó respaldos ni probó credenciales.

**¿Qué obtuviste? Escribe las cifras**

El listado mostró cuatro archivos en la raíz web. Las cinco copias inventariadas carecieron de cifrado y tres respaldos no tuvieron prueba de restauración. El panel respondió HTTP 200. Sus seis cuentas carecieron de doble factor; tres fueron genéricas y una correspondió a una persona cesada el 31/05/2026, con último acceso el 14/08/2026.

**¿Cuántas excepciones hay según la definición del plan?**

Se contaron cinco copias distintas con excepción por ubicación o falta de cifrado, y seis cuentas distintas con excepción por doble factor, carácter genérico o cese. Los cuatro archivos web ya estuvieron incluidos entre las cinco copias y las cuentas genéricas y cesada entre las seis cuentas. La falta de restauración se informó aparte, pues no integró la definición de excepción de P-05.

**¿El control es efectivo? ¿Por qué?**

Los controles no fueron efectivos. La ubicación web y la falta de cifrado expusieron las copias, mientras la ausencia de doble factor y el acceso posterior al cese debilitaron la administración. HTTP 200 acreditó que el panel respondió, no un ingreso administrativo sin contraseña. La recuperación quedó sin validación para tres respaldos, sin que ello demostrara que fueran irrecuperables.

**¿Qué hallazgo origina?**

H-04 por copias expuestas y sin cifrar, H-05 por cuentas administrativas y H-09 por falta de pruebas de restauración.

## PT-06

**¿Qué revisaste y de dónde salieron los datos?**

La comisión contrastó los siete componentes de datos/componentes_instalados.csv con datos/referencia_vulnerabilidades.csv, ambos entregados por WebSur S.A.C. El resultado quedó en evidencias/P06_componentes.txt y la población en evidencias/AUX_conteos.txt. La comparación fue documental y no incluyó explotación.

**¿Qué obtuviste? Escribe las cifras**

PHP 7.4.3 y nginx 1.20.2 figuraron sin soporte. La referencia identificó vulnerabilidades corregidas en versiones posteriores de WordPress, WP File Manager, Contact Form 7 y jQuery, con CVSS de 7,5, 9,8, 10,0 y 6,1, respectivamente. MedicalPro no tuvo una referencia comparativa en el archivo, por lo que no se acreditó que fuera seguro.

**¿Cuántas excepciones hay según la definición del plan?**

Se identificaron seis componentes distintos con excepción, dos sin soporte y cuatro con vulnerabilidades conocidas según la referencia. No hubo coincidencia entre ambos grupos en los archivos entregados. La falta de referencia para MedicalPro no se contó como vulnerabilidad demostrada.

**¿El control es efectivo? ¿Por qué?**

El control de actualización no fue efectivo. Se mantuvieron seis componentes con condiciones de excepción, incluidos dos complementos con puntuaciones críticas en la referencia. No se probó su explotación ni se concluyó que los restantes componentes estuvieran libres de vulnerabilidades. La inspección no bastó para acreditar que el inventario de activos fuera completo.

**¿Qué hallazgo origina?**

H-08.

## H-01

**Título**

Acceso a resultados de laboratorio de otros pacientes

**Papel de trabajo**

PT-01 y evidencias/P01_resultados.txt.

**Severidad y su justificación**

Crítica. La consulta cruzada y los 47 accesos ajenos acreditaron una pérdida de confidencialidad de datos de salud. La condición fue incompatible con el deber de seguridad del artículo 16 de la Ley 29733 y expuso a la clínica a una posible actuación sancionadora. No se afirmó que existiera una sanción impuesta.

**Condición**

La comisión comprobó que la cuenta A accedió a la orden de B pese a no ser su titular. En los 21 427 accesos disponibles de abril a septiembre encontró 47 accesos ajenos, que involucraron 42 órdenes de 42 pacientes, seis sesiones y ocho fechas, incluida la del incidente del 08/09/2026.

**Criterio**

OWASP ASVS 4.0.3, V4.2.1, exigió impedir el acceso indebido a objetos mediante referencias manipulables. El plan también estableció OWASP WSTG 4.2, WSTG-ATHZ-04; NTP-ISO/IEC 27001, edición 2022, A.8.3; y Ley 29733, artículo 16.

**Causa**

La causa técnica identificada fue que el servicio aceptó una sesión válida sin comprobar que su titular correspondiera a la orden solicitada. El rechazo sin sesión no compensó esa omisión. No se acreditó una causa organizativa adicional; la explicación de caché del proveedor careció de respaldo documental.

**Efecto**

Se comprometió la confidencialidad de resultados correspondientes a 42 pacientes mediante 47 accesos no autorizados por titularidad. La clínica afrontó la necesidad de gestionar el incidente y comunicarlo a los afectados según el encargo del acta. No se cuantificaron daños económicos ni se atribuyó intención maliciosa a las seis sesiones.

**Recomendación**

La comisión recomendó implantar una comprobación de titularidad en el servidor para cada solicitud de resultados, con denegación por defecto y pruebas de acceso cruzado antes de aceptar el cambio.

**Responsable y plazo**

La Gerencia General asumió el compromiso de corrección en 30 días desde el acta del 25/11/2026. Se propuso que la jefatura de Sistemas coordinara su ejecución con WebSur S.A.C. y verificara la entrega. La asignación operativa fue propuesta de auditoría; el plazo provino del acta.

**Verificación de cierre**

La comisión propuso repetir las consultas autorizadas y comprobar que cada cuenta accediera solo a su orden, que la consulta cruzada fuera rechazada y que el servidor registrara la denegación. El cierre requería evidencia del cambio y de las pruebas, no únicamente una declaración del proveedor.

**Respuesta de la administración**

La Gerencia General aceptó la observación y se comprometió a incorporar la verificación de titularidad en 30 días. Encargó a la jefatura de Sistemas notificar a los afectados. El Jefe de Proyectos de WebSur S.A.C. atribuyó el incidente a la caché y negó el acceso cruzado, sin aportar registros ni configuración que lo respaldaran.

## H-02

**Título**

Datos de citas transmitidos por HTTP y registrados en la dirección web

**Papel de trabajo**

PT-03 y evidencias/P03_canal.txt.

**Severidad y su justificación**

Crítica. Las 3 850 solicitudes incluyeron datos personales y de salud en la URL y el formulario utilizó HTTP. La exposición comprometió el deber de seguridad del artículo 16 de la Ley 29733 y generó una posible consecuencia sancionadora, sin que se hubiera acreditado una multa o interceptación.

**Condición**

La comisión obtuvo HTTP 200 sin redirección a HTTPS en la ruta examinada y no obtuvo respuesta HTTP del puerto HTTPS previsto. El formulario envió datos mediante GET a una dirección HTTP. Las 3 850 solicitudes de agosto incluyeron DNI y motivo de consulta en la URL, y 334 indicaron Psiquiatría.

**Criterio**

OWASP ASVS 4.0.3, V8.3.1 y V9.1.1, estableció protección de datos sensibles frente a su inclusión en parámetros de URL y uso de TLS en las comunicaciones. El plan incorporó OWASP WSTG 4.2, WSTG-CRYP-01 y WSTG-CRYP-03; NTP-ISO/IEC 27001, edición 2022, A.8.24; y Ley 29733, artículo 16.

**Causa**

La causa técnica fue el diseño del formulario con método GET y destino HTTP, junto con la ausencia de redirección al canal cifrado en la ruta probada. Esa combinación trasladó los datos a la URL y permitió su conservación en el registro del servidor. No se acreditó por qué esa configuración fue aceptada organizativamente.

**Efecto**

Se expusieron datos de salud en 3 850 solicitudes y se conservaron sus parámetros en el registro de agosto, incluidas 334 relacionadas con Psiquiatría. Esto incrementó el riesgo de divulgación por acceso a registros o interceptación. Las solicitudes no equivalieron necesariamente a pacientes distintos y no se acreditó una interceptación efectiva.

**Recomendación**

La comisión recomendó rediseñar y validar el flujo de citas para que los datos sensibles viajaran únicamente en el cuerpo de solicitudes sobre TLS y quedaran excluidos de las URL y de los registros operativos.

**Responsable y plazo**

WebSur S.A.C. comprometió instalar TLS y cambiar el formulario a POST en 30 días desde el acta del 25/11/2026. Se propuso que la jefatura de Sistemas verificara la aceptación del flujo corregido.

**Verificación de cierre**

La comisión propuso comprobar la redirección a HTTPS, la validación del certificado y la ausencia de datos sensibles en URL y registros mediante una prueba separada con datos ficticios y autorización ampliada para enviar el formulario. La autorización actual no permitió envíos de formularios, por lo que esa validación no se ejecutó.

**Respuesta de la administración**

La Gerencia General aceptó la observación. WebSur S.A.C. se comprometió a instalar un certificado TLS y cambiar el formulario de citas al método POST en 30 días. El acta no acreditó la ejecución de esas medidas al momento de la reunión.

## H-03

**Título**

Copia de producción publicada en pruebas sin enmascaramiento ni autenticación

**Papel de trabajo**

PT-04 y evidencias/P04_pruebas.txt, complementados con ACTA-DE-VALIDACION.md.

**Severidad y su justificación**

Crítica en el estado examinado. El entorno declaró datos de 12 400 pacientes y 58 230 resultados sin enmascaramiento ni autenticación, y la consulta autorizada sin sesión fue atendida. La exposición de datos reales de salud comprometió el deber legal de seguridad y generó posibilidad de sanción. El acta acreditó su corrección posterior.

**Condición**

La comisión encontró un entorno de pruebas que declaró una restauración completa de producción del 12/09/2026, con 12 400 pacientes y 58 230 resultados, sin enmascaramiento ni autenticación. La consulta de la orden de prueba sin sesión recibió HTTP 200. La condición correspondió al estado reproducido al 10/11/2026.

**Criterio**

El plan estableció OWASP WSTG 4.2, WSTG-CONF-02; OWASP ASVS 4.0.3, V14.1; y NTP-ISO/IEC 27001, edición 2022, A.8.31 y A.8.33, para la separación y protección de entornos y datos de prueba. La protección de datos reales de salud también estuvo sujeta al artículo 16 de la Ley 29733.

**Causa**

La causa técnica fue restaurar íntegramente la base de producción en un entorno de pruebas publicado sin enmascarar los datos y sin exigir autenticación. La combinación trasladó la información clínica a un entorno con menor protección. Los documentos no acreditaron una causa organizativa adicional.

**Efecto**

El entorno expuso una población declarada de 12 400 pacientes y 58 230 resultados a consultas sin sesión. No se acreditó cuántos registros fueron consultados por terceros ni que toda la base fuera descargada. La magnitud describió la información expuesta, no una cantidad demostrada de filtraciones.

**Recomendación**

La comisión recomendó establecer como condición de publicación de pruebas el uso de datos sintéticos o previamente anonimizados y la comprobación de accesos restringidos, dejando evidencia de su aprobación antes de habilitar el entorno.

**Responsable y plazo**

WebSur S.A.C. apagó el entorno y eliminó la copia el 21/11/2026. Su Jefatura de Proyectos y la jefatura de Sistemas suscribieron el acta de borrado que la comisión verificó. Se propuso que ambas jefaturas aplicaran el control preventivo antes de una nueva publicación; no se inventó un plazo adicional acordado.

**Verificación de cierre**

El cierre de la condición puntual quedó sustentado por el acta de borrado verificada y el apagado informados en la validación. La comisión propuso conservar esa documentación y exigir evidencia de datos sintéticos o anonimizados y de restricción de acceso antes de reabrir pruebas. La réplica histórica no acreditó una reapertura real.

**Respuesta de la administración**

WebSur S.A.C. informó que apagó el entorno el 21/11/2026 y eliminó la copia de producción. Entregó un acta de borrado firmada por su Jefatura de Proyectos y la jefatura de Sistemas, verificada por la comisión. El informe debía reconocer la corrección y mantener la condición histórica documentada.

## Resumen de hallazgos

H-01 - Se registraron 47 accesos a resultados ajenos de 42 pacientes. - PT-01 - Crítica. Se acreditó acceso ajeno a datos de salud y exposición legal.

H-02 - Se transmitieron datos en 3 850 URL de citas mediante un flujo HTTP. - PT-03 - Crítica. Se acreditó transmisión y registro de datos sensibles en URL HTTP.

H-03 - Pruebas expuso datos de 12 400 pacientes sin enmascaramiento ni autenticación; corrección posterior verificada. - PT-04 - Crítica. Condición histórica de datos reales sin autenticación; corrección posterior verificada.

H-04 - Las cinco copias carecieron de cifrado y cuatro estuvieron en la raíz web; no se descargaron. - PT-05 - Alta. Copias sin cifrar y listado web accesible; no se probó su descarga.

H-05 - Las seis cuentas administrativas carecieron de doble factor, tres fueron genéricas y una registró acceso posterior al cese. - PT-05 - Alta. Acceso posterior al cese y falta de doble factor; no se probó compromiso del panel.

H-06 - Se conservaron contraseñas iniciales basadas en fecha de nacimiento en 9 796 cuentas. - PT-02 - Alta. Contraseña predecible vigente en el 79,0 % de cuentas; no se probó suplantación.

H-07 - Se detectaron 57 cuentas con diez o más fallos seguidos sin bloqueo, con máximo de 412. - PT-02 - Alta. Fallos reiterados sin bloqueo facilitaron intentos de acceso; no se probó toma de cuentas.

H-08 - Dos componentes carecieron de soporte y cuatro tuvieron vulnerabilidades conocidas según la referencia. - PT-06 - Alta. Referencia con vulnerabilidades críticas; no se acreditó explotación ni pérdida inminente.

H-09 - Tres respaldos no tuvieron pruebas de restauración registradas; no se acreditó que fueran irrecuperables. - PT-05 - Alta. Recuperación no validada en tres respaldos; riesgo razonable ante una caída.

## Asuntos que debía declarar el informe

**Ausencia de registros de enero a marzo**
Acta de validación, limitación 1; PT-01.
El informe debía declarar que solo se examinaron los accesos de abril a septiembre. La falta de registros impidió concluir sobre el primer trimestre y los 47 accesos ajenos no representaron necesariamente el total anual.

**API de citas sin evaluar**
Acta de validación, limitación 2; P-07 del plan.
El informe debía identificar P-07 como no ejecutado, porque la API fue apagada el 05/11/2026 sin conservar configuración ni registros. No correspondió inferir seguridad ni ausencia de excepciones, y la conclusión sobre OE2 debía quedar limitada en ese componente.

**Desacuerdo del proveedor sobre el incidente**
Acta de validación, P-01; PT-01.
El informe debía recoger la explicación de caché y señalar que no fue respaldada. La consulta cruzada reproducida y las excepciones en ocho fechas sostuvieron el hallazgo, aunque no demostraron la causa de cada acceso histórico.

**Corrección posterior del entorno de pruebas**
Acta de validación, P-04; PT-04.
El informe debía mantener la condición histórica y declarar su corrección el 21/11/2026, respaldada por el acta de borrado verificada. La respuesta de la réplica histórica no debía presentarse como prueba de que el entorno real continuó activo después de esa fecha.

**Aceptación del riesgo por falta de doble factor**
Acta de validación, P-05; PT-05.
El informe debía registrar que la Gerencia General asumió el riesgo hasta implementar el doble factor en el primer trimestre de 2027. Esa decisión no volvió efectivo el control ni cerró el hallazgo; el retiro de respaldos en siete días y la baja inmediata de la cuenta cesada fueron compromisos, sin evidencia de ejecución aportada.

**Observación sobre el laboratorio fuera del alcance**
Nota de campo del 12/11/2026; exclusiones del plan.
La nota describió un servidor sin soporte, una cuenta compartida y su contraseña visible en el monitor. El informe debía comunicar esa observación por separado y proponer una revisión autorizada específica. Al estar el sistema excluido y no haberse probado, no correspondió presentarlo como hallazgo demostrado ni concluir sobre toda la red clínica.

**Estado histórico de la réplica y fecha real de ejecución**
Examen, descripción de la réplica; evidencias/SELLADO.txt.
El informe debía distinguir el estado reproducido al 10/11/2026 de la ejecución técnica y sellado realizados el 04/12/2026. Los resultados de la réplica sustentaron el ejercicio sobre ese estado histórico y no acreditaron por sí solos la situación actual de producción.

## Conclusiones

La comisión concluyó que el canal digital no protegió adecuadamente la confidencialidad de los datos de salud en el estado examinado. Se acreditaron 47 accesos a resultados ajenos de 42 pacientes, datos sensibles en 3 850 solicitudes de citas y un entorno de pruebas sin autenticación que declaró 12 400 pacientes. También se identificaron debilidades en cuentas, respaldos y componentes. La corrección posterior del entorno de pruebas fue reconocida sin eliminar la condición histórica. La conclusión quedó limitada por la ausencia de registros de enero a marzo y por la imposibilidad de evaluar la API de citas; no se extendió al sistema interno de laboratorio ni a la red clínica.

La comisión identificó seis componentes con excepción entre siete inventariados, dos sin soporte y cuatro con vulnerabilidades conocidas según la referencia entregada. También encontró un entorno de pruebas con datos de 12 400 pacientes sin enmascaramiento, cuya corrección posterior fue documentada. No acreditó la integridad del inventario de activos ni la seguridad de MedicalPro, al no contar con una referencia comparativa para este componente.

La comisión concluyó que la autenticación y autorización evaluadas no impidieron accesos indebidos. Identificó 47 accesos ajenos de 42 pacientes, 9 796 cuentas con contraseña inicial y 57 con diez o más fallos sin bloqueo. Las seis cuentas administrativas carecieron de doble factor y una registró acceso posterior al cese. La conclusión no comprendió la API de citas, cuyo procedimiento no pudo ejecutarse.

La comisión concluyó que las medidas de transmisión y almacenamiento no fueron proporcionales al carácter sensible de la información. Las 3 850 solicitudes de citas incluyeron datos en la URL dentro de un flujo HTTP; 334 correspondieron a Psiquiatría. Las cinco copias inventariadas carecieron de cifrado, cuatro estuvieron en la raíz web y tres respaldos no tuvieron pruebas de restauración. No se acreditó una interceptación ni se descargaron las copias.
