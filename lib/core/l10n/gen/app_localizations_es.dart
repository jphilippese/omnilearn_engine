import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'OmniLearn';

  @override
  String get whoIsLearning => '¿Quién aprende hoy?';

  @override
  String get noProfilesYet =>
      'Aún no hay perfiles. Pide a un adulto que cree uno.';

  @override
  String get parentArea => 'Área de padres';

  @override
  String get enterParentPin => 'Introduce el PIN parental';

  @override
  String get createParentPin => 'Crea un PIN parental de 4 dígitos';

  @override
  String get confirmParentPin => 'Confirma el PIN parental';

  @override
  String get pinMismatch => 'Los PIN no coinciden. Inténtalo de nuevo.';

  @override
  String get wrongPin => 'PIN incorrecto';

  @override
  String tooManyAttempts(int seconds) {
    return 'Demasiados intentos. Espera $seconds s.';
  }

  @override
  String get deleteDigit => 'Borrar dígito';

  @override
  String get profiles => 'Perfiles';

  @override
  String get addProfile => 'Añadir un perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get deleteProfile => 'Eliminar perfil';

  @override
  String deleteProfileConfirm(String name) {
    return '¿Eliminar el perfil de $name y todo su progreso?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get displayNameLabel => 'Nombre o apodo';

  @override
  String get displayNameHelper => 'Sin apellido ni correo.';

  @override
  String get displayNameRequired =>
      'Introduce un nombre o apodo (máx. 30 caracteres).';

  @override
  String get avatar => 'Avatar';

  @override
  String get ageBand => 'Grupo de edad';

  @override
  String get ageEarly => 'Infantil (3–5)';

  @override
  String get agePrimary => 'Primaria (6–10)';

  @override
  String get ageMiddle => 'Secundaria (11–14)';

  @override
  String get ageHigh => 'Bachillerato (15–18)';

  @override
  String get role => 'Rol';

  @override
  String get roleLearner => 'Estudiante';

  @override
  String get roleTutor => 'Tutor';

  @override
  String get roleEarly => 'Actividades guiadas';

  @override
  String get tutoredProfiles => 'Perfiles que este tutor puede guiar';

  @override
  String get interests => 'Intereses (máx. 3)';

  @override
  String get interestSpace => 'Espacio';

  @override
  String get interestAnimals => 'Animales';

  @override
  String get interestSport => 'Deporte';

  @override
  String get interestMusic => 'Música';

  @override
  String get interestCooking => 'Cocina';

  @override
  String get interestBuilding => 'Construcción';

  @override
  String get learningLanguage => 'Idioma de aprendizaje';

  @override
  String get parentLanguage => 'Idioma del adulto';

  @override
  String get decimalSeparator => 'Separador decimal';

  @override
  String dailyLimit(int minutes) {
    return 'Límite diario: $minutes min';
  }

  @override
  String get earlyLimitInfo =>
      'Las sesiones infantiles se detienen a los 10 minutos. No se guardan respuestas.';

  @override
  String get ttsEnabled => 'Leer las instrucciones en voz alta';

  @override
  String hello(String name) {
    return '¡Hola, $name!';
  }

  @override
  String get learnerHomeSoon => 'Tus actividades llegan pronto.';

  @override
  String get backToProfiles => 'Volver a los perfiles';

  @override
  String get lockParentArea => 'Bloquear el área de padres';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get backupInfo =>
      'Las copias se cifran con el PIN parental y permanecen en el dispositivo. Copia el archivo .omni por cable USB para transferirlo.';

  @override
  String backupFolder(String path) {
    return 'Carpeta: $path';
  }

  @override
  String get backupExport => 'Exportar una copia';

  @override
  String backupExportDone(String fileName) {
    return 'Copia guardada: $fileName';
  }

  @override
  String get backupRestore => 'Restaurar';

  @override
  String get backupRestoreConfirm =>
      '¿Reemplazar todos los perfiles y el progreso de este dispositivo por esta copia?';

  @override
  String backupRestoreDone(int count) {
    return '$count perfil(es) restaurado(s).';
  }

  @override
  String get backupWrongPin => 'PIN incorrecto o archivo dañado.';

  @override
  String get backupInvalidFile =>
      'Este archivo no es una copia válida de OmniLearn.';

  @override
  String get backupNoFiles => 'No hay copias en esta carpeta.';

  @override
  String get backupEnterBackupPin => 'Introduce el PIN parental de esta copia';

  @override
  String get fmPromptRepresent =>
      'Divide la figura en partes iguales y colorea esta fracción.';

  @override
  String get fmPromptEquivalent => 'Construye una fracción igual al modelo.';

  @override
  String fmPromptEquivalentParts(int parts) {
    return 'Construye una fracción igual al modelo, con $parts partes iguales.';
  }

  @override
  String get fmPromptAdd => 'Construye el resultado de la suma.';

  @override
  String fmParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partes',
      one: '1 parte',
    );
    return '$_temp0';
  }

  @override
  String get fmMoreParts => 'Más partes';

  @override
  String get fmFewerParts => 'Menos partes';

  @override
  String get fmOverlay => 'Superponer el modelo';

  @override
  String get fmClear => 'Borrar';

  @override
  String get fmCheck => 'Comprobar';

  @override
  String fmModelSemantics(int shaded, int parts) {
    return '$shaded de $parts partes coloreadas';
  }

  @override
  String get fmCorrect => '¡Muy bien, es correcto!';

  @override
  String get fmEmpty => 'Primero colorea algunas partes.';

  @override
  String fmWrongDenominator(int parts) {
    return 'La cantidad es correcta, pero divide la figura en $parts partes.';
  }

  @override
  String get fmAddNumDen =>
      '¡Cuidado: no se suman los denominadores! Primero divide las dos fracciones en partes del mismo tamaño y luego cuenta las partes.';

  @override
  String get fmTooMuch => 'Coloreaste demasiado. Compara con el modelo.';

  @override
  String get fmTooLittle =>
      'No coloreaste lo suficiente. Compara con el modelo.';

  @override
  String get kpBackspace => 'Borrar';

  @override
  String get kpClear => 'Borrar todo';

  @override
  String get kpFraction => 'Barra de fracción';

  @override
  String get kpSign => 'Cambiar el signo';

  @override
  String get kpDecimal => 'Coma decimal';

  @override
  String ssPrompt(String variable) {
    return 'Halla $variable, paso a paso.';
  }

  @override
  String ssStepLabel(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get ssChooseOperation =>
      'Construye la operación que se aplica a ambos miembros:';

  @override
  String get ssOperatorAdd => 'Sumar';

  @override
  String get ssOperatorSubtract => 'Restar';

  @override
  String get ssOperatorMultiply => 'Multiplicar';

  @override
  String get ssOperatorDivide => 'Dividir';

  @override
  String get ssApply => 'Aplicar a ambos miembros';

  @override
  String ssAppliedOperation(String operation) {
    return 'Ambos miembros: $operation';
  }

  @override
  String get ssComputeResult => 'Calcula el nuevo miembro derecho:';

  @override
  String get ssCheck => 'Comprobar';

  @override
  String get ssHint => 'Pista';

  @override
  String ssHintLevel(int level, int max) {
    return 'Pista $level/$max';
  }

  @override
  String ssHintOp1(String variable) {
    return 'Mira lo que se le hace a $variable. ¿Qué operación lo deshace?';
  }

  @override
  String ssHintOp2(String term) {
    return 'Para deshacer «$term», usa la operación inversa.';
  }

  @override
  String ssHintOp3(String operation) {
    return 'Aplica «$operation» a ambos miembros.';
  }

  @override
  String get ssHintRes1 => 'Aplica la misma operación al miembro derecho.';

  @override
  String ssHintRes2(String expression) {
    return 'Calcula $expression.';
  }

  @override
  String ssHintRes3(String expression, String result) {
    return '$expression = $result';
  }

  @override
  String get ssFbOperationAccepted =>
      '¡Buena elección! Ahora calcula el resultado.';

  @override
  String get ssFbStepCompleted => '¡Correcto! Al siguiente paso.';

  @override
  String ssFbSolved(String solution) {
    return 'Resuelto: $solution';
  }

  @override
  String get ssFbIncomplete => 'Completa el bloque antes de comprobar.';

  @override
  String get ssFbInverse =>
      'Eso repite la operación en lugar de deshacerla. Usa la operación inversa.';

  @override
  String get ssFbWrongOperand =>
      'El tipo de operación es correcto, revisa el número.';

  @override
  String ssFbNotStrategic(String variable) {
    return 'Está permitido, pero aún no aísla $variable. ¿Qué hay que deshacer primero?';
  }

  @override
  String get ssFbZero =>
      'No se puede multiplicar ni dividir ambos miembros por 0.';

  @override
  String get ssFbOneSide =>
      '¡Lo que haces en un miembro, hazlo también en el otro!';

  @override
  String ssFbDivideAsSubtract(String variable) {
    return 'El número multiplica a $variable: divide entre él, no lo restes.';
  }

  @override
  String get ssFbWrongResult => 'Revisa tu cálculo.';

  @override
  String daPrompt(String start, String target) {
    return 'Convierte $start en $target: arrastra los factores de conversión a la cadena.';
  }

  @override
  String daSigFigsRequired(int count) {
    return 'Da el resultado con $count cifras significativas.';
  }

  @override
  String get daDropHere => 'Suelta un factor aquí';

  @override
  String daRemainingUnits(String units) {
    return 'Unidades restantes: $units';
  }

  @override
  String get daTray => 'Factores de conversión';

  @override
  String get daTapToAdd => 'Toca para añadir a la cadena';

  @override
  String get daFlip => 'Invertir el factor';

  @override
  String get daRemove => 'Quitar el factor';

  @override
  String get daCheckUnits => 'Comprobar las unidades';

  @override
  String get daComputeValue =>
      'Las unidades son correctas. Ahora calcula el valor:';

  @override
  String get daEditChain => 'Modificar la cadena';

  @override
  String get daFbInverted =>
      'Este factor está al revés: sus unidades no se simplifican. ¡Dale la vuelta!';

  @override
  String get daFbUnrelated =>
      'Este factor no simplifica ninguna unidad. ¿Es útil aquí?';

  @override
  String get daFbEmpty => 'Añade al menos un factor de conversión.';

  @override
  String daFbUnitsMismatch(String target) {
    return 'Las unidades restantes aún no son $target. ¿Qué unidad falta simplificar?';
  }

  @override
  String get daFbUnitsOk =>
      '¡Muy bien, las unidades se simplifican correctamente!';

  @override
  String get daFbWrongValue =>
      'El valor no es correcto. Multiplica los numeradores y luego divide entre los denominadores.';

  @override
  String daFbWrongSigFigs(int count) {
    return 'Valor correcto, pero redondéalo a $count cifras significativas.';
  }

  @override
  String get daFbCorrect => '¡Excelente! Conversión completada.';

  @override
  String sessionWarmUpTitle(int position, int total) {
    return 'Calentamiento $position/$total';
  }

  @override
  String sessionPracticeTitle(int position, int total) {
    return 'Actividad $position/$total';
  }

  @override
  String get sessionNext => 'Siguiente';

  @override
  String get sessionFinish => 'Terminar';

  @override
  String get sessionDone => '¡Sesión terminada! Buen trabajo.';

  @override
  String get sessionBackHome => 'Volver a mi inicio';

  @override
  String get sessionTimeUp =>
      'Se acabó el tiempo de pantalla de hoy. Tu progreso está guardado: ¡hasta mañana!';

  @override
  String get sessionWarmUpExpired =>
      'Se acabaron los 60 segundos de este repaso. Lo veremos pronto otra vez.';

  @override
  String get sessionLoadError => 'No se puede abrir esta actividad.';

  @override
  String get homeResume => 'Seguir donde lo dejé';

  @override
  String homeWarmUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Calentamiento: $count repasos rápidos',
      one: 'Calentamiento: 1 repaso rápido',
    );
    return '$_temp0';
  }

  @override
  String homeTimeLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Quedan $minutes minutos hoy',
      one: 'Queda 1 minuto hoy',
    );
    return '$_temp0';
  }

  @override
  String get homeTimeUp =>
      'El tiempo de pantalla terminó por hoy. ¡Hasta mañana!';

  @override
  String get homePath => 'Mi recorrido';

  @override
  String homeMastery(int percent) {
    return 'Dominio: $percent %';
  }

  @override
  String homeRecommendedFirst(String concepts) {
    return 'Recomendado antes: $concepts';
  }

  @override
  String get readAloud => 'Escuchar';

  @override
  String get readAloudUnavailable =>
      'No hay ninguna voz sin conexión instalada para este idioma en este dispositivo.';

  @override
  String get tutorGuideSection => 'Guiar a un alumno más joven';

  @override
  String tutorGuideOne(String name) {
    return 'Guiar a $name';
  }

  @override
  String get tutorNoTutees =>
      'Todavía no tienes ningún alumno asignado. Pide a un padre o madre.';

  @override
  String tutorSessionBanner(String name) {
    return 'Sesión acompañada: $name trabaja, tú guías.';
  }

  @override
  String get tutorPanel => 'Notas del tutor';

  @override
  String tutorExpectedAnswer(String answer) {
    return 'Respuesta esperada: $answer';
  }

  @override
  String tutorExpectedStep(String step) {
    return 'Paso esperado: $step';
  }

  @override
  String get tutorNoError =>
      'Aún no se detecta ningún error típico. Déjale intentarlo antes de ayudar.';

  @override
  String tutorDetectedError(String description) {
    return 'Error detectado: $description';
  }

  @override
  String tutorAsk(String question) {
    return 'Pregunta: $question';
  }

  @override
  String get tutorHints => 'Pistas para dar una a una:';

  @override
  String tutorTuteeTimeUp(String name) {
    return '$name ya usó su tiempo de pantalla de hoy.';
  }

  @override
  String get earlyActivities => 'Juguemos juntos';

  @override
  String get earlyWithAdult => 'Para jugar con un adulto al lado.';

  @override
  String get earlyCount => 'Contar';

  @override
  String get earlyCompare => 'Comparar';

  @override
  String get earlySort => 'Ordenar';

  @override
  String get earlyCountPrompt => '¿Cuántos hay? Cuéntalos con el dedo.';

  @override
  String get earlyCompareMore =>
      '¿Dónde hay más? Toca el grupo, o di lo mismo.';

  @override
  String get earlyCompareFewer =>
      '¿Dónde hay menos? Toca el grupo, o di lo mismo.';

  @override
  String get earlySame => '¡Lo mismo!';

  @override
  String get earlySortSize =>
      'Pon los pequeños en la cesta pequeña y los grandes en la cesta grande.';

  @override
  String get earlySortColor =>
      'Pon los rojos en la cesta roja y los azules en la cesta azul.';

  @override
  String get earlySortPickFirst => 'Toca primero un objeto y luego una cesta.';

  @override
  String get earlyBasketSmall => 'Pequeños';

  @override
  String get earlyBasketBig => 'Grandes';

  @override
  String get earlyBasketRed => 'Rojos';

  @override
  String get earlyBasketBlue => 'Azules';

  @override
  String get earlyWellDone => '¡Muy bien!';

  @override
  String get earlyTryAgain => '¡Casi! Inténtalo otra vez.';

  @override
  String get earlyAgain => '¡Otra vez!';

  @override
  String get earlySessionOver => 'Eso es todo por hoy. ¡Muy bien por jugar!';

  @override
  String sessionPlacementTitle(int position, int total) {
    return '¿Por dónde empezar? $position/$total';
  }

  @override
  String get assessmentNoHints =>
      'Pequeña prueba: sin pistas, ¡haz lo que puedas!';

  @override
  String get assessmentRecall => '¿Todavía lo recuerdas? Sin pistas.';

  @override
  String get assessmentSkip => 'Pasar a la siguiente';

  @override
  String get homePlacement =>
      'Empieza con una pequeña prueba para encontrar tu nivel';

  @override
  String get homePlacementSkipInfo =>
      'También puedes elegir directamente un tema abajo.';

  @override
  String get progressOpen => 'Ver el progreso';

  @override
  String progressTitle(String name) {
    return 'Progreso de $name';
  }

  @override
  String get progressLocalOnly => 'Calculado solo en este dispositivo.';

  @override
  String progressScreenTime(int minutes) {
    return 'Tiempo de pantalla, últimos 7 días: $minutes min';
  }

  @override
  String get progressMastery => 'Dominio a lo largo del recorrido';

  @override
  String progressMasteryDetail(int procedural, int conceptual) {
    return 'Procedimental $procedural % · Conceptual $conceptual %';
  }

  @override
  String get progressMisconceptions => 'Errores típicos más frecuentes';

  @override
  String progressMisconceptionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String progressRemediation(String concept) {
    return 'Repaso sugerido: $concept';
  }

  @override
  String get progressNoMisconception =>
      'Aún no se ha detectado ningún error típico.';

  @override
  String get progressTests => 'Pruebas antes / después';

  @override
  String progressTestRow(String pre, String post, String gain) {
    return 'Antes $pre · Después $post · Mejora $gain';
  }

  @override
  String get progressMastered => 'Dominio confirmado';

  @override
  String progressTutored(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas',
      one: '1 respuesta',
    );
    return 'Sesiones acompañadas: $_temp0, $minutes min';
  }

  @override
  String get progressEarly =>
      'Las actividades de infantil no registran datos: no hay nada que mostrar.';

  @override
  String get progressNoData => 'Todavía no hay actividad.';

  @override
  String fxPromptRebuild(String target, String name) {
    return 'Construye la fórmula de $target ($name).';
  }

  @override
  String fxPromptIsolate(String target) {
    return 'Despeja $target en la fórmula dada.';
  }

  @override
  String get fxGiven => 'Fórmula dada:';

  @override
  String get fxTop => 'Arriba (numerador)';

  @override
  String get fxBottom => 'Abajo (denominador)';

  @override
  String get fxEmptySide => 'Nada por ahora';

  @override
  String get fxTiles => 'Magnitudes';

  @override
  String fxAddTop(String symbol) {
    return 'Poner $symbol arriba';
  }

  @override
  String fxAddBottom(String symbol) {
    return 'Poner $symbol abajo';
  }

  @override
  String get fxPower => 'Cambiar la potencia';

  @override
  String get fxMove => 'Cambiar de lado';

  @override
  String get fxRemove => 'Quitar';

  @override
  String get fxCheck => 'Comprobar';

  @override
  String fxHint1(String target) {
    return 'Cuando $target aumenta, ¿qué magnitudes aumentan también? Van arriba.';
  }

  @override
  String fxHint2(String top) {
    return 'Arriba: $top.';
  }

  @override
  String fxHint3(String formula) {
    return 'La fórmula es $formula.';
  }

  @override
  String get fxEmpty => 'Coloca primero algunas magnitudes.';

  @override
  String get fxInverted =>
      'Está al revés: lo que está arriba debería estar abajo.';

  @override
  String get fxMissing => 'Falta una magnitud.';

  @override
  String get fxExtra => 'Sobra una magnitud.';

  @override
  String get fxWrongPlacement =>
      'Magnitudes correctas, pero una está mal colocada o tiene la potencia equivocada.';

  @override
  String fxCorrect(String formula) {
    return '¡Muy bien! $formula';
  }

  @override
  String get dbPrompt => 'Ajusta la ecuación: cambia los coeficientes.';

  @override
  String get dbReactants => 'Reactivos';

  @override
  String get dbProducts => 'Productos';

  @override
  String dbIncrease(String formula) {
    return 'Más $formula';
  }

  @override
  String dbDecrease(String formula) {
    return 'Menos $formula';
  }

  @override
  String dbSubscriptLabel(int n, String formula) {
    return 'subíndice $n en $formula';
  }

  @override
  String get dbAtomCount => 'Recuento de átomos';

  @override
  String get dbLeft => 'Izquierda';

  @override
  String get dbRight => 'Derecha';

  @override
  String dbElementRow(String element, int left, int right) {
    return '$element: $left a la izquierda, $right a la derecha';
  }

  @override
  String get dbBalanceTilted => 'La balanza está inclinada.';

  @override
  String get dbBalanceLevel => 'La balanza está equilibrada.';

  @override
  String get dbCheck => 'Comprobar';

  @override
  String get dbUnbalanced =>
      'Todavía no está ajustada: mira las filas en rojo.';

  @override
  String get dbNotLowest =>
      'Ajustada, pero todos los coeficientes se pueden dividir por el mismo número.';

  @override
  String get dbChangeSubscript =>
      'Los números pequeños son parte de la sustancia: cambiarlos crea otra sustancia. Cambia el coeficiente de delante.';

  @override
  String dbCorrect(String equation) {
    return '¡Ajustada! $equation';
  }

  @override
  String get dbHint1 =>
      'Cuenta cada elemento a ambos lados. Empieza por el elemento que aparece en menos sustancias.';

  @override
  String dbHint2(String element, int left, int right) {
    return 'Mira $element: $left a la izquierda, $right a la derecha.';
  }

  @override
  String get dbHint2Done =>
      'Todos los elementos están ajustados: ¿pueden ser menores los coeficientes?';

  @override
  String dbHint3(String coefficients) {
    return 'Los coeficientes son $coefficients.';
  }

  @override
  String get reviewPreview => 'Vista previa del revisor';

  @override
  String get reviewPreviewNotice =>
      'Solo en la versión de desarrollo: aquí se puede jugar cualquier ítem, revisado o no. No se guarda nada.';

  @override
  String get reviewFounderChecked => 'verificado por el fundador';

  @override
  String get reviewExpertReviewed => 'revisado por un docente';

  @override
  String get reviewDraft => 'borrador';

  @override
  String reviewExpected(String answer) {
    return 'Respuesta esperada: $answer';
  }

  @override
  String get reviewContentLanguage => 'Idioma del contenido';

  @override
  String get reviewRestart => 'Empezar de nuevo';

  @override
  String reviewSource(String license, String source) {
    return 'Licencia $license · $source';
  }

  @override
  String reviewAttempt(String result) {
    return 'Última respuesta: $result';
  }

  @override
  String get reviewCorrect => 'correcta';

  @override
  String get reviewWrong => 'incorrecta';

  @override
  String reviewLoadError(String error) {
    return 'Este ítem no se puede cargar: $error';
  }

  @override
  String get fmShadeMore => 'Colorear una parte más';

  @override
  String get fmShadeLess => 'Quitar una parte coloreada';

  @override
  String fmShaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partes coloreadas',
      one: '1 parte coloreada',
      zero: 'Ninguna parte coloreada',
    );
    return '$_temp0';
  }

  @override
  String earlyObjectLabel(String size, String color, String shape) {
    return '$shape, color $color, tamaño $size';
  }

  @override
  String get earlySmall => 'pequeño';

  @override
  String get earlyBig => 'grande';

  @override
  String get earlyRed => 'rojo';

  @override
  String get earlyBlue => 'azul';

  @override
  String get earlyApple => 'Manzana';

  @override
  String get earlyStar => 'Estrella';

  @override
  String get earlyBlock => 'Cubo';

  @override
  String get earlyLeftGroup => 'Grupo de la izquierda';

  @override
  String get earlyRightGroup => 'Grupo de la derecha';

  @override
  String get earlyCountObjects => 'Objetos para contar';

  @override
  String get clubTitle => 'Club Familiar';

  @override
  String get clubChallengeTitle => 'Reto familiar de la semana';

  @override
  String clubChallengeProgress(int progress, int goal) {
    return '$progress / $goal actividades logradas juntos';
  }

  @override
  String get clubChallengeReached => '¡Reto logrado! ¡Bravo a toda la familia!';

  @override
  String get clubWallTitle => 'Logros de la familia';

  @override
  String get clubWallEmpty => 'Los logros aparecerán aquí.';

  @override
  String clubMastered(String name, String concept) {
    return '$name domina $concept';
  }

  @override
  String clubPostTest(String name, String concept) {
    return '$name aprobó la prueba «$concept»';
  }

  @override
  String clubStreak(String name, int days) {
    return '$name: racha de $days días';
  }

  @override
  String get clubFamilyGoal => 'Toda la familia alcanzó el reto de la semana';

  @override
  String clubStreakBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días seguidos',
      one: '1 día seguido',
      zero: 'Aún sin racha',
    );
    return '$_temp0';
  }

  @override
  String get clubSendKudos => 'Enviar ánimo';

  @override
  String clubKudosTo(String name) {
    return 'Ánimo para $name';
  }

  @override
  String get clubKudosFrom => '¿Quién lo envía?';

  @override
  String get clubKudosPick => 'Elige un mensaje de ánimo';

  @override
  String clubKudosSent(String name) {
    return '¡Ánimo enviado a $name!';
  }

  @override
  String get kudosWellDone => '¡Bien hecho!';

  @override
  String get kudosKeepGoing => '¡Sigue así!';

  @override
  String get kudosProudOfYou => '¡Qué orgullo!';

  @override
  String get kudosGreatTeamwork => '¡Gran trabajo en equipo!';

  @override
  String get kudosNiceStreak => '¡Qué constancia!';

  @override
  String get kudosYouCanDoIt => '¡Tú puedes!';

  @override
  String get kudosReceivedTitle => 'Ánimos para ti';

  @override
  String kudosReceivedFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get kudosThanks => '¡Gracias!';

  @override
  String get parentWeeklyGoal => 'Reto familiar semanal';

  @override
  String parentWeeklyGoalValue(int goal) {
    return '$goal actividades';
  }

  @override
  String get parentGoalLess => 'Bajar el objetivo';

  @override
  String get parentGoalMore => 'Subir el objetivo';

  @override
  String get lessonTitle => 'Comprender el concepto';

  @override
  String get lessonKeyIdea => 'La idea clave';

  @override
  String get lessonAnalogy => 'Imagínalo';

  @override
  String get lessonWorkedExample => 'Ejemplo resuelto';

  @override
  String get lessonPitfall => 'Trampa que evitar';

  @override
  String lessonStepLabel(int number) {
    return 'Paso $number';
  }

  @override
  String get lessonRevealStep => 'Ver el paso siguiente';

  @override
  String get lessonNextCard => 'Siguiente';

  @override
  String get lessonPreviousCard => 'Atrás';

  @override
  String lessonCardProgress(int current, int total) {
    return 'Tarjeta $current de $total';
  }

  @override
  String get lessonStartPractice => 'Pasar a la práctica';

  @override
  String get lessonBackToExercise => 'Volver al ejercicio';

  @override
  String get lessonWrongWay => 'No hagas esto';

  @override
  String get lessonRightWay => 'Haz esto en su lugar';

  @override
  String get lessonUnavailable => 'Todavía no hay lección para este concepto.';

  @override
  String get lessonOpen => 'Lección';

  @override
  String get lessonReview => 'Repasar la lección';

  @override
  String get ageAdult => 'Universidad / Adulto';

  @override
  String get onboardingTitle => 'Bienvenido a OmniLearn';

  @override
  String get onboardingSubtitle => '¿Cómo se usará este dispositivo?';

  @override
  String get modeFamilyTitle => 'Familia';

  @override
  String get modeFamilyInfo =>
      'Un adulto crea un PIN de 4 cifras y luego los perfiles de los niños.';

  @override
  String get modeSoloTitle => 'Aprendiz autónomo (13+ / universidad)';

  @override
  String get modeSoloInfo =>
      'Crea tu perfil y empieza ya. No hace falta PIN: podrás añadirlo más tarde en Ajustes.';

  @override
  String get modeClassTitle => 'Tutor / Aula';

  @override
  String get modeClassInfo =>
      'Crea tu perfil de tutor y luego añade y sigue a tus aprendices. PIN opcional.';

  @override
  String get modeFamilyShort => 'Familia';

  @override
  String get modeSoloShort => 'Autónomo';

  @override
  String get modeClassShort => 'Aula';

  @override
  String get onboardingChangeLater =>
      'Podrás cambiar el modo más tarde en Ajustes.';

  @override
  String get soloSetupTitle => 'Tu perfil';

  @override
  String get tutorSetupTitle => 'Tu perfil de tutor';

  @override
  String get setupBand13to14 => '13–14 años';

  @override
  String get setupBand15to18 => '15–18 años';

  @override
  String get setupStart => '¡Vamos!';

  @override
  String get settings => 'Ajustes';

  @override
  String get usageMode => 'Modo de uso';

  @override
  String get pinProtectTitle => 'Proteger con un PIN';

  @override
  String get pinProtectInfo =>
      'Sin PIN, cualquiera que use este dispositivo puede abrir Ajustes. El PIN también sirve para cifrar las copias de seguridad.';

  @override
  String get pinProtectAction => 'Crear un PIN';

  @override
  String get pinProtectDone => 'Los Ajustes están protegidos con un PIN.';

  @override
  String get backupNeedsPin =>
      'Crea primero un PIN en Ajustes: cifra la copia de seguridad.';

  @override
  String get classEnterPin => 'Introduce el PIN para abrir la clase';

  @override
  String get classTitle => 'Mi clase';

  @override
  String get classGoalTitle => 'Objetivo de la clase esta semana';

  @override
  String classGoalProgress(int done, int goal) {
    return '$done / $goal actividades logradas juntos';
  }

  @override
  String get classGoalReached => '¡Objetivo de la clase logrado!';

  @override
  String get classAddApprentice => 'Añadir un aprendiz';

  @override
  String get classAssignAll => 'Para trabajar: toda la clase';

  @override
  String get classNoApprentices =>
      'Aún no hay aprendices. Añade el primero con el botón de arriba.';

  @override
  String classLevel(String band, String concept) {
    return '$band · Ahora: $concept';
  }

  @override
  String classLevelDone(String band) {
    return '$band · Recorrido completado';
  }

  @override
  String classMastery(int pct) {
    return 'Dominio global: $pct %';
  }

  @override
  String classStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha: $days días',
      one: 'Racha: 1 día',
      zero: 'Aún sin racha',
    );
    return '$_temp0';
  }

  @override
  String get classLastNever => 'Aún ninguna sesión';

  @override
  String get classLastToday => 'Última sesión: hoy';

  @override
  String get classLastYesterday => 'Última sesión: ayer';

  @override
  String classLastDaysAgo(int days) {
    return 'Última sesión: hace $days días';
  }

  @override
  String classErrors(String list) {
    return 'Errores frecuentes: $list';
  }

  @override
  String get classNoErrors => 'Sin errores frecuentes';

  @override
  String get classAssigned => 'Para trabajar';

  @override
  String get classAssign => 'Asignar';

  @override
  String get classKudos => 'Kudos';

  @override
  String classAssignTitle(String name) {
    return 'Para trabajar: $name';
  }

  @override
  String get classAssignInfo =>
      'Elige hasta 3 conceptos. Aparecen fijados al principio del recorrido.';

  @override
  String get classAssignInfoAll =>
      'Cada aprendiz solo recibe los conceptos de su propio recorrido.';

  @override
  String classAssignCount(int count) {
    return '$count / 3 elegidos';
  }

  @override
  String classAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Asignado a $count aprendices',
      one: 'Asignado a 1 aprendiz',
      zero: 'Ningún aprendiz tiene estos conceptos en su recorrido',
    );
    return '$_temp0';
  }

  @override
  String classKudosTitle(String name) {
    return 'Kudos para $name';
  }

  @override
  String get homeAssigned => 'Para trabajar (de tu tutor)';

  @override
  String get homeAssignedDone => 'Terminado';

  @override
  String get shareProgress => 'Compartir mi progreso';

  @override
  String get shareInfo =>
      'Crea un pequeño archivo cifrado para tu tutor: dominio por concepto, tareas, racha y errores frecuentes. Sin respuestas ni datos personales.';

  @override
  String get shareChooseCode => 'Elige un código para compartir de 4 cifras';

  @override
  String get shareConfirmCode => 'Confirma el código para compartir';

  @override
  String get shareCodeMismatch =>
      'Los códigos no coinciden. Inténtalo de nuevo.';

  @override
  String get shareCodeHint =>
      'Dile este código a tu tutor en persona, nunca junto con el archivo.';

  @override
  String shareDone(String file) {
    return 'Resumen creado: $file. Envía este archivo a tu tutor y dile el código.';
  }

  @override
  String get classRemoteTitle => 'Seguimiento a distancia';

  @override
  String get classRemoteImport => 'Importar un archivo .omniprogress';

  @override
  String get classRemoteEmpty => 'Aún no se ha importado ningún resumen.';

  @override
  String classRemoteExported(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Resumen del $dateString';
  }

  @override
  String classRemoteHomework(int done, int total) {
    return 'Tareas terminadas: $done / $total';
  }

  @override
  String get classRemoteRemove => 'Quitar';

  @override
  String get importTitle => 'Importar un resumen de progreso';

  @override
  String get importInfo =>
      'Copia en esta carpeta el archivo .omniprogress recibido del estudiante, tócalo e introduce el código que te dio.';

  @override
  String get importNoFiles =>
      'No hay ningún archivo .omniprogress en la carpeta.';

  @override
  String get importEnterCode => 'Introduce el código del estudiante';

  @override
  String importAdded(String name) {
    return 'Progreso de $name añadido a tu clase';
  }

  @override
  String importUpdated(String name) {
    return 'Progreso de $name actualizado';
  }

  @override
  String importOutdated(String name) {
    return 'Este resumen de $name es más antiguo que el ya importado: ignorado.';
  }

  @override
  String get importWrongCode => 'Código incorrecto o archivo dañado.';

  @override
  String get importInvalid =>
      'Este archivo no es un resumen de progreso legible.';

  @override
  String get importOpen => 'Importar';

  @override
  String get homeYouAreHere => 'Estás aquí';

  @override
  String get homeAssignedBadge => 'Tarea';

  @override
  String get homeMasteredBadge => 'Dominado';

  @override
  String homePathSummary(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done de $total conceptos dominados',
      one: '1 de $total conceptos dominado',
    );
    return '$_temp0';
  }

  @override
  String get ssRelationPrompt => 'Elige el signo:';

  @override
  String get ssRelLess => 'menor que';

  @override
  String get ssRelLessOrEqual => 'menor o igual que';

  @override
  String get ssRelGreater => 'mayor que';

  @override
  String get ssRelGreaterOrEqual => 'mayor o igual que';

  @override
  String get ssFbNoFlip =>
      'Multiplicaste o dividiste por un número negativo: el signo de la desigualdad debe invertirse.';

  @override
  String get ssFbWrongRelation =>
      'El número es correcto. Revisa el signo de la desigualdad.';

  @override
  String get nrYourAnswer => 'Tu respuesta';

  @override
  String get nrCoefficientSlot => 'Número delante';

  @override
  String get nrRadicandSlot => 'Número bajo la raíz';

  @override
  String get nrChoose => 'Elige una respuesta.';

  @override
  String nrChoiceSemantics(String letter, String value) {
    return 'Respuesta $letter: $value';
  }

  @override
  String nrPiSpoken(String coefficient) {
    return '$coefficient por pi';
  }

  @override
  String nrSqrtSpoken(String coefficient, String radicand) {
    return '$coefficient por la raíz cuadrada de $radicand';
  }

  @override
  String get nrFbStepCompleted => '¡Correcto! Siguiente pregunta.';

  @override
  String nrFbSolved(String answer) {
    return 'Correcto: $answer.';
  }

  @override
  String get nrFbIncomplete => 'Completa primero tu respuesta.';

  @override
  String get nrFbKnownError =>
      'No del todo: esta respuesta viene de un error frecuente. Revisa tu método.';

  @override
  String get nrFbWrong => 'No del todo. Revisa tu cálculo.';

  @override
  String get nrNotToScale => 'Figura no a escala.';

  @override
  String get pilotNotice =>
      'Versión piloto: contenido verificado por el equipo, revisión por docentes en curso. Avísanos de cualquier error.';

  @override
  String get feedbackPrompt => 'Tu opinión';

  @override
  String get feedbackUnderstood => 'Entendí';

  @override
  String get feedbackNotUnderstood => 'No entendí';

  @override
  String get feedbackErrorSuspected => 'Creo que hay un error';

  @override
  String get feedbackThanks => 'Gracias, anotado.';

  @override
  String get feedbackAddComment => 'Añadir un comentario';

  @override
  String get feedbackCommentHint => 'Opcional, solo para adultos';

  @override
  String get feedbackSave => 'Guardar';

  @override
  String get feedbackExport => 'Exportar el resumen de opiniones';

  @override
  String get feedbackExportInfo =>
      'Resumen anónimo de los botones «entendí / no entendí / error», para enviar al equipo. Sin nombres.';

  @override
  String feedbackExportDone(String file) {
    return 'Resumen guardado: $file';
  }

  @override
  String get fxTopShort => 'Arriba';

  @override
  String get fxBottomShort => 'Abajo';

  @override
  String get learningTrack => 'Itinerario';

  @override
  String get trackCore => 'Itinerario principal';

  @override
  String get trackAsvab => 'Matemáticas ASVAB';

  @override
  String get trackAfct => 'AFCT (puntuación GT)';

  @override
  String get trackDedicatedInfo =>
      'En inglés. Solo práctica: no es un producto oficial del ASVAB ni del AFCT, y las puntuaciones son estimaciones de práctica.';

  @override
  String get mockTests => 'Exámenes de práctica';

  @override
  String get mockTestsIntro =>
      'Preguntas originales al estilo de las subpruebas de matemáticas del ASVAB. No son preguntas reales del ASVAB.';

  @override
  String get mockDisclaimer =>
      'Esto es una estimación de práctica, no una puntuación oficial del ASVAB ni del AFQT.';

  @override
  String get mockSubtestAr => 'Razonamiento aritmético (AR)';

  @override
  String get mockSubtestMk => 'Conocimientos matemáticos (MK)';

  @override
  String mockSubtestInfo(int count, int minutes) {
    return '$count preguntas · $minutes min cronometrado';
  }

  @override
  String mockForm(String form) {
    return 'Forma $form';
  }

  @override
  String get mockStartTimed => 'Cronometrado';

  @override
  String get mockStartPractice => 'Práctica (sin tiempo)';

  @override
  String mockLastScore(int correct, int total) {
    return 'Último resultado: $correct/$total';
  }

  @override
  String get mockNoForms => 'Todavía no hay exámenes de práctica disponibles.';

  @override
  String mockQuestion(int index, int total) {
    return 'Pregunta $index de $total';
  }

  @override
  String mockTimeLeft(String time) {
    return 'Tiempo restante: $time';
  }

  @override
  String get mockAnswer => 'Responder';

  @override
  String get mockNext => 'Siguiente pregunta';

  @override
  String get mockSeeResults => 'Ver resultados';

  @override
  String get mockCorrect => 'Correcto.';

  @override
  String get mockIncorrect => 'No del todo. La respuesta correcta es:';

  @override
  String get mockTimeUp =>
      'Se acabó el tiempo. Las preguntas sin responder cuentan como falladas.';

  @override
  String get mockLeaveTitle => '¿Salir del examen?';

  @override
  String get mockLeaveBody => 'Este examen no se calificará.';

  @override
  String get mockLeave => 'Salir';

  @override
  String get mockStay => 'Continuar';

  @override
  String get mockResults => 'Resultados';

  @override
  String mockScore(int correct, int total, int percent) {
    return 'Puntuación de práctica: $correct/$total ($percent %)';
  }

  @override
  String mockUnanswered(int count) {
    return 'Sin responder: $count';
  }

  @override
  String mockTimeUsed(String time) {
    return 'Tiempo usado: $time';
  }

  @override
  String get mockFrequentErrors => 'Errores frecuentes';

  @override
  String get mockConceptsToReview => 'Conceptos para repasar en tu itinerario';

  @override
  String get mockNoMistakes => 'Sin errores. ¡Muy bien!';

  @override
  String mockErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get mockBack => 'Volver a los exámenes de práctica';

  @override
  String get mockDisclaimerGt =>
      'Esto es una estimación de práctica, no una puntuación oficial del ASVAB, AFCT, AFQT ni GT.';

  @override
  String get gtTitle => 'Puntuación GT (Ejército de EE. UU.)';

  @override
  String get gtExplain => 'El GT combina dos partes del examen:';

  @override
  String get gtPartVe =>
      'VE (verbal: Word Knowledge + Paragraph Comprehension): llegará con el módulo de lectura.';

  @override
  String get gtPartAr => 'AR (Arithmetic Reasoning): puedes practicarlo aquí.';

  @override
  String get gtNoNumber => 'La aplicación no calcula una puntuación GT.';

  @override
  String get gtOfficialSource =>
      'Tu puntuación GT oficial proviene de tus resultados del ASVAB o del AFCT. Pregunta en tu Education Center o a tu reclutador.';

  @override
  String gtArEstimate(int correct, int total, int percent) {
    return 'Tu estimación de práctica en AR: $correct/$total ($percent %)';
  }

  @override
  String get gtArNone =>
      'Haz un examen de práctica de AR para ver tu estimación.';

  @override
  String gtToWorkOn(String concepts) {
    return 'Para trabajar: $concepts';
  }
}
