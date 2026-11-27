-- ════════════════════════════════════════════════════════════
-- Cargar las 15 sugerencias agrupadas en el tablero
--   · Columna (etapa): "Sugerencias recibidas"  (stage = 'suggestions')
--   · Ocultas al público                         (is_public = false)
--   · En los tres idiomas (ES / EU / EN)
--
-- Cómo usarlo:
--   Supabase → SQL Editor → New query → pega TODO esto → Run.
--   Luego entra en el tablero con tu contraseña: aparecerán en la
--   primera columna, atenuadas y con la etiqueta "Oculto".
-- ════════════════════════════════════════════════════════════

insert into public.board_cards
  (stage, position, category, is_public, title_es, title_eu, title_en, desc_es, desc_eu, desc_en)
values
('suggestions', 0, 'general', false,
 $$Convenio colectivo de referencia$$,
 $$Erreferentziazko hitzarmen kolektiboa$$,
 $$Applicable collective agreement$$,
 $$Aclarar qué convenio nos aplica y qué margen de negociación existe; se plantea la adhesión al convenio del metal.$$,
 $$Argitu zein hitzarmen aplikatzen zaigun eta zer negoziazio-tarte dagoen; metalaren hitzarmenari atxikitzea proposatzen da.$$,
 $$Clarify which collective agreement applies to us and what room there is to negotiate; joining the metal-sector agreement is proposed.$$),

('suggestions', 1, 'improvement', false,
 $$Antigüedad: trienios o quinquenios$$,
 $$Antzinatasuna: hirurtekoak edo bosturtekoak$$,
 $$Seniority pay: three- or five-year increments$$,
 $$Implantar un complemento de antigüedad (trienios/quinquenios) que revalorice los contratos, reconociendo a quienes llevan muchos años en la empresa.$$,
 $$Antzinatasun-osagarri bat ezarri (hirurtekoak/bosturtekoak), kontratuak balioan jarriz eta enpresan urte asko daramatzatenak aitortuz.$$,
 $$Introduce a seniority supplement (three-/five-year increments) that revalues contracts and recognises long-serving staff.$$),

