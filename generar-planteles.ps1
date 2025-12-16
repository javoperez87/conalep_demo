# Script para generar páginas de planteles CONALEP
# PowerShell Script

$planteles = @(
    @{Estado="aguascalientes"; Nombre="Aguascalientes I"; Ciudad="Aguascalientes"; Tel="(449) 915-1234"; Email="aguascalientes1@conalep.edu.mx"; Direccion="Av. Tecnológico #1000"; CP="20120"; Slogan="Innovación y calidad educativa"},
    @{Estado="aguascalientes"; Nombre="Aguascalientes II"; Ciudad="Aguascalientes"; Tel="(449) 915-5678"; Email="aguascalientes2@conalep.edu.mx"; Direccion="Blvd. José María Chávez #2000"; CP="20200"; Slogan="Formando líderes técnicos"},
    
    @{Estado="bajacalifornia"; Nombre="Mexicali"; Ciudad="Mexicali"; Tel="(686) 555-1234"; Email="mexicali@conalep.edu.mx"; Direccion="Av. Reforma #500"; CP="21100"; Slogan="Excelencia en la frontera norte"},
    @{Estado="bajacalifornia"; Nombre="Tijuana I"; Ciudad="Tijuana"; Tel="(664) 622-3456"; Email="tijuana1@conalep.edu.mx"; Direccion="Blvd. Industrial #1500"; CP="22430"; Slogan="Innovación tecnológica fronteriza"},
    @{Estado="bajacalifornia"; Nombre="Tijuana II"; Ciudad="Tijuana"; Tel="(664) 622-7890"; Email="tijuana2@conalep.edu.mx"; Direccion="Av. Universidad #2500"; CP="22500"; Slogan="Calidad educativa en Baja California"},
    
    @{Estado="bajacaliforniasur"; Nombre="La Paz"; Ciudad="La Paz"; Tel="(612) 123-4567"; Email="lapaz@conalep.edu.mx"; Direccion="Av. Insurgentes #800"; CP="23085"; Slogan="Educación técnica en el paraíso"},
    @{Estado="bajacaliforniasur"; Nombre="Los Cabos"; Ciudad="Los Cabos"; Tel="(624) 143-2100"; Email="loscabos@conalep.edu.mx"; Direccion="Carretera Transpeninsular Km 5"; CP="23410"; Slogan="Turismo y tecnología"},
    
    @{Estado="campeche"; Nombre="Campeche I"; Ciudad="Campeche"; Tel="(981) 816-1234"; Email="campeche1@conalep.edu.mx"; Direccion="Av. Patricio Trueba #500"; CP="24050"; Slogan="Tradición y progreso"},
    @{Estado="campeche"; Nombre="Campeche II"; Ciudad="Campeche"; Tel="(981) 816-5678"; Email="campeche2@conalep.edu.mx"; Direccion="Av. Central #1200"; CP="24100"; Slogan="Formando el futuro de Campeche"},
    
    @{Estado="chiapas"; Nombre="Tuxtla Gutiérrez I"; Ciudad="Tuxtla Gutiérrez"; Tel="(961) 602-1234"; Email="tuxtla1@conalep.edu.mx"; Direccion="Libramiento Norte #2500"; CP="29020"; Slogan="Educación con identidad chiapaneca"},
    @{Estado="chiapas"; Nombre="Tapachula"; Ciudad="Tapachula"; Tel="(962) 626-5678"; Email="tapachula@conalep.edu.mx"; Direccion="Carretera Costera #1500"; CP="30700"; Slogan="Puerta del sur de México"},
    
    @{Estado="chihuahua"; Nombre="Chihuahua I"; Ciudad="Chihuahua"; Tel="(614) 413-1234"; Email="chihuahua1@conalep.edu.mx"; Direccion="Av. Tecnológico #8000"; CP="31160"; Slogan="Líderes en el norte de México"},
    @{Estado="chihuahua"; Nombre="Cd. Juárez I"; Ciudad="Ciudad Juárez"; Tel="(656) 688-2345"; Email="juarez1@conalep.edu.mx"; Direccion="Blvd. Independencia #3500"; CP="32575"; Slogan="Innovación fronteriza"},
    
    @{Estado="coahuila"; Nombre="Saltillo"; Ciudad="Saltillo"; Tel="(844) 415-1234"; Email="saltillo@conalep.edu.mx"; Direccion="Blvd. Venustiano Carranza #2000"; CP="25280"; Slogan="Excelencia automotriz"},
    @{Estado="coahuila"; Nombre="Torreón"; Ciudad="Torreón"; Tel="(871) 722-3456"; Email="torreon@conalep.edu.mx"; Direccion="Blvd. Revolución #1800"; CP="27250"; Slogan="Tecnología en La Laguna"},
    
    @{Estado="colima"; Nombre="Colima I"; Ciudad="Colima"; Tel="(312) 313-1234"; Email="colima1@conalep.edu.mx"; Direccion="Av. Tecnológico #500"; CP="28017"; Slogan="Calidad en tierra volcánica"},
    @{Estado="colima"; Nombre="Manzanillo"; Ciudad="Manzanillo"; Tel="(314) 332-5678"; Email="manzanillo@conalep.edu.mx"; Direccion="Av. Morelos #1000"; CP="28200"; Slogan="Puerto de oportunidades"},
    
    @{Estado="durango"; Nombre="Durango I"; Ciudad="Durango"; Tel="(618) 825-1234"; Email="durango1@conalep.edu.mx"; Direccion="Blvd. Francisco Villa #2500"; CP="34080"; Slogan="Forjando el futuro de Durango"},
    @{Estado="durango"; Nombre="Gómez Palacio"; Ciudad="Gómez Palacio"; Tel="(871) 714-5678"; Email="gomezpalacio@conalep.edu.mx"; Direccion="Calz. del Trabajo #1200"; CP="35070"; Slogan="Industria y progreso"},
    
    @{Estado="guanajuato"; Nombre="León I"; Ciudad="León"; Tel="(477) 710-1234"; Email="leon1@conalep.edu.mx"; Direccion="Blvd. Juan Alonso de Torres #3000"; CP="37480"; Slogan="Capital del calzado y la tecnología"},
    @{Estado="guanajuato"; Nombre="Irapuato"; Ciudad="Irapuato"; Tel="(462) 626-5678"; Email="irapuato@conalep.edu.mx"; Direccion="Blvd. Vasco de Quiroga #2000"; CP="36670"; Slogan="Agricultura y tecnología"},
    @{Estado="guanajuato"; Nombre="Celaya"; Ciudad="Celaya"; Tel="(461) 613-9012"; Email="celaya@conalep.edu.mx"; Direccion="Eje Vial Norte-Sur #1500"; CP="38020"; Slogan="Innovación en el Bajío"},
    
    @{Estado="guerrero"; Nombre="Acapulco I"; Ciudad="Acapulco"; Tel="(744) 485-1234"; Email="acapulco1@conalep.edu.mx"; Direccion="Av. Cuauhtémoc #500"; CP="39670"; Slogan="Turismo y hospitalidad"},
    @{Estado="guerrero"; Nombre="Chilpancingo"; Ciudad="Chilpancingo"; Tel="(747) 471-5678"; Email="chilpancingo@conalep.edu.mx"; Direccion="Av. Juárez #1200"; CP="39090"; Slogan="Educación en la capital guerrerense"},
    
    @{Estado="hidalgo"; Nombre="Pachuca I"; Ciudad="Pachuca"; Tel="(771) 717-1234"; Email="pachuca1@conalep.edu.mx"; Direccion="Blvd. Luis Donaldo Colosio #2000"; CP="42080"; Slogan="Minería y tecnología"},
    @{Estado="hidalgo"; Nombre="Tula"; Ciudad="Tula"; Tel="(773) 732-5678"; Email="tula@conalep.edu.mx"; Direccion="Carretera Tula-Iturbe Km 3"; CP="42800"; Slogan="Energía e industria"},
    
    @{Estado="edomex"; Nombre="Ecatepec I"; Ciudad="Ecatepec"; Tel="(55) 5787-1234"; Email="ecatepec1@conalep.edu.mx"; Direccion="Av. Central #500"; CP="55000"; Slogan="Formando al Estado de México"},
    @{Estado="edomex"; Nombre="Naucalpan"; Ciudad="Naucalpan"; Tel="(55) 5373-5678"; Email="naucalpan@conalep.edu.mx"; Direccion="Av. Industria Automotriz #1000"; CP="53489"; Slogan="Industria y servicios"},
    @{Estado="edomex"; Nombre="Toluca"; Ciudad="Toluca"; Tel="(722) 279-9012"; Email="toluca@conalep.edu.mx"; Direccion="Paseo Tollocan #1500"; CP="50200"; Slogan="Capital del Estado de México"},
    
    @{Estado="michoacan"; Nombre="Morelia I"; Ciudad="Morelia"; Tel="(443) 324-1234"; Email="morelia1@conalep.edu.mx"; Direccion="Av. Madero Poniente #2000"; CP="58190"; Slogan="Tradición y modernidad"},
    @{Estado="michoacan"; Nombre="Uruapan"; Ciudad="Uruapan"; Tel="(452) 523-5678"; Email="uruapan@conalep.edu.mx"; Direccion="Av. Latinoamericana #1500"; CP="60050"; Slogan="Capital mundial del aguacate"},
    
    @{Estado="morelos"; Nombre="Cuernavaca"; Ciudad="Cuernavaca"; Tel="(777) 312-1234"; Email="cuernavaca@conalep.edu.mx"; Direccion="Av. Universidad #1000"; CP="62290"; Slogan="Ciudad de la eterna primavera"},
    @{Estado="morelos"; Nombre="Cuautla"; Ciudad="Cuautla"; Tel="(735) 352-5678"; Email="cuautla@conalep.edu.mx"; Direccion="Av. Zapata #800"; CP="62740"; Slogan="Historia y tecnología"},
    
    @{Estado="nayarit"; Nombre="Tepic"; Ciudad="Tepic"; Tel="(311) 213-1234"; Email="tepic@conalep.edu.mx"; Direccion="Av. Insurgentes #1500"; CP="63173"; Slogan="Perla del Pacífico"},
    
    @{Estado="oaxaca"; Nombre="Oaxaca I"; Ciudad="Oaxaca"; Tel="(951) 513-1234"; Email="oaxaca1@conalep.edu.mx"; Direccion="Calz. Porfirio Díaz #1000"; CP="68050"; Slogan="Cultura y tradición oaxaqueña"},
    @{Estado="oaxaca"; Nombre="Salina Cruz"; Ciudad="Salina Cruz"; Tel="(971) 714-5678"; Email="salinacruz@conalep.edu.mx"; Direccion="Av. Tampico #500"; CP="70680"; Slogan="Puerto del Istmo"},
    
    @{Estado="queretaro"; Nombre="Querétaro I"; Ciudad="Querétaro"; Tel="(442) 224-1234"; Email="queretaro1@conalep.edu.mx"; Direccion="Av. 5 de Febrero #2000"; CP="76000"; Slogan="Industria aeroespacial"},
    @{Estado="queretaro"; Nombre="San Juan del Río"; Ciudad="San Juan del Río"; Tel="(427) 272-5678"; Email="sanjuandelrio@conalep.edu.mx"; Direccion="Blvd. Río Moctezuma #1000"; CP="76800"; Slogan="Tradición e industria"},
    
    @{Estado="quintanaroo"; Nombre="Cancún I"; Ciudad="Cancún"; Tel="(998) 884-1234"; Email="cancun1@conalep.edu.mx"; Direccion="Av. Nichupté #500"; CP="77500"; Slogan="Paraíso turístico"},
    @{Estado="quintanaroo"; Nombre="Playa del Carmen"; Ciudad="Playa del Carmen"; Tel="(984) 803-5678"; Email="playadelcarmen@conalep.edu.mx"; Direccion="Av. Constituyentes #1000"; CP="77710"; Slogan="Riviera Maya"},
    
    @{Estado="sanluispotosi"; Nombre="San Luis Potosí I"; Ciudad="San Luis Potosí"; Tel="(444) 833-1234"; Email="slp1@conalep.edu.mx"; Direccion="Av. Salvador Nava Martínez #2000"; CP="78430"; Slogan="Centro industrial del Bajío"},
    
    @{Estado="sinaloa"; Nombre="Culiacán"; Ciudad="Culiacán"; Tel="(667) 712-1234"; Email="culiacan@conalep.edu.mx"; Direccion="Blvd. Emiliano Zapata #1500"; CP="80000"; Slogan="Granero de México"},
    @{Estado="sinaloa"; Nombre="Mazatlán"; Ciudad="Mazatlán"; Tel="(669) 985-5678"; Email="mazatlan@conalep.edu.mx"; Direccion="Av. del Mar #2000"; CP="82100"; Slogan="Perla del Pacífico"},
    
    @{Estado="sonora"; Nombre="Hermosillo"; Ciudad="Hermosillo"; Tel="(662) 213-1234"; Email="hermosillo@conalep.edu.mx"; Direccion="Blvd. Luis Encinas #3000"; CP="83190"; Slogan="Capital del desierto"},
    @{Estado="sonora"; Nombre="Nogales"; Ciudad="Nogales"; Tel="(631) 313-5678"; Email="nogales@conalep.edu.mx"; Direccion="Av. Tecnológico #1000"; CP="84000"; Slogan="Puerta del norte"},
    
    @{Estado="tabasco"; Nombre="Villahermosa I"; Ciudad="Villahermosa"; Tel="(993) 315-1234"; Email="villahermosa1@conalep.edu.mx"; Direccion="Av. Universidad #1500"; CP="86035"; Slogan="Energía del sureste"},
    
    @{Estado="tamaulipas"; Nombre="Reynosa"; Ciudad="Reynosa"; Tel="(899) 922-1234"; Email="reynosa@conalep.edu.mx"; Direccion="Blvd. Morelos #2000"; CP="88730"; Slogan="Manufactura fronteriza"},
    @{Estado="tamaulipas"; Nombre="Matamoros"; Ciudad="Matamoros"; Tel="(868) 812-5678"; Email="matamoros@conalep.edu.mx"; Direccion="Av. Lauro Villar #1500"; CP="87300"; Slogan="Puerta al Golfo de México"},
    
    @{Estado="tlaxcala"; Nombre="Tlaxcala"; Ciudad="Tlaxcala"; Tel="(246) 462-1234"; Email="tlaxcala@conalep.edu.mx"; Direccion="Av. Independencia #1000"; CP="90000"; Slogan="Cuna de la nación"},
    
    @{Estado="veracruz"; Nombre="Veracruz I"; Ciudad="Veracruz"; Tel="(229) 932-1234"; Email="veracruz1@conalep.edu.mx"; Direccion="Av. Díaz Mirón #2000"; CP="91700"; Slogan="Puerto principal de México"},
    @{Estado="veracruz"; Nombre="Xalapa"; Ciudad="Xalapa"; Tel="(228) 812-5678"; Email="xalapa@conalep.edu.mx"; Direccion="Av. Lázaro Cárdenas #1500"; CP="91090"; Slogan="Capital cultural veracruzana"},
    
    @{Estado="yucatan"; Nombre="Mérida I"; Ciudad="Mérida"; Tel="(999) 930-1234"; Email="merida1@conalep.edu.mx"; Direccion="Av. Itzaes #1000"; CP="97100"; Slogan="Ciudad blanca"},
    @{Estado="yucatan"; Nombre="Mérida II"; Ciudad="Mérida"; Tel="(999) 930-5678"; Email="merida2@conalep.edu.mx"; Direccion="Calle 60 Norte #2000"; CP="97210"; Slogan="Innovación en la península"},
    
    @{Estado="zacatecas"; Nombre="Zacatecas"; Ciudad="Zacatecas"; Tel="(492) 922-1234"; Email="zacatecas@conalep.edu.mx"; Direccion="Av. González Ortega #500"; CP="98000"; Slogan="Patrimonio minero"}
)

