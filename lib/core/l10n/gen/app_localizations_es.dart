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
}