('suggestions', 2, 'improvement', false,
 $$Equidad y transparencia salarial$$,
 $$Soldata-ekitatea eta -gardentasuna$$,
 $$Pay equity and transparency$$,
 $$Rangos salariales transparentes y corrección de desequilibrios: mismo trabajo o responsabilidad con distinto sueldo, precariedad de los técnicos y diferencias entre técnicos con y sin turnos.$$,
 $$Soldata-tarte gardenak eta desorekak zuzentzea: lan edo erantzukizun bera soldata desberdinarekin, teknikarien prekarietatea eta txandadun eta txandarik gabeko teknikarien arteko aldeak.$$,
 $$Transparent salary bands and correction of imbalances: same work or responsibility with different pay, technicians' precarity, and gaps between technicians with and without shifts.$$),

('suggestions', 3, 'equality', false,
 $$Igualdad de género y brecha salarial$$,
 $$Genero-berdintasuna eta soldata-arrakala$$,
 $$Gender equality and pay gap$$,
 $$Revisar el Plan de Igualdad 2026-2029 y el registro retributivo: diferencias salariales por género que se repiten por categoría, y por qué la tabla retributiva está en la intranet pero no en la web.$$,
 $$2026-2029ko Berdintasun Plana eta ordainsari-erregistroa berrikusi: kategoriaz kategoria errepikatzen diren genero-arteko soldata-aldeak, eta zergatik dagoen ordainsari-taula intraneten baina ez webgunean.$$,
 $$Review the 2026-2029 Equality Plan and the pay register: gender pay differences that recur across job categories, and why the pay table is on the intranet but not on the public website.$$),

('suggestions', 4, 'prevention', false,
 $$Plus de peligrosidad y condiciones especiales$$,
 $$Arriskugarritasun plusa eta baldintza bereziak$$,
 $$Hazard pay and special conditions$$,
 $$Complemento por exposición química, manejo y montaje de celdas, y por trabajo en condiciones especiales (salas secas, presiones, etc.).$$,
 $$Osagarria produktu kimikoekiko esposizioagatik, zelulak maneiatu eta muntatzeagatik, eta baldintza berezietan lan egiteagatik (gela lehorrak, presioak, etab.).$$,
 $$Supplement for chemical exposure, handling and assembling cells, and for working in special conditions (dry rooms, pressures, etc.).$$),

('suggestions', 5, 'prevention', false,
 $$Confort térmico en verano$$,
 $$Udako bero-konforta$$,
 $$Thermal comfort in summer$$,
 $$Climatizar la nave de AdE ante las olas de calor (las claraboyas y ventanas no bastan) y permitir el uso de pantalón corto durante las alertas por calor.$$,
 $$AdE nabea klimatizatzea bero-boladei aurre egiteko (argizuloak eta leihoak ez dira nahikoa) eta praka motzak erabiltzea baimentzea bero-alertetan.$$,
 $$Air-condition the AdE hall for heatwaves (skylights and windows are not enough) and allow shorts during heat alerts.$$),

('suggestions', 6, 'improvement', false,
 $$Teletrabajo$$,
 $$Telelana$$,
 $$Remote work$$,
 $$Garantizar un mínimo de un día de teletrabajo semanal, ampliarlo y eliminar las diferencias actuales según el rango o el puesto.$$,
 $$Astean gutxienez telelan-egun bat bermatzea, hura zabaltzea eta maila edo lanpostuaren araberako egungo aldeak kentzea.$$,
 $$Guarantee at least one remote-work day per week, expand it, and remove the current differences by rank or role.$$),

('suggestions', 7, 'mobility', false,
 $$Flexibilidad horaria y transporte$$,
 $$Ordutegi-malgutasuna eta garraioa$$,
 $$Flexible hours and commuting$$,
 $$Recuperar la flexibilidad horaria perdida con la mudanza a Eskuzaitzeta para quienes vienen en transporte público o no disponen de vehículo propio.$$,
 $$Eskuzaitzetara egindako lekualdaketarekin galdutako ordutegi-malgutasuna berreskuratzea, garraio publikoan datozenentzat edo ibilgailurik ez dutenentzat.$$,
 $$Restore the schedule flexibility lost with the move to Eskuzaitzeta for those who commute by public transport or have no private vehicle.$$),

('suggestions', 8, 'improvement', false,
 $$Calendario: cierre de agosto y días de libre disposición$$,
 $$Egutegia: abuztuko itxiera eta libre erabiltzeko egunak$$,
 $$Calendar: August shutdown and free-choice days$$,
 $$Reducir la obligatoriedad de las 3 semanas de cierre en agosto (p. ej. poder teletrabajar una), ampliar los días de libre disposición y dar más flexibilidad en vacaciones y en los días de compensación alrededor de festivos.$$,
 $$Abuztuko 3 asteko itxieraren derrigortasuna murriztea (adib. bat telelanean egin ahal izatea), libre erabiltzeko egunak ugaritzea eta malgutasun handiagoa ematea oporretan eta jaiegunen inguruko konpentsazio-egunetan.$$,
 $$Ease the mandatory 3-week August shutdown (e.g. allow working one week remotely), increase free-choice days, and give more flexibility in holidays and in compensation days around public holidays.$$),

('suggestions', 9, 'improvement', false,
 $$Días de libre disposición en jornada reducida$$,
 $$Libre erabiltzeko egunak lanaldi murriztuan$$,
 $$Free-choice days on short workdays$$,
 $$Evitar la pérdida de horas al disfrutar días de libre disposición en jornadas de 7 h (viernes, verano): hacer un ajuste final que compense las horas no disfrutadas.$$,
 $$7 orduko lanaldietan (ostiraletan, udan) libre erabiltzeko egunak hartzean orduak ez galtzea: amaierako doikuntza bat egitea disfrutatu gabeko orduak konpentsatzeko.$$,
 $$Avoid losing hours when taking free-choice days on 7-hour days (Fridays, summer): make a final adjustment that compensates the hours not taken.$$),

('suggestions', 10, 'improvement', false,
 $$Compensación por viajes y desplazamientos$$,
 $$Bidaiengatiko eta joan-etorriengatiko konpentsazioa$$,
 $$Compensation for work travel$$,
 $$Compensar el tiempo fuera de casa, los trayectos hotel-reunión y los viajes nocturnos o a horas intempestivas; y revisar la coherencia de la norma de descanso de 12 h frente a las cenas de trabajo de la empresa.$$,
 $$Etxetik kanpoko denbora, hotela-bilera joan-etorriak eta gaueko edo ordu desegokietako bidaiak konpentsatzea; eta 12 orduko atsedenaren arauaren koherentzia berrikustea enpresaren lan-afariekin alderatuta.$$,
 $$Compensate time away from home, hotel-to-meeting transfers, and night or unsocial-hour travel; and review the consistency of the 12-hour rest rule against company work dinners.$$),

('suggestions', 11, 'improvement', false,
 $$Bolsa de horas y flexibilidad de jornada$$,
 $$Ordu-poltsa eta lanaldi-malgutasuna$$,
 $$Hours bank and workday flexibility$$,
 $$Dar visibilidad a la bolsa de horas y evitar el reinicio mensual que hace perder las horas extra trabajadas; más flexibilidad en el número de horas diarias.$$,
 $$Ordu-poltsa ikusgai jartzea eta hileroko berrabiaraztea saihestea, egindako aparteko orduak galtzea eragiten baitu; eguneko orduen kopuruan malgutasun handiagoa.$$,
 $$Make the hours bank visible and stop the monthly reset that wipes out overtime worked; more flexibility in the number of daily hours.$$),

('suggestions', 12, 'general', false,
 $$Permisos retribuidos y ausencias no recuperables$$,
 $$Ordaindutako baimenak eta berreskuratu beharrik gabeko absentziak$$,
 $$Paid leave and non-recoverable absences$$,
 $$Considerar no recuperables las gestiones con la administración pública (RENTA…) y el acompañamiento médico a menores o familiares directos, y aplicar correctamente los permisos retribuidos del convenio (apdo. 5.3.1) y las citas médicas.$$,
 $$Administrazio publikoarekiko izapideak (PFEZ…) eta adingabeei edo zuzeneko senideei egindako mediku-laguntza berreskuratu beharrik gabekotzat hartzea, eta hitzarmeneko ordaindutako baimenak (5.3.1 atala) eta mediku-zitak behar bezala aplikatzea.$$,
 $$Treat dealings with public administration (tax return, etc.) and medical accompaniment of minors or close relatives as non-recoverable, and correctly apply the agreement's paid-leave terms (sec. 5.3.1) and medical appointments.$$),

('suggestions', 13, 'general', false,
 $$Promoción del euskera$$,
 $$Euskararen sustapena$$,
 $$Promotion of Basque$$,
 $$Impulsar la presencia, el uso y las oportunidades de aprendizaje del euskera, teniendo en cuenta que estamos en Donostia y que es lengua cooficial junto al castellano.$$,
 $$Euskararen presentzia, erabilera eta ikasteko aukerak bultzatzea, Donostian gaudela eta gaztelaniarekin batera hizkuntza koofiziala dela kontuan hartuta.$$,
 $$Promote the presence, use and learning opportunities of Basque, given that we are in Donostia and it is co-official alongside Spanish.$$),

('suggestions', 14, 'improvement', false,
 $$Programa de mentoring y promoción interna$$,
 $$Mentoretza-programa eta barne-sustapena$$,
 $$Mentoring programme and internal promotion$$,
 $$Iniciar un programa de mentoring en el que investigadores senior acompañen a los junior (gestión de proyectos, ideación, presentación, liderazgo…) para prepararlos a la promoción interna a puestos senior.$$,
 $$Mentoretza-programa bat abiaraztea, non ikertzaile seniorrek juniorrei lagunduko dieten (proiektu-kudeaketa, ideazioa, aurkezpena, lidergoa…), senior postuetarako barne-sustapenerako prestatzeko.$$,
 $$Launch a mentoring programme where senior researchers coach juniors (project management, ideation, presentation, leadership…) to prepare them for internal promotion to senior roles.$$);

-- Comprobación rápida (opcional): debería devolver 15
-- select count(*) from public.board_cards where stage = 'suggestions';