$template = @'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CONALEP {{NOMBRE}} - Plantel Oficial</title>
    <link rel="stylesheet" href="../../assets/plantel-styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
    <header class="plantel-header">
        <nav class="header-nav">
            <a href="../../index.html" class="back-button">← Regresar al inicio</a>
            <div class="social-links">
                <a href="https://www.facebook.com/CONALEP.Mex" target="_blank" class="social-link">📘</a>
                <a href="https://twitter.com/CONALEP_Mex" target="_blank" class="social-link">🐦</a>
                <a href="https://www.instagram.com/conalepmexico/" target="_blank" class="social-link">📷</a>
            </div>
        </nav>
        <div class="plantel-hero">
            <div class="plantel-badge">Plantel Oficial CONALEP</div>
            <h1 class="plantel-title">CONALEP {{NOMBRE}}</h1>
            <p class="plantel-subtitle">{{SLOGAN}}</p>
        </div>
    </header>

    <div class="plantel-container">
        <section class="quick-info animate-in">
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-icon">📍</div>
                    <div class="info-content">
                        <h3>Dirección</h3>
                        <p>{{DIRECCION}}, {{CIUDAD}}</p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">📞</div>
                    <div class="info-content">
                        <h3>Teléfono</h3>
                        <p>{{TEL}}</p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">✉️</div>
                    <div class="info-content">
                        <h3>Correo Electrónico</h3>
                        <p>{{EMAIL}}</p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">👥</div>
                    <div class="info-content">
                        <h3>Matrícula</h3>
                        <p>1,200+ Estudiantes</p>
                    </div>
                </div>
            </div>
        </section>

        <div class="content-grid">
            <div>
                <section class="content-section animate-in">
                    <h2 class="section-title">
                        <span class="section-icon">🏫</span>
                        Acerca del Plantel
                    </h2>
                    <p>
                        El CONALEP {{NOMBRE}} es un plantel de excelencia comprometido con la formación de profesionales técnicos
                        altamente capacitados. Con instalaciones modernas y programas educativos de vanguardia, preparamos
                        a nuestros estudiantes para enfrentar los retos del mercado laboral actual.
                    </p>
                    <p>
                        Nuestro compromiso es ofrecer educación técnica de calidad, formando profesionales competentes que
                        contribuyan al desarrollo económico y social de nuestra región y del país.
                    </p>
                    <div class="action-buttons">
                        <a href="#" class="btn btn-primary">📋 Proceso de Inscripción</a>
                        <a href="#" class="btn btn-outline">📚 Plan de Estudios</a>
                    </div>
                </section>

                <section class="content-section animate-in" style="margin-top: 2rem;">
                    <h2 class="section-title">
                        <span class="section-icon">🎓</span>
                        Carreras Técnicas Ofertadas
                    </h2>
                    <div class="carreras-grid">
                        <div class="carrera-card">
                            <h3>💻 Informática</h3>
                            <p>Desarrollo de software, redes y soporte técnico especializado.</p>
                        </div>
                        <div class="carrera-card">
                            <h3>🔧 Mantenimiento Industrial</h3>
                            <p>Instalación y mantenimiento de maquinaria y equipo industrial.</p>
                        </div>
                        <div class="carrera-card">
                            <h3>⚡ Electrónica</h3>
                            <p>Sistemas electrónicos y equipos de control automatizado.</p>
                        </div>
                        <div class="carrera-card">
                            <h3>🏭 Mecatrónica</h3>
                            <p>Integración de sistemas mecánicos, electrónicos y de control.</p>
                        </div>
                        <div class="carrera-card">
                            <h3>💼 Administración</h3>
                            <p>Gestión empresarial y administración de recursos humanos.</p>
                        </div>
                        <div class="carrera-card">
                            <h3>📊 Contabilidad</h3>
                            <p>Procesos contables y gestión financiera empresarial.</p>
                        </div>
                    </div>
                </section>

                <section class="content-section animate-in" style="margin-top: 2rem;">
                    <h2 class="section-title">
                        <span class="section-icon">🏢</span>
                        Nuestras Instalaciones
                    </h2>
                    <ul>
                        <li>✅ Talleres especializados con equipo de vanguardia</li>
                        <li>✅ Laboratorios de cómputo actualizados</li>
                        <li>✅ Biblioteca con acervo digital y físico</li>
                        <li>✅ Áreas deportivas y recreativas</li>
                        <li>✅ Cafetería y espacios de convivencia</li>
                        <li>✅ Aulas equipadas con tecnología multimedia</li>
                        <li>✅ Centro de idiomas y certificaciones</li>
                        <li>✅ Departamento de vinculación empresarial</li>
                    </ul>
                    <div class="image-gallery">
                        <div class="gallery-item">🏫</div>
                        <div class="gallery-item">💻</div>
                        <div class="gallery-item">🔧</div>
                        <div class="gallery-item">📚</div>
                    </div>
                </section>
            </div>

            <aside class="sidebar">
                <div class="sidebar-card animate-in">
                    <h3>📞 Información de Contacto</h3>
                    <ul class="contact-list">
                        <li class="contact-item">
                            <div class="contact-icon">📍</div>
                            <div class="contact-info">
                                <span>Dirección</span>
                                <strong>{{DIRECCION}}<br>{{CIUDAD}}<br>C.P. {{CP}}</strong>
                            </div>
                        </li>
                        <li class="contact-item">
                            <div class="contact-icon">📞</div>
                            <div class="contact-info">
                                <span>Teléfono</span>
                                <strong>{{TEL}}</strong>
                            </div>
                        </li>
                        <li class="contact-item">
                            <div class="contact-icon">✉️</div>
                            <div class="contact-info">
                                <span>Correo</span>
                                <strong>{{EMAIL}}</strong>
                            </div>
                        </li>
                    </ul>
                </div>

                <div class="sidebar-card animate-in">
                    <h3>🕐 Horario de Atención</h3>
                    <ul class="schedule-list">
                        <li class="schedule-item">
                            <span class="schedule-day">Lunes - Viernes</span>
                            <span class="schedule-time">7:00 - 20:00</span>
                        </li>
                        <li class="schedule-item">
                            <span class="schedule-day">Sábados</span>
                            <span class="schedule-time">8:00 - 14:00</span>
                        </li>
                        <li class="schedule-item">
                            <span class="schedule-day">Domingos</span>
                            <span class="schedule-time">Cerrado</span>
                        </li>
                    </ul>
                </div>

                <div class="sidebar-card animate-in">
                    <h3>🔗 Enlaces Rápidos</h3>
                    <div class="action-buttons" style="flex-direction: column; margin-top: 1rem;">
                        <a href="#" class="btn btn-primary" style="width: 100%; justify-content: center;">📝 Inscripciones</a>
                        <a href="#" class="btn btn-outline" style="width: 100%; justify-content: center;">📋 Becas</a>
                        <a href="#" class="btn btn-outline" style="width: 100%; justify-content: center;">🏆 Vinculación</a>
                    </div>
                </div>
            </aside>
        </div>

        <section class="content-section animate-in">
            <h2 class="section-title">
                <span class="section-icon">🗺️</span>
                Ubicación
            </h2>
            <p style="margin-bottom: 1.5rem;">Visítanos en nuestras instalaciones. Estamos ubicados en una zona accesible con diversas rutas de transporte público.</p>
            <div style="width: 100%; height: 400px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 12px; display: flex; align-items: center; justify-content: center; color: white; font-size: 3rem;">
                🗺️
            </div>
            <p style="margin-top: 1rem; text-align: center; color: #666;">
                <em>{{DIRECCION}}, {{CIUDAD}}, C.P. {{CP}}</em>
            </p>
        </section>
    </div>

    <footer class="plantel-footer">
        <div class="footer-content">
            <h3>CONALEP {{NOMBRE}}</h3>
            <p>{{SLOGAN}}</p>
            <div class="footer-links">
                <a href="../../index.html" class="footer-link">Inicio</a>
                <a href="#" class="footer-link">Aviso de Privacidad</a>
                <a href="#" class="footer-link">Contacto</a>
            </div>
            <p style="margin-top: 2rem; font-size: 0.9rem;">&copy; 2025 CONALEP - Todos los derechos reservados</p>
        </div>
    </footer>

    <script>
        const observerOptions = { threshold: 0.1, rootMargin: '0px 0px -50px 0px' };
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, observerOptions);
        document.querySelectorAll('.animate-in').forEach(el => {
            el.style.opacity = '0';
            el.style.transform = 'translateY(30px)';
            el.style.transition = 'all 0.6s ease';
            observer.observe(el);
        });
    </script>
</body>
</html>
'@

$count = 0
foreach ($plantel in $planteles) {
    $filename = $plantel.Nombre.ToLower() -replace ' ', '-' -replace 'á','a' -replace 'é','e' -replace 'í','i' -replace 'ó','o' -replace 'ú','u' -replace 'ñ','n' -replace '\.', ''
    $filepath = "planteles\$($plantel.Estado)\$filename.html"
    
    $content = $template
    $content = $content -replace '{{NOMBRE}}', $plantel.Nombre
    $content = $content -replace '{{CIUDAD}}', $plantel.Ciudad
    $content = $content -replace '{{TEL}}', $plantel.Tel
    $content = $content -replace '{{EMAIL}}', $plantel.Email
    $content = $content -replace '{{DIRECCION}}', $plantel.Direccion
    $content = $content -replace '{{CP}}', $plantel.CP
    $content = $content -replace '{{SLOGAN}}', $plantel.Slogan
    
    $content | Out-File -FilePath $filepath -Encoding UTF8
    $count++
    Write-Host "✅ Creado: $filepath"
}

Write-Host "`n🎉 Total de páginas creadas: $count"
