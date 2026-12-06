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
}
