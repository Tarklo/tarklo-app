///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$assignments$en assignments = Translations$assignments$en.internal(_root);
	late final Translations$auth$en auth = Translations$auth$en.internal(_root);
	late final Translations$banks$en banks = Translations$banks$en.internal(_root);
	late final Translations$classes$en classes = Translations$classes$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$doubts$en doubts = Translations$doubts$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);
	late final Translations$folio$en folio = Translations$folio$en.internal(_root);
	late final Translations$folioVoice$en folioVoice = Translations$folioVoice$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$landing$en landing = Translations$landing$en.internal(_root);
	late final Translations$papers$en papers = Translations$papers$en.internal(_root);
	late final Translations$reports$en reports = Translations$reports$en.internal(_root);
	late final Translations$shell$en shell = Translations$shell$en.internal(_root);
	late final Translations$student$en student = Translations$student$en.internal(_root);
	late final Translations$system$en system = Translations$system$en.internal(_root);
	late final Translations$teacherProfile$en teacherProfile = Translations$teacherProfile$en.internal(_root);
}

// Path: assignments
class Translations$assignments$en {
	Translations$assignments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$assignments$assigned$en assigned = Translations$assignments$assigned$en.internal(_root);
	late final Translations$assignments$basket$en basket = Translations$assignments$basket$en.internal(_root);
	late final Translations$assignments$classStep$en classStep = Translations$assignments$classStep$en.internal(_root);
	late final Translations$assignments$counts$en counts = Translations$assignments$counts$en.internal(_root);
	late final Translations$assignments$due$en due = Translations$assignments$due$en.internal(_root);
	late final Translations$assignments$errors$en errors = Translations$assignments$errors$en.internal(_root);
	late final Translations$assignments$folio$en folio = Translations$assignments$folio$en.internal(_root);
	late final Translations$assignments$footer$en footer = Translations$assignments$footer$en.internal(_root);
	late final Translations$assignments$kinds$en kinds = Translations$assignments$kinds$en.internal(_root);
	late final Translations$assignments$labels$en labels = Translations$assignments$labels$en.internal(_root);
	late final Translations$assignments$options$en options = Translations$assignments$options$en.internal(_root);
	late final Translations$assignments$page$en page = Translations$assignments$page$en.internal(_root);
	late final Translations$assignments$pick$en pick = Translations$assignments$pick$en.internal(_root);
	late final Translations$assignments$preview$en preview = Translations$assignments$preview$en.internal(_root);
	late final Translations$assignments$questions$en questions = Translations$assignments$questions$en.internal(_root);
	late final Translations$assignments$review$en review = Translations$assignments$review$en.internal(_root);
	late final Translations$assignments$settings$en settings = Translations$assignments$settings$en.internal(_root);
	late final Translations$assignments$sources$en sources = Translations$assignments$sources$en.internal(_root);
	late final Translations$assignments$steps$en steps = Translations$assignments$steps$en.internal(_root);
	late final Translations$assignments$summary$en summary = Translations$assignments$summary$en.internal(_root);
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$auth$a11y$en a11y = Translations$auth$a11y$en.internal(_root);
	late final Translations$auth$errors$en errors = Translations$auth$errors$en.internal(_root);
	late final Translations$auth$forgot$en forgot = Translations$auth$forgot$en.internal(_root);
	late final Translations$auth$form$en form = Translations$auth$form$en.internal(_root);
	late final Translations$auth$hero$en hero = Translations$auth$hero$en.internal(_root);
	late final Translations$auth$judges$en judges = Translations$auth$judges$en.internal(_root);
	late final Translations$auth$legal$en legal = Translations$auth$legal$en.internal(_root);
	late final Translations$auth$reset$en reset = Translations$auth$reset$en.internal(_root);
	late final Translations$auth$toast$en toast = Translations$auth$toast$en.internal(_root);
	late final Translations$auth$verifyEmail$en verifyEmail = Translations$auth$verifyEmail$en.internal(_root);
}

// Path: banks
class Translations$banks$en {
	Translations$banks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$banks$bankForm$en bankForm = Translations$banks$bankForm$en.internal(_root);
	late final Translations$banks$bulk$en bulk = Translations$banks$bulk$en.internal(_root);
	late final Translations$banks$card$en card = Translations$banks$card$en.internal(_root);
	late final Translations$banks$cardMenu$en cardMenu = Translations$banks$cardMenu$en.internal(_root);
	late final Translations$banks$common$en common = Translations$banks$common$en.internal(_root);
	late final Translations$banks$detail$en detail = Translations$banks$detail$en.internal(_root);
	late final Translations$banks$editor$en editor = Translations$banks$editor$en.internal(_root);
	late final Translations$banks$errors$en errors = Translations$banks$errors$en.internal(_root);
	late final Translations$banks$folio$en folio = Translations$banks$folio$en.internal(_root);
	late final Translations$banks$labels$en labels = Translations$banks$labels$en.internal(_root);
	late final Translations$banks$list$en list = Translations$banks$list$en.internal(_root);
	late final Translations$banks$more$en more = Translations$banks$more$en.internal(_root);
	late final Translations$banks$moreHow$en moreHow = Translations$banks$moreHow$en.internal(_root);
	late final Translations$banks$page$en page = Translations$banks$page$en.internal(_root);
	late final Translations$banks$scoring$en scoring = Translations$banks$scoring$en.internal(_root);
	late final Translations$banks$stats$en stats = Translations$banks$stats$en.internal(_root);
	late final Translations$banks$tags$en tags = Translations$banks$tags$en.internal(_root);
	late final Translations$banks$toasts$en toasts = Translations$banks$toasts$en.internal(_root);
	late final Translations$banks$types$en types = Translations$banks$types$en.internal(_root);
}

// Path: classes
class Translations$classes$en {
	Translations$classes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$classes$assignment$en assignment = Translations$classes$assignment$en.internal(_root);
	late final Translations$classes$assignments$en assignments = Translations$classes$assignments$en.internal(_root);
	late final Translations$classes$attendance$en attendance = Translations$classes$attendance$en.internal(_root);
	late final Translations$classes$cards$en cards = Translations$classes$cards$en.internal(_root);
	late final Translations$classes$common$en common = Translations$classes$common$en.internal(_root);
	late final Translations$classes$counts$en counts = Translations$classes$counts$en.internal(_root);
	late final Translations$classes$csv$en csv = Translations$classes$csv$en.internal(_root);
	late final Translations$classes$errors$en errors = Translations$classes$errors$en.internal(_root);
	late final Translations$classes$folio$en folio = Translations$classes$folio$en.internal(_root);
	late final Translations$classes$form$en form = Translations$classes$form$en.internal(_root);
	late final Translations$classes$format$en format = Translations$classes$format$en.internal(_root);
	late final Translations$classes$header$en header = Translations$classes$header$en.internal(_root);
	late final Translations$classes$invite$en invite = Translations$classes$invite$en.internal(_root);
	late final Translations$classes$labels$en labels = Translations$classes$labels$en.internal(_root);
	late final Translations$classes$marking$en marking = Translations$classes$marking$en.internal(_root);
	late final Translations$classes$marks$en marks = Translations$classes$marks$en.internal(_root);
	late final Translations$classes$materials$en materials = Translations$classes$materials$en.internal(_root);
	late final Translations$classes$page$en page = Translations$classes$page$en.internal(_root);
	late final Translations$classes$post$en post = Translations$classes$post$en.internal(_root);
	late final Translations$classes$stream$en stream = Translations$classes$stream$en.internal(_root);
	late final Translations$classes$students$en students = Translations$classes$students$en.internal(_root);
	late final Translations$classes$typeMix$en typeMix = Translations$classes$typeMix$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$common$enums$en enums = Translations$common$enums$en.internal(_root);
	late final Translations$common$format$en format = Translations$common$format$en.internal(_root);
	late final Translations$common$ui$en ui = Translations$common$ui$en.internal(_root);
}

// Path: doubts
class Translations$doubts$en {
	Translations$doubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$doubts$common$en common = Translations$doubts$common$en.internal(_root);
	late final Translations$doubts$detail$en detail = Translations$doubts$detail$en.internal(_root);
	late final Translations$doubts$errors$en errors = Translations$doubts$errors$en.internal(_root);
	late final Translations$doubts$folio$en folio = Translations$doubts$folio$en.internal(_root);
	late final Translations$doubts$format$en format = Translations$doubts$format$en.internal(_root);
	late final Translations$doubts$groups$en groups = Translations$doubts$groups$en.internal(_root);
	late final Translations$doubts$inbox$en inbox = Translations$doubts$inbox$en.internal(_root);
	late final Translations$doubts$labels$en labels = Translations$doubts$labels$en.internal(_root);
	late final Translations$doubts$page$en page = Translations$doubts$page$en.internal(_root);
	late final Translations$doubts$replyAll$en replyAll = Translations$doubts$replyAll$en.internal(_root);
	late final Translations$doubts$stats$en stats = Translations$doubts$stats$en.internal(_root);
	late final Translations$doubts$summary$en summary = Translations$doubts$summary$en.internal(_root);
	late final Translations$doubts$toasts$en toasts = Translations$doubts$toasts$en.internal(_root);
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$errors$api$en api = Translations$errors$api$en.internal(_root);
	late final Translations$errors$auth$en auth = Translations$errors$auth$en.internal(_root);
}

// Path: folio
class Translations$folio$en {
	Translations$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$folio$approval$en approval = Translations$folio$approval$en.internal(_root);
	late final Translations$folio$card$en card = Translations$folio$card$en.internal(_root);
	late final Translations$folio$chats$en chats = Translations$folio$chats$en.internal(_root);
	late final Translations$folio$composer$en composer = Translations$folio$composer$en.internal(_root);
	late final Translations$folio$context$en context = Translations$folio$context$en.internal(_root);
	late final Translations$folio$docs$en docs = Translations$folio$docs$en.internal(_root);
	late final Translations$folio$errors$en errors = Translations$folio$errors$en.internal(_root);
	late final Translations$folio$format$en format = Translations$folio$format$en.internal(_root);
	late final Translations$folio$greeting$en greeting = Translations$folio$greeting$en.internal(_root);
	late final Translations$folio$page$en page = Translations$folio$page$en.internal(_root);
	late final Translations$folio$picker$en picker = Translations$folio$picker$en.internal(_root);
	late final Translations$folio$status$en status = Translations$folio$status$en.internal(_root);
	late final Translations$folio$thread$en thread = Translations$folio$thread$en.internal(_root);
}

// Path: folioVoice
class Translations$folioVoice$en {
	Translations$folioVoice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$folioVoice$examples$en examples = Translations$folioVoice$examples$en.internal(_root);
	late final Translations$folioVoice$intro$en intro = Translations$folioVoice$intro$en.internal(_root);
	late final Translations$folioVoice$mic$en mic = Translations$folioVoice$mic$en.internal(_root);
	late final Translations$folioVoice$page$en page = Translations$folioVoice$page$en.internal(_root);
	late final Translations$folioVoice$readback$en readback = Translations$folioVoice$readback$en.internal(_root);
	late final Translations$folioVoice$side$en side = Translations$folioVoice$side$en.internal(_root);
	late final Translations$folioVoice$stage$en stage = Translations$folioVoice$stage$en.internal(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$home$doubts$en doubts = Translations$home$doubts$en.internal(_root);
	late final Translations$home$firstClass$en firstClass = Translations$home$firstClass$en.internal(_root);
	late final Translations$home$folio$en folio = Translations$home$folio$en.internal(_root);
	late final Translations$home$format$en format = Translations$home$format$en.internal(_root);
	late final Translations$home$givenBack$en givenBack = Translations$home$givenBack$en.internal(_root);
	late final Translations$home$greeting$en greeting = Translations$home$greeting$en.internal(_root);
	late final Translations$home$nextUp$en nextUp = Translations$home$nextUp$en.internal(_root);
	late final Translations$home$page$en page = Translations$home$page$en.internal(_root);
	late final Translations$home$progress$en progress = Translations$home$progress$en.internal(_root);
	late final Translations$home$tomorrow$en tomorrow = Translations$home$tomorrow$en.internal(_root);
}

// Path: landing
class Translations$landing$en {
	Translations$landing$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$landing$ais$en ais = Translations$landing$ais$en.internal(_root);
	late final Translations$landing$audience$en audience = Translations$landing$audience$en.internal(_root);
	late final Translations$landing$bento$en bento = Translations$landing$bento$en.internal(_root);
	late final Translations$landing$chats$en chats = Translations$landing$chats$en.internal(_root);
	late final Translations$landing$closing$en closing = Translations$landing$closing$en.internal(_root);
	late final Translations$landing$desk$en desk = Translations$landing$desk$en.internal(_root);
	late final Translations$landing$features$en features = Translations$landing$features$en.internal(_root);
	late final Translations$landing$footer$en footer = Translations$landing$footer$en.internal(_root);
	late final Translations$landing$hero$en hero = Translations$landing$hero$en.internal(_root);
	late final Translations$landing$how$en how = Translations$landing$how$en.internal(_root);
	late final Translations$landing$marquee$en marquee = Translations$landing$marquee$en.internal(_root);
	late final Translations$landing$nav$en nav = Translations$landing$nav$en.internal(_root);
	late final Translations$landing$studentDemo$en studentDemo = Translations$landing$studentDemo$en.internal(_root);
	late final Translations$landing$students$en students = Translations$landing$students$en.internal(_root);
}

// Path: papers
class Translations$papers$en {
	Translations$papers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$papers$common$en common = Translations$papers$common$en.internal(_root);
	late final Translations$papers$counts$en counts = Translations$papers$counts$en.internal(_root);
	late final Translations$papers$detail$en detail = Translations$papers$detail$en.internal(_root);
	late final Translations$papers$drawer$en drawer = Translations$papers$drawer$en.internal(_root);
	late final Translations$papers$errors$en errors = Translations$papers$errors$en.internal(_root);
	late final Translations$papers$folio$en folio = Translations$papers$folio$en.internal(_root);
	late final Translations$papers$form$en form = Translations$papers$form$en.internal(_root);
	late final Translations$papers$labels$en labels = Translations$papers$labels$en.internal(_root);
	late final Translations$papers$list$en list = Translations$papers$list$en.internal(_root);
	late final Translations$papers$meter$en meter = Translations$papers$meter$en.internal(_root);
	late final Translations$papers$page$en page = Translations$papers$page$en.internal(_root);
	late final Translations$papers$preview$en preview = Translations$papers$preview$en.internal(_root);
	late final Translations$papers$sections$en sections = Translations$papers$sections$en.internal(_root);
	late final Translations$papers$time$en time = Translations$papers$time$en.internal(_root);
}

// Path: reports
class Translations$reports$en {
	Translations$reports$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$reports$assignments$en assignments = Translations$reports$assignments$en.internal(_root);
	late final Translations$reports$chapters$en chapters = Translations$reports$chapters$en.internal(_root);
	late final Translations$reports$csv$en csv = Translations$reports$csv$en.internal(_root);
	late final Translations$reports$empty$en empty = Translations$reports$empty$en.internal(_root);
	late final Translations$reports$errors$en errors = Translations$reports$errors$en.internal(_root);
	late final Translations$reports$export$en export = Translations$reports$export$en.internal(_root);
	late final Translations$reports$filters$en filters = Translations$reports$filters$en.internal(_root);
	late final Translations$reports$folio$en folio = Translations$reports$folio$en.internal(_root);
	late final Translations$reports$format$en format = Translations$reports$format$en.internal(_root);
	late final Translations$reports$header$en header = Translations$reports$header$en.internal(_root);
	late final Translations$reports$kpi$en kpi = Translations$reports$kpi$en.internal(_root);
	late final Translations$reports$labels$en labels = Translations$reports$labels$en.internal(_root);
	late final Translations$reports$lost$en lost = Translations$reports$lost$en.internal(_root);
	late final Translations$reports$page$en page = Translations$reports$page$en.internal(_root);
	late final Translations$reports$period$en period = Translations$reports$period$en.internal(_root);
	late final Translations$reports$picker$en picker = Translations$reports$picker$en.internal(_root);
	late final Translations$reports$spread$en spread = Translations$reports$spread$en.internal(_root);
	late final Translations$reports$student$en student = Translations$reports$student$en.internal(_root);
	late final Translations$reports$watchlist$en watchlist = Translations$reports$watchlist$en.internal(_root);
	late final Translations$reports$weekly$en weekly = Translations$reports$weekly$en.internal(_root);
	late final Translations$reports$work$en work = Translations$reports$work$en.internal(_root);
}

// Path: shell
class Translations$shell$en {
	Translations$shell$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$shell$account$en account = Translations$shell$account$en.internal(_root);
	late final Translations$shell$nav$en nav = Translations$shell$nav$en.internal(_root);
	late final Translations$shell$notifications$en notifications = Translations$shell$notifications$en.internal(_root);
	late final Translations$shell$notificationsHelp$en notificationsHelp = Translations$shell$notificationsHelp$en.internal(_root);
	late final Translations$shell$roles$en roles = Translations$shell$roles$en.internal(_root);
}

// Path: student
class Translations$student$en {
	Translations$student$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$classes$en classes = Translations$student$classes$en.internal(_root);
	late final Translations$student$doodle$en doodle = Translations$student$doodle$en.internal(_root);
	late final Translations$student$doubts$en doubts = Translations$student$doubts$en.internal(_root);
	late final Translations$student$homework$en homework = Translations$student$homework$en.internal(_root);
	late final Translations$student$profile$en profile = Translations$student$profile$en.internal(_root);
	late final Translations$student$progress$en progress = Translations$student$progress$en.internal(_root);
	late final Translations$student$today$en today = Translations$student$today$en.internal(_root);
	late final Translations$student$work$en work = Translations$student$work$en.internal(_root);
}

// Path: system
class Translations$system$en {
	Translations$system$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$system$banner$en banner = Translations$system$banner$en.internal(_root);
	late final Translations$system$soon$en soon = Translations$system$soon$en.internal(_root);
	late final Translations$system$status$en status = Translations$system$status$en.internal(_root);
}

// Path: teacherProfile
class Translations$teacherProfile$en {
	Translations$teacherProfile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$teacherProfile$account$en account = Translations$teacherProfile$account$en.internal(_root);
	late final Translations$teacherProfile$billing$en billing = Translations$teacherProfile$billing$en.internal(_root);
	late final Translations$teacherProfile$data$en data = Translations$teacherProfile$data$en.internal(_root);
	late final Translations$teacherProfile$folio$en folio = Translations$teacherProfile$folio$en.internal(_root);
	late final Translations$teacherProfile$notify$en notify = Translations$teacherProfile$notify$en.internal(_root);
	late final Translations$teacherProfile$page$en page = Translations$teacherProfile$page$en.internal(_root);
	late final Translations$teacherProfile$profile$en profile = Translations$teacherProfile$profile$en.internal(_root);
	late final Translations$teacherProfile$school$en school = Translations$teacherProfile$school$en.internal(_root);
	late final Translations$teacherProfile$teaching$en teaching = Translations$teacherProfile$teaching$en.internal(_root);
}

// Path: assignments.assigned
class Translations$assignments$assigned$en {
	Translations$assignments$assigned$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Assigned to {names}'
	String title({required Object names}) => 'Assigned to ${names}';

	/// en: '{students} can see {title} now. Hand-ins show up in Classes → Assignments.'
	String body({required Object students, required Object title}) => '${students} can see ${title} now. Hand-ins show up in Classes → Assignments.';

	/// en: '{students} can see {title} now. It's due {due}, and hand-ins show up in Classes → Assignments.'
	String bodyDue({required Object students, required Object title, required Object due}) => '${students} can see ${title} now. It\'s due ${due}, and hand-ins show up in Classes → Assignments.';

	/// en: 'Open in Classes'
	String get open => 'Open in Classes';

	/// en: 'Also save as a paper'
	String get alsoSave => 'Also save as a paper';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved to Papers'
	String get savedToPapers => 'Saved to Papers';

	/// en: 'Saved to Papers so you can print it or reuse it'
	String get savedToast => 'Saved to Papers so you can print it or reuse it';

	/// en: 'Set another'
	String get setAnother => 'Set another';

	/// en: 'Open {name}'
	String openClass({required Object name}) => 'Open ${name}';

	/// en: 'Done'
	String get done => 'Done';
}

// Path: assignments.basket
class Translations$assignments$basket$en {
	Translations$assignments$basket$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In this assignment'
	String get title => 'In this assignment';

	/// en: 'Questions you pick show up here.'
	String get empty => 'Questions you pick show up here.';

	/// en: 'Drag to reorder'
	String get drag => 'Drag to reorder';

	/// en: 'Remove question {n}'
	String remove({required Object n}) => 'Remove question ${n}';

	/// en: 'Move question {n} up'
	String up({required Object n}) => 'Move question ${n} up';

	/// en: 'Move question {n} down'
	String down({required Object n}) => 'Move question ${n} down';

	/// en: 'Marks for question {n}'
	String marksFor({required Object n}) => 'Marks for question ${n}';

	/// en: 'One mark less for question {n}'
	String less({required Object n}) => 'One mark less for question ${n}';

	/// en: 'One mark more for question {n}'
	String more({required Object n}) => 'One mark more for question ${n}';
}

// Path: assignments.classStep
class Translations$assignments$classStep$en {
	Translations$assignments$classStep$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Who is it for?'
	String get title => 'Who is it for?';

	/// en: 'Pick one class or several. Each class gets its own copy, so marks stay separate.'
	String get lead => 'Pick one class or several. Each class gets its own copy, so marks stay separate.';

	/// en: 'Loading your classes…'
	String get loading => 'Loading your classes…';

	/// en: 'No classes yet.'
	String get emptyTitle => 'No classes yet.';

	/// en: 'Make a class first, then set work for it.'
	String get emptyBody => 'Make a class first, then set work for it.';

	/// en: 'Go to Classes'
	String get goToClasses => 'Go to Classes';

	/// en: 'Started from a class page? That class is already ticked.'
	String get tip => 'Started from a class page? That class is already ticked.';

	/// en: 'Nothing due yet'
	String get nothingDue => 'Nothing due yet';

	/// en: 'Next due: {title}'
	String nextDue({required Object title}) => 'Next due: ${title}';
}

// Path: assignments.counts
class Translations$assignments$counts$en {
	Translations$assignments$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{value} student} (other) {{value} students}'
	String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} student',
		other: '${value} students',
	);

	/// en: '(one) {{value} question} (other) {{value} questions}'
	String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} question',
		other: '${value} questions',
	);

	/// en: '(one) {{value} mark} (other) {{value} marks}'
	String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} mark',
		other: '${value} marks',
	);

	/// en: '(one) {{value} part} (other) {{value} parts}'
	String parts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} part',
		other: '${value} parts',
	);

	/// en: '(one) {{value} group} (other) {{value} groups}'
	String groups({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} group',
		other: '${value} groups',
	);

	/// en: '(one) {mark} (other) {marks}'
	String markUnit({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'mark',
		other: 'marks',
	);
}

// Path: assignments.due
class Translations$assignments$due$en {
	Translations$assignments$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Due'
	String get label => 'Due';

	/// en: 'Pick a date'
	String get pickDate => 'Pick a date';

	/// en: 'Pick a due date'
	String get pickDateSemantic => 'Pick a due date';

	/// en: 'Due {date}, {time}. Change the date'
	String semantic({required Object date, required Object time}) => 'Due ${date}, ${time}. Change the date';

	late final Translations$assignments$due$presets$en presets = Translations$assignments$due$presets$en.internal(_root);
	late final Translations$assignments$due$times$en times = Translations$assignments$due$times$en.internal(_root);
	late final Translations$assignments$due$picker$en picker = Translations$assignments$due$picker$en.internal(_root);
	late final Translations$assignments$due$latePicker$en latePicker = Translations$assignments$due$latePicker$en.internal(_root);
}

// Path: assignments.errors
class Translations$assignments$errors$en {
	Translations$assignments$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick at least one class.'
	String get classes => 'Pick at least one class.';

	/// en: 'Add at least one question.'
	String get questions => 'Add at least one question.';

	/// en: 'Give the assignment a title.'
	String get title => 'Give the assignment a title.';

	/// en: 'Pick a due date.'
	String get dueMissing => 'Pick a due date.';

	/// en: 'Pick a due date that hasn't passed.'
	String get duePassed => 'Pick a due date that hasn\'t passed.';

	/// en: 'Late work has to be accepted until after the due date.'
	String get lateBeforeDue => 'Late work has to be accepted until after the due date.';

	late final Translations$assignments$errors$load$en load = Translations$assignments$errors$load$en.internal(_root);

	/// en: 'Couldn't assign it. Check your connection and try again.'
	String get assign => 'Couldn\'t assign it. Check your connection and try again.';

	/// en: 'Couldn't save the draft. Check your connection and try again.'
	String get draft => 'Couldn\'t save the draft. Check your connection and try again.';

	/// en: 'Couldn't save it to Papers. Check your connection and try again.'
	String get paperSave => 'Couldn\'t save it to Papers. Check your connection and try again.';
}

// Path: assignments.folio
class Translations$assignments$folio$en {
	Translations$assignments$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio's check'
	String get title => 'Folio\'s check';

	/// en: 'Folio can read it through before it goes out: how long it takes, what needs marking by hand, and whether the mix of easy and hard is fair.'
	String get body => 'Folio can read it through before it goes out: how long it takes, what needs marking by hand, and whether the mix of easy and hard is fair.';

	/// en: 'Ask Folio to check it'
	String get ask => 'Ask Folio to check it';
}

// Path: assignments.footer
class Translations$assignments$footer$en {
	Translations$assignments$footer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Continue'
	String get next => 'Continue';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Assign'
	String get assign => 'Assign';

	/// en: 'Assign to {name}'
	String assignTo({required Object name}) => 'Assign to ${name}';

	/// en: 'Assign to {count} classes'
	String assignToMany({required Object count}) => 'Assign to ${count} classes';

	/// en: 'Assigning…'
	String get assigning => 'Assigning…';

	/// en: 'Assigned'
	String get assigned => 'Assigned';

	/// en: 'Save as draft'
	String get saveDraft => 'Save as draft';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'No class yet'
	String get noClass => 'No class yet';

	/// en: 'due {date}'
	String due({required Object date}) => 'due ${date}';
}

// Path: assignments.kinds
class Translations$assignments$kinds$en {
	Translations$assignments$kinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';

	late final Translations$assignments$kinds$help$en help = Translations$assignments$kinds$help$en.internal(_root);
}

// Path: assignments.labels
class Translations$assignments$labels$en {
	Translations$assignments$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$assignments$labels$type$en type = Translations$assignments$labels$type$en.internal(_root);
	late final Translations$assignments$labels$difficulty$en difficulty = Translations$assignments$labels$difficulty$en.internal(_root);
}

// Path: assignments.options
class Translations$assignments$options$en {
	Translations$assignments$options$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Accept late work'
	String get lateTitle => 'Accept late work';

	/// en: 'Marked late in Classes; students can still hand in.'
	String get lateHelp => 'Marked late in Classes; students can still hand in.';

	/// en: 'Accept late work until'
	String get lateUntil => 'Accept late work until';

	/// en: 'Any time'
	String get anyTime => 'Any time';

	/// en: 'Shuffle questions and options for each student'
	String get shuffleTitle => 'Shuffle questions and options for each student';

	/// en: 'Neighbours get different orders.'
	String get shuffleHelp => 'Neighbours get different orders.';

	/// en: 'Let Doodle give hints'
	String get doodleTitle => 'Let Doodle give hints';

	/// en: 'Doodle nudges without giving answers. Hints used show up in Reports.'
	String get doodleHelp => 'Doodle nudges without giving answers. Hints used show up in Reports.';

	/// en: 'Show answers after the due date'
	String get answersTitle => 'Show answers after the due date';

	/// en: 'Students see the right answers once it closes.'
	String get answersHelp => 'Students see the right answers once it closes.';
}

// Path: assignments.page
class Translations$assignments$page$en {
	Translations$assignments$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New assignment'
	String get title => 'New assignment';

	/// en: 'Assignment sent'
	String get titleSent => 'Assignment sent';

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Back to Classes'
	String get backToClasses => 'Back to Classes';

	/// en: 'Getting things ready…'
	String get gettingReady => 'Getting things ready…';

	/// en: 'Saved as a draft in Classes → Assignments'
	String get draftSaved => 'Saved as a draft in Classes → Assignments';

	/// en: 'Back to Classes. Your draft is kept.'
	String get draftKept => 'Back to Classes. Your draft is kept.';

	/// en: 'Picked up your draft where you left off.'
	String get draftRestored => 'Picked up your draft where you left off.';
}

// Path: assignments.pick
class Translations$assignments$pick$en {
	Translations$assignments$pick$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'in a group you picked'
	String get inGroup => 'in a group you picked';

	/// en: 'Group · {parts} · {marks}'
	String groupLine({required Object parts, required Object marks}) => 'Group · ${parts} · ${marks}';
}

// Path: assignments.preview
class Translations$assignments$preview$en {
	Translations$assignments$preview$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What a student sees'
	String get title => 'What a student sees';

	/// en: 'Not started'
	String get notStarted => 'Not started';

	/// en: 'Stuck? Doodle can give you a hint.'
	String get hint => 'Stuck? Doodle can give you a hint.';

	/// en: 'Question 1 of {count}'
	String questionOf({required Object count}) => 'Question 1 of ${count}';

	/// en: 'Part (a)'
	String get partA => 'Part (a)';

	/// en: 'Type your answer'
	String get typeAnswer => 'Type your answer';

	/// en: 'Write your answer'
	String get writeAnswer => 'Write your answer';

	/// en: 'Choose'
	String get choose => 'Choose';
}

// Path: assignments.questions
class Translations$assignments$questions$en {
	Translations$assignments$questions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which questions?'
	String get title => 'Which questions?';

	/// en: 'Start from a paper you've built, pick from your banks, or reuse questions from earlier assignments.'
	String get lead => 'Start from a paper you\'ve built, pick from your banks, or reuse questions from earlier assignments.';

	/// en: 'Search questions'
	String get search => 'Search questions';

	late final Translations$assignments$questions$tabs$en tabs = Translations$assignments$questions$tabs$en.internal(_root);
}

// Path: assignments.review
class Translations$assignments$review$en {
	Translations$assignments$review$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Check and assign'
	String get title => 'Check and assign';

	/// en: 'This is what goes out. Change anything with Edit.'
	String get lead => 'This is what goes out. Change anything with Edit.';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'No due date'
	String get noDue => 'No due date';

	late final Translations$assignments$review$rows$en rows = Translations$assignments$review$rows$en.internal(_root);
	late final Translations$assignments$review$editRow$en editRow = Translations$assignments$review$editRow$en.internal(_root);
}

// Path: assignments.settings
class Translations$assignments$settings$en {
	Translations$assignments$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'When and how?'
	String get title => 'When and how?';

	/// en: 'Students see the title, instructions and due date.'
	String get lead => 'Students see the title, instructions and due date.';

	/// en: 'Title'
	String get titleLabel => 'Title';

	/// en: 'Lens formula practice'
	String get titleHint => 'Lens formula practice';

	/// en: 'Instructions'
	String get instructionsLabel => 'Instructions';

	/// en: 'Show your working for numericals.'
	String get instructionsHint => 'Show your working for numericals.';

	/// en: 'Kind'
	String get kind => 'Kind';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Adds up from the questions you picked.'
	String get marksHelp => 'Adds up from the questions you picked.';

	/// en: 'Options'
	String get options => 'Options';
}

// Path: assignments.sources
class Translations$assignments$sources$en {
	Translations$assignments$sources$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$assignments$sources$bank$en bank = Translations$assignments$sources$bank$en.internal(_root);
	late final Translations$assignments$sources$paper$en paper = Translations$assignments$sources$paper$en.internal(_root);
	late final Translations$assignments$sources$past$en past = Translations$assignments$sources$past$en.internal(_root);
}

// Path: assignments.steps
class Translations$assignments$steps$en {
	Translations$assignments$steps$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Steps'
	String get group => 'Steps';

	/// en: 'Class'
	String get classes => 'Class';

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Review'
	String get review => 'Review';

	/// en: 'Assigned'
	String get assigned => 'Assigned';

	/// en: 'Step {n}, {name}'
	String plain({required Object n, required Object name}) => 'Step ${n}, ${name}';

	/// en: 'Step {n}, {name}, done'
	String done({required Object n, required Object name}) => 'Step ${n}, ${name}, done';

	/// en: 'Step {n}, {name}, current step'
	String current({required Object n, required Object name}) => 'Step ${n}, ${name}, current step';
}

// Path: assignments.summary
class Translations$assignments$summary$en {
	Translations$assignments$summary$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'and'
	String get and => 'and';

	late final Translations$assignments$summary$mix$en mix = Translations$assignments$summary$mix$en.internal(_root);
	late final Translations$assignments$summary$options$en options = Translations$assignments$summary$options$en.internal(_root);
	late final Translations$assignments$summary$due$en due = Translations$assignments$summary$due$en.internal(_root);
}

// Path: auth.a11y
class Translations$auth$a11y$en {
	Translations$auth$a11y$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Show password'
	String get showPassword => 'Show password';

	/// en: 'Hide password'
	String get hidePassword => 'Hide password';

	/// en: 'Country code'
	String get countryCode => 'Country code';

	/// en: '6-digit code'
	String get codeLabel => '6-digit code';
}

// Path: auth.errors
class Translations$auth$errors$en {
	Translations$auth$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter a valid email address.'
	String get email => 'Enter a valid email address.';

	/// en: 'Use at least 8 characters.'
	String get password => 'Use at least 8 characters.';

	/// en: 'Enter your password.'
	String get passwordSignIn => 'Enter your password.';

	/// en: 'Enter your name.'
	String get name => 'Enter your name.';

	/// en: 'Enter a 10-digit phone number.'
	String get phone => 'Enter a 10-digit phone number.';

	/// en: 'Enter all 6 digits.'
	String get code => 'Enter all 6 digits.';

	/// en: 'That email and password don’t match. Try again or reset your password.'
	String get credentials => 'That email and password don’t match. Try again or reset your password.';

	/// en: 'This email signs in with Google. Use Continue with Google.'
	String get googleAccount => 'This email signs in with Google. Use Continue with Google.';

	/// en: 'An account with this email already exists. Sign in instead.'
	String get emailTaken => 'An account with this email already exists. Sign in instead.';

	/// en: 'Google sign-in didn’t finish. Try again.'
	String get google => 'Google sign-in didn’t finish. Try again.';

	/// en: 'Couldn’t reach Tarklo. Check your connection and try again.'
	String get offline => 'Couldn’t reach Tarklo. Check your connection and try again.';

	/// en: 'Something went wrong. Try again in a moment.'
	String get generic => 'Something went wrong. Try again in a moment.';

	/// en: 'Too many emails sent for now. Try again in a little while.'
	String get tooSoon => 'Too many emails sent for now. Try again in a little while.';

	/// en: 'Phone sign-in isn’t available yet. Use email or Google for now.'
	String get phoneUnavailable => 'Phone sign-in isn’t available yet. Use email or Google for now.';
}

// Path: auth.forgot
class Translations$auth$forgot$en {
	Translations$auth$forgot$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reset your password'
	String get title => 'Reset your password';

	/// en: 'We’ll email you a link to set a new one.'
	String get sub => 'We’ll email you a link to set a new one.';

	/// en: 'Send reset link'
	String get sendLink => 'Send reset link';

	/// en: 'Follow the link to choose a new password.'
	String get sentSub => 'Follow the link to choose a new password.';

	/// en: 'We sent a reset link to {email}. It works for 1 hour.'
	String sentBody({required Object email}) => 'We sent a reset link to ${email}. It works for 1 hour.';
}

// Path: auth.form
class Translations$auth$form$en {
	Translations$auth$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome back'
	String get welcome => 'Welcome back';

	/// en: 'Join your classroom'
	String get welcomeUp => 'Join your classroom';

	/// en: 'Sign in to pick up where you left off.'
	String get sub => 'Sign in to pick up where you left off.';

	/// en: 'Create your account in under a minute.'
	String get subUp => 'Create your account in under a minute.';

	/// en: 'Sign in'
	String get tabSignIn => 'Sign in';

	/// en: 'Create account'
	String get tabCreate => 'Create account';

	/// en: 'Continue with Google'
	String get google => 'Continue with Google';

	/// en: 'or'
	String get or => 'or';

	/// en: 'Full name'
	String get name => 'Full name';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Forgot password?'
	String get forgot => 'Forgot password?';

	/// en: 'Sign in'
	String get signIn => 'Sign in';

	/// en: 'Create account'
	String get create => 'Create account';

	/// en: 'Use phone number instead'
	String get usePhone => 'Use phone number instead';

	/// en: 'Use email instead'
	String get useEmail => 'Use email instead';

	/// en: 'Phone number'
	String get phone => 'Phone number';

	/// en: 'Send code'
	String get sendCode => 'Send code';

	/// en: 'Enter the 6-digit code we sent to {number}.'
	String codeSent({required Object number}) => 'Enter the 6-digit code we sent to ${number}.';

	/// en: 'Verify and sign in'
	String get verify => 'Verify and sign in';

	/// en: 'Send a new code'
	String get resend => 'Send a new code';

	/// en: 'Back to sign in'
	String get back => 'Back to sign in';

	/// en: 'Change number'
	String get changeNumber => 'Change number';

	late final Translations$auth$form$busy$en busy = Translations$auth$form$busy$en.internal(_root);

	/// en: 'You’re in'
	String get done => 'You’re in';
}

// Path: auth.hero
class Translations$auth$hero$en {
	Translations$auth$hero$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teaching is more than '
	String get pre => 'Teaching is more than ';

	/// en: 'paperwork'
	String get mark => 'paperwork';

	/// en: '.'
	String get post => '.';

	/// en: 'One classroom for teachers and students. Tarklo takes the paperwork, so you keep the teaching.'
	String get sub => 'One classroom for teachers and students. Tarklo takes the paperwork, so you keep the teaching.';

	/// en: 'for teachers. Marks, drafts and plans with you.'
	String get folioCap => 'for teachers. Marks, drafts and plans with you.';

	/// en: 'for students. A patient tutor, one step at a time.'
	String get doodleCap => 'for students. A patient tutor, one step at a time.';
}

// Path: auth.judges
class Translations$auth$judges$en {
	Translations$auth$judges$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome, judges'
	String get welcome => 'Welcome, judges';

	/// en: 'To make your journey easy, we have set up ready-made accounts with a classroom already in it. Prefer to start from scratch? Create an account or sign in below. You have both options.'
	String get body => 'To make your journey easy, we have set up ready-made accounts with a classroom already in it. Prefer to start from scratch? Create an account or sign in below. You have both options.';

	/// en: 'Signing in…'
	String get signingIn => 'Signing in…';

	/// en: 'Sign in as Meera'
	String get asMeera => 'Sign in as Meera';

	/// en: 'Sign in as Aarav'
	String get asAarav => 'Sign in as Aarav';

	/// en: 'Meera is a teacher (Physics). Aarav is one of her students.'
	String get note => 'Meera is a teacher (Physics). Aarav is one of her students.';
}

// Path: auth.legal
class Translations$auth$legal$en {
	Translations$auth$legal$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'By continuing you agree to our '
	String get pre => 'By continuing you agree to our ';

	/// en: 'Terms'
	String get terms => 'Terms';

	/// en: ' and '
	String get mid => ' and ';

	/// en: 'Privacy policy'
	String get privacy => 'Privacy policy';

	/// en: '.'
	String get post => '.';
}

// Path: auth.reset
class Translations$auth$reset$en {
	Translations$auth$reset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Password changed'
	String get changedTitle => 'Password changed';

	/// en: 'You can sign in with it now.'
	String get changedSub => 'You can sign in with it now.';

	/// en: 'Choose a new password'
	String get chooseTitle => 'Choose a new password';

	/// en: 'Reset links work once, for 1 hour.'
	String get badLinkSub => 'Reset links work once, for 1 hour.';

	/// en: 'Use at least 8 characters. You’ll sign in with it next time.'
	String get chooseSub => 'Use at least 8 characters. You’ll sign in with it next time.';

	/// en: 'New password'
	String get newPassword => 'New password';

	/// en: 'Confirm password'
	String get confirmPassword => 'Confirm password';

	/// en: 'Save new password'
	String get save => 'Save new password';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Request a new link'
	String get requestLink => 'Request a new link';

	/// en: 'This reset link is missing its code. Ask for a new link and open it from the email.'
	String get missingCode => 'This reset link is missing its code. Ask for a new link and open it from the email.';

	/// en: 'The two passwords don’t match.'
	String get mismatch => 'The two passwords don’t match.';

	/// en: 'This reset link has expired or was already used. Ask for a new one.'
	String get expired => 'This reset link has expired or was already used. Ask for a new one.';

	/// en: 'Couldn’t change your password. Try again in a moment.'
	String get failed => 'Couldn’t change your password. Try again in a moment.';
}

// Path: auth.toast
class Translations$auth$toast$en {
	Translations$auth$toast$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Email sent again'
	String get emailResent => 'Email sent again';

	/// en: 'New code sent'
	String get codeResent => 'New code sent';
}

// Path: auth.verifyEmail
class Translations$auth$verifyEmail$en {
	Translations$auth$verifyEmail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Check your inbox'
	String get title => 'Check your inbox';

	/// en: 'One last step.'
	String get sub => 'One last step.';

	/// en: 'We sent a link to {email}. Open it to finish creating your account.'
	String body({required Object email}) => 'We sent a link to ${email}. Open it to finish creating your account.';

	/// en: 'Open Gmail'
	String get openGmail => 'Open Gmail';

	/// en: 'I’ve verified, continue'
	String get verified => 'I’ve verified, continue';

	/// en: 'Resend email'
	String get resend => 'Resend email';

	/// en: 'Resend in {time}'
	String resendIn({required Object time}) => 'Resend in ${time}';

	/// en: 'Use a different email'
	String get otherEmail => 'Use a different email';

	/// en: 'Waiting for you to open the link'
	String get waiting => 'Waiting for you to open the link';

	/// en: 'Can’t find it? Check spam or promotions.'
	String get spam => 'Can’t find it? Check spam or promotions.';
}

// Path: banks.bankForm
class Translations$banks$bankForm$en {
	Translations$banks$bankForm$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New question bank'
	String get newTitle => 'New question bank';

	/// en: 'Edit bank'
	String get editTitle => 'Edit bank';

	/// en: 'A bank holds questions on one topic. You can add questions now or later.'
	String get newSub => 'A bank holds questions on one topic. You can add questions now or later.';

	/// en: 'Change its name, subject, class or tags.'
	String get editSub => 'Change its name, subject, class or tags.';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Current electricity'
	String get namePlaceholder => 'Current electricity';

	/// en: 'Give the bank a name.'
	String get nameRequired => 'Give the bank a name.';

	/// en: 'Keep the name under 120 characters.'
	String get nameTooLong => 'Keep the name under 120 characters.';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Physics'
	String get subjectPlaceholder => 'Physics';

	/// en: 'Class'
	String get grade => 'Class';

	/// en: 'Save changes'
	String get saveChanges => 'Save changes';

	/// en: 'Create bank'
	String get create => 'Create bank';

	/// en: 'Creating…'
	String get creating => 'Creating…';
}

// Path: banks.bulk
class Translations$banks$bulk$en {
	Translations$banks$bulk$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'selected'
	String get selected => 'selected';

	/// en: 'Selected questions'
	String get ariaSelected => 'Selected questions';

	/// en: 'Move'
	String get move => 'Move';

	/// en: 'Clear selection'
	String get clearSelection => 'Clear selection';

	/// en: 'Move {n} to'
	String moveTitle({required Object n}) => 'Move ${n} to';

	/// en: 'No other banks yet.'
	String get noOtherBanks => 'No other banks yet.';

	/// en: 'Couldn't load your papers.'
	String get papersFailed => 'Couldn\'t load your papers.';

	/// en: 'Loading your draft papers…'
	String get papersLoading => 'Loading your draft papers…';

	/// en: 'No draft papers yet.'
	String get noPapers => 'No draft papers yet.';

	/// en: 'Open Papers'
	String get openPapers => 'Open Papers';

	/// en: 'Add {n} to'
	String addTitle({required Object n}) => 'Add ${n} to';

	/// en: 'Back'
	String get back => 'Back';
}

// Path: banks.card
class Translations$banks$card$en {
	Translations$banks$card$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New'
	String get isNew => 'New';

	/// en: 'Open question'
	String get open => 'Open question';

	/// en: 'Close question'
	String get close => 'Close question';

	/// en: 'Select question'
	String get select => 'Select question';

	/// en: 'Answer {value}'
	String answer({required Object value}) => 'Answer ${value}';

	/// en: 'Marked against the ideal answer'
	String get markedIdeal => 'Marked against the ideal answer';

	/// en: '(one) {Marked against {count} point} (other) {Marked against {count} points}'
	String markedPoints({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Marked against ${count} point',
		other: 'Marked against ${count} points',
	);

	/// en: '{range} words'
	String words({required Object range}) => '${range} words';

	/// en: 'Accepts'
	String get accepts => 'Accepts';

	/// en: 'Matrix match'
	String get matrixMatch => 'Matrix match';

	/// en: 'Key'
	String get key => 'Key';

	/// en: 'scored {how}'
	String scored({required Object how}) => 'scored ${how}';

	/// en: 'Shown shuffled to students · scored by {how}'
	String orderingNote({required Object how}) => 'Shown shuffled to students · scored by ${how}';

	/// en: 'No parts yet. Add them with Edit.'
	String get noParts => 'No parts yet. Add them with Edit.';

	/// en: 'working'
	String get working => 'working';

	/// en: 'Working required'
	String get workingRequired => 'Working required';

	/// en: 'Working optional'
	String get workingOptional => 'Working optional';

	/// en: '(one) {{what} · {n} mark} (other) {{what} · {n} marks}'
	String workingMarks({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${what} · ${n} mark',
		other: '${what} · ${n} marks',
	);

	/// en: 'Right answer'
	String get rightAnswer => 'Right answer';
}

// Path: banks.cardMenu
class Translations$banks$cardMenu$en {
	Translations$banks$cardMenu$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Make variants'
	String get makeVariants => 'Make variants';

	/// en: 'Split into parts'
	String get split => 'Split into parts';

	/// en: 'Duplicate'
	String get duplicate => 'Duplicate';

	/// en: 'Convert to MCQ'
	String get convert => 'Convert to MCQ';

	/// en: 'Move to another bank'
	String get moveToBank => 'Move to another bank';

	/// en: 'More'
	String get more => 'More';

	/// en: 'No other banks yet'
	String get noOtherTitle => 'No other banks yet';

	/// en: 'Make another bank to move questions into it.'
	String get noOtherBody => 'Make another bank to move questions into it.';

	/// en: 'Move to'
	String get moveTo => 'Move to';

	/// en: 'Couldn't load your papers'
	String get papersFailedTitle => 'Couldn\'t load your papers';

	/// en: 'Check your connection and try again.'
	String get papersFailedBody => 'Check your connection and try again.';

	/// en: 'Loading your draft papers…'
	String get papersLoading => 'Loading your draft papers…';

	/// en: 'No draft papers yet'
	String get noPapersTitle => 'No draft papers yet';

	/// en: 'Start one in Papers, then add questions here.'
	String get noPapersBody => 'Start one in Papers, then add questions here.';

	/// en: 'Open Papers'
	String get openPapers => 'Open Papers';

	/// en: 'Add to a draft paper'
	String get addToDraft => 'Add to a draft paper';
}

// Path: banks.common
class Translations$banks$common$en {
	Translations$banks$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{value} mark} (other) {{value} marks}'
	String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} mark',
		other: '${value} marks',
	);

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'Class {grade}'
	String classGrade({required Object grade}) => 'Class ${grade}';

	/// en: 'Untitled paper'
	String get untitledPaper => 'Untitled paper';

	/// en: 'not saved yet'
	String get notSavedYet => 'not saved yet';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Add to a paper'
	String get addToPaper => 'Add to a paper';

	/// en: 'List I'
	String get listI => 'List I';

	/// en: 'List II'
	String get listII => 'List II';
}

// Path: banks.detail
class Translations$banks$detail$en {
	Translations$banks$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'updated {when}'
	String updated({required Object when}) => 'updated ${when}';

	/// en: 'Rename bank'
	String get renameBank => 'Rename bank';

	/// en: 'Edit tags'
	String get editTags => 'Edit tags';

	/// en: 'Delete bank'
	String get deleteBank => 'Delete bank';

	/// en: 'Bank options'
	String get bankOptions => 'Bank options';

	/// en: 'Add question'
	String get addQuestion => 'Add question';

	/// en: 'Sort: {sort}'
	String sort({required Object sort}) => 'Sort: ${sort}';

	/// en: 'Loading the questions…'
	String get loading => 'Loading the questions…';

	/// en: 'Ready-made formats'
	String get readyMade => 'Ready-made formats';

	/// en: 'Label the image'
	String get labelImage => 'Label the image';

	/// en: 'passage + parts'
	String get passageParts => 'passage + parts';

	/// en: 'Label the image is coming soon: students will label parts of a diagram or place pins on a map.'
	String get labelImageSoon => 'Label the image is coming soon: students will label parts of a diagram or place pins on a map.';

	/// en: 'No questions yet'
	String get emptyTitle => 'No questions yet';

	/// en: 'Add your first question, or ask Folio to draft a few from the topic.'
	String get emptyBody => 'Add your first question, or ask Folio to draft a few from the topic.';

	/// en: 'Ask Folio'
	String get askFolio => 'Ask Folio';

	/// en: 'Nothing matches “{query}”'
	String noMatchTitle({required Object query}) => 'Nothing matches “${query}”';

	/// en: 'Try another word, or clear the search.'
	String get noMatchBody => 'Try another word, or clear the search.';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en: 'No questions here yet'
	String get hereTitle => 'No questions here yet';

	/// en: 'No question groups here yet'
	String get hereGroups => 'No question groups here yet';

	/// en: 'No {type} questions here yet'
	String hereType({required Object type}) => 'No ${type} questions here yet';

	/// en: 'Switch to All, or add one of this type.'
	String get hereBody => 'Switch to All, or add one of this type.';

	/// en: 'Show all'
	String get showAll => 'Show all';

	/// en: 'Add {type}'
	String addType({required Object type}) => 'Add ${type}';
}

// Path: banks.editor
class Translations$banks$editor$en {
	Translations$banks$editor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$banks$editor$assertion$en assertion = Translations$banks$editor$assertion$en.internal(_root);
	late final Translations$banks$editor$blanks$en blanks = Translations$banks$editor$blanks$en.internal(_root);
	late final Translations$banks$editor$choice$en choice = Translations$banks$editor$choice$en.internal(_root);
	late final Translations$banks$editor$fields$en fields = Translations$banks$editor$fields$en.internal(_root);
	late final Translations$banks$editor$group$en group = Translations$banks$editor$group$en.internal(_root);
	late final Translations$banks$editor$match$en match = Translations$banks$editor$match$en.internal(_root);
	late final Translations$banks$editor$nat$en nat = Translations$banks$editor$nat$en.internal(_root);
	late final Translations$banks$editor$ordering$en ordering = Translations$banks$editor$ordering$en.internal(_root);
	late final Translations$banks$editor$points$en points = Translations$banks$editor$points$en.internal(_root);
	late final Translations$banks$editor$shell$en shell = Translations$banks$editor$shell$en.internal(_root);
	late final Translations$banks$editor$trueFalse$en trueFalse = Translations$banks$editor$trueFalse$en.internal(_root);
	late final Translations$banks$editor$working$en working = Translations$banks$editor$working$en.internal(_root);
	late final Translations$banks$editor$written$en written = Translations$banks$editor$written$en.internal(_root);
}

// Path: banks.errors
class Translations$banks$errors$en {
	Translations$banks$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your question banks. Check your connection and try again.'
	String get loadBanks => 'Couldn\'t load your question banks. Check your connection and try again.';

	/// en: 'Couldn't load the questions in this bank. Check your connection and try again.'
	String get loadQuestions => 'Couldn\'t load the questions in this bank. Check your connection and try again.';

	/// en: 'Couldn't load the question. Check your connection and try again.'
	String get loadQuestion => 'Couldn\'t load the question. Check your connection and try again.';

	/// en: 'Couldn't save the bank. Check your connection and try again.'
	String get saveBank => 'Couldn\'t save the bank. Check your connection and try again.';

	/// en: 'Couldn't delete {name}. Check your connection and try again.'
	String deleteBank({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.';

	/// en: '(one) {Couldn't delete the question. Check your connection and try again.} (other) {Couldn't delete the questions. Check your connection and try again.}'
	String deleteQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Couldn\'t delete the question. Check your connection and try again.',
		other: 'Couldn\'t delete the questions. Check your connection and try again.',
	);

	/// en: '(one) {Couldn't move the question. Check your connection and try again.} (other) {Couldn't move the questions. Check your connection and try again.}'
	String moveQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Couldn\'t move the question. Check your connection and try again.',
		other: 'Couldn\'t move the questions. Check your connection and try again.',
	);

	/// en: 'Couldn't add to {paper}. Check your connection and try again.'
	String addToPaper({required Object paper}) => 'Couldn\'t add to ${paper}. Check your connection and try again.';

	/// en: 'Couldn't duplicate the question. Check your connection and try again.'
	String get duplicate => 'Couldn\'t duplicate the question. Check your connection and try again.';

	/// en: 'Couldn't make the MCQ: {reason}'
	String makeMcqReason({required Object reason}) => 'Couldn\'t make the MCQ: ${reason}';

	/// en: 'Couldn't make the MCQ. Check your connection and try again.'
	String get makeMcq => 'Couldn\'t make the MCQ. Check your connection and try again.';

	/// en: 'Couldn't remove the MCQ. Check your connection and try again.'
	String get removeMcq => 'Couldn\'t remove the MCQ. Check your connection and try again.';

	/// en: 'Couldn't save the question. Check your connection and try again.'
	String get saveQuestion => 'Couldn\'t save the question. Check your connection and try again.';

	/// en: 'Couldn't save the group. Check your connection and try again.'
	String get saveGroup => 'Couldn\'t save the group. Check your connection and try again.';

	/// en: 'Couldn't reorder the parts. Check your connection and try again.'
	String get reorderParts => 'Couldn\'t reorder the parts. Check your connection and try again.';

	/// en: 'Couldn't take the part out. Check your connection and try again.'
	String get takePartOut => 'Couldn\'t take the part out. Check your connection and try again.';
}

// Path: banks.folio
class Translations$banks$folio$en {
	Translations$banks$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Original'
	String get original => 'Original';

	/// en: 'Folio is making variants'
	String get makingVariants => 'Folio is making variants';

	/// en: 'Folio is splitting the question'
	String get splitting => 'Folio is splitting the question';

	/// en: 'When it is, Folio changes only the values in blue and works out each new answer. You pick which variants to keep.'
	String get whenVariables => 'When it is, Folio changes only the values in blue and works out each new answer. You pick which variants to keep.';

	/// en: 'When it is, Folio reshuffles the options so the answer moves with them. You pick which variants to keep.'
	String get whenOptions => 'When it is, Folio reshuffles the options so the answer moves with them. You pick which variants to keep.';

	/// en: 'When it is, Folio splits this into parts with marks for each, and saves the ones you keep under the original.'
	String get whenSplit => 'When it is, Folio splits this into parts with marks for each, and saves the ones you keep under the original.';

	/// en: 'Save variants'
	String get saveVariants => 'Save variants';

	/// en: 'Save as new questions'
	String get saveNew => 'Save as new questions';
}

// Path: banks.labels
class Translations$banks$labels$en {
	Translations$banks$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$banks$labels$sort$en sort = Translations$banks$labels$sort$en.internal(_root);
	late final Translations$banks$labels$difficulty$en difficulty = Translations$banks$labels$difficulty$en.internal(_root);

	/// en: 'Essay'
	String get essay => 'Essay';
}

// Path: banks.list
class Translations$banks$list$en {
	Translations$banks$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question banks'
	String get ariaBanks => 'Question banks';

	/// en: 'No banks match that search.'
	String get noMatch => 'No banks match that search.';

	/// en: '{count} Q'
	String count({required Object count}) => '${count} Q';

	/// en: '{hits} of {count} Q'
	String countOf({required Object hits, required Object count}) => '${hits} of ${count} Q';

	/// en: '{name}, {count}'
	String tileLabel({required Object name, required Object count}) => '${name}, ${count}';
}

// Path: banks.more
class Translations$banks$more$en {
	Translations$banks$more$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Passage'
	String get passage => 'Passage';

	/// en: 'Printed once, then the parts under one number.'
	String get passageEmpty => 'Printed once, then the parts under one number.';

	/// en: 'Printed once, then the parts as {parts} under one number.'
	String passageParts({required Object parts}) => 'Printed once, then the parts as ${parts} under one number.';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Added up from the parts.'
	String get marksEmpty => 'Added up from the parts.';

	/// en: '{sum} = {total}, added up from the parts.'
	String marksSum({required Object sum, required Object total}) => '${sum} = ${total}, added up from the parts.';

	/// en: 'Variables'
	String get variables => 'Variables';

	/// en: 'How variants work'
	String get howVariants => 'How variants work';

	/// en: 'Folio changes only the values in blue and works out the new answer, so the method stays the same.'
	String get howVariantsBody => 'Folio changes only the values in blue and works out the new answer, so the method stays the same.';

	/// en: 'Marking points'
	String get markingPoints => 'Marking points';

	/// en: 'No marking points yet. Add them with Edit.'
	String get noMarkingPoints => 'No marking points yet. Add them with Edit.';

	/// en: 'Ideal answer'
	String get idealAnswer => 'Ideal answer';

	/// en: 'Not written yet.'
	String get notWritten => 'Not written yet.';

	/// en: 'Answer'
	String get answer => 'Answer';

	/// en: 'No answer set.'
	String get noAnswer => 'No answer set.';

	/// en: 'Variants'
	String get variants => 'Variants';

	/// en: 'Folio reshuffles the options so neighbours don't share answers.'
	String get reshuffle => 'Folio reshuffles the options so neighbours don\'t share answers.';

	/// en: 'No tags yet.'
	String get noTags => 'No tags yet.';

	/// en: 'Blanks'
	String get blanks => 'Blanks';

	/// en: 'Number'
	String get kindNumber => 'Number';

	/// en: 'Number · ± {tol}'
	String kindNumberTol({required Object tol}) => 'Number · ± ${tol}';

	/// en: 'Text · case sensitive'
	String get kindTextCase => 'Text · case sensitive';

	/// en: 'Text · not case sensitive'
	String get kindTextNoCase => 'Text · not case sensitive';

	/// en: 'Marking'
	String get marking => 'Marking';

	/// en: 'Marks split evenly across blanks. Answers are trimmed and matched without case.'
	String get blanksMarking => 'Marks split evenly across blanks. Answers are trimmed and matched without case.';

	/// en: 'Couldn't load the variables.'
	String get loadFailed => 'Couldn\'t load the variables.';

	/// en: 'Loading the variables…'
	String get loadingVars => 'Loading the variables…';

	/// en: 'No variables.'
	String get noVariables => 'No variables.';
}

// Path: banks.moreHow
class Translations$banks$moreHow$en {
	Translations$banks$moreHow$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How it's marked'
	String get howMarked => 'How it\'s marked';

	/// en: 'Each row can match several items.'
	String get matchMany => 'Each row can match several items.';

	/// en: 'Each item in List II is used once.'
	String get matchOne => 'Each item in List II is used once.';

	/// en: 'On the paper'
	String get onPaper => 'On the paper';

	/// en: 'Printed as a List I / List II table.'
	String get printedTable => 'Printed as a List I / List II table.';

	/// en: 'Printed as a List I / List II table with a grid to tick.'
	String get printedGrid => 'Printed as a List I / List II table with a grid to tick.';

	/// en: 'Per position: each item in its exact place earns a share.'
	String get perPosition => 'Per position: each item in its exact place earns a share.';

	/// en: 'All or nothing: marks only for the whole sequence right.'
	String get allOrNothing => 'All or nothing: marks only for the whole sequence right.';

	/// en: 'Adjacent pairs: each pair in the right order earns a share, so one early slip doesn't cost everything.'
	String get adjacent => 'Adjacent pairs: each pair in the right order earns a share, so one early slip doesn\'t cost everything.';

	/// en: 'Exam style'
	String get examStyle => 'Exam style';

	/// en: 'Convert to MCQ makes four sequences to choose from.'
	String get examStyleBody => 'Convert to MCQ makes four sequences to choose from.';
}

// Path: banks.page
class Translations$banks$page$en {
	Translations$banks$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question banks'
	String get overline => 'Question banks';

	/// en: 'Every question you've set'
	String get title => 'Every question you\'ve set';

	/// en: '(one) {{count} bank} (other) {{count} banks}'
	String banks({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${count} bank',
		other: '${count} banks',
	);

	/// en: '(one) {{count} question} (other) {{count} questions}'
	String questions({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${count} question',
		other: '${count} questions',
	);

	/// en: 'Search banks and questions'
	String get searchHint => 'Search banks and questions';

	/// en: 'New bank'
	String get newBank => 'New bank';

	/// en: 'Loading your question banks…'
	String get loading => 'Loading your question banks…';

	/// en: 'No question banks yet'
	String get emptyTitle => 'No question banks yet';

	/// en: 'A bank holds questions on one topic, like Ohm's law. Make one, then add questions by type.'
	String get emptyBody => 'A bank holds questions on one topic, like Ohm\'s law. Make one, then add questions by type.';
}

// Path: banks.scoring
class Translations$banks$scoring$en {
	Translations$banks$scoring$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$banks$scoring$name$en name = Translations$banks$scoring$name$en.internal(_root);
	late final Translations$banks$scoring$matchRule$en matchRule = Translations$banks$scoring$matchRule$en.internal(_root);
}

// Path: banks.stats
class Translations$banks$stats$en {
	Translations$banks$stats$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'Total marks'
	String get totalMarks => 'Total marks';

	/// en: 'About {value} marks a question'
	String about({required Object value}) => 'About ${value} marks a question';

	/// en: 'Difficulty'
	String get difficulty => 'Difficulty';

	/// en: 'Pick any question and I can make fresh variants of it, or split a long written question into parts.'
	String get tip => 'Pick any question and I can make fresh variants of it, or split a long written question into parts.';
}

// Path: banks.tags
class Translations$banks$tags$en {
	Translations$banks$tags$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tags'
	String get label => 'Tags';

	/// en: 'You can add at most {max} tags.'
	String tooMany({required Object max}) => 'You can add at most ${max} tags.';

	/// en: 'Type a tag and press Enter'
	String get typeOne => 'Type a tag and press Enter';

	/// en: 'Add another'
	String get another => 'Add another';

	/// en: 'Up to {max} tags.'
	String upTo({required Object max}) => 'Up to ${max} tags.';

	/// en: 'Up to 5 tags. They help you and Folio find questions later.'
	String get bankHelp => 'Up to 5 tags. They help you and Folio find questions later.';

	/// en: 'Tags help you and Folio find questions later.'
	String get editorHelp => 'Tags help you and Folio find questions later.';

	/// en: 'Fewer {what}'
	String fewer({required Object what}) => 'Fewer ${what}';

	/// en: 'More {what}'
	String more({required Object what}) => 'More ${what}';

	/// en: 'marks'
	String get marksNoun => 'marks';

	/// en: 'method marks'
	String get methodNoun => 'method marks';
}

// Path: banks.toasts
class Translations$banks$toasts$en {
	Translations$banks$toasts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{name} created'
	String created({required Object name}) => '${name} created';

	/// en: 'Bank saved'
	String get saved => 'Bank saved';

	/// en: '{name} deleted'
	String deleted({required Object name}) => '${name} deleted';

	/// en: 'Question updated'
	String get questionUpdated => 'Question updated';

	/// en: '{kind} saved'
	String kindSaved({required Object kind}) => '${kind} saved';

	/// en: '{kind} saved to {bank}'
	String kindSavedTo({required Object kind, required Object bank}) => '${kind} saved to ${bank}';

	/// en: 'Question group saved to {bank}'
	String groupSaved({required Object bank}) => 'Question group saved to ${bank}';

	/// en: 'Question group updated'
	String get groupUpdated => 'Question group updated';

	/// en: 'MCQ made in {bank}'
	String mcqMade({required Object bank}) => 'MCQ made in ${bank}';

	/// en: 'the bank'
	String get theBank => 'the bank';

	/// en: '{first}. {second}'
	String then({required Object first, required Object second}) => '${first}. ${second}';

	/// en: '(one) {Question deleted} (other) {{n} questions deleted}'
	String questionsDeleted({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Question deleted',
		other: '${n} questions deleted',
	);

	/// en: '(one) {Moved to {bank}} (other) {{n} questions moved to {bank}}'
	String moved({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Moved to ${bank}',
		other: '${n} questions moved to ${bank}',
	);

	/// en: 'the paper'
	String get thePaper => 'the paper';

	/// en: '(one) {Already in {paper}} (other) {All of them are already in {paper}}'
	String alreadyIn({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Already in ${paper}',
		other: 'All of them are already in ${paper}',
	);

	/// en: 'Added to {paper}'
	String added({required Object paper}) => 'Added to ${paper}';

	/// en: '(one) {Added {added} to {paper}. {n} was already there.} (other) {Added {added} to {paper}. {n} were already there.}'
	String addedSome({required num n, required Object added, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Added ${added} to ${paper}. ${n} was already there.',
		other: 'Added ${added} to ${paper}. ${n} were already there.',
	);

	/// en: 'Question duplicated'
	String get duplicated => 'Question duplicated';
}

// Path: banks.types
class Translations$banks$types$en {
	Translations$banks$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$banks$types$long$en long = Translations$banks$types$long$en.internal(_root);
	late final Translations$banks$types$short$en short = Translations$banks$types$short$en.internal(_root);

	/// en: 'All'
	String get all => 'All';

	/// en: 'Groups'
	String get groups => 'Groups';

	late final Translations$banks$types$kind$en kind = Translations$banks$types$kind$en.internal(_root);
}

// Path: classes.assignment
class Translations$classes$assignment$en {
	Translations$classes$assignment$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$classes$assignment$chip$en chip = Translations$classes$assignment$chip$en.internal(_root);
	late final Translations$classes$assignment$detail$en detail = Translations$classes$assignment$detail$en.internal(_root);
	late final Translations$classes$assignment$draft$en draft = Translations$classes$assignment$draft$en.internal(_root);
}

// Path: classes.assignments
class Translations$classes$assignments$en {
	Translations$classes$assignments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading assignments…'
	String get loading => 'Loading assignments…';

	/// en: 'No assignments yet'
	String get noneTitle => 'No assignments yet';

	/// en: 'Set work from a paper or your question banks. Hand-ins and marks show up here.'
	String get noneBody => 'Set work from a paper or your question banks. Hand-ins and marks show up here.';

	/// en: '(one) {{n} mark saved to {title}} (other) {{n} marks saved to {title}}'
	String marksSaved({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark saved to ${title}',
		other: '${n} marks saved to ${title}',
	);

	/// en: '{title}. {status}. {action}'
	String rowLabel({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Nothing handed in'
	String get nothingIn => 'Nothing handed in';

	/// en: 'Released'
	String get released => 'Released';

	/// en: 'Mark with Folio'
	String get markWithFolio => 'Mark with Folio';

	/// en: 'Not assigned yet'
	String get notAssigned => 'Not assigned yet';

	/// en: '{count} of {total} handed in'
	String handedIn({required Object count, required Object total}) => '${count} of ${total} handed in';

	/// en: '{n} late'
	String late({required Object n}) => '${n} late';

	/// en: '{n} missing'
	String missing({required Object n}) => '${n} missing';
}

// Path: classes.attendance
class Translations$classes$attendance$en {
	Translations$classes$attendance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance saved'
	String get saved => 'Attendance saved';

	/// en: 'All {total} marked present'
	String allMarked({required Object total}) => 'All ${total} marked present';

	/// en: '(one) {{n} more student marked present} (other) {{n} more students marked present}'
	String moreMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} more student marked present',
		other: '${n} more students marked present',
	);

	/// en: 'Loading attendance…'
	String get loading => 'Loading attendance…';

	/// en: 'All present'
	String get allPresent => 'All present';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Take by voice'
	String get byVoice => 'Take by voice';

	/// en: 'No students yet'
	String get noneTitle => 'No students yet';

	/// en: 'The register fills in once students join {name}.'
	String noneBody({required Object name}) => 'The register fills in once students join ${name}.';

	late final Translations$classes$attendance$cols$en cols = Translations$classes$attendance$cols$en.internal(_root);

	/// en: 'Roll {rollNo}'
	String roll({required Object rollNo}) => 'Roll ${rollNo}';

	/// en: 'Last {n}: {words}'
	String lastDays({required Object n, required Object words}) => 'Last ${n}: ${words}';
}

// Path: classes.cards
class Translations$classes$cards$en {
	Translations$classes$cards$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No students yet'
	String get noStudents => 'No students yet';

	/// en: 'All marked'
	String get allMarked => 'All marked';

	/// en: '{n} to mark'
	String toMark({required Object n}) => '${n} to mark';

	/// en: 'next due {next}'
	String nextDue({required Object next}) => 'next due ${next}';

	/// en: 'New class'
	String get newClass => 'New class';
}

// Path: classes.common
class Translations$classes$common$en {
	Translations$classes$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Join code {code}'
	String joinCodeLabel({required Object code}) => 'Join code ${code}';

	/// en: 'Join code copied'
	String get joinCodeCopied => 'Join code copied';
}

// Path: classes.counts
class Translations$classes$counts$en {
	Translations$classes$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} student} (other) {{n} students}'
	String student({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student',
		other: '${n} students',
	);

	/// en: '(one) {{n} answer} (other) {{n} answers}'
	String answer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} answer',
		other: '${n} answers',
	);

	/// en: '(one) {{n} mark} (other) {{n} marks}'
	String mark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark',
		other: '${n} marks',
	);

	/// en: '(one) {{n} comment} (other) {{n} comments}'
	String comment({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} comment',
		other: '${n} comments',
	);

	/// en: '(one) {{n} method mark} (other) {{n} method marks}'
	String methodMark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} method mark',
		other: '${n} method marks',
	);
}

// Path: classes.csv
class Translations$classes$csv$en {
	Translations$classes$csv$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To mark'
	String get toMark => 'To mark';

	/// en: 'Missing'
	String get missing => 'Missing';

	/// en: 'Roll no'
	String get rollNo => 'Roll no';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Average (%)'
	String get average => 'Average (%)';

	/// en: 'Class average ({unit})'
	String classAverage({required Object unit}) => 'Class average (${unit})';

	/// en: 'marks'
	String get unitMarks => 'marks';

	/// en: '{title} ({points} marks)'
	String columnMarks({required Object title, required Object points}) => '${title} (${points} marks)';
}

// Path: classes.errors
class Translations$classes$errors$en {
	Translations$classes$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your classes. Check your connection and try again.'
	String get loadClasses => 'Couldn\'t load your classes. Check your connection and try again.';

	/// en: 'Couldn't archive {name}. Check your connection and try again.'
	String archive({required Object name}) => 'Couldn\'t archive ${name}. Check your connection and try again.';

	/// en: 'Couldn't bring back {name}. Try again from archived classes.'
	String restore({required Object name}) => 'Couldn\'t bring back ${name}. Try again from archived classes.';

	/// en: 'Couldn't delete {name}. Check your connection and try again.'
	String delete({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.';

	/// en: 'Couldn't delete the class. Check your connection and try again.'
	String get deleteUnnamed => 'Couldn\'t delete the class. Check your connection and try again.';

	/// en: 'Couldn't load this assignment. Check your connection and try again.'
	String get loadAssignment => 'Couldn\'t load this assignment. Check your connection and try again.';

	/// en: 'Couldn't load the assignments. Check your connection and try again.'
	String get loadAssignments => 'Couldn\'t load the assignments. Check your connection and try again.';

	/// en: 'Couldn't send the reminder. Check your connection and try again.'
	String get remind => 'Couldn\'t send the reminder. Check your connection and try again.';

	/// en: 'Couldn't release the marks. Check your connection and try again.'
	String get release => 'Couldn\'t release the marks. Check your connection and try again.';

	/// en: 'Couldn't assign it. Check your connection and try again.'
	String get assign => 'Couldn\'t assign it. Check your connection and try again.';

	/// en: 'Couldn't delete the assignment. Check your connection and try again.'
	String get deleteAssignment => 'Couldn\'t delete the assignment. Check your connection and try again.';

	/// en: 'Couldn't save the note. Check your connection and try again.'
	String get saveNote => 'Couldn\'t save the note. Check your connection and try again.';

	/// en: 'Couldn't save attendance. Check your connection and try again.'
	String get saveAttendance => 'Couldn\'t save attendance. Check your connection and try again.';

	/// en: 'Couldn't load attendance. Check your connection and try again.'
	String get loadAttendance => 'Couldn\'t load attendance. Check your connection and try again.';

	/// en: 'Couldn't load this day's register. Check your connection and try again.'
	String get loadDay => 'Couldn\'t load this day\'s register. Check your connection and try again.';

	/// en: 'Couldn't load the answers. Check your connection and try again.'
	String get loadAnswers => 'Couldn\'t load the answers. Check your connection and try again.';

	/// en: 'Couldn't save the mark. Try again.'
	String get saveMark => 'Couldn\'t save the mark. Try again.';

	/// en: 'Couldn't load the marks. Check your connection and try again.'
	String get loadMarks => 'Couldn\'t load the marks. Check your connection and try again.';

	/// en: 'Paste the link.'
	String get pasteLink => 'Paste the link.';

	/// en: 'Paste a full link, starting with https://'
	String get fullLink => 'Paste a full link, starting with https://';

	/// en: 'Choose an image (PNG, JPEG, WebP or HEIC) or a PDF.'
	String get chooseFile => 'Choose an image (PNG, JPEG, WebP or HEIC) or a PDF.';

	/// en: 'That file is over 8 MB. Choose a smaller one.'
	String get tooBig => 'That file is over 8 MB. Choose a smaller one.';

	/// en: 'Couldn't load the materials. Check your connection and try again.'
	String get loadMaterials => 'Couldn\'t load the materials. Check your connection and try again.';

	/// en: 'Couldn't add it. Check your connection and try again.'
	String get addMaterial => 'Couldn\'t add it. Check your connection and try again.';

	/// en: 'Couldn't upload the file. Check your connection and try again.'
	String get uploadFile => 'Couldn\'t upload the file. Check your connection and try again.';

	/// en: 'Couldn't delete {title}. Check your connection and try again.'
	String deleteMaterial({required Object title}) => 'Couldn\'t delete ${title}. Check your connection and try again.';

	/// en: 'Couldn't load the stream. Check your connection and try again.'
	String get loadStream => 'Couldn\'t load the stream. Check your connection and try again.';

	/// en: 'Couldn't unpin the post. Check your connection and try again.'
	String get unpin => 'Couldn\'t unpin the post. Check your connection and try again.';

	/// en: 'Couldn't pin the post. Check your connection and try again.'
	String get pin => 'Couldn\'t pin the post. Check your connection and try again.';

	/// en: 'Couldn't delete the post. Check your connection and try again.'
	String get deletePost => 'Couldn\'t delete the post. Check your connection and try again.';

	/// en: 'Couldn't send the comment. Try again.'
	String get sendComment => 'Couldn\'t send the comment. Try again.';

	/// en: 'Couldn't delete the comment. Check your connection and try again.'
	String get deleteComment => 'Couldn\'t delete the comment. Check your connection and try again.';

	/// en: 'Couldn't load the students. Check your connection and try again.'
	String get loadStudents => 'Couldn\'t load the students. Check your connection and try again.';

	/// en: 'Couldn't remove the student. Check your connection and try again.'
	String get removeStudent => 'Couldn\'t remove the student. Check your connection and try again.';
}

// Path: classes.folio
class Translations$classes$folio$en {
	Translations$classes$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} student hasn't handed in {title}, {due}. Want me to send them a nudge?} (other) {{n} students haven't handed in {title}, {due}. Want me to send them a nudge?}'
	String ready({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student hasn\'t handed in ${title}, ${due}. Want me to send them a nudge?',
		other: '${n} students haven\'t handed in ${title}, ${due}. Want me to send them a nudge?',
	);

	/// en: '(one) {Getting a nudge ready for {n} student…} (other) {Getting a nudge ready for {n} students…}'
	String working({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Getting a nudge ready for ${n} student…',
		other: 'Getting a nudge ready for ${n} students…',
	);

	/// en: '(one) {Reminded {n} student} (other) {Reminded {n} students}'
	String reminded({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Reminded ${n} student',
		other: 'Reminded ${n} students',
	);

	/// en: 'Send nudge'
	String get sendNudge => 'Send nudge';

	/// en: 'Not now'
	String get notNow => 'Not now';

	/// en: 'Send a reminder instead'
	String get sendReminder => 'Send a reminder instead';

	/// en: 'Sending…'
	String get sending => 'Sending…';
}

// Path: classes.form
class Translations$classes$form$en {
	Translations$classes$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New class'
	String get newTitle => 'New class';

	/// en: 'Edit class'
	String get editTitle => 'Edit class';

	/// en: '{name} is ready. Students join with this code.'
	String readyBody({required Object name}) => '${name} is ready. Students join with this code.';

	/// en: 'Change the name, subject or tags.'
	String get editBody => 'Change the name, subject or tags.';

	/// en: 'Name it the way you say it in the staff room.'
	String get newBody => 'Name it the way you say it in the staff room.';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save changes'
	String get saveChanges => 'Save changes';

	/// en: 'Make class'
	String get make => 'Make class';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Making…'
	String get making => 'Making…';

	/// en: 'Give the class a name, like 10 B.'
	String get nameRequired => 'Give the class a name, like 10 B.';

	/// en: 'Keep the name under 120 characters.'
	String get nameTooLong => 'Keep the name under 120 characters.';

	/// en: 'Saved changes to {name}'
	String saved({required Object name}) => 'Saved changes to ${name}';

	/// en: 'Couldn't save the class. Check your connection and try again.'
	String get saveFailed => 'Couldn\'t save the class. Check your connection and try again.';

	/// en: 'Couldn't make the class. Check your connection and try again.'
	String get makeFailed => 'Couldn\'t make the class. Check your connection and try again.';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Physics'
	String get subjectHint => 'Physics';

	/// en: 'Tags'
	String get tags => 'Tags';

	/// en: 'Add a tag and press Enter'
	String get tagHint => 'Add a tag and press Enter';

	/// en: 'Tags help you tell classes apart: board exam, section B.'
	String get tagHelp => 'Tags help you tell classes apart: board exam, section B.';
}

// Path: classes.format
class Translations$classes$format$en {
	Translations$classes$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$classes$format$relDay$en relDay = Translations$classes$format$relDay$en.internal(_root);
	late final Translations$classes$format$due$en due = Translations$classes$format$due$en.internal(_root);
	late final Translations$classes$format$ago$en ago = Translations$classes$format$ago$en.internal(_root);
	late final Translations$classes$format$preset$en preset = Translations$classes$format$preset$en.internal(_root);

	/// en: 'Today · {time}'
	String todayAt({required Object time}) => 'Today · ${time}';

	late final Translations$classes$format$lateWork$en lateWork = Translations$classes$format$lateWork$en.internal(_root);
}

// Path: classes.header
class Translations$classes$header$en {
	Translations$classes$header$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Edit class'
	String get edit => 'Edit class';

	/// en: 'Archive class'
	String get archive => 'Archive class';

	/// en: 'Delete class'
	String get delete => 'Delete class';

	/// en: 'Class options'
	String get options => 'Class options';

	/// en: 'Invite students'
	String get invite => 'Invite students';

	/// en: 'New assignment'
	String get newAssignment => 'New assignment';

	/// en: 'owner'
	String get owner => 'owner';

	/// en: 'co-teacher'
	String get coTeacher => 'co-teacher';

	/// en: 'join code'
	String get joinCode => 'join code';

	/// en: 'Taught by {names}'
	String taughtBy({required Object names}) => 'Taught by ${names}';

	late final Translations$classes$header$tabs$en tabs = Translations$classes$header$tabs$en.internal(_root);
}

// Path: classes.invite
class Translations$classes$invite$en {
	Translations$classes$invite$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Invite students'
	String get title => 'Invite students';

	/// en: 'Students enter this code in the app to join {name}.'
	String subtitle({required Object name}) => 'Students enter this code in the app to join ${name}.';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Copy code'
	String get copy => 'Copy code';

	/// en: 'Copied'
	String get copied => 'Copied';

	/// en: 'New code'
	String get newCode => 'New code';

	/// en: 'Making…'
	String get making => 'Making…';

	/// en: 'New code made. The old one no longer works.'
	String get newCodeMade => 'New code made. The old one no longer works.';

	/// en: 'Couldn't make a new code. Try again.'
	String get newCodeFailed => 'Couldn\'t make a new code. Try again.';

	/// en: 'A new code stops the old one from working. Students already in {name} stay in.'
	String noteNew({required Object name}) => 'A new code stops the old one from working. Students already in ${name} stay in.';

	/// en: 'You can find this code again under Invite students.'
	String get noteFound => 'You can find this code again under Invite students.';
}

// Path: classes.labels
class Translations$classes$labels$en {
	Translations$classes$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$classes$labels$attendance$en attendance = Translations$classes$labels$attendance$en.internal(_root);
	late final Translations$classes$labels$kind$en kind = Translations$classes$labels$kind$en.internal(_root);
	late final Translations$classes$labels$group$en group = Translations$classes$labels$group$en.internal(_root);
	late final Translations$classes$labels$type$en type = Translations$classes$labels$type$en.internal(_root);
	late final Translations$classes$labels$preset$en preset = Translations$classes$labels$preset$en.internal(_root);
}

// Path: classes.marking
class Translations$classes$marking$en {
	Translations$classes$marking$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$classes$marking$answer$en answer = Translations$classes$marking$answer$en.internal(_root);
	late final Translations$classes$marking$card$en card = Translations$classes$marking$card$en.internal(_root);
	late final Translations$classes$marking$drawer$en drawer = Translations$classes$marking$drawer$en.internal(_root);
	late final Translations$classes$marking$handIn$en handIn = Translations$classes$marking$handIn$en.internal(_root);
}

// Path: classes.marks
class Translations$classes$marks$en {
	Translations$classes$marks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marks for {name} exported as a spreadsheet'
	String exported({required Object name}) => 'Marks for ${name} exported as a spreadsheet';

	/// en: 'Couldn't export the marks. Try again.'
	String get exportFailed => 'Couldn\'t export the marks. Try again.';

	/// en: 'Loading marks…'
	String get loading => 'Loading marks…';

	/// en: 'No marks yet'
	String get noneTitle => 'No marks yet';

	/// en: 'Marks show here once students join {name} and hand in work.'
	String noStudentsBody({required Object name}) => 'Marks show here once students join ${name} and hand in work.';

	/// en: 'Marks show here once you set an assignment and students hand it in.'
	String get noAssignmentsBody => 'Marks show here once you set an assignment and students hand it in.';

	/// en: 'Percent'
	String get percent => 'Percent';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Export'
	String get export => 'Export';

	/// en: 'Exporting…'
	String get exporting => 'Exporting…';

	/// en: 'Exported'
	String get exportDone => 'Exported';

	/// en: 'Colour scale: lighter is lower, darker is higher'
	String get legend => 'Colour scale: lighter is lower, darker is higher';

	/// en: 'Low'
	String get low => 'Low';

	/// en: 'High'
	String get high => 'High';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Class average'
	String get classAverage => 'Class average';

	late final Translations$classes$marks$cell$en cell = Translations$classes$marks$cell$en.internal(_root);
	late final Translations$classes$marks$detail$en detail = Translations$classes$marks$detail$en.internal(_root);
}

// Path: classes.materials
class Translations$classes$materials$en {
	Translations$classes$materials$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete {title}?'
	String deleteTitle({required Object title}) => 'Delete ${title}?';

	/// en: 'Students in {name} won't see it in Materials any more.'
	String deleteBody({required Object name}) => 'Students in ${name} won\'t see it in Materials any more.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Loading materials…'
	String get loading => 'Loading materials…';

	/// en: 'No materials yet'
	String get noneTitle => 'No materials yet';

	/// en: 'Add notes, worksheets, videos or links. Students in {name} find them in their Materials tab.'
	String noneBody({required Object name}) => 'Add notes, worksheets, videos or links. Students in ${name} find them in their Materials tab.';

	/// en: 'Add material'
	String get add => 'Add material';

	/// en: 'Students see these in their Materials tab.'
	String get seenIn => 'Students see these in their Materials tab.';

	/// en: 'Downloaded {file}'
	String downloaded({required Object file}) => 'Downloaded ${file}';

	/// en: 'Couldn't download it. Try again.'
	String get downloadFailed => 'Couldn\'t download it. Try again.';

	/// en: 'Couldn't open that link.'
	String get openFailed => 'Couldn\'t open that link.';

	/// en: 'Download {title}'
	String download({required Object title}) => 'Download ${title}';

	/// en: 'Open {title}'
	String open({required Object title}) => 'Open ${title}';

	/// en: 'Options for {title}'
	String options({required Object title}) => 'Options for ${title}';

	/// en: 'Choose a file for the class'
	String get pickTitle => 'Choose a file for the class';

	/// en: 'Couldn't open that file. Try another one.'
	String get openFileFailed => 'Couldn\'t open that file. Try another one.';

	/// en: 'Couldn't read that file. Try another one.'
	String get readFileFailed => 'Couldn\'t read that file. Try another one.';

	/// en: 'Give it a title.'
	String get titleRequired => 'Give it a title.';

	/// en: 'Choose a file to upload.'
	String get fileRequired => 'Choose a file to upload.';

	/// en: '{title} added to Materials'
	String added({required Object title}) => '${title} added to Materials';

	/// en: 'Link'
	String get tabLink => 'Link';

	/// en: 'Video'
	String get tabVideo => 'Video';

	/// en: 'File'
	String get tabFile => 'File';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'e.g. Lens formula notes'
	String get titleHint => 'e.g. Lens formula notes';

	/// en: 'Video link'
	String get videoLink => 'Video link';

	/// en: 'Choose a file'
	String get chooseFile => 'Choose a file';

	/// en: 'Choose another'
	String get chooseAnother => 'Choose another';

	/// en: 'An image or a PDF, up to 8 MB.'
	String get fileHelp => 'An image or a PDF, up to 8 MB.';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Add'
	String get addBtn => 'Add';

	/// en: 'Uploading…'
	String get uploading => 'Uploading…';

	/// en: 'Adding…'
	String get adding => 'Adding…';
}

// Path: classes.page
class Translations$classes$page$en {
	Translations$classes$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Classes'
	String get overline => 'Classes';

	/// en: 'Your classes'
	String get title => 'Your classes';

	/// en: 'Loading your classes…'
	String get loading => 'Loading your classes…';

	/// en: '{name} archived'
	String archived({required Object name}) => '${name} archived';

	/// en: 'Delete {name}?'
	String deleteTitle({required Object name}) => 'Delete ${name}?';

	/// en: 'This deletes the class's stream, assignments and marks for everyone in it. It can't be undone. Archive it instead to keep its records.'
	String get deleteBody => 'This deletes the class\'s stream, assignments and marks for everyone in it. It can\'t be undone. Archive it instead to keep its records.';

	/// en: 'Delete class'
	String get deleteConfirm => 'Delete class';

	/// en: 'Deleted {name}'
	String deleted({required Object name}) => 'Deleted ${name}';

	/// en: '(one) {class} (other) {classes}'
	String classWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'class',
		other: 'classes',
	);

	/// en: '(one) {student} (other) {students}'
	String studentWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'student',
		other: 'students',
	);

	/// en: 'to mark'
	String get toMarkWord => 'to mark';

	/// en: 'No classes yet'
	String get noneTitle => 'No classes yet';

	/// en: 'Make your first class, then share its join code so students can join.'
	String get noneBody => 'Make your first class, then share its join code so students can join.';

	/// en: 'New class'
	String get newClass => 'New class';
}

// Path: classes.post
class Translations$classes$post$en {
	Translations$classes$post$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pin to top'
	String get pinToTop => 'Pin to top';

	/// en: 'Unpin'
	String get unpin => 'Unpin';

	/// en: 'Delete post'
	String get delete => 'Delete post';

	/// en: 'Post options'
	String get options => 'Post options';

	/// en: 'Pinned'
	String get pinned => 'Pinned';

	/// en: 'Post deleted'
	String get deleted => 'Post deleted';

	/// en: 'Comment deleted'
	String get commentDeleted => 'Comment deleted';

	/// en: 'New assignment:'
	String get newAssignment => 'New assignment:';

	/// en: 'posted {ago}'
	String postedAgo({required Object ago}) => 'posted ${ago}';

	/// en: 'Open {title} in Assignments'
	String openIn({required Object title}) => 'Open ${title} in Assignments';

	/// en: 'Comment'
	String get comment => 'Comment';

	/// en: 'Hide comments'
	String get hideComments => 'Hide comments';

	/// en: 'Write a comment'
	String get writeComment => 'Write a comment';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Delete comment'
	String get deleteComment => 'Delete comment';
}

// Path: classes.stream
class Translations$classes$stream$en {
	Translations$classes$stream$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading the stream…'
	String get loading => 'Loading the stream…';

	/// en: 'Nothing posted yet. Share a note to get the class started.'
	String get empty => 'Nothing posted yet. Share a note to get the class started.';

	/// en: 'Posted to {name}'
	String posted({required Object name}) => 'Posted to ${name}';

	/// en: 'Couldn't post that. Check your connection and try again.'
	String get postFailed => 'Couldn\'t post that. Check your connection and try again.';

	/// en: 'Title (optional)'
	String get titleHint => 'Title (optional)';

	/// en: 'Share something with the class'
	String get bodyHint => 'Share something with the class';

	/// en: 'Attachment name, e.g. Unit test syllabus.pdf'
	String get attachHint => 'Attachment name, e.g. Unit test syllabus.pdf';

	/// en: 'Remove the attachment name'
	String get removeAttach => 'Remove the attachment name';

	/// en: 'Add an attachment name'
	String get addAttach => 'Add an attachment name';

	/// en: 'Don't pin'
	String get dontPin => 'Don\'t pin';

	/// en: 'Pinned to top'
	String get pinnedToTop => 'Pinned to top';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Post'
	String get post => 'Post';

	/// en: 'Posting…'
	String get posting => 'Posting…';

	/// en: 'Coming up'
	String get comingUp => 'Coming up';

	/// en: 'Couldn't load what's due.'
	String get loadDueFailed => 'Couldn\'t load what\'s due.';

	/// en: 'Nothing due.'
	String get nothingDue => 'Nothing due.';

	/// en: 'No date'
	String get noDate => 'No date';

	/// en: 'Join code'
	String get joinCode => 'Join code';

	/// en: 'Copy code'
	String get copyCode => 'Copy code';

	/// en: 'Teachers'
	String get teachers => 'Teachers';

	/// en: 'Owner'
	String get owner => 'Owner';

	/// en: 'Co-teacher'
	String get coTeacher => 'Co-teacher';
}

// Path: classes.students
class Translations$classes$students$en {
	Translations$classes$students$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Removed {student} from {name}'
	String removed({required Object student, required Object name}) => 'Removed ${student} from ${name}';

	/// en: 'Loading students…'
	String get loading => 'Loading students…';

	/// en: 'No students yet'
	String get noneTitle => 'No students yet';

	/// en: 'Students join {name} with this code in the Tarklo app.'
	String noneBody({required Object name}) => 'Students join ${name} with this code in the Tarklo app.';

	/// en: 'Search students'
	String get searchHint => 'Search students';

	/// en: 'No students match “{query}”.'
	String noMatch({required Object query}) => 'No students match “${query}”.';

	late final Translations$classes$students$cols$en cols = Translations$classes$students$cols$en.internal(_root);

	/// en: 'No marks yet'
	String get noMarks => 'No marks yet';

	/// en: 'Not yet'
	String get notYet => 'Not yet';

	/// en: 'Report'
	String get report => 'Report';

	/// en: 'Remove from class'
	String get removeFromClass => 'Remove from class';

	/// en: 'Options for {name}'
	String options({required Object name}) => 'Options for ${name}';

	/// en: 'Missing work'
	String get flagMissing => 'Missing work';

	/// en: 'Late'
	String get flagLate => 'Late';

	/// en: 'Dropping'
	String get flagDropping => 'Dropping';

	/// en: 'Trend {values}'
	String trendLabel({required Object values}) => 'Trend ${values}';
}

// Path: classes.typeMix
class Translations$classes$typeMix$en {
	Translations$classes$typeMix$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No questions'
	String get none => 'No questions';

	/// en: '{n} MCQ'
	String mcq({required Object n}) => '${n} MCQ';

	/// en: '{n} MSQ'
	String msq({required Object n}) => '${n} MSQ';

	/// en: '{n} numerical'
	String nat({required Object n}) => '${n} numerical';

	/// en: '{n} written'
	String subjective({required Object n}) => '${n} written';

	/// en: '{n} blanks'
	String fillBlank({required Object n}) => '${n} blanks';

	/// en: '{n} match'
	String match({required Object n}) => '${n} match';

	/// en: '{n} ordering'
	String ordering({required Object n}) => '${n} ordering';

	/// en: '(one) {{n} group} (other) {{n} groups}'
	String group({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} group',
		other: '${n} groups',
	);
}

// Path: common.enums
class Translations$common$enums$en {
	Translations$common$enums$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$common$enums$questionType$en questionType = Translations$common$enums$questionType$en.internal(_root);
	late final Translations$common$enums$typeShort$en typeShort = Translations$common$enums$typeShort$en.internal(_root);
	late final Translations$common$enums$difficulty$en difficulty = Translations$common$enums$difficulty$en.internal(_root);
	late final Translations$common$enums$preset$en preset = Translations$common$enums$preset$en.internal(_root);
	late final Translations$common$enums$assignmentKind$en assignmentKind = Translations$common$enums$assignmentKind$en.internal(_root);
	late final Translations$common$enums$attendance$en attendance = Translations$common$enums$attendance$en.internal(_root);
	late final Translations$common$enums$doubtKind$en doubtKind = Translations$common$enums$doubtKind$en.internal(_root);
}

// Path: common.format
class Translations$common$format$en {
	Translations$common$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$common$format$relDay$en relDay = Translations$common$format$relDay$en.internal(_root);
	late final Translations$common$format$due$en due = Translations$common$format$due$en.internal(_root);
	late final Translations$common$format$ago$en ago = Translations$common$format$ago$en.internal(_root);
	late final Translations$common$format$about$en about = Translations$common$format$about$en.internal(_root);
	late final Translations$common$format$duration$en duration = Translations$common$format$duration$en.internal(_root);

	/// en: '(one) {{n} mark} (other) {{n} marks}'
	String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark',
		other: '${n} marks',
	);
}

// Path: common.ui
class Translations$common$ui$en {
	Translations$common$ui$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Soon'
	String get soon => 'Soon';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'One step less'
	String get stepLess => 'One step less';

	/// en: 'One step more'
	String get stepMore => 'One step more';

	/// en: 'Remove {label}'
	String remove({required Object label}) => 'Remove ${label}';

	/// en: 'Folio isn't connected yet. This will work once the Folio service is live.'
	String get folioNotConnected => 'Folio isn\'t connected yet. This will work once the Folio service is live.';

	/// en: 'Doodle isn't connected yet. Your teacher can still help: ask them from Doubts.'
	String get doodleNotConnected => 'Doodle isn\'t connected yet. Your teacher can still help: ask them from Doubts.';

	/// en: '{n} people'
	String people({required Object n}) => '${n} people';

	/// en: 'Show {n} more'
	String morePeople({required Object n}) => 'Show ${n} more';

	/// en: 'Couldn't load the list.'
	String get peopleFailed => 'Couldn\'t load the list.';
}

// Path: doubts.common
class Translations$doubts$common$en {
	Translations$doubts$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft with Folio'
	String get draft => 'Draft with Folio';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Marking…'
	String get marking => 'Marking…';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';
}

// Path: doubts.detail
class Translations$doubts$detail$en {
	Translations$doubts$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Opening the thread…'
	String get opening => 'Opening the thread…';

	/// en: 'Reply to {name}. They see it in their doubts.'
	String replyHint({required Object name}) => 'Reply to ${name}. They see it in their doubts.';

	/// en: 'Reply'
	String get reply => 'Reply';

	/// en: 'In class'
	String get inClass => 'In class';

	/// en: 'In class tells {name} you’ll go over it in class.'
	String inClassNote({required Object name}) => 'In class tells ${name} you’ll go over it in class.';

	/// en: 'Doodle chat · shared by {name}'
	String doodleChat({required Object name}) => 'Doodle chat · shared by ${name}';

	/// en: '{name} asked from a Doodle chat but didn’t share it.'
	String notShared({required Object name}) => '${name} asked from a Doodle chat but didn’t share it.';

	/// en: 'Thread'
	String get thread => 'Thread';

	/// en: 'No replies yet. Yours is the first.'
	String get noReplies => 'No replies yet. Yours is the first.';

	/// en: 'DOODLE'
	String get doodle => 'DOODLE';

	/// en: 'DOODLE · HINT {hint}'
	String doodleHint({required Object hint}) => 'DOODLE · HINT ${hint}';

	/// en: '{name} · teacher'
	String teacherTag({required Object name}) => '${name} · teacher';
}

// Path: doubts.errors
class Translations$doubts$errors$en {
	Translations$doubts$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your doubts. Check your connection and try again.'
	String get load => 'Couldn\'t load your doubts. Check your connection and try again.';

	/// en: 'Couldn't open this doubt. Check your connection and try again.'
	String get detail => 'Couldn\'t open this doubt. Check your connection and try again.';

	/// en: 'Couldn't send your reply. Check your connection and try again.'
	String get send => 'Couldn\'t send your reply. Check your connection and try again.';

	/// en: 'Couldn't mark this for class. Check your connection and try again.'
	String get inClass => 'Couldn\'t mark this for class. Check your connection and try again.';
}

// Path: doubts.folio
class Translations$doubts$folio$en {
	Translations$doubts$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio is reading their doubts…'
	String get reading => 'Folio is reading their doubts…';

	/// en: 'Re-teach: {text}'
	String reteach({required Object text}) => 'Re-teach: ${text}';

	/// en: 'Folio is drafting…'
	String get drafting => 'Folio is drafting…';

	/// en: 'Folio couldn't answer just now. Try again in a minute.'
	String get unavailable => 'Folio couldn\'t answer just now. Try again in a minute.';

	/// en: 'That didn't work. Try again.'
	String get failed => 'That didn\'t work. Try again.';

	/// en: 'This browser can't read aloud.'
	String get noVoice => 'This browser can\'t read aloud.';

	/// en: 'Stop'
	String get stop => 'Stop';

	/// en: 'Asking Folio…'
	String get asking => 'Asking Folio…';

	/// en: 'Try again'
	String get retry => 'Try again';
}

// Path: doubts.format
class Translations$doubts$format$en {
	Translations$doubts$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$doubts$format$about$en about = Translations$doubts$format$about$en.internal(_root);
	late final Translations$doubts$format$ago$en ago = Translations$doubts$format$ago$en.internal(_root);
}

// Path: doubts.groups
class Translations$doubts$groups$en {
	Translations$doubts$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where they’re stuck'
	String get title => 'Where they’re stuck';

	/// en: 'Open doubts, grouped by class and question'
	String get subtitle => 'Open doubts, grouped by class and question';

	/// en: 'No open doubts here. New ones group here by class and question as students ask.'
	String get none => 'No open doubts here. New ones group here by class and question as students ask.';

	/// en: 'Doubts not tied to an assignment question'
	String get noQuestion => 'Doubts not tied to an assignment question';

	/// en: '(one) {{n} student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student',
		other: '${n} students',
	);

	/// en: '(one) {· {n} doubt} (other) {· {n} doubts}'
	String moreDoubts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '· ${n} doubt',
		other: '· ${n} doubts',
	);

	/// en: 'Make a practice set for these {n}'
	String practiceMany({required Object n}) => 'Make a practice set for these ${n}';

	/// en: 'Make a practice set for {name}'
	String practiceOne({required Object name}) => 'Make a practice set for ${name}';

	/// en: 'Reply to all {n}'
	String replyMany({required Object n}) => 'Reply to all ${n}';

	/// en: 'Reply to {name}'
	String replyOne({required Object name}) => 'Reply to ${name}';

	/// en: 'I’ll teach it in class'
	String get teachInClass => 'I’ll teach it in class';

	/// en: 'Show all doubts'
	String get showAll => 'Show all doubts';

	/// en: 'Show their doubts'
	String get showTheirs => 'Show their doubts';

	/// en: 'In class marks these doubts for class, and each student gets a note that you’ll go over it.'
	String get inClassNote => 'In class marks these doubts for class, and each student gets a note that you’ll go over it.';
}

// Path: doubts.inbox
class Translations$doubts$inbox$en {
	Translations$doubts$inbox$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Inbox'
	String get title => 'Inbox';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'Answered · {n}'
	String answeredCount({required Object n}) => 'Answered · ${n}';

	/// en: 'Nothing open here.'
	String get emptyOpen => 'Nothing open here.';

	/// en: 'No answered doubts yet. Your replies show up here.'
	String get emptyAnswered => 'No answered doubts yet. Your replies show up here.';

	/// en: 'Show all doubts'
	String get showAll => 'Show all doubts';

	/// en: 'Doodle:'
	String get doodlePrefix => 'Doodle:';

	/// en: 'Open the doubt from {name}'
	String openDoubt({required Object name}) => 'Open the doubt from ${name}';

	/// en: 'Close the doubt from {name}'
	String closeDoubt({required Object name}) => 'Close the doubt from ${name}';
}

// Path: doubts.labels
class Translations$doubts$labels$en {
	Translations$doubts$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'the student'
	String get theStudent => 'the student';

	/// en: 'Assignment'
	String get assignment => 'Assignment';

	/// en: 'Not in an assignment'
	String get noAssignment => 'Not in an assignment';

	/// en: '{names} and {last}'
	String namesAnd({required Object names, required Object last}) => '${names} and ${last}';

	/// en: '{names} and {n} more'
	String namesMore({required Object names, required Object n}) => '${names} and ${n} more';

	late final Translations$doubts$labels$kind$en kind = Translations$doubts$labels$kind$en.internal(_root);
	late final Translations$doubts$labels$status$en status = Translations$doubts$labels$status$en.internal(_root);
}

// Path: doubts.page
class Translations$doubts$page$en {
	Translations$doubts$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doubts'
	String get title => 'Doubts';

	/// en: 'What students asked and passed on to you, grouped by where they got stuck.'
	String get subtitle => 'What students asked and passed on to you, grouped by where they got stuck.';

	/// en: 'All classes'
	String get allClasses => 'All classes';

	/// en: 'Loading doubts…'
	String get loading => 'Loading doubts…';

	/// en: 'No classes yet'
	String get emptyTitle => 'No classes yet';

	/// en: 'Doubts arrive here once students in your classes ask. Start with a class.'
	String get emptyBody => 'Doubts arrive here once students in your classes ask. Start with a class.';

	/// en: 'Create a class'
	String get createClass => 'Create a class';
}

// Path: doubts.replyAll
class Translations$doubts$replyAll$en {
	Translations$doubts$replyAll$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'One reply to {names}'
	String title({required Object names}) => 'One reply to ${names}';

	/// en: 'Write one reply. Each student sees it in their doubts.'
	String get hint => 'Write one reply. Each student sees it in their doubts.';

	/// en: 'Send'
	String get sendOne => 'Send';

	/// en: 'Send to {n}'
	String sendMany({required Object n}) => 'Send to ${n}';
}

// Path: doubts.stats
class Translations$doubts$stats$en {
	Translations$doubts$stats$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Not tracked yet'
	String get notTracked => 'Not tracked yet';

	/// en: 'Doubts Doodle settled itself this week'
	String get settled => 'Doubts Doodle settled itself this week';

	/// en: 'Passed to you, still open'
	String get passedOn => 'Passed to you, still open';

	/// en: 'No replies yet'
	String get noReplies => 'No replies yet';

	/// en: 'Median time to your reply'
	String get median => 'Median time to your reply';
}

// Path: doubts.summary
class Translations$doubts$summary$en {
	Translations$doubts$summary$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All caught up. New doubts from students land here.'
	String get caughtUp => 'All caught up. New doubts from students land here.';

	/// en: '(one) {{n} open doubt} (other) {{n} open doubts}'
	String open({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} open doubt',
		other: '${n} open doubts',
	);

	/// en: '(one) {{n} place} (other) {{n} places}'
	String places({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} place',
		other: '${n} places',
	);

	/// en: '{doubts}.'
	String count({required Object doubts}) => '${doubts}.';

	/// en: '{doubts}, in {places}.'
	String inPlaces({required Object doubts, required Object places}) => '${doubts}, in ${places}.';

	/// en: '(one) {{doubts}, in {places}. The most: {n} student in {className} on {where}.} (other) {{doubts}, in {places}. The most: {n} students in {className} on {where}.}'
	String mostIn({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${doubts}, in ${places}. The most: ${n} student in ${className} on ${where}.',
		other: '${doubts}, in ${places}. The most: ${n} students in ${className} on ${where}.',
	);

	/// en: 'Grouped by class and assignment question.'
	String get explainer => 'Grouped by class and assignment question.';

	/// en: 'Hear it'
	String get hear => 'Hear it';
}

// Path: doubts.toasts
class Translations$doubts$toasts$en {
	Translations$doubts$toasts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sent. {name} sees it in their doubts'
	String sent({required Object name}) => 'Sent. ${name} sees it in their doubts';

	/// en: '{name} sees your reply in their doubts'
	String replied({required Object name}) => '${name} sees your reply in their doubts';

	/// en: 'Marked for class. {name} gets a note that you’ll go over it'
	String markedOne({required Object name}) => 'Marked for class. ${name} gets a note that you’ll go over it';

	/// en: '(one) {Marked for class. The {n} student gets a note that you’ll go over it} (other) {Marked for class. The {n} students get a note that you’ll go over it}'
	String markedMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Marked for class. The ${n} student gets a note that you’ll go over it',
		other: 'Marked for class. The ${n} students get a note that you’ll go over it',
	);

	/// en: 'Sent. {name} sees your reply in their doubts'
	String groupSentOne({required Object name}) => 'Sent. ${name} sees your reply in their doubts';

	/// en: '(one) {Sent. {n} student sees your reply in their doubts} (other) {Sent. {n} students see your reply in their doubts}'
	String groupSentMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Sent. ${n} student sees your reply in their doubts',
		other: 'Sent. ${n} students see your reply in their doubts',
	);
}

// Path: errors.api
class Translations$errors$api$en {
	Translations$errors$api$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't reach Tarklo. Check your connection and try again.'
	String get offline => 'Couldn\'t reach Tarklo. Check your connection and try again.';

	/// en: 'Tarklo ran into a problem. Please try again in a moment.'
	String get server => 'Tarklo ran into a problem. Please try again in a moment.';

	/// en: 'Something went wrong. Please try again.'
	String get failed => 'Something went wrong. Please try again.';

	/// en: 'Request cancelled.'
	String get cancelled => 'Request cancelled.';

	/// en: 'Request failed'
	String get requestFailed => 'Request failed';
}

// Path: errors.auth
class Translations$errors$auth$en {
	Translations$errors$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Failed to register.'
	String get register => 'Failed to register.';

	/// en: 'Failed to sign in.'
	String get signIn => 'Failed to sign in.';

	/// en: 'Failed to sign in with Google.'
	String get google => 'Failed to sign in with Google.';

	/// en: 'Google sign-in did not return an ID token.'
	String get googleToken => 'Google sign-in did not return an ID token.';

	/// en: 'Failed to refresh session.'
	String get refresh => 'Failed to refresh session.';

	/// en: 'Missing refresh token.'
	String get noRefreshToken => 'Missing refresh token.';

	/// en: 'Failed to fetch current user.'
	String get me => 'Failed to fetch current user.';

	/// en: 'Failed to create user.'
	String get createUser => 'Failed to create user.';

	/// en: 'Failed to fetch user.'
	String get getUser => 'Failed to fetch user.';

	/// en: 'Failed to delete user.'
	String get deleteUser => 'Failed to delete user.';

	/// en: 'Failed to fetch users.'
	String get getUsers => 'Failed to fetch users.';

	/// en: 'Failed to update user.'
	String get updateUser => 'Failed to update user.';

	/// en: 'The password provided is too weak.'
	String get weakPassword => 'The password provided is too weak.';

	/// en: 'The account already exists for that email.'
	String get emailInUse => 'The account already exists for that email.';

	/// en: 'No user found for that email.'
	String get userNotFound => 'No user found for that email.';

	/// en: 'Wrong password provided for that user.'
	String get wrongPassword => 'Wrong password provided for that user.';

	/// en: 'The email address is not valid.'
	String get invalidEmail => 'The email address is not valid.';

	/// en: 'The user account has been disabled.'
	String get userDisabled => 'The user account has been disabled.';

	/// en: 'Too many requests. Try again later.'
	String get tooManyRequests => 'Too many requests. Try again later.';

	/// en: 'Signing in with Email and Password is not enabled.'
	String get notEnabled => 'Signing in with Email and Password is not enabled.';

	/// en: 'The supplied account is malformed or has expired.'
	String get invalidCredential => 'The supplied account is malformed or has expired.';

	/// en: 'An unknown error occurred.'
	String get unknown => 'An unknown error occurred.';

	/// en: 'An unexpected error occurred during sign up'
	String get signUpUnexpected => 'An unexpected error occurred during sign up';

	/// en: 'An unexpected error occurred during sign in'
	String get signInUnexpected => 'An unexpected error occurred during sign in';

	/// en: 'An unexpected error occurred while sending password reset email'
	String get resetUnexpected => 'An unexpected error occurred while sending password reset email';

	/// en: 'An error occurred while signing out'
	String get signOutFailed => 'An error occurred while signing out';
}

// Path: folio.approval
class Translations$folio$approval$en {
	Translations$folio$approval$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Waiting for your approval'
	String get waiting => 'Waiting for your approval';

	/// en: 'Folio hasn't changed anything. Approve it here after the call.'
	String get afterCall => 'Folio hasn\'t changed anything. Approve it here after the call.';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Rejected'
	String get rejected => 'Rejected';

	/// en: 'Approve'
	String get approve => 'Approve';

	/// en: 'Reject'
	String get reject => 'Reject';

	/// en: 'Doing it…'
	String get approving => 'Doing it…';

	/// en: 'That didn't work. Try again.'
	String get failed => 'That didn\'t work. Try again.';

	/// en: '(one) {{n} change to approve} (other) {{n} changes to approve}'
	String pendingTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} change to approve',
		other: '${n} changes to approve',
	);
}

// Path: folio.card
class Translations$folio$card$en {
	Translations$folio$card$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save to a bank'
	String get saveToBank => 'Save to a bank';

	/// en: 'Add to a paper'
	String get addToPaper => 'Add to a paper';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Report'
	String get report => 'Report';

	/// en: 'Make practice sets for both'
	String get practiceBoth => 'Make practice sets for both';

	/// en: 'Make practice sets'
	String get practice => 'Make practice sets';

	/// en: '(one) {{value} mark} (other) {{value} marks}'
	String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} mark',
		other: '${value} marks',
	);

	late final Translations$folio$card$types$en types = Translations$folio$card$types$en.internal(_root);
	late final Translations$folio$card$difficulty$en difficulty = Translations$folio$card$difficulty$en.internal(_root);
}

// Path: folio.chats
class Translations$folio$chats$en {
	Translations$folio$chats$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New chat'
	String get newChat => 'New chat';

	/// en: 'Search chats'
	String get search => 'Search chats';

	/// en: 'Loading your chats…'
	String get loading => 'Loading your chats…';

	/// en: 'No chats match “{q}”.'
	String noMatchTitle({required Object q}) => 'No chats match “${q}”.';

	/// en: 'Try other words from the title or the messages.'
	String get noMatchBody => 'Try other words from the title or the messages.';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en: 'No chats yet.'
	String get emptyTitle => 'No chats yet.';

	/// en: 'Ask Folio something and the chat lands here.'
	String get emptyBody => 'Ask Folio something and the chat lands here.';

	/// en: 'Chat deleted'
	String get deleted => 'Chat deleted';

	/// en: 'No messages yet'
	String get noMessages => 'No messages yet';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'More for {title}'
	String moreFor({required Object title}) => 'More for ${title}';

	/// en: '{title}, open'
	String rowOpen({required Object title}) => '${title}, open';

	/// en: 'Chat title'
	String get titleHint => 'Chat title';

	late final Translations$folio$chats$groups$en groups = Translations$folio$chats$groups$en.internal(_root);
}

// Path: folio.composer
class Translations$folio$composer$en {
	Translations$folio$composer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add context'
	String get addContext => 'Add context';

	/// en: 'Ask Folio, or attach a class, student or file'
	String get hint => 'Ask Folio, or attach a class, student or file';

	/// en: 'Folio drafts; you decide. Nothing goes to students until you send it.'
	String get disclaimer => 'Folio drafts; you decide. Nothing goes to students until you send it.';

	/// en: 'Stop'
	String get stop => 'Stop';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Stop waiting for Folio'
	String get stopTip => 'Stop waiting for Folio';

	/// en: 'Send (Enter)'
	String get sendTip => 'Send (Enter)';

	/// en: 'Talk to Folio'
	String get talk => 'Talk to Folio';
}

// Path: folio.context
class Translations$folio$context$en {
	Translations$folio$context$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What Folio is using'
	String get title => 'What Folio is using';

	/// en: 'Context for this chat. Remove anything that doesn't belong.'
	String get sub => 'Context for this chat. Remove anything that doesn\'t belong.';

	/// en: 'Nothing yet. Use + in the message box to add a class, student, assignment or file.'
	String get empty => 'Nothing yet. Use + in the message box to add a class, student, assignment or file.';

	/// en: 'Remove {label}'
	String remove({required Object label}) => 'Remove ${label}';

	/// en: '{label} removed from this chat'
	String removed({required Object label}) => '${label} removed from this chat';

	/// en: 'Folio only sees your classes, banks and the documents here.'
	String get onlySees => 'Folio only sees your classes, banks and the documents here.';

	/// en: '{label}, added'
	String added({required Object label}) => '${label}, added';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';
}

// Path: folio.docs
class Translations$folio$docs$en {
	Translations$folio$docs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your documents'
	String get title => 'Your documents';

	/// en: 'Upload'
	String get upload => 'Upload';

	/// en: 'Uploading…'
	String get uploading => 'Uploading…';

	/// en: 'Folio reads these and cites the page it used.'
	String get sub => 'Folio reads these and cites the page it used.';

	/// en: 'No documents yet.'
	String get emptyTitle => 'No documents yet.';

	/// en: 'Upload a syllabus, a chapter or a worksheet for Folio to read.'
	String get emptyBody => 'Upload a syllabus, a chapter or a worksheet for Folio to read.';

	/// en: 'Delete this document?'
	String get deleteTitle => 'Delete this document?';

	/// en: '{name} leaves your documents, and Folio stops using it. Chats that cited it keep their text.'
	String deleteBody({required Object name}) => '${name} leaves your documents, and Folio stops using it. Chats that cited it keep their text.';

	/// en: 'Delete document'
	String get deleteConfirm => 'Delete document';

	/// en: 'Delete {name}'
	String delete({required Object name}) => 'Delete ${name}';

	/// en: '(one) {{n} page} (other) {{n} pages}'
	String pages({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} page',
		other: '${n} pages',
	);

	late final Translations$folio$docs$status$en status = Translations$folio$docs$status$en.internal(_root);
}

// Path: folio.errors
class Translations$folio$errors$en {
	Translations$folio$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your chats. Check your connection and try again.'
	String get chatsLoad => 'Couldn\'t load your chats. Check your connection and try again.';

	/// en: 'Couldn't open this chat. Check your connection and try again.'
	String get threadLoad => 'Couldn\'t open this chat. Check your connection and try again.';

	/// en: 'This chat isn't here any more. It may have been deleted.'
	String get chatMissing => 'This chat isn\'t here any more. It may have been deleted.';

	/// en: 'Couldn't send your message. Check your connection and try again.'
	String get send => 'Couldn\'t send your message. Check your connection and try again.';

	/// en: 'Couldn't update what Folio is using. Check your connection and try again.'
	String get contextSave => 'Couldn\'t update what Folio is using. Check your connection and try again.';

	/// en: 'Couldn't rename the chat. Check your connection and try again.'
	String get rename => 'Couldn\'t rename the chat. Check your connection and try again.';

	/// en: 'Couldn't delete the chat. Check your connection and try again.'
	String get delete => 'Couldn\'t delete the chat. Check your connection and try again.';

	/// en: 'Couldn't load your documents. Check your connection and try again.'
	String get docsLoad => 'Couldn\'t load your documents. Check your connection and try again.';

	/// en: 'Couldn't load your classes. Check your connection and try again.'
	String get classesLoad => 'Couldn\'t load your classes. Check your connection and try again.';

	/// en: 'Couldn't load the students. Check your connection and try again.'
	String get studentsLoad => 'Couldn\'t load the students. Check your connection and try again.';

	/// en: 'Couldn't load the assignments. Check your connection and try again.'
	String get assignmentsLoad => 'Couldn\'t load the assignments. Check your connection and try again.';

	/// en: 'Couldn't upload {name}. Check your connection and try again.'
	String upload({required Object name}) => 'Couldn\'t upload ${name}. Check your connection and try again.';

	/// en: 'Couldn't delete {name}. Check your connection and try again.'
	String deleteDoc({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.';
}

// Path: folio.format
class Translations$folio$format$en {
	Translations$folio$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$folio$format$due$en due = Translations$folio$format$due$en.internal(_root);
}

// Path: folio.greeting
class Translations$folio$greeting$en {
	Translations$folio$greeting$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What shall we work on?'
	String get title => 'What shall we work on?';

	/// en: 'What shall we work on, {name}?'
	String titleNamed({required Object name}) => 'What shall we work on, ${name}?';

	/// en: 'Ask anything about your classes, or start with one of these.'
	String get sub => 'Ask anything about your classes, or start with one of these.';

	late final Translations$folio$greeting$suggest$en suggest = Translations$folio$greeting$suggest$en.internal(_root);
}

// Path: folio.page
class Translations$folio$page$en {
	Translations$folio$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Upload a document for Folio'
	String get uploadDialog => 'Upload a document for Folio';

	/// en: 'Couldn't open that file. Try another one.'
	String get openFailed => 'Couldn\'t open that file. Try another one.';

	/// en: '{name} uploaded'
	String uploaded({required Object name}) => '${name} uploaded';

	/// en: '{name} uploaded and added to this chat'
	String uploadedToChat({required Object name}) => '${name} uploaded and added to this chat';

	/// en: 'Context and documents'
	String get contextTitle => 'Context and documents';

	/// en: 'What Folio uses for this chat'
	String get contextSub => 'What Folio uses for this chat';

	/// en: 'Context and documents'
	String get contextLabel => 'Context and documents';

	/// en: 'Context and documents, {n} in use'
	String contextLabelUsed({required Object n}) => 'Context and documents, ${n} in use';

	/// en: 'Context'
	String get contextButton => 'Context';

	/// en: 'Context · {n}'
	String contextButtonUsed({required Object n}) => 'Context · ${n}';

	/// en: 'Chats'
	String get chats => 'Chats';

	/// en: 'Close chats'
	String get closeChats => 'Close chats';

	/// en: 'Chats: {title}'
	String chatsTitle({required Object title}) => 'Chats: ${title}';
}

// Path: folio.picker
class Translations$folio$picker$en {
	Translations$folio$picker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A class'
	String get aClass => 'A class';

	/// en: 'A student'
	String get aStudent => 'A student';

	/// en: 'An assignment'
	String get anAssignment => 'An assignment';

	/// en: 'A document'
	String get aDocument => 'A document';

	/// en: 'A student · pick their class'
	String get pickClassForStudent => 'A student · pick their class';

	/// en: 'An assignment · pick the class'
	String get pickClassForAssignment => 'An assignment · pick the class';

	/// en: 'Pick a class'
	String get pickClass => 'Pick a class';

	/// en: 'No classes yet. Make one in Classes.'
	String get noClasses => 'No classes yet. Make one in Classes.';

	/// en: 'Students in {name}'
	String studentsIn({required Object name}) => 'Students in ${name}';

	/// en: 'No students in {name} yet.'
	String noStudents({required Object name}) => 'No students in ${name} yet.';

	/// en: 'Roll no {rollNo}'
	String rollNo({required Object rollNo}) => 'Roll no ${rollNo}';

	/// en: 'Assignments in {name}'
	String assignmentsIn({required Object name}) => 'Assignments in ${name}';

	/// en: 'No assignments in {name} yet.'
	String noAssignments({required Object name}) => 'No assignments in ${name} yet.';

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Your documents'
	String get documents => 'Your documents';

	/// en: 'No documents yet.'
	String get noDocuments => 'No documents yet.';

	/// en: 'Upload a file'
	String get uploadFile => 'Upload a file';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: '(one) {{n} student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student',
		other: '${n} students',
	);
}

// Path: folio.status
class Translations$folio$status$en {
	Translations$folio$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ready'
	String get ready => 'Ready';

	/// en: 'Reading your message'
	String get reading => 'Reading your message';

	/// en: 'Writing'
	String get writing => 'Writing';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Not connected yet'
	String get notConnected => 'Not connected yet';
}

// Path: folio.thread
class Translations$folio$thread$en {
	Translations$folio$thread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Opening the chat…'
	String get opening => 'Opening the chat…';

	/// en: 'This chat isn't here any more.'
	String get missingTitle => 'This chat isn\'t here any more.';

	/// en: 'It may have been deleted.'
	String get missingBody => 'It may have been deleted.';

	/// en: 'Start a new chat'
	String get startNew => 'Start a new chat';

	/// en: 'Nothing here yet.'
	String get emptyTitle => 'Nothing here yet.';

	/// en: 'Ask Folio something below. Add a class, student or file with + so it knows what you mean.'
	String get emptyBody => 'Ask Folio something below. Add a class, student or file with + so it knows what you mean.';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Stopped. Folio won’t answer this one.'
	String get stoppedMine => 'Stopped. Folio won’t answer this one.';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Copied'
	String get copied => 'Copied';

	/// en: 'Source: {label}'
	String source({required Object label}) => 'Source: ${label}';

	/// en: 'Source: {label}. Show the document'
	String sourceOpen({required Object label}) => 'Source: ${label}. Show the document';

	/// en: 'Hide how Folio did it'
	String get hideSteps => 'Hide how Folio did it';

	/// en: 'Show how Folio did it'
	String get showSteps => 'Show how Folio did it';

	/// en: 'How Folio did it · {steps}'
	String stepsHeader({required Object steps}) => 'How Folio did it · ${steps}';

	/// en: '(one) {{n} step} (other) {{n} steps}'
	String steps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} step',
		other: '${n} steps',
	);

	/// en: 'Folio is reading your message'
	String get readingNote => 'Folio is reading your message';

	/// en: 'Stopped. Folio may still finish this in the background; reopen the chat to see it.'
	String get stoppedNote => 'Stopped. Folio may still finish this in the background; reopen the chat to see it.';

	/// en: 'The connection dropped before Folio finished. Reopen the chat in a moment to see the full reply.'
	String get cutOffNote => 'The connection dropped before Folio finished. Reopen the chat in a moment to see the full reply.';

	/// en: 'Folio couldn't finish this reply. Please ask again.'
	String get failed => 'Folio couldn\'t finish this reply. Please ask again.';
}

// Path: folioVoice.examples
class Translations$folioVoice$examples$en {
	Translations$folioVoice$examples$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$folioVoice$examples$test$en test = Translations$folioVoice$examples$test$en.internal(_root);
	late final Translations$folioVoice$examples$attendance$en attendance = Translations$folioVoice$examples$attendance$en.internal(_root);
	late final Translations$folioVoice$examples$remind$en remind = Translations$folioVoice$examples$remind$en.internal(_root);
	late final Translations$folioVoice$examples$report$en report = Translations$folioVoice$examples$report$en.internal(_root);
	late final Translations$folioVoice$examples$doubts$en doubts = Translations$folioVoice$examples$doubts$en.internal(_root);
}

// Path: folioVoice.intro
class Translations$folioVoice$intro$en {
	Translations$folioVoice$intro$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Talk to Folio in Hindi, Hinglish or English'
	String get title => 'Talk to Folio in Hindi, Hinglish or English';

	/// en: 'Say what you need: set a test, take attendance, remind students who haven’t handed in, or ask how a class is doing. Your words appear here as Folio hears them, and Folio’s answers under them.'
	String get body => 'Say what you need: set a test, take attendance, remind students who haven’t handed in, or ask how a class is doing. Your words appear here as Folio hears them, and Folio’s answers under them.';

	/// en: 'If you say'
	String get ifYouSay => 'If you say';

	/// en: 'Changes something'
	String get changes => 'Changes something';

	/// en: 'Read only'
	String get readOnly => 'Read only';

	/// en: 'This explains what Folio will do. Tap the mic and say it; nothing has been done yet.'
	String get explains => 'This explains what Folio will do. Tap the mic and say it; nothing has been done yet.';

	/// en: 'Try saying'
	String get trySaying => 'Try saying';
}

// Path: folioVoice.mic
class Translations$folioVoice$mic$en {
	Translations$folioVoice$mic$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'End'
	String get tipEnd => 'End';

	/// en: 'Talk'
	String get tipTalk => 'Talk';

	/// en: 'End the conversation with Folio'
	String get labelEnd => 'End the conversation with Folio';

	/// en: 'Talk to Folio'
	String get labelTalk => 'Talk to Folio';
}

// Path: folioVoice.page
class Translations$folioVoice$page$en {
	Translations$folioVoice$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Talk to Folio'
	String get title => 'Talk to Folio';

	/// en: 'Back to the Folio chat'
	String get back => 'Back to the Folio chat';

	/// en: 'Type instead'
	String get typeInstead => 'Type instead';

	/// en: 'Folio will answer in {language} when you speak it. You can mix languages too.'
	String languageToast({required Object language}) => 'Folio will answer in ${language} when you speak it. You can mix languages too.';

	/// en: 'Folio answers in {language}. Change language'
	String languageLabel({required Object language}) => 'Folio answers in ${language}. Change language';

	/// en: 'Talking to Folio'
	String get chatTitle => 'Talking to Folio';

	/// en: 'Mixed'
	String get mixed => 'Mixed';
}

// Path: folioVoice.readback
class Translations$folioVoice$readback$en {
	Translations$folioVoice$readback$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$folioVoice$readback$rows$en rows = Translations$folioVoice$readback$rows$en.internal(_root);
	late final Translations$folioVoice$readback$pill$en pill = Translations$folioVoice$readback$pill$en.internal(_root);

	/// en: 'Folio will do this once you say yes'
	String get titleLive => 'Folio will do this once you say yes';

	/// en: 'Before any change, Folio reads it back'
	String get titleIdle => 'Before any change, Folio reads it back';

	/// en: 'Haan, go ahead'
	String get yes => 'Haan, go ahead';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Or say “haan” or “nahi”'
	String get orSay => 'Or say “haan” or “nahi”';

	/// en: 'Nothing changes until you say yes. Questions that only read, like how a class is doing, get an answer and no card.'
	String get note => 'Nothing changes until you say yes. Questions that only read, like how a class is doing, get an answer and no card.';

	/// en: 'View what Folio made'
	String get view => 'View what Folio made';

	/// en: 'What Folio made'
	String get viewTitle => 'What Folio made';

	/// en: 'Look it over. Nothing is saved until you say yes.'
	String get viewSub => 'Look it over. Nothing is saved until you say yes.';
}

// Path: folioVoice.side
class Translations$folioVoice$side$en {
	Translations$folioVoice$side$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Response time'
	String get responseTitle => 'Response time';

	/// en: 'From when you stop speaking to Folio’s first word.'
	String get responseSub => 'From when you stop speaking to Folio’s first word.';

	/// en: 'Last turn'
	String get lastTurn => 'Last turn';

	/// en: 'Median'
	String get median => 'Median';

	/// en: 'A bar for each turn appears here.'
	String get bars => 'A bar for each turn appears here.';

	/// en: 'What Folio did'
	String get didTitle => 'What Folio did';

	/// en: 'Every step Folio took, as it happened.'
	String get didSub => 'Every step Folio took, as it happened.';

	/// en: 'Steps appear here as Folio works.'
	String get stepsEmptyTitle => 'Steps appear here as Folio works.';

	/// en: 'Each step shows its time. Changes wait for your yes.'
	String get stepsEmptyBody => 'Each step shows its time. Changes wait for your yes.';

	/// en: 'Changes wait for your yes. Folio only sees your classes and banks.'
	String get foot => 'Changes wait for your yes. Folio only sees your classes and banks.';
}

// Path: folioVoice.stage
class Translations$folioVoice$stage$en {
	Translations$folioVoice$stage$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio can't listen right now: the Folio service didn't answer. Try again in a moment, or type to Folio in the chat.'
	String get unavailable => 'Folio can\'t listen right now: the Folio service didn\'t answer. Try again in a moment, or type to Folio in the chat.';

	/// en: 'Folio needs your microphone. Allow it in the browser’s address bar, then tap the mic again.'
	String get noMic => 'Folio needs your microphone. Allow it in the browser’s address bar, then tap the mic again.';

	/// en: 'Talking to Folio works in Chrome on a computer for now. On this device, type to Folio in the chat.'
	String get unsupported => 'Talking to Folio works in Chrome on a computer for now. On this device, type to Folio in the chat.';

	late final Translations$folioVoice$stage$hint$en hint = Translations$folioVoice$stage$hint$en.internal(_root);
	late final Translations$folioVoice$stage$head$en head = Translations$folioVoice$stage$head$en.internal(_root);

	/// en: 'You'
	String get you => 'You';
}

// Path: home.doubts
class Translations$home$doubts$en {
	Translations$home$doubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doubts from Doodle'
	String get overline => 'Doubts from Doodle';

	/// en: 'When Doodle can't settle a student's question with hints, the doubt comes to you here.'
	String get empty => 'When Doodle can\'t settle a student\'s question with hints, the doubt comes to you here.';

	/// en: 'Open Doubts'
	String get open => 'Open Doubts';

	/// en: 'Open {name}'s doubts'
	String faceLabel({required Object name}) => 'Open ${name}\'s doubts';

	late final Translations$home$doubts$headline$en headline = Translations$home$doubts$headline$en.internal(_root);
	late final Translations$home$doubts$meter$en meter = Translations$home$doubts$meter$en.internal(_root);
}

// Path: home.firstClass
class Translations$home$firstClass$en {
	Translations$home$firstClass$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Getting started'
	String get overline => 'Getting started';

	/// en: 'Start with your first class.'
	String get title => 'Start with your first class.';

	/// en: 'Create a class and share its join code. Once your students hand work in, today's marking, tomorrow's timetable and who needs a hand all show up here.'
	String get body => 'Create a class and share its join code. Once your students hand work in, today\'s marking, tomorrow\'s timetable and who needs a hand all show up here.';

	/// en: 'Create a class'
	String get button => 'Create a class';
}

// Path: home.folio
class Translations$home$folio$en {
	Translations$home$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What should we make tonight?'
	String get questionTonight => 'What should we make tonight?';

	/// en: 'What should we make today?'
	String get questionToday => 'What should we make today?';

	/// en: 'Open Folio'
	String get open => 'Open Folio';

	/// en: 'Ask Folio: {label}'
	String ask({required Object label}) => 'Ask Folio: ${label}';

	/// en: 'Ask, or attach a student, paper or file'
	String get hint => 'Ask, or attach a student, paper or file';

	/// en: 'Send to Folio'
	String get send => 'Send to Folio';

	late final Translations$home$folio$suggest$en suggest = Translations$home$folio$suggest$en.internal(_root);
}

// Path: home.format
class Translations$home$format$en {
	Translations$home$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$home$format$about$en about = Translations$home$format$about$en.internal(_root);
	late final Translations$home$format$duration$en duration = Translations$home$format$duration$en.internal(_root);
}

// Path: home.givenBack
class Translations$home$givenBack$en {
	Translations$home$givenBack$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Given back this week'
	String get overline => 'Given back this week';

	/// en: 'Objective answers are marked for you as they come in. The time adds up here.'
	String get none => 'Objective answers are marked for you as they come in. The time adds up here.';

	/// en: '(one) {One whole evening, from {n} answer marked for you.} (other) {One whole evening, from {n} answers marked for you.}'
	String evening({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'One whole evening, from ${n} answer marked for you.',
		other: 'One whole evening, from ${n} answers marked for you.',
	);

	/// en: '(one) {From {n} answer marked for you.} (other) {From {n} answers marked for you.}'
	String from({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'From ${n} answer marked for you.',
		other: 'From ${n} answers marked for you.',
	);

	/// en: 'Answers marked for you each day: {summary}'
	String chart({required Object summary}) => 'Answers marked for you each day: ${summary}';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'today'
	String get todayLower => 'today';

	/// en: '(one) {{day} · {n} answer marked for you} (other) {{day} · {n} answers marked for you}'
	String tip({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${day} · ${n} answer marked for you',
		other: '${day} · ${n} answers marked for you',
	);

	List<String> get letters => [
		'M',
		'T',
		'W',
		'T',
		'F',
		'S',
		'S',
	];
}

// Path: home.greeting
class Translations$home$greeting$en {
	Translations$home$greeting$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Morning'
	String get morning => 'Morning';

	/// en: 'Afternoon'
	String get afternoon => 'Afternoon';

	/// en: 'Evening'
	String get evening => 'Evening';

	/// en: '{part}, {name}.'
	String named({required Object part, required Object name}) => '${part}, ${name}.';

	/// en: '{part}.'
	String plain({required Object part}) => '${part}.';

	late final Translations$home$greeting$deskSetup$en deskSetup = Translations$home$greeting$deskSetup$en.internal(_root);
	late final Translations$home$greeting$deskClear$en deskClear = Translations$home$greeting$deskClear$en.internal(_root);
	late final Translations$home$greeting$deskBusy$en deskBusy = Translations$home$greeting$deskBusy$en.internal(_root);
}

// Path: home.nextUp
class Translations$home$nextUp$en {
	Translations$home$nextUp$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Up next'
	String get overline => 'Up next';

	/// en: 'Up next · {about}'
	String overlineAbout({required Object about}) => 'Up next · ${about}';

	/// en: '(one) {Mark {n} written answer} (other) {Mark {n} written answers}'
	String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Mark ${n} written answer',
		other: 'Mark ${n} written answers',
	);

	/// en: '(one) {Mark {n} hand-in} (other) {Mark {n} hand-ins}'
	String markHandIns({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Mark ${n} hand-in',
		other: 'Mark ${n} hand-ins',
	);

	/// en: '(one) {{n} hand-in is waiting for you.} (other) {{n} hand-ins are waiting for you.}'
	String waiting({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} hand-in is waiting for you.',
		other: '${n} hand-ins are waiting for you.',
	);

	/// en: 'Start marking'
	String get start => 'Start marking';

	/// en: 'Later'
	String get later => 'Later';

	/// en: 'Nothing to mark.'
	String get nothingTitle => 'Nothing to mark.';

	/// en: 'Every hand-in that's due has been marked. New ones land here once they're due.'
	String get nothingBody => 'Every hand-in that\'s due has been marked. New ones land here once they\'re due.';

	/// en: 'Set new work'
	String get setNew => 'Set new work';
}

// Path: home.page
class Translations$home$page$en {
	Translations$home$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Getting your day ready…'
	String get loading => 'Getting your day ready…';

	/// en: 'Couldn't load your day. Check your connection and try again.'
	String get loadFailed => 'Couldn\'t load your day. Check your connection and try again.';

	/// en: 'Moved to later. It's back next time you open Today.'
	String get later => 'Moved to later. It\'s back next time you open Today.';
}

// Path: home.progress
class Translations$home$progress$en {
	Translations$home$progress$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing on today'
	String get nothingTitle => 'Nothing on today';

	/// en: 'No marking or classes waiting. The evening is yours.'
	String get nothingLine => 'No marking or classes waiting. The evening is yours.';

	/// en: '{done} of {total} done today'
	String doneToday({required Object done, required Object total}) => '${done} of ${total} done today';

	/// en: 'Nothing else is waiting. The evening is yours.'
	String get allDone => 'Nothing else is waiting. The evening is yours.';

	/// en: '{left} Then the evening is yours.'
	String thenEvening({required Object left}) => '${left} Then the evening is yours.';

	late final Translations$home$progress$left$en left = Translations$home$progress$left$en.internal(_root);
}

// Path: home.tomorrow
class Translations$home$tomorrow$en {
	Translations$home$tomorrow$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tomorrow · {date}'
	String overline({required Object date}) => 'Tomorrow · ${date}';

	/// en: 'Nothing on the timetable. Add a session from a class when you plan one.'
	String get empty => 'Nothing on the timetable. Add a session from a class when you plan one.';

	/// en: 'Open classes'
	String get openClasses => 'Open classes';

	/// en: '{n} more in Classes'
	String more({required Object n}) => '${n} more in Classes';

	/// en: '{time}, {label}, {title}. Open the class'
	String rowLabel({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. Open the class';

	/// en: '{time}, {label}, {title}, {material} ready. Open the class'
	String rowLabelReady({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} ready. Open the class';

	late final Translations$home$tomorrow$headline$en headline = Translations$home$tomorrow$headline$en.internal(_root);
}

// Path: landing.ais
class Translations$landing$ais$en {
	Translations$landing$ais$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Two AIs, one classroom'
	String get overline => 'Two AIs, one classroom';

	/// en: 'Folio works with the teacher. Doodle sits with the student.'
	String get title => 'Folio works with the teacher. Doodle sits with the student.';

	/// en: 'They never swap places. Folio drafts and the teacher decides. Doodle hints and the student works it out.'
	String get lede => 'They never swap places. Folio drafts and the teacher decides. Doodle hints and the student works it out.';

	/// en: 'Your sharp colleague in the staff room'
	String get folioTag => 'Your sharp colleague in the staff room';

	List<String> get folioPoints => [
		'Builds a paper from your question bank in minutes',
		'Makes fresh variants of any question, with the changes marked',
		'Drafts marks and feedback. You check, tweak and release',
		'Writes report cards from the term’s real work',
	];

	/// en: 'A patient older classmate, any time'
	String get doodleTag => 'A patient older classmate, any time';

	List<String> get doodlePoints => [
		'Gives a hint before it ever gives an answer',
		'Asks what you tried, and starts from what you got right',
		'Goes one step at a time, at your pace',
		'Explains in the language you think in',
	];
}

// Path: landing.audience
class Translations$landing$audience$en {
	Translations$landing$audience$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'I'm a teacher'
	String get teacher => 'I\'m a teacher';

	/// en: 'I'm a student'
	String get student => 'I\'m a student';
}

// Path: landing.bento
class Translations$landing$bento$en {
	Translations$landing$bento$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$landing$bento$banks$en banks = Translations$landing$bento$banks$en.internal(_root);
	late final Translations$landing$bento$variants$en variants = Translations$landing$bento$variants$en.internal(_root);
	late final Translations$landing$bento$marking$en marking = Translations$landing$bento$marking$en.internal(_root);
	late final Translations$landing$bento$reports$en reports = Translations$landing$bento$reports$en.internal(_root);
	late final Translations$landing$bento$plans$en plans = Translations$landing$bento$plans$en.internal(_root);
}

// Path: landing.chats
class Translations$landing$chats$en {
	Translations$landing$chats$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$landing$chats$folio$en folio = Translations$landing$chats$folio$en.internal(_root);
	late final Translations$landing$chats$doodle$en doodle = Translations$landing$chats$doodle$en.internal(_root);
}

// Path: landing.closing
class Translations$landing$closing$en {
	Translations$landing$closing$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Give your evenings back.'
	String get title => 'Give your evenings back.';

	/// en: 'Set up your first class in a few minutes. Bring your own questions, or start with Folio.'
	String get lede => 'Set up your first class in a few minutes. Bring your own questions, or start with Folio.';

	/// en: 'Get started'
	String get getStarted => 'Get started';

	/// en: 'Sign in'
	String get signIn => 'Sign in';
}

// Path: landing.desk
class Translations$landing$desk$en {
	Translations$landing$desk$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$landing$desk$sheet$en sheet = Translations$landing$desk$sheet$en.internal(_root);
	late final Translations$landing$desk$progress$en progress = Translations$landing$desk$progress$en.internal(_root);
	late final Translations$landing$desk$folio$en folio = Translations$landing$desk$folio$en.internal(_root);
	late final Translations$landing$desk$doodle$en doodle = Translations$landing$desk$doodle$en.internal(_root);
}

// Path: landing.features
class Translations$landing$features$en {
	Translations$landing$features$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What it does'
	String get overline => 'What it does';

	/// en: 'Everything between the lesson and the report card.'
	String get title => 'Everything between the lesson and the report card.';
}

// Path: landing.footer
class Translations$landing$footer$en {
	Translations$landing$footer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teaching is more than paperwork. Tarklo, read as तर्क लो: reason it out.'
	String get line => 'Teaching is more than paperwork. Tarklo, read as तर्क लो: reason it out.';

	/// en: 'Made for teachers and students'
	String get madeFor => 'Made for teachers and students';

	/// en: 'Product'
	String get productTitle => 'Product';

	/// en: 'Folio for teachers'
	String get folio => 'Folio for teachers';

	/// en: 'Doodle for students'
	String get doodle => 'Doodle for students';

	/// en: 'What it does'
	String get features => 'What it does';

	/// en: 'How it works'
	String get how => 'How it works';

	/// en: 'Coming soon'
	String get comingSoon => 'Coming soon';

	late final Translations$landing$footer$company$en company = Translations$landing$footer$company$en.internal(_root);
	late final Translations$landing$footer$help$en help = Translations$landing$footer$help$en.internal(_root);
}

// Path: landing.hero
class Translations$landing$hero$en {
	Translations$landing$hero$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Meet Folio and Doodle'
	String get badge => 'Meet Folio and Doodle';

	/// en: 'One classroom for teachers and students'
	String get eyebrow => 'One classroom for teachers and students';

	/// en: 'Teaching is more than '
	String get headlineLead => 'Teaching is more than ';

	/// en: 'paperwork.'
	String get headlineMark => 'paperwork.';

	/// en: ''
	String get headlineTail => '';

	/// en: 'Tarklo makes the papers, drafts the marking and writes the reports, so teachers get their evenings back. Students get a patient tutor that helps them reason it out, one step at a time.'
	String get lede => 'Tarklo makes the papers, drafts the marking and writes the reports, so teachers get their evenings back. Students get a patient tutor that helps them reason it out, one step at a time.';

	/// en: 'Get started'
	String get getStarted => 'Get started';

	/// en: 'See how it works'
	String get seeHow => 'See how it works';

	List<String> get claims => [
		'Free to start',
		'English, हिन्दी, मराठी, தமிழ்',
		'Web, Android and iOS',
	];
}

// Path: landing.how
class Translations$landing$how$en {
	Translations$landing$how$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How it works'
	String get overline => 'How it works';

	/// en: 'Make it. Mark it. Watch them grow.'
	String get title => 'Make it. Mark it. Watch them grow.';

	List<dynamic> get steps => [
		Translations$landing$how$steps$0$en.internal(_root),
		Translations$landing$how$steps$1$en.internal(_root),
		Translations$landing$how$steps$2$en.internal(_root),
	];
}

// Path: landing.marquee
class Translations$landing$marquee$en {
	Translations$landing$marquee$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get jobs => [
		'Question papers',
		'Fresh variants',
		'Marking and feedback',
		'Report cards',
		'Attendance',
		'Lesson plans',
		'Question banks',
		'One-to-one tutoring',
	];
}

// Path: landing.nav
class Translations$landing$nav$en {
	Translations$landing$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$landing$nav$sections$en sections = Translations$landing$nav$sections$en.internal(_root);

	/// en: 'Get started'
	String get getStarted => 'Get started';

	/// en: 'Sign in'
	String get signIn => 'Sign in';

	/// en: 'Open menu'
	String get openMenu => 'Open menu';

	/// en: 'Close menu'
	String get closeMenu => 'Close menu';

	/// en: 'Tarklo home'
	String get home => 'Tarklo home';

	/// en: 'Language'
	String get language => 'Language';
}

// Path: landing.studentDemo
class Translations$landing$studentDemo$en {
	Translations$landing$studentDemo$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Physics · Question 4 of 10'
	String get place => 'Physics · Question 4 of 10';

	/// en: 'About 3 min'
	String get time => 'About 3 min';

	/// en: 'A wire has resistance {resistance} and carries {current}. What is the voltage across it?'
	String question({required Object resistance, required Object current}) => 'A wire has resistance ${resistance} and carries ${current}. What is the voltage across it?';

	late final Translations$landing$studentDemo$reply$en reply = Translations$landing$studentDemo$reply$en.internal(_root);
}

// Path: landing.students
class Translations$landing$students$en {
	Translations$landing$students$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'For students'
	String get overline => 'For students';

	/// en: 'One question at a time. No red badges.'
	String get title => 'One question at a time. No red badges.';

	/// en: 'Student screens stay calm on purpose. Tap an answer to see how Doodle responds.'
	String get lede => 'Student screens stay calm on purpose. Tap an answer to see how Doodle responds.';

	List<String> get points => [
		'One task per screen, with how long it takes',
		'Feedback starts with what went right',
		'“Due Thursday”, never “overdue”',
	];
}

// Path: papers.common
class Translations$papers$common$en {
	Translations$papers$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: papers.counts
class Translations$papers$counts$en {
	Translations$papers$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{value} paper} (other) {{value} papers}'
	String papers({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} paper',
		other: '${value} papers',
	);

	/// en: '(one) {{value} draft} (other) {{value} drafts}'
	String drafts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} draft',
		other: '${value} drafts',
	);

	/// en: '(one) {{value} question} (other) {{value} questions}'
	String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} question',
		other: '${value} questions',
	);

	/// en: '(one) {{value} mark} (other) {{value} marks}'
	String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} mark',
		other: '${value} marks',
	);

	/// en: '(one) {{n} part} (other) {{n} parts}'
	String parts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} part',
		other: '${n} parts',
	);
}

// Path: papers.detail
class Translations$papers$detail$en {
	Translations$papers$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick a paper to see it here.'
	String get pick => 'Pick a paper to see it here.';

	/// en: 'Opening the paper…'
	String get opening => 'Opening the paper…';

	/// en: 'Give to a class'
	String get give => 'Give to a class';

	/// en: 'Delete paper'
	String get delete => 'Delete paper';

	/// en: 'Paper options'
	String get options => 'Paper options';

	/// en: 'Download PDF'
	String get download => 'Download PDF';

	/// en: 'Preparing PDF…'
	String get preparing => 'Preparing PDF…';

	/// en: 'Downloaded'
	String get downloaded => 'Downloaded';
}

// Path: papers.drawer
class Translations$papers$drawer$en {
	Translations$papers$drawer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add questions'
	String get title => 'Add questions';

	/// en: 'Question banks'
	String get banks => 'Question banks';

	/// en: 'Past assignments'
	String get past => 'Past assignments';

	/// en: 'Search questions'
	String get search => 'Search questions';

	/// en: 'Any difficulty'
	String get anyDifficulty => 'Any difficulty';

	/// en: 'Add {questions} · {marks}'
	String addN({required Object questions, required Object marks}) => 'Add ${questions} · ${marks}';

	/// en: 'Loading your banks…'
	String get loadingBanks => 'Loading your banks…';

	/// en: 'No question banks yet.'
	String get bankEmptyTitle => 'No question banks yet.';

	/// en: 'Make a bank and add questions to it, then pick them here.'
	String get bankEmptyBody => 'Make a bank and add questions to it, then pick them here.';

	/// en: 'Open question banks'
	String get openBanks => 'Open question banks';

	/// en: 'All banks'
	String get allBanks => 'All banks';

	/// en: 'All assignments'
	String get allAssignments => 'All assignments';

	/// en: 'All types'
	String get allTypes => 'All types';

	/// en: 'Loading past assignments…'
	String get loadingPast => 'Loading past assignments…';

	/// en: 'No past assignments yet.'
	String get pastEmptyTitle => 'No past assignments yet.';

	/// en: 'Assignments show here once their due date has passed, with how many got each question right.'
	String get pastEmptyBody => 'Assignments show here once their due date has passed, with how many got each question right.';

	/// en: 'No questions match.'
	String get noMatch => 'No questions match.';

	/// en: 'No answers yet'
	String get noAnswers => 'No answers yet';

	/// en: '{pct} got it right'
	String gotRight({required Object pct}) => '${pct} got it right';

	/// en: 'no longer in your banks'
	String get gone => 'no longer in your banks';

	/// en: 'already in this paper'
	String get used => 'already in this paper';
}

// Path: papers.errors
class Translations$papers$errors$en {
	Translations$papers$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Check your connection and try again.'
	String get checkConnection => 'Check your connection and try again.';

	/// en: 'Couldn't load your papers.'
	String get loadPapers => 'Couldn\'t load your papers.';

	/// en: 'Couldn't open this paper.'
	String get openPaper => 'Couldn\'t open this paper.';

	/// en: 'Couldn't create the paper.'
	String get createPaper => 'Couldn\'t create the paper.';

	/// en: 'Couldn't delete the paper.'
	String get deletePaper => 'Couldn\'t delete the paper.';

	/// en: 'Couldn't save that change.'
	String get saveChange => 'Couldn\'t save that change.';

	/// en: 'Couldn't make Set B.'
	String get makeSetB => 'Couldn\'t make Set B.';

	/// en: 'This paper isn't here any more. It may have been deleted.'
	String get gone => 'This paper isn\'t here any more. It may have been deleted.';

	/// en: 'Couldn't make the PDF. Try again.'
	String get pdf => 'Couldn\'t make the PDF. Try again.';

	/// en: 'The PDF is saved, but the paper couldn't be marked ready. Check your connection and try again.'
	String get markReady => 'The PDF is saved, but the paper couldn\'t be marked ready. Check your connection and try again.';

	/// en: 'Couldn't load your question banks. Check your connection and try again.'
	String get loadBanks => 'Couldn\'t load your question banks. Check your connection and try again.';

	/// en: 'Couldn't load past assignments. Check your connection and try again.'
	String get loadPast => 'Couldn\'t load past assignments. Check your connection and try again.';
}

// Path: papers.folio
class Translations$papers$folio$en {
	Translations$papers$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Want me to draft this paper? I'll pick questions from your banks to fit {marks} marks, with a mix of easy, medium and hard.'
	String draftLine({required Object marks}) => 'Want me to draft this paper? I\'ll pick questions from your banks to fit ${marks} marks, with a mix of easy, medium and hard.';

	/// en: 'Folio isn't connected yet. This will work once the Folio service is live.'
	String get draftNotConnected => 'Folio isn\'t connected yet. This will work once the Folio service is live.';

	/// en: 'Set B is ready: the same questions and marks, with every option list in a new order. The answer key follows.'
	String get setBReady => 'Set B is ready: the same questions and marks, with every option list in a new order. The answer key follows.';

	/// en: 'Changing the numbers in Set B needs Folio, which isn't connected yet. This will work once the Folio service is live.'
	String get setBNotConnected => 'Changing the numbers in Set B needs Folio, which isn\'t connected yet. This will work once the Folio service is live.';

	/// en: 'Want a second set so neighbours get different papers? I'll reshuffle options and change the numbers.'
	String get setBOffer => 'Want a second set so neighbours get different papers? I\'ll reshuffle options and change the numbers.';

	/// en: 'Draft with Folio'
	String get draftButton => 'Draft with Folio';

	/// en: 'Make Set B'
	String get setBButton => 'Make Set B';

	/// en: 'Making Set B…'
	String get makingSetB => 'Making Set B…';
}

// Path: papers.form
class Translations$papers$form$en {
	Translations$papers$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New paper'
	String get title => 'New paper';

	/// en: 'Set the basics. You can change anything later.'
	String get lead => 'Set the basics. You can change anything later.';

	/// en: 'Title'
	String get titleLabel => 'Title';

	/// en: 'Monthly test · November'
	String get titleHint => 'Monthly test · November';

	/// en: 'Class'
	String get classLabel => 'Class';

	/// en: 'Time (min)'
	String get time => 'Time (min)';

	/// en: 'Total marks'
	String get marks => 'Total marks';

	/// en: 'Let Folio draft it'
	String get folioTitle => 'Let Folio draft it';

	/// en: 'Folio picks questions from your banks to fit the marks, with a mix of easy, medium and hard.'
	String get folioBody => 'Folio picks questions from your banks to fit the marks, with a mix of easy, medium and hard.';

	/// en: 'Create paper'
	String get create => 'Create paper';

	/// en: 'Creating…'
	String get creating => 'Creating…';

	/// en: 'Give the paper a title.'
	String get titleMissing => 'Give the paper a title.';

	/// en: 'Enter the time in minutes, up to 600.'
	String get minutesInvalid => 'Enter the time in minutes, up to 600.';

	/// en: 'Enter the total marks, up to 1000.'
	String get marksInvalid => 'Enter the total marks, up to 1000.';
}

// Path: papers.labels
class Translations$papers$labels$en {
	Translations$papers$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$papers$labels$type$en type = Translations$papers$labels$type$en.internal(_root);
	late final Translations$papers$labels$difficulty$en difficulty = Translations$papers$labels$difficulty$en.internal(_root);
}

// Path: papers.list
class Translations$papers$list$en {
	Translations$papers$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Drafts'
	String get drafts => 'Drafts';

	/// en: 'Ready'
	String get ready => 'Ready';

	/// en: 'No papers here yet.'
	String get empty => 'No papers here yet.';

	/// en: 'Papers'
	String get group => 'Papers';

	/// en: 'Ready'
	String get statusReady => 'Ready';

	/// en: 'Draft'
	String get statusDraft => 'Draft';
}

// Path: papers.meter
class Translations$papers$meter$en {
	Translations$papers$meter$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marks add up'
	String get adds => 'Marks add up';

	/// en: '(one) {{n} mark over} (other) {{n} marks over}'
	String over({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark over',
		other: '${n} marks over',
	);

	/// en: '(one) {{n} mark to go} (other) {{n} marks to go}'
	String toGo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark to go',
		other: '${n} marks to go',
	);

	/// en: '{total} of {target} marks'
	String ofTotal({required Object total, required Object target}) => '${total} of ${target} marks';

	/// en: '{total} of {target} marks. {easy} easy, {medium} medium, {hard} hard.'
	String semantic({required Object total, required Object target, required Object easy, required Object medium, required Object hard}) => '${total} of ${target} marks. ${easy} easy, ${medium} medium, ${hard} hard.';

	/// en: '{value} easy'
	String easy({required Object value}) => '${value} easy';

	/// en: '{value} medium'
	String medium({required Object value}) => '${value} medium';

	/// en: '{value} hard'
	String hard({required Object value}) => '${value} hard';

	/// en: 'No questions yet'
	String get none => 'No questions yet';

	/// en: '{about} to answer'
	String toAnswer({required Object about}) => '${about} to answer';
}

// Path: papers.page
class Translations$papers$page$en {
	Translations$papers$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Papers'
	String get overline => 'Papers';

	/// en: 'Question papers'
	String get title => 'Question papers';

	/// en: 'New paper'
	String get newPaper => 'New paper';

	/// en: 'Loading your papers…'
	String get loading => 'Loading your papers…';

	/// en: 'No papers yet.'
	String get emptyTitle => 'No papers yet.';

	/// en: 'Set the title, class and marks, then add questions from your banks or past assignments.'
	String get emptyBody => 'Set the title, class and marks, then add questions from your banks or past assignments.';

	/// en: '{title} created'
	String created({required Object title}) => '${title} created';

	/// en: 'Paper deleted'
	String get deleted => 'Paper deleted';

	/// en: 'Question removed'
	String get removed => 'Question removed';

	/// en: '{file} saved'
	String saved({required Object file}) => '${file} saved';

	/// en: '{file} saved with the answer key'
	String savedWithKey({required Object file}) => '${file} saved with the answer key';

	/// en: '(one) {{n} question added to {section}} (other) {{n} questions added to {section}}'
	String added({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question added to ${section}',
		other: '${n} questions added to ${section}',
	);

	/// en: 'Delete this paper?'
	String get deleteTitle => 'Delete this paper?';

	/// en: '{title} and its sections will be deleted. The questions stay in your banks.'
	String deleteBody({required Object title}) => '${title} and its sections will be deleted. The questions stay in your banks.';

	/// en: 'Delete paper'
	String get deleteConfirm => 'Delete paper';
}

// Path: papers.preview
class Translations$papers$preview$en {
	Translations$papers$preview$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Set A'
	String get setA => 'Set A';

	/// en: 'Set B'
	String get setB => 'Set B';

	/// en: 'Preview'
	String get label => 'Preview';

	/// en: 'Answer key'
	String get answerKey => 'Answer key';

	/// en: 'Questions you add appear here.'
	String get empty => 'Questions you add appear here.';
}

// Path: papers.sections
class Translations$papers$sections$en {
	Translations$papers$sections$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No questions in this section yet.'
	String get empty => 'No questions in this section yet.';

	/// en: 'Add from banks or past assignments'
	String get add => 'Add from banks or past assignments';

	/// en: 'Rename {name}'
	String rename({required Object name}) => 'Rename ${name}';

	/// en: 'Give the section a name.'
	String get nameMissing => 'Give the section a name.';

	/// en: 'Section A'
	String get nameHint => 'Section A';

	/// en: 'Objective questions'
	String get noteHint => 'Objective questions';

	/// en: 'Save section'
	String get save => 'Save section';

	/// en: 'Move up'
	String get up => 'Move up';

	/// en: 'Move down'
	String get down => 'Move down';

	/// en: 'Remove'
	String get remove => 'Remove';
}

// Path: papers.time
class Translations$papers$time$en {
	Translations$papers$time$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{n} min'
	String min({required Object n}) => '${n} min';

	/// en: '{h} h'
	String hours({required Object h}) => '${h} h';

	/// en: '{h} h {m} min'
	String hoursMinutes({required Object h, required Object m}) => '${h} h ${m} min';

	/// en: 'about {n} min'
	String aboutMin({required Object n}) => 'about ${n} min';

	/// en: 'about {h} h'
	String aboutHours({required Object h}) => 'about ${h} h';

	/// en: 'about {h} h {m} min'
	String aboutHoursMinutes({required Object h, required Object m}) => 'about ${h} h ${m} min';

	late final Translations$papers$time$ago$en ago = Translations$papers$time$ago$en.internal(_root);
	late final Translations$papers$time$edited$en edited = Translations$papers$time$edited$en.internal(_root);
}

// Path: reports.assignments
class Translations$reports$assignments$en {
	Translations$reports$assignments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Assignments'
	String get title => 'Assignments';

	/// en: 'Newest first'
	String get sub => 'Newest first';

	/// en: 'No assignments yet'
	String get empty => 'No assignments yet';

	/// en: 'Assignment'
	String get colAssignment => 'Assignment';

	/// en: 'Score'
	String get colScore => 'Score';

	/// en: 'Against class'
	String get colAgainst => 'Against class';

	/// en: 'Handed in'
	String get colHandedIn => 'Handed in';

	/// en: 'Not marked'
	String get notMarked => 'Not marked';

	/// en: 'No score'
	String get noScore => 'No score';

	/// en: 'class {pct}'
	String classPct({required Object pct}) => 'class ${pct}';
}

// Path: reports.chapters
class Translations$reports$chapters$en {
	Translations$reports$chapters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'By chapter'
	String get title => 'By chapter';

	/// en: 'Average score. Click one to ask Folio about it.'
	String get sub => 'Average score. Click one to ask Folio about it.';

	/// en: 'No chapters yet'
	String get emptyTitle => 'No chapters yet';

	/// en: 'Chapters fill in as answers are marked.'
	String get emptyBody => 'Chapters fill in as answers are marked.';

	/// en: 'Ask Folio about {name}'
	String ask({required Object name}) => 'Ask Folio about ${name}';

	/// en: 'Paler bars are under 60%.'
	String get paler => 'Paler bars are under 60%.';

	/// en: '(one) {{name}: {pct} over {n} answer} (other) {{name}: {pct} over {n} answers}'
	String tip({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name}: ${pct} over ${n} answer',
		other: '${name}: ${pct} over ${n} answers',
	);

	/// en: '{name}, {pct}. Ask Folio about it'
	String rowLabel({required Object name, required Object pct}) => '${name}, ${pct}. Ask Folio about it';

	/// en: 'Bar: {name}. Line: the class.'
	String studentSub({required Object name}) => 'Bar: ${name}. Line: the class.';

	/// en: '{name}: {pct} (class {classPct})'
	String studentTip({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (class ${classPct})';
}

// Path: reports.csv
class Translations$reports$csv$en {
	Translations$reports$csv$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tarklo report'
	String get title => 'Tarklo report';

	/// en: 'Period'
	String get period => 'Period';

	/// en: '{from} to {to}'
	String range({required Object from, required Object to}) => '${from} to ${to}';

	/// en: 'Summary'
	String get summary => 'Summary';

	/// en: 'Measure'
	String get measure => 'Measure';

	/// en: 'Value'
	String get value => 'Value';

	/// en: 'Change vs last month (pts)'
	String get change => 'Change vs last month (pts)';

	/// en: 'Average (%)'
	String get average => 'Average (%)';

	/// en: 'Handed in on time (%)'
	String get onTimeRate => 'Handed in on time (%)';

	/// en: 'Answers marked'
	String get answersMarked => 'Answers marked';

	/// en: 'Marked automatically'
	String get autoMarked => 'Marked automatically';

	/// en: 'Students to watch'
	String get toWatch => 'Students to watch';

	/// en: 'Weekly average (%)'
	String get weekly => 'Weekly average (%)';

	/// en: 'Week starting'
	String get weekStarting => 'Week starting';

	/// en: 'Chapters'
	String get chapters => 'Chapters';

	/// en: 'Chapter'
	String get chapter => 'Chapter';

	/// en: 'Answers'
	String get answers => 'Answers';

	/// en: 'Average by question type'
	String get byType => 'Average by question type';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Latest test'
	String get latestTest => 'Latest test';

	/// en: 'Score (%)'
	String get score => 'Score (%)';

	/// en: 'Students who need a look'
	String get needLook => 'Students who need a look';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Class'
	String get className => 'Class';

	/// en: 'Points down'
	String get pointsDown => 'Points down';

	/// en: 'Trend (%)'
	String get trend => 'Trend (%)';

	/// en: 'Weakest chapter'
	String get weakestChapter => 'Weakest chapter';

	/// en: 'Roll no'
	String get rollNo => 'Roll no';

	/// en: 'Class average (%)'
	String get classAverage => 'Class average (%)';

	/// en: 'Handed in'
	String get handedIn => 'Handed in';

	/// en: 'On time'
	String get onTime => 'On time';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Missing'
	String get missing => 'Missing';

	/// en: 'Standing'
	String get standing => 'Standing';

	/// en: '{rank} of {total}'
	String standingOf({required Object rank, required Object total}) => '${rank} of ${total}';

	/// en: 'Work'
	String get work => 'Work';

	/// en: 'Assignment'
	String get assignment => 'Assignment';

	/// en: 'Due'
	String get due => 'Due';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Marks lost by question type'
	String get lostByType => 'Marks lost by question type';

	/// en: 'Lost'
	String get lost => 'Lost';

	/// en: 'Possible'
	String get possible => 'Possible';
}

// Path: reports.empty
class Translations$reports$empty$en {
	Translations$reports$empty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reports fill in once marks are released'
	String get title => 'Reports fill in once marks are released';

	/// en: 'Nothing has been marked {period}. Release marks from an assignment, or look further back.'
	String body({required Object period}) => 'Nothing has been marked ${period}. Release marks from an assignment, or look further back.';

	/// en: 'Nothing has been marked in {className} {period}. Release marks from an assignment, or look further back.'
	String bodyIn({required Object className, required Object period}) => 'Nothing has been marked in ${className} ${period}. Release marks from an assignment, or look further back.';

	/// en: 'Show the last 6 months'
	String get showSixMonths => 'Show the last 6 months';
}

// Path: reports.errors
class Translations$reports$errors$en {
	Translations$reports$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your classes. Check your connection and try again.'
	String get classes => 'Couldn\'t load your classes. Check your connection and try again.';

	/// en: 'Couldn't load the report. Check your connection and try again.'
	String get overview => 'Couldn\'t load the report. Check your connection and try again.';

	/// en: 'Couldn't load this student's report. Check your connection and try again.'
	String get student => 'Couldn\'t load this student\'s report. Check your connection and try again.';

	/// en: 'Couldn't load your students. Check your connection and try again.'
	String get rosters => 'Couldn\'t load your students. Check your connection and try again.';

	/// en: 'Couldn't find that student in your classes.'
	String get studentNotFound => 'Couldn\'t find that student in your classes.';

	/// en: 'Couldn't make the report cards. Check your connection and try again.'
	String get reportCards => 'Couldn\'t make the report cards. Check your connection and try again.';

	/// en: 'Couldn't save the file. Try again in a moment.'
	String get file => 'Couldn\'t save the file. Try again in a moment.';

	/// en: 'No students in {className} yet.'
	String noStudents({required Object className}) => 'No students in ${className} yet.';
}

// Path: reports.export
class Translations$reports$export$en {
	Translations$reports$export$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Export'
	String get export => 'Export';

	/// en: 'Exporting…'
	String get exporting => 'Exporting…';

	/// en: 'Report as PDF'
	String get reportAsPdf => 'Report as PDF';

	/// en: 'Marks as a spreadsheet'
	String get marksSheet => 'Marks as a spreadsheet';

	/// en: 'Report card as PDF'
	String get cardAsPdf => 'Report card as PDF';

	/// en: 'Report card for each student'
	String get cardForEach => 'Report card for each student';

	/// en: 'Pick a class'
	String get pickClass => 'Pick a class';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Report cards for which class?'
	String get whichClass => 'Report cards for which class?';

	/// en: 'Report cards are made one class at a time, a page for each student.'
	String get oneClassAtATime => 'Report cards are made one class at a time, a page for each student.';

	/// en: 'Making report cards for {className}'
	String making({required Object className}) => 'Making report cards for ${className}';

	/// en: 'Finding the students in {className}…'
	String finding({required Object className}) => 'Finding the students in ${className}…';

	/// en: '{done} of {total}'
	String progress({required Object done, required Object total}) => '${done} of ${total}';

	/// en: 'Report cards for {className} saved as {file}'
	String savedCards({required Object className, required Object file}) => 'Report cards for ${className} saved as ${file}';

	/// en: 'Saved {file}'
	String saved({required Object file}) => 'Saved ${file}';
}

// Path: reports.filters
class Translations$reports$filters$en {
	Translations$reports$filters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'One student'
	String get oneStudent => 'One student';

	/// en: 'All classes'
	String get allClasses => 'All classes';
}

// Path: reports.folio
class Translations$reports$folio$en {
	Translations$reports$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Make a practice set'
	String get action => 'Make a practice set';

	/// en: 'Asking Folio…'
	String get asking => 'Asking Folio…';

	/// en: 'Weakest chapter'
	String get weakest => 'Weakest chapter';

	/// en: 'Folio · {name}'
	String focusOverline({required Object name}) => 'Folio · ${name}';

	/// en: '(one) {{name} averages {pct} over {n} answer. Folio can make a short practice set on it, easiest questions first.} (other) {{name} averages {pct} over {n} answers. Folio can make a short practice set on it, easiest questions first.}'
	String focusAll({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name} averages ${pct} over ${n} answer. Folio can make a short practice set on it, easiest questions first.',
		other: '${name} averages ${pct} over ${n} answers. Folio can make a short practice set on it, easiest questions first.',
	);

	/// en: '(one) {{name} averages {pct} over {n} answer in {className}. Folio can make a short practice set on it, easiest questions first.} (other) {{name} averages {pct} over {n} answers in {className}. Folio can make a short practice set on it, easiest questions first.}'
	String focusIn({required num n, required Object name, required Object pct, required Object className}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name} averages ${pct} over ${n} answer in ${className}. Folio can make a short practice set on it, easiest questions first.',
		other: '${name} averages ${pct} over ${n} answers in ${className}. Folio can make a short practice set on it, easiest questions first.',
	);

	/// en: 'Across your classes, {name} is the weakest chapter at {pct}. Folio can make a short practice set on it before the next test.'
	String weakAll({required Object name, required Object pct}) => 'Across your classes, ${name} is the weakest chapter at ${pct}. Folio can make a short practice set on it before the next test.';

	/// en: 'Across your classes, {name} is the weakest chapter at {pct} ({className}). Folio can make a short practice set on it before the next test.'
	String weakAllIn({required Object name, required Object pct, required Object className}) => 'Across your classes, ${name} is the weakest chapter at ${pct} (${className}). Folio can make a short practice set on it before the next test.';

	/// en: 'In {className}, {name} is the weakest chapter at {pct}. Folio can make a short practice set on it before the next test.'
	String weakIn({required Object className, required Object name, required Object pct}) => 'In ${className}, ${name} is the weakest chapter at ${pct}. Folio can make a short practice set on it before the next test.';

	/// en: 'No chapter stands out yet. Once more answers are marked, the one to revisit shows here.'
	String get none => 'No chapter stands out yet. Once more answers are marked, the one to revisit shows here.';

	/// en: 'Folio's read on {name}'
	String studentRead({required Object name}) => 'Folio\'s read on ${name}';

	/// en: 'Folio's read on {name} goes here: what's going well, the chapter to work on, and a practice set to match.'
	String studentBody({required Object name}) => 'Folio\'s read on ${name} goes here: what\'s going well, the chapter to work on, and a practice set to match.';

	/// en: 'Folio is reading {name}'s report…'
	String reading({required Object name}) => 'Folio is reading ${name}\'s report…';

	/// en: 'Next: {text}'
	String nextStep({required Object text}) => 'Next: ${text}';

	/// en: 'Open in Folio'
	String get openChat => 'Open in Folio';

	/// en: 'Folio couldn't answer just now. Try again in a minute.'
	String get unavailable => 'Folio couldn\'t answer just now. Try again in a minute.';

	/// en: 'That didn't work. Try again.'
	String get failed => 'That didn\'t work. Try again.';

	/// en: 'Try again'
	String get retry => 'Try again';
}

// Path: reports.format
class Translations$reports$format$en {
	Translations$reports$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$reports$format$due$en due = Translations$reports$format$due$en.internal(_root);
}

// Path: reports.header
class Translations$reports$header$en {
	Translations$reports$header$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reports'
	String get overline => 'Reports';

	/// en: 'How your classes are doing'
	String get titleClasses => 'How your classes are doing';

	/// en: 'How {name} is doing'
	String titleStudent({required Object name}) => 'How ${name} is doing';

	/// en: 'This student'
	String get thisStudent => 'This student';

	/// en: 'roll {no}'
	String roll({required Object no}) => 'roll ${no}';

	/// en: '{classes}, {students}'
	String summaryAll({required Object classes, required Object students}) => '${classes}, ${students}';

	/// en: '{className} · {students}'
	String summaryOne({required Object className, required Object students}) => '${className} · ${students}';

	/// en: '(one) {{n} class} (other) {{n} classes}'
	String classCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} class',
		other: '${n} classes',
	);

	/// en: '(one) {{n} student} (other) {{n} students}'
	String studentCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student',
		other: '${n} students',
	);
}

// Path: reports.kpi
class Translations$reports$kpi$en {
	Translations$reports$kpi$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Class average'
	String get classAverage => 'Class average';

	/// en: 'Handed in on time'
	String get onTime => 'Handed in on time';

	/// en: 'Answers marked'
	String get answersMarked => 'Answers marked';

	/// en: 'Students to watch'
	String get toWatch => 'Students to watch';

	/// en: '{count} marked for you automatically'
	String autoMarked({required Object count}) => '${count} marked for you automatically';

	/// en: 'Everyone is keeping up'
	String get keepingUp => 'Everyone is keeping up';

	/// en: '10+ points below class, or dropping'
	String get watchRule => '10+ points below class, or dropping';

	/// en: 'No earlier marks to compare'
	String get noEarlier => 'No earlier marks to compare';

	/// en: 'No change'
	String get noChange => 'No change';

	/// en: 'No change {note}'
	String noChangeNote({required Object note}) => 'No change ${note}';

	/// en: 'vs last month'
	String get vsLastMonth => 'vs last month';

	/// en: '(one) {{sign}{n} pt} (other) {{sign}{n} pts}'
	String points({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${sign}${n} pt',
		other: '${sign}${n} pts',
	);
}

// Path: reports.labels
class Translations$reports$labels$en {
	Translations$reports$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$reports$labels$status$en status = Translations$reports$labels$status$en.internal(_root);
	late final Translations$reports$labels$type$en type = Translations$reports$labels$type$en.internal(_root);

	/// en: 'Top {pct}%'
	String standingTop({required Object pct}) => 'Top ${pct}%';

	/// en: 'Lower {pct}%'
	String standingLower({required Object pct}) => 'Lower ${pct}%';

	/// en: '(one) {{n}st} (two) {{n}nd} (few) {{n}rd} (other) {{n}th}'
	String ordinal({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('en'))(n,
		one: '${n}st',
		two: '${n}nd',
		few: '${n}rd',
		other: '${n}th',
	);
}

// Path: reports.lost
class Translations$reports$lost$en {
	Translations$reports$lost$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where marks are lost'
	String get title => 'Where marks are lost';

	/// en: 'Of the marks {name} dropped {period}, by question type'
	String sub({required Object name, required Object period}) => 'Of the marks ${name} dropped ${period}, by question type';

	/// en: 'No marked answers yet.'
	String get noAnswers => 'No marked answers yet.';

	/// en: 'No marks lost so far.'
	String get noneLost => 'No marks lost so far.';

	/// en: 'lost'
	String get lost => 'lost';

	/// en: '{lost} of {possible}'
	String ofMarks({required Object lost, required Object possible}) => '${lost} of ${possible}';

	/// en: '{type}: {lost} of {possible} marks lost'
	String label({required Object type, required Object lost, required Object possible}) => '${type}: ${lost} of ${possible} marks lost';
}

// Path: reports.page
class Translations$reports$page$en {
	Translations$reports$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading your reports…'
	String get loading => 'Loading your reports…';

	/// en: 'Loading the report…'
	String get loadingReport => 'Loading the report…';

	/// en: 'No classes yet'
	String get emptyTitle => 'No classes yet';

	/// en: 'Reports fill in once you have a class and its marked work. Start with a class.'
	String get emptyBody => 'Reports fill in once you have a class and its marked work. Start with a class.';

	/// en: 'Create a class'
	String get createClass => 'Create a class';
}

// Path: reports.period
class Translations$reports$period$en {
	Translations$reports$period$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$reports$period$label$en label = Translations$reports$period$label$en.internal(_root);
	late final Translations$reports$period$phrase$en phrase = Translations$reports$period$phrase$en.internal(_root);

	/// en: '(one) {Last {n} week} (other) {Last {n} weeks}'
	String lastWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Last ${n} week',
		other: 'Last ${n} weeks',
	);

	/// en: '(one) {{n} week} (other) {{n} weeks}'
	String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} week',
		other: '${n} weeks',
	);

	/// en: 'Period: {label}'
	String semantic({required Object label}) => 'Period: ${label}';
}

// Path: reports.picker
class Translations$reports$picker$en {
	Translations$reports$picker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick a student'
	String get pick => 'Pick a student';

	/// en: 'Choose a student. Now showing {name}'
	String label({required Object name}) => 'Choose a student. Now showing ${name}';

	/// en: 'Find a student'
	String get find => 'Find a student';

	/// en: 'to watch'
	String get toWatch => 'to watch';

	/// en: 'No students have joined your classes yet.'
	String get none => 'No students have joined your classes yet.';

	/// en: 'No one matches "{query}".'
	String noMatch({required Object query}) => 'No one matches "${query}".';

	/// en: '{name}, {className}'
	String item({required Object name, required Object className}) => '${name}, ${className}';
}

// Path: reports.spread
class Translations$reports$spread$en {
	Translations$reports$spread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Score spread'
	String get title => 'Score spread';

	/// en: 'The latest marked test shows here.'
	String get subNone => 'The latest marked test shows here.';

	/// en: '(one) {{title} · {className} · {n} student · average {pct} (the solid bar)} (other) {{title} · {className} · {n} students · average {pct} (the solid bar)}'
	String sub({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${title} · ${className} · ${n} student · average ${pct} (the solid bar)',
		other: '${title} · ${className} · ${n} students · average ${pct} (the solid bar)',
	);

	/// en: 'No marked test yet'
	String get emptyTitle => 'No marked test yet';

	/// en: 'Once a test is marked, its scores spread out here.'
	String get emptyBody => 'Once a test is marked, its scores spread out here.';

	/// en: 'By question type'
	String get byType => 'By question type';

	/// en: 'No answers marked by type yet.'
	String get noType => 'No answers marked by type yet.';

	/// en: '(one) {{n} student scored {range}} (other) {{n} students scored {range}}'
	String band({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student scored ${range}',
		other: '${n} students scored ${range}',
	);

	/// en: '{type}: {pct}'
	String typeValue({required Object type, required Object pct}) => '${type}: ${pct}';
}

// Path: reports.student
class Translations$reports$student$en {
	Translations$reports$student$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No students yet'
	String get noStudentsTitle => 'No students yet';

	/// en: 'Students show here once they join one of your classes with its code.'
	String get noStudentsBody => 'Students show here once they join one of your classes with its code.';

	/// en: 'Go to Classes'
	String get goClasses => 'Go to Classes';

	/// en: 'No work from {name} yet'
	String noWorkTitle({required Object name}) => 'No work from ${name} yet';

	/// en: 'Scores show here once an assignment for {className} is marked and released.'
	String noWorkBody({required Object className}) => 'Scores show here once an assignment for ${className} is marked and released.';

	/// en: 'Draft a note to parents'
	String get draftNote => 'Draft a note to parents';

	/// en: 'Report card'
	String get card => 'Report card';

	/// en: 'Making it…'
	String get making => 'Making it…';

	/// en: 'Folio is drafting a note about {name}'
	String drafting({required Object name}) => 'Folio is drafting a note about ${name}';

	/// en: 'Note for parents'
	String get noteTitle => 'Note for parents';

	/// en: 'Folio drafts the note from {name}'s report; you edit it before it goes to the parent contact on {name}'s profile.'
	String noteBody({required Object name}) => 'Folio drafts the note from ${name}\'s report; you edit it before it goes to the parent contact on ${name}\'s profile.';

	/// en: '{done} of {total}'
	String onTimeOf({required Object done, required Object total}) => '${done} of ${total}';

	/// en: 'Nothing due yet'
	String get nothingDue => 'Nothing due yet';

	/// en: 'Never late'
	String get neverLate => 'Never late';

	/// en: '{n} late'
	String late({required Object n}) => '${n} late';

	/// en: '{n} missing'
	String missing({required Object n}) => '${n} missing';

	/// en: 'Class average {pct}'
	String classAverage({required Object pct}) => 'Class average ${pct}';

	/// en: 'Practice with Doodle'
	String get doodle => 'Practice with Doodle';

	/// en: 'Not tracked yet'
	String get notTracked => 'Not tracked yet';

	/// en: 'Minutes with Doodle show here once practice is tracked'
	String get doodleNote => 'Minutes with Doodle show here once practice is tracked';

	/// en: 'Standing in class'
	String get standing => 'Standing in class';

	/// en: 'Not enough marks yet'
	String get standingNone => 'Not enough marks yet';

	/// en: '{rank} of {total} in {className}, by average'
	String standingLine({required Object rank, required Object total, required Object className}) => '${rank} of ${total} in ${className}, by average';

	/// en: 'Folio wrote this from {name}'s report. Check it, then copy it into your message to the parents.'
	String noteHint({required Object name}) => 'Folio wrote this from ${name}\'s report. Check it, then copy it into your message to the parents.';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Note copied'
	String get copied => 'Note copied';

	/// en: 'Write again'
	String get again => 'Write again';
}

// Path: reports.watchlist
class Translations$reports$watchlist$en {
	Translations$reports$watchlist$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Students who need a look'
	String get title => 'Students who need a look';

	/// en: '10 or more points below their class, or dropping over recent work'
	String get sub => '10 or more points below their class, or dropping over recent work';

	/// en: 'Nobody needs a look right now. No one is 10 points below their class or dropping.'
	String get none => 'Nobody needs a look right now. No one is 10 points below their class or dropping.';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Trend'
	String get trend => 'Trend';

	/// en: 'Weakest'
	String get weakest => 'Weakest';

	/// en: 'Open {name}'s report'
	String openReport({required Object name}) => 'Open ${name}\'s report';

	/// en: '(one) {Average {pct}, down {n} point} (other) {Average {pct}, down {n} points}'
	String avgLabel({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Average ${pct}, down ${n} point',
		other: 'Average ${pct}, down ${n} points',
	);

	/// en: 'Trend {values}'
	String trendLabel({required Object values}) => 'Trend ${values}';

	/// en: 'Practice set'
	String get practice => 'Practice set';

	/// en: 'Folio is on it'
	String get working => 'Folio is on it';

	/// en: 'Make a practice set'
	String get makePractice => 'Make a practice set';
}

// Path: reports.weekly
class Translations$reports$weekly$en {
	Translations$reports$weekly$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Average over time'
	String get title => 'Average over time';

	/// en: 'Weekly average on marked work'
	String get sub => 'Weekly average on marked work';

	/// en: 'All'
	String get all => 'All';

	/// en: 'No marks'
	String get noMarks => 'No marks';

	/// en: 'Week of {date}'
	String weekOf({required Object date}) => 'Week of ${date}';

	/// en: '(one) {Weekly average chart, {n} week. Latest week {pct}. Use the left and right arrow keys to read each week.} (other) {Weekly average chart, {n} weeks. Latest week {pct}. Use the left and right arrow keys to read each week.}'
	String chart({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Weekly average chart, ${n} week. Latest week ${pct}. Use the left and right arrow keys to read each week.',
		other: 'Weekly average chart, ${n} weeks. Latest week ${pct}. Use the left and right arrow keys to read each week.',
	);

	/// en: 'Show the numbers'
	String get showNumbers => 'Show the numbers';

	/// en: 'Hide the numbers'
	String get hideNumbers => 'Hide the numbers';

	/// en: 'No weeks to show'
	String get emptyTitle => 'No weeks to show';

	/// en: 'Marked work shows here week by week.'
	String get emptyBody => 'Marked work shows here week by week.';

	/// en: 'WEEK OF'
	String get colWeek => 'WEEK OF';

	/// en: 'ALL'
	String get colAll => 'ALL';

	/// en: 'Show all classes'
	String get showAll => 'Show all classes';

	/// en: 'Show {className}'
	String show({required Object className}) => 'Show ${className}';
}

// Path: reports.work
class Translations$reports$work$en {
	Translations$reports$work$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every piece of work'
	String get title => 'Every piece of work';

	/// en: 'Score on each assignment against the class average'
	String get sub => 'Score on each assignment against the class average';

	/// en: 'Class average'
	String get classAverage => 'Class average';

	/// en: 'Missing'
	String get missing => 'Missing';

	/// en: 'Nothing to plot yet'
	String get emptyTitle => 'Nothing to plot yet';

	/// en: 'Work shows here once it is due.'
	String get emptyBody => 'Work shows here once it is due.';

	/// en: 'Not marked yet'
	String get notMarkedYet => 'Not marked yet';

	/// en: 'Class'
	String get classShort => 'Class';

	/// en: 'Handed in late'
	String get handedLate => 'Handed in late';

	/// en: '(one) {{name}'s scores on {n} piece of work against the class average. Use the arrow keys to read each one.} (other) {{name}'s scores on {n} pieces of work against the class average. Use the arrow keys to read each one.}'
	String chart({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name}\'s scores on ${n} piece of work against the class average. Use the arrow keys to read each one.',
		other: '${name}\'s scores on ${n} pieces of work against the class average. Use the arrow keys to read each one.',
	);
}

// Path: shell.account
class Translations$shell$account$en {
	Translations$shell$account$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Profile and settings'
	String get profile => 'Profile and settings';

	/// en: 'My progress'
	String get myProgress => 'My progress';

	/// en: 'Search questions'
	String get searchQuestions => 'Search questions';

	/// en: 'Language · {name}'
	String language({required Object name}) => 'Language · ${name}';

	/// en: 'Language'
	String get languageTitle => 'Language';

	/// en: 'Day theme'
	String get dayTheme => 'Day theme';

	/// en: 'Evening theme'
	String get eveningTheme => 'Evening theme';

	/// en: 'Sign out'
	String get signOut => 'Sign out';
}

// Path: shell.nav
class Translations$shell$nav$en {
	Translations$shell$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Doubts'
	String get doubts => 'Doubts';

	/// en: 'Question banks'
	String get banks => 'Question banks';

	/// en: 'Banks'
	String get banksShort => 'Banks';

	/// en: 'Papers'
	String get papers => 'Papers';

	/// en: 'Reports'
	String get reports => 'Reports';

	/// en: 'Homework'
	String get homework => 'Homework';

	/// en: 'Progress'
	String get progress => 'Progress';

	/// en: 'Tarklo, go to Today'
	String get home => 'Tarklo, go to Today';
}

// Path: shell.notifications
class Translations$shell$notifications$en {
	Translations$shell$notifications$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'Notifications, {n} unread'
	String unread({required Object n}) => 'Notifications, ${n} unread';

	/// en: 'Couldn't load notifications.'
	String get failedTitle => 'Couldn\'t load notifications.';

	/// en: 'Check your connection and try again.'
	String get failedBody => 'Check your connection and try again.';

	/// en: 'All caught up'
	String get emptyTitle => 'All caught up';

	/// en: 'Open'
	String get open => 'Open';

	/// en: '{n} new'
	String newCount({required Object n}) => '${n} new';

	/// en: 'Mark all read'
	String get markAll => 'Mark all read';

	/// en: 'All marked as read'
	String get markedAll => 'All marked as read';

	/// en: 'What these mean'
	String get help => 'What these mean';

	/// en: 'Notification settings'
	String get settings => 'Notification settings';

	late final Translations$shell$notifications$tabs$en tabs = Translations$shell$notifications$tabs$en.internal(_root);
	late final Translations$shell$notifications$groups$en groups = Translations$shell$notifications$groups$en.internal(_root);

	/// en: 'Try again'
	String get retry => 'Try again';

	/// en: 'Nothing needs you right now. Folio will tap you when marks are drafted or students get stuck.'
	String get emptyTeacher => 'Nothing needs you right now. Folio will tap you when marks are drafted or students get stuck.';

	/// en: 'Nothing new. Doodle will tell you when your teacher replies or marks come back.'
	String get emptyStudent => 'Nothing new. Doodle will tell you when your teacher replies or marks come back.';

	/// en: 'Nothing here'
	String get emptyTab => 'Nothing here';

	/// en: 'Nothing in this list right now.'
	String get emptyTabBody => 'Nothing in this list right now.';

	/// en: 'See older'
	String get older => 'See older';

	/// en: 'Quiet until 7 am'
	String get quiet => 'Quiet until 7 am';

	/// en: 'Quiet until 7 am · on'
	String get quietOn => 'Quiet until 7 am · on';

	/// en: 'No pop-ups until 7 am. Everything still lands here.'
	String get quietOnToast => 'No pop-ups until 7 am. Everything still lands here.';

	/// en: 'Pop-ups are back on'
	String get quietOffToast => 'Pop-ups are back on';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Mark as read'
	String get markRead => 'Mark as read';

	/// en: 'Mark as unread'
	String get markUnread => 'Mark as unread';

	/// en: 'Remove this one'
	String get remove => 'Remove this one';

	/// en: 'Removed'
	String get removed => 'Removed';

	/// en: 'That didn't work. Try again.'
	String get actionFailed => 'That didn\'t work. Try again.';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'just now'
	String get justNow => 'just now';

	late final Translations$shell$notifications$actions$en actions = Translations$shell$notifications$actions$en.internal(_root);
}

// Path: shell.notificationsHelp
class Translations$shell$notificationsHelp$en {
	Translations$shell$notificationsHelp$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Back to notifications'
	String get back => 'Back to notifications';

	/// en: 'Each kind of notification has its own colour, so you can tell at a glance what it is before you read it.'
	String get teacherIntro => 'Each kind of notification has its own colour, so you can tell at a glance what it is before you read it.';

	/// en: 'Each kind has its own colour, so you can tell at a glance what it is.'
	String get studentIntro => 'Each kind has its own colour, so you can tell at a glance what it is.';

	/// en: 'Folio'
	String get folio => 'Folio';

	/// en: 'Practice sets and drafts Folio finished. Open it to review; nothing is applied on its own.'
	String get folioBody => 'Practice sets and drafts Folio finished. Open it to review; nothing is applied on its own.';

	/// en: 'Needs you'
	String get needsYou => 'Needs you';

	/// en: 'Students' doubts and follow-ups. These sit under Needs you.'
	String get needsYouBody => 'Students\' doubts and follow-ups. These sit under Needs you.';

	/// en: 'Work in'
	String get workIn => 'Work in';

	/// en: 'Hand-ins as they arrive.'
	String get workInBody => 'Hand-ins as they arrive.';

	/// en: 'Schedule'
	String get schedule => 'Schedule';

	/// en: 'Reminders, deadlines and marks going out.'
	String get scheduleBody => 'Reminders, deadlines and marks going out.';

	/// en: 'Class activity'
	String get activity => 'Class activity';

	/// en: 'Posts, joins and everything else.'
	String get activityBody => 'Posts, joins and everything else.';

	/// en: 'Doodle'
	String get doodle => 'Doodle';

	/// en: 'Practice and help from Doodle. Never a nag.'
	String get doodleBody => 'Practice and help from Doodle. Never a nag.';

	/// en: 'Teachers'
	String get teachers => 'Teachers';

	/// en: 'Replies to your doubts and new homework.'
	String get teachersBody => 'Replies to your doubts and new homework.';

	/// en: 'Good news'
	String get goodNews => 'Good news';

	/// en: 'Marks back and more time given.'
	String get goodNewsBody => 'Marks back and more time given.';

	/// en: 'Class posts'
	String get posts => 'Class posts';

	/// en: 'Announcements from your classes.'
	String get postsBody => 'Announcements from your classes.';

	/// en: 'Handy to know'
	String get tipsTitle => 'Handy to know';

	/// en: 'Opening an item marks it read.'
	String get tipOpen => 'Opening an item marks it read.';

	/// en: 'Use … on an item to mark it unread or remove it.'
	String get tipMenu => 'Use … on an item to mark it unread or remove it.';

	/// en: 'Quiet until 7 am pauses the pop-ups. Everything still lands here.'
	String get tipQuiet => 'Quiet until 7 am pauses the pop-ups. Everything still lands here.';

	/// en: 'Choose what reaches you by email in {place} → Notifications.'
	String tipSettings({required Object place}) => 'Choose what reaches you by email in ${place} → Notifications.';

	/// en: 'Profile and settings'
	String get placeTeacher => 'Profile and settings';

	/// en: 'Profile'
	String get placeStudent => 'Profile';
}

// Path: shell.roles
class Translations$shell$roles$en {
	Translations$shell$roles$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teacher'
	String get teacher => 'Teacher';

	/// en: 'Student'
	String get student => 'Student';
}

// Path: student.classes
class Translations$student$classes$en {
	Translations$student$classes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$classes$classwork$en classwork = Translations$student$classes$classwork$en.internal(_root);
	late final Translations$student$classes$counts$en counts = Translations$student$classes$counts$en.internal(_root);
	late final Translations$student$classes$errors$en errors = Translations$student$classes$errors$en.internal(_root);
	late final Translations$student$classes$format$en format = Translations$student$classes$format$en.internal(_root);
	late final Translations$student$classes$header$en header = Translations$student$classes$header$en.internal(_root);
	late final Translations$student$classes$join$en join = Translations$student$classes$join$en.internal(_root);
	late final Translations$student$classes$kinds$en kinds = Translations$student$classes$kinds$en.internal(_root);
	late final Translations$student$classes$leave$en leave = Translations$student$classes$leave$en.internal(_root);
	late final Translations$student$classes$list$en list = Translations$student$classes$list$en.internal(_root);
	late final Translations$student$classes$materials$en materials = Translations$student$classes$materials$en.internal(_root);
	late final Translations$student$classes$page$en page = Translations$student$classes$page$en.internal(_root);
	late final Translations$student$classes$people$en people = Translations$student$classes$people$en.internal(_root);
	late final Translations$student$classes$status$en status = Translations$student$classes$status$en.internal(_root);
	late final Translations$student$classes$stream$en stream = Translations$student$classes$stream$en.internal(_root);
	late final Translations$student$classes$tabs$en tabs = Translations$student$classes$tabs$en.internal(_root);
	late final Translations$student$classes$toasts$en toasts = Translations$student$classes$toasts$en.internal(_root);
	late final Translations$student$classes$waiting$en waiting = Translations$student$classes$waiting$en.internal(_root);
}

// Path: student.doodle
class Translations$student$doodle$en {
	Translations$student$doodle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$doodle$chats$en chats = Translations$student$doodle$chats$en.internal(_root);
	late final Translations$student$doodle$composer$en composer = Translations$student$doodle$composer$en.internal(_root);
	late final Translations$student$doodle$connection$en connection = Translations$student$doodle$connection$en.internal(_root);
	late final Translations$student$doodle$conversation$en conversation = Translations$student$doodle$conversation$en.internal(_root);
	late final Translations$student$doodle$errors$en errors = Translations$student$doodle$errors$en.internal(_root);
	late final Translations$student$doodle$escalation$en escalation = Translations$student$doodle$escalation$en.internal(_root);
	late final Translations$student$doodle$format$en format = Translations$student$doodle$format$en.internal(_root);
	late final Translations$student$doodle$page$en page = Translations$student$doodle$page$en.internal(_root);
	late final Translations$student$doodle$question$en question = Translations$student$doodle$question$en.internal(_root);
	late final Translations$student$doodle$side$en side = Translations$student$doodle$side$en.internal(_root);
	late final Translations$student$doodle$suggestions$en suggestions = Translations$student$doodle$suggestions$en.internal(_root);
}

// Path: student.doubts
class Translations$student$doubts$en {
	Translations$student$doubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$doubts$actions$en actions = Translations$student$doubts$actions$en.internal(_root);
	late final Translations$student$doubts$errors$en errors = Translations$student$doubts$errors$en.internal(_root);
	late final Translations$student$doubts$list$en list = Translations$student$doubts$list$en.internal(_root);
	late final Translations$student$doubts$notes$en notes = Translations$student$doubts$notes$en.internal(_root);
	late final Translations$student$doubts$page$en page = Translations$student$doubts$page$en.internal(_root);
	late final Translations$student$doubts$status$en status = Translations$student$doubts$status$en.internal(_root);
	late final Translations$student$doubts$thread$en thread = Translations$student$doubts$thread$en.internal(_root);
	late final Translations$student$doubts$toasts$en toasts = Translations$student$doubts$toasts$en.internal(_root);
	late final Translations$student$doubts$where$en where = Translations$student$doubts$where$en.internal(_root);
}

// Path: student.homework
class Translations$student$homework$en {
	Translations$student$homework$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$homework$counts$en counts = Translations$student$homework$counts$en.internal(_root);
	late final Translations$student$homework$detail$en detail = Translations$student$homework$detail$en.internal(_root);
	late final Translations$student$homework$empty$en empty = Translations$student$homework$empty$en.internal(_root);
	late final Translations$student$homework$errors$en errors = Translations$student$homework$errors$en.internal(_root);
	late final Translations$student$homework$groups$en groups = Translations$student$homework$groups$en.internal(_root);
	late final Translations$student$homework$kinds$en kinds = Translations$student$homework$kinds$en.internal(_root);
	late final Translations$student$homework$page$en page = Translations$student$homework$page$en.internal(_root);
	late final Translations$student$homework$row$en row = Translations$student$homework$row$en.internal(_root);
	late final Translations$student$homework$status$en status = Translations$student$homework$status$en.internal(_root);
	late final Translations$student$homework$tabs$en tabs = Translations$student$homework$tabs$en.internal(_root);
	late final Translations$student$homework$week$en week = Translations$student$homework$week$en.internal(_root);
}

// Path: student.profile
class Translations$student$profile$en {
	Translations$student$profile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$profile$account$en account = Translations$student$profile$account$en.internal(_root);
	late final Translations$student$profile$details$en details = Translations$student$profile$details$en.internal(_root);
	late final Translations$student$profile$errors$en errors = Translations$student$profile$errors$en.internal(_root);
	late final Translations$student$profile$family$en family = Translations$student$profile$family$en.internal(_root);
	late final Translations$student$profile$language$en language = Translations$student$profile$language$en.internal(_root);
	late final Translations$student$profile$notify$en notify = Translations$student$profile$notify$en.internal(_root);
	late final Translations$student$profile$page$en page = Translations$student$profile$page$en.internal(_root);
	late final Translations$student$profile$privacy$en privacy = Translations$student$profile$privacy$en.internal(_root);
	late final Translations$student$profile$sections$en sections = Translations$student$profile$sections$en.internal(_root);
	late final Translations$student$profile$sees$en sees = Translations$student$profile$sees$en.internal(_root);
	late final Translations$student$profile$shared$en shared = Translations$student$profile$shared$en.internal(_root);
	late final Translations$student$profile$validation$en validation = Translations$student$profile$validation$en.internal(_root);
}

// Path: student.progress
class Translations$student$progress$en {
	Translations$student$progress$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$progress$activity$en activity = Translations$student$progress$activity$en.internal(_root);
	late final Translations$student$progress$chapters$en chapters = Translations$student$progress$chapters$en.internal(_root);
	late final Translations$student$progress$errors$en errors = Translations$student$progress$errors$en.internal(_root);
	late final Translations$student$progress$family$en family = Translations$student$progress$family$en.internal(_root);
	late final Translations$student$progress$goal$en goal = Translations$student$progress$goal$en.internal(_root);
	late final Translations$student$progress$lost$en lost = Translations$student$progress$lost$en.internal(_root);
	late final Translations$student$progress$marks$en marks = Translations$student$progress$marks$en.internal(_root);
	late final Translations$student$progress$numbers$en numbers = Translations$student$progress$numbers$en.internal(_root);
	late final Translations$student$progress$page$en page = Translations$student$progress$page$en.internal(_root);
	late final Translations$student$progress$save$en save = Translations$student$progress$save$en.internal(_root);
}

// Path: student.today
class Translations$student$today$en {
	Translations$student$today$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$today$counts$en counts = Translations$student$today$counts$en.internal(_root);
	late final Translations$student$today$doodle$en doodle = Translations$student$today$doodle$en.internal(_root);
	late final Translations$student$today$doubts$en doubts = Translations$student$today$doubts$en.internal(_root);
	late final Translations$student$today$errors$en errors = Translations$student$today$errors$en.internal(_root);
	late final Translations$student$today$format$en format = Translations$student$today$format$en.internal(_root);
	late final Translations$student$today$homework$en homework = Translations$student$today$homework$en.internal(_root);
	late final Translations$student$today$line$en line = Translations$student$today$line$en.internal(_root);
	late final Translations$student$today$marked$en marked = Translations$student$today$marked$en.internal(_root);
	late final Translations$student$today$page$en page = Translations$student$today$page$en.internal(_root);
	late final Translations$student$today$posts$en posts = Translations$student$today$posts$en.internal(_root);
	late final Translations$student$today$timetable$en timetable = Translations$student$today$timetable$en.internal(_root);
	late final Translations$student$today$week$en week = Translations$student$today$week$en.internal(_root);
}

// Path: student.work
class Translations$student$work$en {
	Translations$student$work$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$work$answers$en answers = Translations$student$work$answers$en.internal(_root);
	late final Translations$student$work$attempt$en attempt = Translations$student$work$attempt$en.internal(_root);
	late final Translations$student$work$counts$en counts = Translations$student$work$counts$en.internal(_root);
	late final Translations$student$work$errors$en errors = Translations$student$work$errors$en.internal(_root);
	late final Translations$student$work$format$en format = Translations$student$work$format$en.internal(_root);
	late final Translations$student$work$handedIn$en handedIn = Translations$student$work$handedIn$en.internal(_root);
	late final Translations$student$work$kinds$en kinds = Translations$student$work$kinds$en.internal(_root);
	late final Translations$student$work$page$en page = Translations$student$work$page$en.internal(_root);
	late final Translations$student$work$question$en question = Translations$student$work$question$en.internal(_root);
	late final Translations$student$work$result$en result = Translations$student$work$result$en.internal(_root);
	late final Translations$student$work$review$en review = Translations$student$work$review$en.internal(_root);
	late final Translations$student$work$save$en save = Translations$student$work$save$en.internal(_root);
	late final Translations$student$work$teacher$en teacher = Translations$student$work$teacher$en.internal(_root);
	late final Translations$student$work$types$en types = Translations$student$work$types$en.internal(_root);
}

// Path: system.banner
class Translations$system$banner$en {
	Translations$system$banner$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Back online.'
	String get back => 'Back online.';

	/// en: 'Checking…'
	String get checking => 'Checking…';

	/// en: 'You're offline. We'll keep trying to reach Tarklo.'
	String get offline => 'You\'re offline. We\'ll keep trying to reach Tarklo.';

	/// en: 'Try now'
	String get tryNow => 'Try now';
}

// Path: system.soon
class Translations$system$soon$en {
	Translations$system$soon$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'COMING SOON'
	String get badge => 'COMING SOON';

	/// en: 'Planned for {when}. Plans can change.'
	String planned({required Object when}) => 'Planned for ${when}. Plans can change.';

	/// en: 'Back to Today'
	String get back => 'Back to Today';

	late final Translations$system$soon$liveClasses$en liveClasses = Translations$system$soon$liveClasses$en.internal(_root);
}

// Path: system.status
class Translations$system$status$en {
	Translations$system$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Go to Today'
	String get goToToday => 'Go to Today';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Trying'
	String get trying => 'Trying';

	/// en: 'Go back'
	String get goBack => 'Go back';

	/// en: 'Continue'
	String get continueButton => 'Continue';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Copy error code'
	String get copyCode => 'Copy error code';

	/// en: 'Error code copied'
	String get codeCopied => 'Error code copied';

	/// en: 'Error {id}'
	String errorId({required Object id}) => 'Error ${id}';

	/// en: 'Type all {n} letters'
	String typeAll({required Object n}) => 'Type all ${n} letters';

	/// en: 'Join with code'
	String get joinWithCode => 'Join with code';

	late final Translations$system$status$notFound$en notFound = Translations$system$status$notFound$en.internal(_root);
	late final Translations$system$status$serverError$en serverError = Translations$system$status$serverError$en.internal(_root);
	late final Translations$system$status$offline$en offline = Translations$system$status$offline$en.internal(_root);
	late final Translations$system$status$maintenance$en maintenance = Translations$system$status$maintenance$en.internal(_root);
	late final Translations$system$status$noAccess$en noAccess = Translations$system$status$noAccess$en.internal(_root);
	late final Translations$system$status$expiredLink$en expiredLink = Translations$system$status$expiredLink$en.internal(_root);
}

// Path: teacherProfile.account
class Translations$teacherProfile$account$en {
	Translations$teacherProfile$account$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign-in and devices'
	String get title => 'Sign-in and devices';

	/// en: 'Signed in as'
	String get signedIn => 'Signed in as';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Set or change it by email. We send a link to {email}.'
	String passwordHelp({required Object email}) => 'Set or change it by email. We send a link to ${email}.';

	/// en: 'Email me a link'
	String get passwordButton => 'Email me a link';

	/// en: 'Sending…'
	String get passwordSending => 'Sending…';

	/// en: 'We’ve emailed you a link to set a password'
	String get passwordSent => 'We’ve emailed you a link to set a password';

	/// en: 'Couldn’t send the email. Check your connection and try again.'
	String get passwordError => 'Couldn’t send the email. Check your connection and try again.';

	/// en: 'Email address'
	String get email => 'Email address';

	/// en: 'Changing it sends a confirmation to the new address. The old one keeps working until then.'
	String get emailHelp => 'Changing it sends a confirmation to the new address. The old one keeps working until then.';

	/// en: 'Signed in on'
	String get devices => 'Signed in on';

	/// en: 'This browser'
	String get thisDevice => 'This browser';

	/// en: 'This device'
	String get thisDevicePill => 'This device';

	/// en: 'Other devices are not listed yet.'
	String get otherDevices => 'Other devices are not listed yet.';

	/// en: 'Sign out'
	String get signOut => 'Sign out';

	/// en: 'Change email'
	String get changeEmail => 'Change email';
}

// Path: teacherProfile.billing
class Translations$teacherProfile$billing$en {
	Translations$teacherProfile$billing$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Plan and billing'
	String get title => 'Plan and billing';

	/// en: 'Students are never charged and never lose access to their marked work.'
	String get sub => 'Students are never charged and never lose access to their marked work.';

	/// en: 'Billing is not open yet'
	String get soonTitle => 'Billing is not open yet';

	/// en: 'Nothing is being charged. When plans open, this is where you will see your plan, renewals, invoices and your payment method.'
	String get soonBody => 'Nothing is being charged. When plans open, this is where you will see your plan, renewals, invoices and your payment method.';

	List<String> get points => [
		'Your plan and when it renews',
		'Folio actions used this month',
		'Invoices with GST downloads',
		'Payment method',
	];
}

// Path: teacherProfile.data
class Translations$teacherProfile$data$en {
	Translations$teacherProfile$data$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your data'
	String get title => 'Your data';

	/// en: 'Download my data'
	String get download => 'Download my data';

	/// en: 'Your profile, settings, classes, assignments and doubts as one file.'
	String get downloadHelp => 'Your profile, settings, classes, assignments and doubts as one file.';

	/// en: 'Download'
	String get downloadButton => 'Download';

	/// en: 'Preparing…'
	String get downloading => 'Preparing…';

	/// en: 'Downloaded'
	String get downloaded => 'Downloaded';

	/// en: 'Couldn't download your data. Check your connection and try again.'
	String get downloadError => 'Couldn\'t download your data. Check your connection and try again.';

	/// en: 'Delete my account'
	String get delete => 'Delete my account';

	/// en: 'Deleting an account is not available in the app yet.'
	String get deleteHelp => 'Deleting an account is not available in the app yet.';
}

// Path: teacherProfile.folio
class Translations$teacherProfile$folio$en {
	Translations$teacherProfile$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio'
	String get title => 'Folio';

	/// en: 'Folio drafts; you decide.'
	String get introTitle => 'Folio drafts; you decide.';

	/// en: 'Nothing reaches students until you send it. These settings change how Folio talks and what it gets ready for you.'
	String get introBody => 'Nothing reaches students until you send it. These settings change how Folio talks and what it gets ready for you.';

	/// en: 'Folio’s language'
	String get language => 'Folio’s language';

	/// en: 'For replies and voice. You can still speak any language.'
	String get languageHelp => 'For replies and voice. You can still speak any language.';

	/// en: 'English'
	String get langEn => 'English';

	/// en: 'Hinglish'
	String get langHinglish => 'Hinglish';

	/// en: 'Hindi'
	String get langHi => 'Hindi';

	/// en: 'Read back before every change'
	String get readBack => 'Read back before every change';

	/// en: 'Folio says what it will create, send or mark, and waits for your yes. Always on.'
	String get readBackHelp => 'Folio says what it will create, send or mark, and waits for your yes. Always on.';

	/// en: 'Draft marks for written answers when they come in'
	String get draftMarks => 'Draft marks for written answers when they come in';

	/// en: 'Ready for you to review in Classes. Students see nothing until you release.'
	String get draftMarksHelp => 'Ready for you to review in Classes. Students see nothing until you release.';

	/// en: 'Group student doubts into themes'
	String get groupDoubts => 'Group student doubts into themes';

	/// en: 'Doubts shows where students stop, with a suggested re-teach.'
	String get groupDoubtsHelp => 'Doubts shows where students stop, with a suggested re-teach.';

	/// en: 'Let Folio read my uploaded documents'
	String get readDocs => 'Let Folio read my uploaded documents';

	/// en: 'Your syllabus, notes and NCERT chapters, so answers cite the page.'
	String get readDocsHelp => 'Your syllabus, notes and NCERT chapters, so answers cite the page.';

	/// en: 'Folio’s voice speed'
	String get voiceSpeed => 'Folio’s voice speed';

	/// en: 'For Talk to Folio'
	String get voiceSpeedHelp => 'For Talk to Folio';

	/// en: 'Slower'
	String get slower => 'Slower';

	/// en: 'Normal'
	String get normal => 'Normal';

	/// en: 'Faster'
	String get faster => 'Faster';
}

// Path: teacherProfile.notify
class Translations$teacherProfile$notify$en {
	Translations$teacherProfile$notify$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'Choose where each one reaches you. Account and security emails always come, so you never miss a sign-in alert or a receipt.'
	String get sub => 'Choose where each one reaches you. Account and security emails always come, so you never miss a sign-in alert or a receipt.';

	/// en: 'What'
	String get colWhat => 'What';

	/// en: 'In Tarklo'
	String get colApp => 'In Tarklo';

	/// en: 'Email'
	String get colEmail => 'Email';

	/// en: 'Required'
	String get required => 'Required';

	/// en: '{what} in Tarklo'
	String inApp({required Object what}) => '${what} in Tarklo';

	/// en: '{what} by email'
	String byEmail({required Object what}) => '${what} by email';

	late final Translations$teacherProfile$notify$groups$en groups = Translations$teacherProfile$notify$groups$en.internal(_root);
	late final Translations$teacherProfile$notify$events$en events = Translations$teacherProfile$notify$events$en.internal(_root);

	/// en: 'Send the doubts digest at'
	String get digestBefore => 'Send the doubts digest at';

	/// en: 'Digest time'
	String get digestLabel => 'Digest time';

	/// en: 'Weekly summary on'
	String get weeklyBefore => 'Weekly summary on';

	/// en: 'Weekly summary day'
	String get weeklyLabel => 'Weekly summary day';

	late final Translations$teacherProfile$notify$weekly$en weekly = Translations$teacherProfile$notify$weekly$en.internal(_root);

	/// en: 'Quiet hours'
	String get quiet => 'Quiet hours';

	/// en: 'No notifications or emails between {from} and {to}.'
	String quietHelp({required Object from, required Object to}) => 'No notifications or emails between ${from} and ${to}.';
}

// Path: teacherProfile.page
class Translations$teacherProfile$page$en {
	Translations$teacherProfile$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile and settings'
	String get title => 'Profile and settings';

	/// en: 'Your details, how Folio works for you, what we email you, and your plan.'
	String get sub => 'Your details, how Folio works for you, what we email you, and your plan.';

	/// en: 'Loading your settings…'
	String get loading => 'Loading your settings…';

	/// en: 'Couldn't load your settings. Check your connection and try again.'
	String get loadError => 'Couldn\'t load your settings. Check your connection and try again.';

	/// en: 'Couldn't save that. Check your connection and try again.'
	String get saveError => 'Couldn\'t save that. Check your connection and try again.';

	/// en: 'Settings sections'
	String get navLabel => 'Settings sections';

	/// en: 'Soon'
	String get soon => 'Soon';

	late final Translations$teacherProfile$page$sections$en sections = Translations$teacherProfile$page$sections$en.internal(_root);
}

// Path: teacherProfile.profile
class Translations$teacherProfile$profile$en {
	Translations$teacherProfile$profile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teacher'
	String get teacher => 'Teacher';

	/// en: 'Signed in as {email}'
	String signedInAs({required Object email}) => 'Signed in as ${email}';

	/// en: 'Change photo'
	String get changePhoto => 'Change photo';

	/// en: 'Photos are not supported yet'
	String get photoSoon => 'Photos are not supported yet';

	/// en: 'Name students see'
	String get displayName => 'Name students see';

	/// en: 'Shown on class posts and replies. Pick one below or type your own.'
	String get displayNameHelp => 'Shown on class posts and replies. Pick one below or type your own.';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'To change it, see Sign-in and devices.'
	String get emailHelp => 'To change it, see Sign-in and devices.';

	/// en: 'Language for Tarklo'
	String get language => 'Language for Tarklo';

	/// en: 'Buttons, menus and what Doodle says. Hinglish keeps the app in English.'
	String get languageHelp => 'Buttons, menus and what Doodle says. Hinglish keeps the app in English.';

	/// en: 'Hinglish'
	String get languageHinglish => 'Hinglish';

	/// en: 'A line for students and parents'
	String get bio => 'A line for students and parents';

	/// en: 'Physics, Classes 9 and 10. Ask your doubts through Doodle; I reply by the next morning.'
	String get bioHint => 'Physics, Classes 9 and 10. Ask your doubts through Doodle; I reply by the next morning.';

	/// en: 'Add your first name.'
	String get firstNameRequired => 'Add your first name.';

	/// en: 'Keep it under {max} characters.'
	String tooLong({required Object max}) => 'Keep it under ${max} characters.';

	/// en: 'Use digits only, with + and the country code if you like.'
	String get phoneChars => 'Use digits only, with + and the country code if you like.';

	/// en: 'That number does not look right. Check it and try again.'
	String get phoneLength => 'That number does not look right. Check it and try again.';

	late final Translations$teacherProfile$profile$suggest$en suggest = Translations$teacherProfile$profile$suggest$en.internal(_root);
}

// Path: teacherProfile.school
class Translations$teacherProfile$school$en {
	Translations$teacherProfile$school$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'School'
	String get title => 'School';

	/// en: 'Shared banks and timetables come from your school. Your own classes and banks stay yours.'
	String get sub => 'Shared banks and timetables come from your school. Your own classes and banks stay yours.';

	/// en: 'Schools are not connected yet'
	String get soonTitle => 'Schools are not connected yet';

	/// en: 'When your school joins Tarklo you will see it here, with the banks and the timetable it shares with you. Your own classes and banks always stay yours.'
	String get soonBody => 'When your school joins Tarklo you will see it here, with the banks and the timetable it shares with you. Your own classes and banks always stay yours.';
}

// Path: teacherProfile.teaching
class Translations$teacherProfile$teaching$en {
	Translations$teacherProfile$teaching$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teaching'
	String get title => 'Teaching';

	/// en: 'Folio uses this to pick questions, set papers and match your marking.'
	String get sub => 'Folio uses this to pick questions, set papers and match your marking.';

	/// en: 'Subjects'
	String get subjects => 'Subjects';

	/// en: 'No subjects yet'
	String get noSubjects => 'No subjects yet';

	/// en: 'Add subject'
	String get addSubject => 'Add subject';

	/// en: 'Remove {subject}'
	String removeSubject({required Object subject}) => 'Remove ${subject}';

	/// en: 'Add a subject'
	String get addTitle => 'Add a subject';

	/// en: 'Folio uses it to suggest banks and papers.'
	String get addBody => 'Folio uses it to suggest banks and papers.';

	/// en: 'For example: Chemistry (Class 10)'
	String get addHint => 'For example: Chemistry (Class 10)';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Board'
	String get board => 'Board';

	/// en: 'State board, other'
	String get boardOther => 'State board, other';

	/// en: 'Usual paper format'
	String get paperFormat => 'Usual paper format';

	/// en: 'Sections A, B, C (board style)'
	String get formatSections => 'Sections A, B, C (board style)';

	/// en: 'One list of questions'
	String get formatList => 'One list of questions';

	/// en: 'Round marks to'
	String get roundMarks => 'Round marks to';

	/// en: 'Whole marks'
	String get roundWhole => 'Whole marks';

	/// en: 'Half marks'
	String get roundHalf => 'Half marks';

	/// en: 'Late work'
	String get lateWork => 'Late work';

	/// en: 'Accept for 7 days, marked late'
	String get lateSeven => 'Accept for 7 days, marked late';

	/// en: 'Accept until I close it'
	String get lateUntil => 'Accept until I close it';

	/// en: 'Don’t accept'
	String get lateNone => 'Don’t accept';
}

// Path: assignments.due.presets
class Translations$assignments$due$presets$en {
	Translations$assignments$due$presets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Monday'
	String get monday => 'Monday';

	/// en: 'In a week'
	String get week => 'In a week';

	/// en: 'Pick a date'
	String get custom => 'Pick a date';
}

// Path: assignments.due.times
class Translations$assignments$due$times$en {
	Translations$assignments$due$times$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '9:00 am'
	String get morning => '9:00 am';

	/// en: '5:00 pm'
	String get afternoon => '5:00 pm';

	/// en: '11:59 pm'
	String get night => '11:59 pm';
}

// Path: assignments.due.picker
class Translations$assignments$due$picker$en {
	Translations$assignments$due$picker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Due date'
	String get help => 'Due date';

	/// en: 'Set due date'
	String get confirm => 'Set due date';
}

// Path: assignments.due.latePicker
class Translations$assignments$due$latePicker$en {
	Translations$assignments$due$latePicker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Accept late work until'
	String get help => 'Accept late work until';

	/// en: 'Set date'
	String get confirm => 'Set date';
}

// Path: assignments.errors.load
class Translations$assignments$errors$load$en {
	Translations$assignments$errors$load$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your classes. Check your connection and try again.'
	String get classes => 'Couldn\'t load your classes. Check your connection and try again.';

	/// en: 'Couldn't load your papers. Check your connection and try again.'
	String get papers => 'Couldn\'t load your papers. Check your connection and try again.';

	/// en: 'Couldn't load that paper. Check your connection and try again.'
	String get paper => 'Couldn\'t load that paper. Check your connection and try again.';

	/// en: 'Couldn't load your question banks. Check your connection and try again.'
	String get banks => 'Couldn\'t load your question banks. Check your connection and try again.';

	/// en: 'Couldn't load questions. Check your connection and try again.'
	String get questions => 'Couldn\'t load questions. Check your connection and try again.';

	/// en: 'Couldn't load past assignments. Check your connection and try again.'
	String get past => 'Couldn\'t load past assignments. Check your connection and try again.';
}

// Path: assignments.kinds.help
class Translations$assignments$kinds$help$en {
	Translations$assignments$kinds$help$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Low stakes, for practising at home.'
	String get practice => 'Low stakes, for practising at home.';

	/// en: 'Classwork or homework.'
	String get worksheet => 'Classwork or homework.';

	/// en: 'Doodle's hints start off for a test.'
	String get test => 'Doodle\'s hints start off for a test.';

	/// en: 'A short check on one topic.'
	String get quiz => 'A short check on one topic.';

	/// en: 'Extra practice on something a student asked about.'
	String get practiceSet => 'Extra practice on something a student asked about.';
}

// Path: assignments.labels.type
class Translations$assignments$labels$type$en {
	Translations$assignments$labels$type$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Group'
	String get group => 'Group';
}

// Path: assignments.labels.difficulty
class Translations$assignments$labels$difficulty$en {
	Translations$assignments$labels$difficulty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Hard'
	String get hard => 'Hard';
}

// Path: assignments.questions.tabs
class Translations$assignments$questions$tabs$en {
	Translations$assignments$questions$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A paper'
	String get paper => 'A paper';

	/// en: 'Question banks'
	String get bank => 'Question banks';

	/// en: 'Past assignments'
	String get past => 'Past assignments';

	/// en: 'Paper'
	String get paperShort => 'Paper';

	/// en: 'Banks'
	String get bankShort => 'Banks';

	/// en: 'Past work'
	String get pastShort => 'Past work';
}

// Path: assignments.review.rows
class Translations$assignments$review$rows$en {
	Translations$assignments$review$rows$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Kind'
	String get kind => 'Kind';

	/// en: 'Instructions'
	String get instructions => 'Instructions';

	/// en: 'Due'
	String get due => 'Due';

	/// en: 'Options'
	String get options => 'Options';
}

// Path: assignments.review.editRow
class Translations$assignments$review$editRow$en {
	Translations$assignments$review$editRow$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Edit classes'
	String get classes => 'Edit classes';

	/// en: 'Edit questions'
	String get questions => 'Edit questions';

	/// en: 'Edit marks'
	String get marks => 'Edit marks';

	/// en: 'Edit title'
	String get title => 'Edit title';

	/// en: 'Edit kind'
	String get kind => 'Edit kind';

	/// en: 'Edit instructions'
	String get instructions => 'Edit instructions';

	/// en: 'Edit due'
	String get due => 'Edit due';

	/// en: 'Edit options'
	String get options => 'Edit options';
}

// Path: assignments.sources.bank
class Translations$assignments$sources$bank$en {
	Translations$assignments$sources$bank$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading your banks…'
	String get loading => 'Loading your banks…';

	/// en: 'No question banks yet.'
	String get emptyTitle => 'No question banks yet.';

	/// en: 'Add questions to a bank, then pick them here.'
	String get emptyBody => 'Add questions to a bank, then pick them here.';

	/// en: 'Open Question banks'
	String get openBanks => 'Open Question banks';

	/// en: 'All banks'
	String get allBanks => 'All banks';

	/// en: 'All types'
	String get allTypes => 'All types';

	/// en: 'No questions match.'
	String get noMatch => 'No questions match.';

	/// en: 'No questions in this bank yet.'
	String get noneInBank => 'No questions in this bank yet.';
}

// Path: assignments.sources.paper
class Translations$assignments$sources$paper$en {
	Translations$assignments$sources$paper$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading your papers…'
	String get loading => 'Loading your papers…';

	/// en: 'No papers here yet.'
	String get emptyTitle => 'No papers here yet.';

	/// en: 'Build one in Papers, or pick from your banks.'
	String get emptyBody => 'Build one in Papers, or pick from your banks.';

	/// en: 'Open Papers'
	String get openPapers => 'Open Papers';

	/// en: 'Using a paper adds all its questions. You can still remove or add single ones.'
	String get tip => 'Using a paper adds all its questions. You can still remove or add single ones.';

	/// en: 'Every question from {title} is already in.'
	String allIn({required Object title}) => 'Every question from ${title} is already in.';

	/// en: '(one) {{n} question added from {title}} (other) {{n} questions added from {title}}'
	String added({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question added from ${title}',
		other: '${n} questions added from ${title}',
	);

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Added'
	String get addedButton => 'Added';

	/// en: 'Use this paper'
	String get use => 'Use this paper';

	/// en: 'Adding…'
	String get adding => 'Adding…';

	/// en: 'Open {title}, {meta}'
	String open({required Object title, required Object meta}) => 'Open ${title}, ${meta}';

	/// en: 'Loading the paper…'
	String get loadingOne => 'Loading the paper…';

	/// en: 'All added'
	String get allAdded => 'All added';

	/// en: 'Add all {count}'
	String addAll({required Object count}) => 'Add all ${count}';

	/// en: 'This paper has no questions yet.'
	String get noQuestions => 'This paper has no questions yet.';

	/// en: 'All papers'
	String get allPapers => 'All papers';
}

// Path: assignments.sources.past
class Translations$assignments$sources$past$en {
	Translations$assignments$sources$past$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading past assignments…'
	String get loading => 'Loading past assignments…';

	/// en: 'No past assignments yet.'
	String get emptyTitle => 'No past assignments yet.';

	/// en: 'Once an assignment closes, its questions show up here with how many got each right.'
	String get emptyBody => 'Once an assignment closes, its questions show up here with how many got each right.';

	/// en: 'This assignment had no questions.'
	String get noQuestions => 'This assignment had no questions.';

	/// en: 'No questions match.'
	String get noMatch => 'No questions match.';

	/// en: 'No answers yet from {name}'
	String noAnswers({required Object name}) => 'No answers yet from ${name}';

	/// en: '{rate} of {name} got it right'
	String right({required Object rate, required Object name}) => '${rate} of ${name} got it right';

	/// en: '{rate} of {name} got it right on {date}'
	String rightOn({required Object rate, required Object name, required Object date}) => '${rate} of ${name} got it right on ${date}';
}

// Path: assignments.summary.mix
class Translations$assignments$summary$mix$en {
	Translations$assignments$summary$mix$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{n} MCQ'
	String mcq({required Object n}) => '${n} MCQ';

	/// en: '{n} MSQ'
	String msq({required Object n}) => '${n} MSQ';

	/// en: '{n} numerical'
	String nat({required Object n}) => '${n} numerical';

	/// en: '{n} written'
	String subjective({required Object n}) => '${n} written';

	/// en: '{n} fill in the blanks'
	String fillBlank({required Object n}) => '${n} fill in the blanks';

	/// en: '{n} match the following'
	String match({required Object n}) => '${n} match the following';

	/// en: '{n} put in order'
	String ordering({required Object n}) => '${n} put in order';

	/// en: '{groups} of {parts}'
	String groups({required Object groups, required Object parts}) => '${groups} of ${parts}';
}

// Path: assignments.summary.options
class Translations$assignments$summary$options$en {
	Translations$assignments$summary$options$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'late work accepted'
	String get late => 'late work accepted';

	/// en: 'late work accepted until {date}'
	String lateUntil({required Object date}) => 'late work accepted until ${date}';

	/// en: 'shuffled for each student'
	String get shuffle => 'shuffled for each student';

	/// en: 'Doodle hints on'
	String get doodle => 'Doodle hints on';

	/// en: 'answers shown after it closes'
	String get answers => 'answers shown after it closes';

	/// en: 'None'
	String get none => 'None';
}

// Path: assignments.summary.due
class Translations$assignments$summary$due$en {
	Translations$assignments$summary$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Due today'
	String get today => 'Due today';

	/// en: 'Due tomorrow'
	String get tomorrow => 'Due tomorrow';

	/// en: 'Due {day}'
	String day({required Object day}) => 'Due ${day}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';
}

// Path: auth.form.busy
class Translations$auth$form$busy$en {
	Translations$auth$form$busy$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Signing in…'
	String get signIn => 'Signing in…';

	/// en: 'Creating your account…'
	String get create => 'Creating your account…';

	/// en: 'Sending…'
	String get send => 'Sending…';

	/// en: 'Checking…'
	String get verify => 'Checking…';
}

// Path: banks.editor.assertion
class Translations$banks$editor$assertion$en {
	Translations$banks$editor$assertion$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Assertion (A)'
	String get assertion => 'Assertion (A)';

	/// en: 'Copper is used for household wiring.'
	String get assertionHint => 'Copper is used for household wiring.';

	/// en: 'Reason (R)'
	String get reason => 'Reason (R)';

	/// en: 'Copper has a low resistivity.'
	String get reasonHint => 'Copper has a low resistivity.';

	/// en: 'Correct option'
	String get correct => 'Correct option';

	/// en: 'The four standard options are filled in for you. It stays editable in this form.'
	String get help => 'The four standard options are filled in for you. It stays editable in this form.';

	/// en: 'Write the assertion.'
	String get writeAssertion => 'Write the assertion.';

	/// en: 'Write the reason.'
	String get writeReason => 'Write the reason.';

	List<String> get options => [
		'A and R are true, R explains A',
		'A and R are true, R does not explain A',
		'A is true, R is false',
		'A is false, R is true',
	];
}

// Path: banks.editor.blanks
class Translations$banks$editor$blanks$en {
	Translations$banks$editor$blanks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sentence'
	String get sentence => 'Sentence';

	/// en: 'The SI unit of charge is the {blank}.'
	String hint({required Object blank}) => 'The SI unit of charge is the ${blank}.';

	/// en: 'Insert blank at cursor'
	String get insert => 'Insert blank at cursor';

	/// en: 'Blanks show as {a}, {b}. One blank also works as a one-word answer.'
	String insertHelp({required Object a, required Object b}) => 'Blanks show as ${a}, ${b}. One blank also works as a one-word answer.';

	/// en: 'Accepted answers'
	String get accepted => 'Accepted answers';

	/// en: 'Add a blank to the sentence to set its answers.'
	String get addFirst => 'Add a blank to the sentence to set its answers.';

	/// en: 'Text is matched without case or extra spaces. Numbers accept a tolerance you set.'
	String get matchHelp => 'Text is matched without case or extra spaces. Numbers accept a tolerance you set.';

	/// en: 'Your sentence shows here.'
	String get preview => 'Your sentence shows here.';

	/// en: 'Text'
	String get text => 'Text';

	/// en: 'Number'
	String get number => 'Number';

	/// en: 'Separate answers with commas'
	String get separate => 'Separate answers with commas';

	/// en: 'Tolerance ±'
	String get tolerance => 'Tolerance ±';

	/// en: 'Write the sentence.'
	String get writeSentence => 'Write the sentence.';

	/// en: 'Add at least one blank with {button}.'
	String addBlank({required Object button}) => 'Add at least one blank with ${button}.';

	/// en: 'Number the blanks {first} to {last} with no gaps.'
	String gaps({required Object first, required Object last}) => 'Number the blanks ${first} to ${last} with no gaps.';

	/// en: 'Give at least one accepted answer.'
	String get needAnswer => 'Give at least one accepted answer.';

	/// en: 'A number blank accepts numbers only.'
	String get numbersOnly => 'A number blank accepts numbers only.';

	/// en: 'Use a tolerance of 0 or more.'
	String get tolZero => 'Use a tolerance of 0 or more.';
}

// Path: banks.editor.choice
class Translations$banks$editor$choice$en {
	Translations$banks$editor$choice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which instrument measures current in a circuit?'
	String get mcqHint => 'Which instrument measures current in a circuit?';

	/// en: 'Which of these does resistance depend on? Pick all that apply.'
	String get msqHint => 'Which of these does resistance depend on? Pick all that apply.';

	/// en: 'Options'
	String get options => 'Options';

	/// en: 'Tick every right answer.'
	String get tickMany => 'Tick every right answer.';

	/// en: 'Tick the right answer.'
	String get tickOne => 'Tick the right answer.';

	/// en: 'Option {letter}'
	String option({required Object letter}) => 'Option ${letter}';

	/// en: 'Option {letter} is right'
	String optionRight({required Object letter}) => 'Option ${letter} is right';

	/// en: 'Remove option {letter}'
	String removeOption({required Object letter}) => 'Remove option ${letter}';

	/// en: 'Add option'
	String get addOption => 'Add option';

	/// en: 'Right answer'
	String get rightAnswer => 'Right answer';

	/// en: 'Mark as right'
	String get markRight => 'Mark as right';

	/// en: 'Add at least 2 options.'
	String get needTwo => 'Add at least 2 options.';

	/// en: 'Pick the right answer.'
	String get pickRight => 'Pick the right answer.';

	/// en: 'Tick at least one right answer.'
	String get tickOneRight => 'Tick at least one right answer.';
}

// Path: banks.editor.fields
class Translations$banks$editor$fields$en {
	Translations$banks$editor$fields$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question'
	String get question => 'Question';

	/// en: 'Write the question.'
	String get writeQuestion => 'Write the question.';

	/// en: 'Answer'
	String get answer => 'Answer';

	/// en: 'Marking'
	String get marking => 'Marking';

	/// en: 'Students see'
	String get studentsSee => 'Students see';

	/// en: 'Fill in every item, or remove the empty ones.'
	String get fillEvery => 'Fill in every item, or remove the empty ones.';
}

// Path: banks.editor.group
class Translations$banks$editor$group$en {
	Translations$banks$editor$group$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Give the group a title or a passage.'
	String get needTitle => 'Give the group a title or a passage.';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Reading a circuit'
	String get titleHint => 'Reading a circuit';

	/// en: 'Passage, data or diagram'
	String get passage => 'Passage, data or diagram';

	/// en: 'A student connects a 6 V battery and two resistors in series with an ammeter…'
	String get passageHint => 'A student connects a 6 V battery and two resistors in series with an ammeter…';

	/// en: 'Printed once, above the parts.'
	String get passageHelp => 'Printed once, above the parts.';

	/// en: 'Parts'
	String get parts => 'Parts';

	/// en: 'No parts yet. Add the first one by its type.'
	String get noParts => 'No parts yet. Add the first one by its type.';

	/// en: 'Add a part'
	String get addPart => 'Add a part';

	/// en: 'Parts print as (a), (b), (c) under one number. Marks add up from the parts. A part you take out stays in the bank as its own question.'
	String get partsHelp => 'Parts print as (a), (b), (c) under one number. Marks add up from the parts. A part you take out stays in the bank as its own question.';

	/// en: 'Save group'
	String get save => 'Save group';

	/// en: 'Untitled part'
	String get untitledPart => 'Untitled part';

	/// en: 'Edit part {part}'
	String editPart({required Object part}) => 'Edit part ${part}';

	/// en: 'Move part {part} up'
	String moveUp({required Object part}) => 'Move part ${part} up';

	/// en: 'Move part {part} down'
	String moveDown({required Object part}) => 'Move part ${part} down';

	/// en: 'Take part {part} out of the group'
	String takeOut({required Object part}) => 'Take part ${part} out of the group';
}

// Path: banks.editor.match
class Translations$banks$editor$match$en {
	Translations$banks$editor$match$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Match each quantity in List I with its SI unit in List II.'
	String get hint => 'Match each quantity in List I with its SI unit in List II.';

	/// en: 'Kind'
	String get kind => 'Kind';

	/// en: 'One to one'
	String get oneToOne => 'One to one';

	/// en: 'Matrix match'
	String get matrix => 'Matrix match';

	/// en: 'Each item in List II is used once, like most board papers.'
	String get oneHelp => 'Each item in List II is used once, like most board papers.';

	/// en: 'A row can match several items, like JEE matrix match.'
	String get manyHelp => 'A row can match several items, like JEE matrix match.';

	/// en: 'Lists can be different lengths.'
	String get lengths => 'Lists can be different lengths.';

	/// en: 'Answer key'
	String get key => 'Answer key';

	/// en: 'Tick where a List I row matches a List II item.'
	String get keyHelp => 'Tick where a List I row matches a List II item.';

	/// en: 'A wrong extra tick cancels one right one.'
	String get wrongTick => 'A wrong extra tick cancels one right one.';

	/// en: 'Item {label}'
	String item({required Object label}) => 'Item ${label}';

	/// en: 'Remove {label}'
	String remove({required Object label}) => 'Remove ${label}';

	/// en: 'Add to List I'
	String get addToI => 'Add to List I';

	/// en: 'Add to List II'
	String get addToII => 'Add to List II';

	/// en: '{a} matches {b}'
	String matches({required Object a, required Object b}) => '${a} matches ${b}';

	/// en: 'Tick at least one match in the answer key.'
	String get tickOne => 'Tick at least one match in the answer key.';
}

// Path: banks.editor.nat
class Translations$banks$editor$nat$en {
	Translations$banks$editor$nat$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A wire of resistance 12 Ω carries 0.5 A. Find the potential difference across it.'
	String get hint => 'A wire of resistance 12 Ω carries 0.5 A. Find the potential difference across it.';

	/// en: 'Tolerance'
	String get tolerance => 'Tolerance';

	/// en: '± allowed either side'
	String get toleranceHelp => '± allowed either side';

	/// en: 'Students get the marks for any answer within the tolerance. Write the unit if it matters.'
	String get note => 'Students get the marks for any answer within the tolerance. Write the unit if it matters.';

	/// en: 'Give the answer.'
	String get giveAnswer => 'Give the answer.';

	/// en: 'Use a number, 0 or more.'
	String get numberZero => 'Use a number, 0 or more.';
}

// Path: banks.editor.ordering
class Translations$banks$editor$ordering$en {
	Translations$banks$editor$ordering$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Put the stages of the water cycle in order.'
	String get hint => 'Put the stages of the water cycle in order.';

	/// en: 'Items, in the correct order'
	String get items => 'Items, in the correct order';

	/// en: 'Add an item'
	String get addItem => 'Add an item';

	/// en: 'The order you type is the answer. Students see them shuffled. Drag the grip, or use the arrows, to reorder.'
	String get help => 'The order you type is the answer. Students see them shuffled. Drag the grip, or use the arrows, to reorder.';

	/// en: 'Each neighbouring pair in the right order earns a share, so one early slip costs little.'
	String get adjacent => 'Each neighbouring pair in the right order earns a share, so one early slip costs little.';

	/// en: 'Each item in its exact place earns a share.'
	String get perPosition => 'Each item in its exact place earns a share.';

	/// en: 'Marks only for the whole sequence right.'
	String get allOrNothing => 'Marks only for the whole sequence right.';

	/// en: 'Don't convert'
	String get dontConvert => 'Don\'t convert';

	/// en: 'Convert to MCQ'
	String get convert => 'Convert to MCQ';

	/// en: 'Drag to reorder'
	String get drag => 'Drag to reorder';

	/// en: 'Item {n}'
	String item({required Object n}) => 'Item ${n}';

	/// en: 'Move item {n} up'
	String moveUp({required Object n}) => 'Move item ${n} up';

	/// en: 'Move item {n} down'
	String moveDown({required Object n}) => 'Move item ${n} down';

	/// en: 'Remove item {n}'
	String remove({required Object n}) => 'Remove item ${n}';

	/// en: 'An MCQ needs at least 3 items to make four different sequences.'
	String get needThree => 'An MCQ needs at least 3 items to make four different sequences.';

	/// en: 'Fill in every item to see the four sequences.'
	String get fillAll => 'Fill in every item to see the four sequences.';

	/// en: 'Saved as a separate MCQ in this bank when you save. The right sequence is in green.'
	String get savedNote => 'Saved as a separate MCQ in this bank when you save. The right sequence is in green.';

	/// en: 'Add at least 2 items.'
	String get needTwo => 'Add at least 2 items.';

	/// en: 'An MCQ needs at least 3 items.'
	String get convertNeed => 'An MCQ needs at least 3 items.';
}

// Path: banks.editor.points
class Translations$banks$editor$points$en {
	Translations$banks$editor$points$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marking points'
	String get title => 'Marking points';

	/// en: 'What a full answer has to say, and the marks for each.'
	String get help => 'What a full answer has to say, and the marks for each.';

	/// en: 'Ammeter in series'
	String get placeholder => 'Ammeter in series';

	/// en: 'Remove marking point {n}'
	String remove({required Object n}) => 'Remove marking point ${n}';

	/// en: 'Add a marking point'
	String get add => 'Add a marking point';

	/// en: '(one) {The points add up to {sum} of {total} mark.} (other) {The points add up to {sum} of {total} marks.}'
	String sum({required num n, required Object sum, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'The points add up to ${sum} of ${total} mark.',
		other: 'The points add up to ${sum} of ${total} marks.',
	);
}

// Path: banks.editor.shell
class Translations$banks$editor$shell$en {
	Translations$banks$editor$shell$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Edit · {kind}'
	String edit({required Object kind}) => 'Edit · ${kind}';

	/// en: 'New · {kind}'
	String create({required Object kind}) => 'New · ${kind}';

	/// en: '{group} in {bank}'
	String partOf({required Object group, required Object bank}) => '${group} in ${bank}';

	/// en: 'Loading the question…'
	String get loading => 'Loading the question…';

	/// en: 'Save question'
	String get save => 'Save question';

	/// en: 'Variables'
	String get variables => 'Variables';

	/// en: 'Folio changes these between variants. Keep their names in braces as they are.'
	String get variablesNote => 'Folio changes these between variants. Keep their names in braces as they are.';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Difficulty'
	String get difficulty => 'Difficulty';
}

// Path: banks.editor.trueFalse
class Translations$banks$editor$trueFalse$en {
	Translations$banks$editor$trueFalse$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Statement'
	String get statement => 'Statement';

	/// en: 'Light travels faster in glass than in air.'
	String get hint => 'Light travels faster in glass than in air.';

	/// en: 'The statement is'
	String get isLabel => 'The statement is';

	/// en: 'True'
	String get trueLabel => 'True';

	/// en: 'False'
	String get falseLabel => 'False';

	/// en: 'Saved as an MCQ with two options, so it prints and marks like one.'
	String get help => 'Saved as an MCQ with two options, so it prints and marks like one.';

	/// en: 'Write the statement.'
	String get write => 'Write the statement.';
}

// Path: banks.editor.working
class Translations$banks$editor$working$en {
	Translations$banks$editor$working$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student working'
	String get title => 'Student working';

	/// en: 'Ask students to upload a photo or PDF of their method. The auto-marked answer is unaffected.'
	String get help => 'Ask students to upload a photo or PDF of their method. The auto-marked answer is unaffected.';

	/// en: 'Not needed'
	String get notNeeded => 'Not needed';

	/// en: 'Optional'
	String get optionalLabel => 'Optional';

	/// en: 'Required'
	String get requiredLabel => 'Required';

	/// en: 'Marks for working'
	String get marksFor => 'Marks for working';

	/// en: 'of {points}'
	String ofPoints({required Object points}) => 'of ${points}';

	/// en: 'Images or PDF · up to 3 files · you mark the working'
	String get files => 'Images or PDF · up to 3 files · you mark the working';
}

// Path: banks.editor.written
class Translations$banks$editor$written$en {
	Translations$banks$editor$written$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'State Ohm's law and describe an experiment to verify it.'
	String get hint => 'State Ohm\'s law and describe an experiment to verify it.';

	/// en: 'Explain how a fuse protects a household circuit.'
	String get essayHint => 'Explain how a fuse protects a household circuit.';

	/// en: 'Fewest words'
	String get fewest => 'Fewest words';

	/// en: 'Most words'
	String get most => 'Most words';

	/// en: 'The paper leaves about one line per 12 words.'
	String get linesHelp => 'The paper leaves about one line per 12 words.';

	/// en: 'What a strong answer covers'
	String get strong => 'What a strong answer covers';

	/// en: 'Ideal answer'
	String get ideal => 'Ideal answer';

	/// en: 'A fuse melts when the current is too high, breaking the circuit before wires overheat…'
	String get essayIdealHint => 'A fuse melts when the current is too high, breaking the circuit before wires overheat…';

	/// en: 'The current through a conductor is proportional to the potential difference across it…'
	String get idealHint => 'The current through a conductor is proportional to the potential difference across it…';

	/// en: 'Say what a strong answer covers.'
	String get sayStrong => 'Say what a strong answer covers.';

	/// en: 'Write the ideal answer.'
	String get writeIdeal => 'Write the ideal answer.';

	/// en: 'Use a whole number.'
	String get wholeNumber => 'Use a whole number.';

	/// en: 'At least the fewest.'
	String get atLeastFewest => 'At least the fewest.';
}

// Path: banks.labels.sort
class Translations$banks$labels$sort$en {
	Translations$banks$labels$sort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Newest first'
	String get newest => 'Newest first';

	/// en: 'Hardest first'
	String get hardest => 'Hardest first';

	/// en: 'Most marks first'
	String get mostMarks => 'Most marks first';

	/// en: 'By type'
	String get byType => 'By type';
}

// Path: banks.labels.difficulty
class Translations$banks$labels$difficulty$en {
	Translations$banks$labels$difficulty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Hard'
	String get hard => 'Hard';
}

// Path: banks.scoring.name
class Translations$banks$scoring$name$en {
	Translations$banks$scoring$name$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Per pair'
	String get perPair => 'Per pair';

	/// en: 'Per row'
	String get perRow => 'Per row';

	/// en: 'Adjacent pairs'
	String get adjacentPairs => 'Adjacent pairs';

	/// en: 'Per position'
	String get perPosition => 'Per position';

	/// en: 'All or nothing'
	String get allOrNothing => 'All or nothing';
}

// Path: banks.scoring.matchRule
class Translations$banks$scoring$matchRule$en {
	Translations$banks$scoring$matchRule$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every correct pair earns its share.'
	String get perPair => 'Every correct pair earns its share.';

	/// en: 'A row earns its marks only if every match in it is right.'
	String get perRow => 'A row earns its marks only if every match in it is right.';

	/// en: 'Marks only if every match is right.'
	String get allOrNothing => 'Marks only if every match is right.';
}

// Path: banks.types.long
class Translations$banks$types$long$en {
	Translations$banks$types$long$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Multiple choice'
	String get mcq => 'Multiple choice';

	/// en: 'Pick all that apply'
	String get msq => 'Pick all that apply';

	/// en: 'Numerical answer'
	String get nat => 'Numerical answer';

	/// en: 'Written answer'
	String get subjective => 'Written answer';

	/// en: 'Fill in the blanks'
	String get fillBlank => 'Fill in the blanks';

	/// en: 'Match the following'
	String get match => 'Match the following';

	/// en: 'Put in order'
	String get ordering => 'Put in order';

	/// en: 'Question group'
	String get group => 'Question group';
}

// Path: banks.types.short
class Translations$banks$types$short$en {
	Translations$banks$types$short$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Group'
	String get group => 'Group';
}

// Path: banks.types.kind
class Translations$banks$types$kind$en {
	Translations$banks$types$kind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'True or false'
	String get trueFalse => 'True or false';

	/// en: 'Assertion and reason'
	String get assertionReason => 'Assertion and reason';

	/// en: 'Essay or long answer'
	String get essay => 'Essay or long answer';
}

// Path: classes.assignment.chip
class Translations$classes$assignment$chip$en {
	Translations$classes$assignment$chip$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'missing'
	String get missing => 'missing';

	/// en: 'not in'
	String get notIn => 'not in';

	/// en: 'to mark'
	String get toMark => 'to mark';

	/// en: 'handed in'
	String get handedIn => 'handed in';

	/// en: 'handed in late'
	String get handedInLate => 'handed in late';

	/// en: 'not handed in yet'
	String get notHandedIn => 'not handed in yet';

	/// en: '{score} of {points}'
	String scoreOf({required Object score, required Object points}) => '${score} of ${points}';

	/// en: 'released'
	String get released => 'released';

	/// en: 'reminded'
	String get reminded => 'reminded';

	/// en: '{tip}. Open their answers'
	String openAnswers({required Object tip}) => '${tip}. Open their answers';
}

// Path: classes.assignment.detail
class Translations$classes$assignment$detail$en {
	Translations$classes$assignment$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Open a name to see their answers and leave a note.'
	String get openName => 'Open a name to see their answers and leave a note.';

	/// en: 'No students in {name} yet.'
	String noStudents({required Object name}) => 'No students in ${name} yet.';

	/// en: 'Remind {n} who haven't handed in'
	String remind({required Object n}) => 'Remind ${n} who haven\'t handed in';

	/// en: 'Reminding…'
	String get reminding => 'Reminding…';

	/// en: '(one) {Release {n} mark} (other) {Release {n} marks}'
	String release({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Release ${n} mark',
		other: 'Release ${n} marks',
	);

	/// en: 'Releasing…'
	String get releasing => 'Releasing…';

	/// en: 'No new marks to release'
	String get noNewMarks => 'No new marks to release';

	/// en: '(one) {Released marks to {n} student} (other) {Released marks to {n} students}'
	String releasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Released marks to ${n} student',
		other: 'Released marks to ${n} students',
	);

	/// en: '(one) {Marks released to {n} student} (other) {Marks released to {n} students}'
	String marksReleasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Marks released to ${n} student',
		other: 'Marks released to ${n} students',
	);

	/// en: 'Review marks'
	String get review => 'Review marks';

	/// en: 'Delete assignment'
	String get delete => 'Delete assignment';

	/// en: 'Assignment options'
	String get options => 'Assignment options';

	/// en: '{title} deleted'
	String deleted({required Object title}) => '${title} deleted';
}

// Path: classes.assignment.draft
class Translations$classes$assignment$draft$en {
	Translations$classes$assignment$draft$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'As set'
	String get asSet => 'As set';

	/// en: 'Assigned to {name}, due {date}'
	String assigned({required Object name, required Object date}) => 'Assigned to ${name}, due ${date}';

	/// en: 'Draft deleted'
	String get deleted => 'Draft deleted';

	/// en: 'Not assigned yet. Pick a due date to send it to {name}.'
	String hint({required Object name}) => 'Not assigned yet. Pick a due date to send it to ${name}.';

	/// en: 'Assign to {name}'
	String assign({required Object name}) => 'Assign to ${name}';

	/// en: 'Assigning…'
	String get assigning => 'Assigning…';

	/// en: 'Delete draft'
	String get delete => 'Delete draft';

	/// en: 'Draft options'
	String get options => 'Draft options';
}

// Path: classes.attendance.cols
class Translations$classes$attendance$cols$en {
	Translations$classes$attendance$cols$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'This session'
	String get session => 'This session';

	/// en: 'This month'
	String get month => 'This month';

	/// en: 'Last 5'
	String get last5 => 'Last 5';
}

// Path: classes.format.relDay
class Translations$classes$format$relDay$en {
	Translations$classes$format$relDay$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: classes.format.due
class Translations$classes$format$due$en {
	Translations$classes$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today'
	String get today => 'Due today';

	/// en: 'Due tomorrow'
	String get tomorrow => 'Due tomorrow';

	/// en: 'Due in {days} days'
	String inDays({required Object days}) => 'Due in ${days} days';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';
}

// Path: classes.format.ago
class Translations$classes$format$ago$en {
	Translations$classes$format$ago$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '{n} min ago'
	String minutes({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hours({required Object n}) => '${n} h ago';
}

// Path: classes.format.preset
class Translations$classes$format$preset$en {
	Translations$classes$format$preset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'In 3 days'
	String get in3Days => 'In 3 days';

	/// en: 'In a week'
	String get inAWeek => 'In a week';
}

// Path: classes.format.lateWork
class Translations$classes$format$lateWork$en {
	Translations$classes$format$lateWork$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Late work accepted'
	String get accepted => 'Late work accepted';

	/// en: 'Late work until {date}, {time}'
	String until({required Object date, required Object time}) => 'Late work until ${date}, ${time}';
}

// Path: classes.header.tabs
class Translations$classes$header$tabs$en {
	Translations$classes$header$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stream'
	String get stream => 'Stream';

	/// en: 'Assignments'
	String get assignments => 'Assignments';

	/// en: 'Students'
	String get students => 'Students';

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Materials'
	String get materials => 'Materials';
}

// Path: classes.labels.attendance
class Translations$classes$labels$attendance$en {
	Translations$classes$labels$attendance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Absent'
	String get absent => 'Absent';

	/// en: 'not marked'
	String get notMarked => 'not marked';
}

// Path: classes.labels.kind
class Translations$classes$labels$kind$en {
	Translations$classes$labels$kind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';
}

// Path: classes.labels.group
class Translations$classes$labels$group$en {
	Translations$classes$labels$group$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To mark'
	String get toMark => 'To mark';

	/// en: 'Coming up'
	String get comingUp => 'Coming up';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Drafts'
	String get drafts => 'Drafts';
}

// Path: classes.labels.type
class Translations$classes$labels$type$en {
	Translations$classes$labels$type$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Fill in the blanks'
	String get fillBlank => 'Fill in the blanks';

	/// en: 'Match the following'
	String get match => 'Match the following';

	/// en: 'Put in order'
	String get ordering => 'Put in order';

	/// en: 'Question group'
	String get group => 'Question group';
}

// Path: classes.labels.preset
class Translations$classes$labels$preset$en {
	Translations$classes$labels$preset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'True or false'
	String get trueFalse => 'True or false';

	/// en: 'Assertion and reason'
	String get assertionReason => 'Assertion and reason';

	/// en: 'Essay'
	String get essay => 'Essay';
}

// Path: classes.marking.answer
class Translations$classes$marking$answer$en {
	Translations$classes$marking$answer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No answer written.'
	String get noAnswerWritten => 'No answer written.';

	/// en: 'No answer'
	String get noAnswer => 'No answer';

	/// en: 'right'
	String get tickRight => 'right';

	/// en: 'wrong'
	String get tickWrong => 'wrong';

	/// en: 'Key'
	String get key => 'Key';

	/// en: 'Key: {items}'
	String keyLine({required Object items}) => 'Key: ${items}';

	/// en: 'Right order'
	String get rightOrder => 'Right order';

	/// en: 'Right order: {items}'
	String rightOrderLine({required Object items}) => 'Right order: ${items}';

	/// en: 'Blank {id}: {answer}, {verdict}'
	String blank({required Object id, required Object answer, required Object verdict}) => 'Blank ${id}: ${answer}, ${verdict}';

	/// en: 'left empty'
	String get leftEmpty => 'left empty';

	/// en: 'empty'
	String get empty => 'empty';

	/// en: 'Not matched'
	String get notMatched => 'Not matched';

	/// en: 'Shared by every part'
	String get shared => 'Shared by every part';

	/// en: 'Working'
	String get working => 'Working';

	/// en: 'Working missing'
	String get workingMissing => 'Working missing';

	/// en: 'Working photo {name}'
	String workingPhoto({required Object name}) => 'Working photo ${name}';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Downloaded {name}'
	String downloaded({required Object name}) => 'Downloaded ${name}';

	/// en: 'Couldn't download {name}. Try again.'
	String downloadFailed({required Object name}) => 'Couldn\'t download ${name}. Try again.';

	/// en: 'Download {name}'
	String download({required Object name}) => 'Download ${name}';
}

// Path: classes.marking.card
class Translations$classes$marking$card$en {
	Translations$classes$marking$card$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marked'
	String get marked => 'Marked';

	/// en: 'To mark'
	String get toMark => 'To mark';

	/// en: 'Set a mark to save'
	String get setMark => 'Set a mark to save';

	/// en: 'Feedback for the student (optional)'
	String get feedbackHint => 'Feedback for the student (optional)';

	/// en: 'Save changes'
	String get saveChanges => 'Save changes';

	/// en: 'Save mark'
	String get saveMark => 'Save mark';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Correct'
	String get correct => 'Correct';

	/// en: 'Partly right'
	String get partlyRight => 'Partly right';

	/// en: 'Not correct'
	String get notCorrect => 'Not correct';

	/// en: 'Auto-marked'
	String get autoMarked => 'Auto-marked';

	/// en: '(one) {Auto-marked {auto} of {total} — the method mark is yours} (other) {Auto-marked {auto} of {total} — the {n} method marks are yours}'
	String autoScore({required num n, required Object auto, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Auto-marked ${auto} of ${total} — the method mark is yours',
		other: 'Auto-marked ${auto} of ${total} — the ${n} method marks are yours',
	);
}

// Path: classes.marking.drawer
class Translations$classes$marking$drawer$en {
	Translations$classes$marking$drawer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mark with Folio'
	String get title => 'Mark with Folio';

	/// en: 'Loading the answers…'
	String get loading => 'Loading the answers…';

	/// en: 'Nothing handed in yet'
	String get noneTitle => 'Nothing handed in yet';

	/// en: 'Answers show here as students hand in.'
	String get noneBody => 'Answers show here as students hand in.';

	/// en: '(one) {{title} · {n} answer to mark} (other) {{title} · {n} answers to mark}'
	String toMarkSubtitle({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${title} · ${n} answer to mark',
		other: '${title} · ${n} answers to mark',
	);

	/// en: '(one) {{done} of {n} answer marked} (other) {{done} of {n} answers marked}'
	String markedOf({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${done} of ${n} answer marked',
		other: '${done} of ${n} answers marked',
	);

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Review later'
	String get reviewLater => 'Review later';

	/// en: '(one) {The answer is marked automatically. Check each student's working, add the method mark, then save.} (other) {The answer is marked automatically. Check each student's working, add the {n} method marks, then save.}'
	String autoMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'The answer is marked automatically. Check each student\'s working, add the method mark, then save.',
		other: 'The answer is marked automatically. Check each student\'s working, add the ${n} method marks, then save.',
	);

	/// en: 'Set each mark with the stepper, add a line of feedback, then save.'
	String get subjectiveNoPoints => 'Set each mark with the stepper, add a line of feedback, then save.';

	/// en: 'Tick the marking points each answer meets. The mark follows the ticks until you change it with the stepper.'
	String get subjectivePoints => 'Tick the marking points each answer meets. The mark follows the ticks until you change it with the stepper.';

	/// en: '{type} answers are marked automatically when students hand in.'
	String autoOnly({required Object type}) => '${type} answers are marked automatically when students hand in.';

	/// en: 'No answers to this question yet.'
	String get noAnswers => 'No answers to this question yet.';

	/// en: '{type} · {pending} of {total} to mark'
	String chipPending({required Object type, required Object pending, required Object total}) => '${type} · ${pending} of ${total} to mark';

	/// en: '{type} · all marked'
	String chipDone({required Object type}) => '${type} · all marked';

	/// en: 'Working required'
	String get workingRequired => 'Working required';

	/// en: 'Working optional'
	String get workingOptional => 'Working optional';

	/// en: 'Marking points'
	String get markingPoints => 'Marking points';

	/// en: 'Model answer'
	String get modelAnswer => 'Model answer';
}

// Path: classes.marking.handIn
class Translations$classes$marking$handIn$en {
	Translations$classes$marking$handIn$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'handed in {date}, {time}'
	String handedInAt({required Object date, required Object time}) => 'handed in ${date}, ${time}';

	/// en: 'late'
	String get late => 'late';

	/// en: 'No answers from {name} yet.'
	String noAnswers({required Object name}) => 'No answers from ${name} yet.';

	/// en: 'Their answer'
	String get theirAnswer => 'Their answer';

	/// en: '{score} of {points}'
	String score({required Object score, required Object points}) => '${score} of ${points}';

	/// en: '{score} of {points} · released'
	String scoreReleased({required Object score, required Object points}) => '${score} of ${points} · released';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Note to the student'
	String get noteTitle => 'Note to the student';

	/// en: 'Marks are released, so {name} sees this note straight away.'
	String noteReleased({required Object name}) => 'Marks are released, so ${name} sees this note straight away.';

	/// en: '{name} sees this note when you release the marks.'
	String noteHeld({required Object name}) => '${name} sees this note when you release the marks.';

	/// en: 'What went well, and what to work on next'
	String get noteHint => 'What went well, and what to work on next';

	/// en: 'Save note'
	String get saveNote => 'Save note';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';
}

// Path: classes.marks.cell
class Translations$classes$marks$cell$en {
	Translations$classes$marks$cell$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To mark'
	String get toMark => 'To mark';

	/// en: 'Missing'
	String get missing => 'Missing';

	/// en: 'Not in'
	String get notIn => 'Not in';
}

// Path: classes.marks.detail
class Translations$classes$marks$detail$en {
	Translations$classes$marks$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{score}/{points} ({percent}%)'
	String score({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)';

	/// en: '{score}/{points} ({percent}%), late'
	String scoreLate({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), late';

	/// en: 'handed in, to mark'
	String get toMark => 'handed in, to mark';

	/// en: 'missing'
	String get missing => 'missing';

	/// en: 'not handed in yet'
	String get notIn => 'not handed in yet';
}

// Path: classes.students.cols
class Translations$classes$students$cols$en {
	Translations$classes$students$cols$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll'
	String get roll => 'Roll';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'On time'
	String get onTime => 'On time';

	/// en: 'Trend'
	String get trend => 'Trend';

	/// en: 'Flags'
	String get flags => 'Flags';

	/// en: 'Last seen'
	String get lastSeen => 'Last seen';
}

// Path: common.enums.questionType
class Translations$common$enums$questionType$en {
	Translations$common$enums$questionType$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Fill in the blanks'
	String get fillBlank => 'Fill in the blanks';

	/// en: 'Match the following'
	String get match => 'Match the following';

	/// en: 'Put in order'
	String get ordering => 'Put in order';

	/// en: 'Question group'
	String get group => 'Question group';
}

// Path: common.enums.typeShort
class Translations$common$enums$typeShort$en {
	Translations$common$enums$typeShort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Group'
	String get group => 'Group';
}

// Path: common.enums.difficulty
class Translations$common$enums$difficulty$en {
	Translations$common$enums$difficulty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Hard'
	String get hard => 'Hard';
}

// Path: common.enums.preset
class Translations$common$enums$preset$en {
	Translations$common$enums$preset$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'True or false'
	String get trueFalse => 'True or false';

	/// en: 'Assertion and reason'
	String get assertionReason => 'Assertion and reason';

	/// en: 'Essay'
	String get essay => 'Essay';
}

// Path: common.enums.assignmentKind
class Translations$common$enums$assignmentKind$en {
	Translations$common$enums$assignmentKind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';
}

// Path: common.enums.attendance
class Translations$common$enums$attendance$en {
	Translations$common$enums$attendance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Absent'
	String get absent => 'Absent';
}

// Path: common.enums.doubtKind
class Translations$common$enums$doubtKind$en {
	Translations$common$enums$doubtKind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doubt'
	String get doubt => 'Doubt';

	/// en: 'More time'
	String get moreTime => 'More time';

	/// en: 'Mark query'
	String get markQuery => 'Mark query';
}

// Path: common.format.relDay
class Translations$common$format$relDay$en {
	Translations$common$format$relDay$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: common.format.due
class Translations$common$format$due$en {
	Translations$common$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';
}

// Path: common.format.ago
class Translations$common$format$ago$en {
	Translations$common$format$ago$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '{n} min ago'
	String minutes({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hours({required Object n}) => '${n} h ago';
}

// Path: common.format.about
class Translations$common$format$about$en {
	Translations$common$format$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'about {n} min'
	String minutes({required Object n}) => 'about ${n} min';

	/// en: 'about {h} h'
	String hours({required Object h}) => 'about ${h} h';

	/// en: 'about {h} h {m} min'
	String hoursMinutes({required Object h, required Object m}) => 'about ${h} h ${m} min';
}

// Path: common.format.duration
class Translations$common$format$duration$en {
	Translations$common$format$duration$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{m}m'
	String minutes({required Object m}) => '${m}m';

	/// en: '{h}h'
	String hours({required Object h}) => '${h}h';

	/// en: '{h}h {m}m'
	String hoursMinutes({required Object h, required Object m}) => '${h}h ${m}m';
}

// Path: doubts.format.about
class Translations$doubts$format$about$en {
	Translations$doubts$format$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'about {n} min'
	String minutes({required Object n}) => 'about ${n} min';

	/// en: 'about {h} h'
	String hours({required Object h}) => 'about ${h} h';

	/// en: 'about {h} h {m} min'
	String hoursMinutes({required Object h, required Object m}) => 'about ${h} h ${m} min';
}

// Path: doubts.format.ago
class Translations$doubts$format$ago$en {
	Translations$doubts$format$ago$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '{n} min ago'
	String minutes({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hours({required Object n}) => '${n} h ago';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: doubts.labels.kind
class Translations$doubts$labels$kind$en {
	Translations$doubts$labels$kind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Asks for more time'
	String get extension => 'Asks for more time';

	/// en: 'Asks about a mark'
	String get markQuery => 'Asks about a mark';
}

// Path: doubts.labels.status
class Translations$doubts$labels$status$en {
	Translations$doubts$labels$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'In class'
	String get inClass => 'In class';

	/// en: 'Solved'
	String get solved => 'Solved';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';

	/// en: 'Open'
	String get open => 'Open';
}

// Path: folio.card.types
class Translations$folio$card$types$en {
	Translations$folio$card$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Group'
	String get group => 'Group';
}

// Path: folio.card.difficulty
class Translations$folio$card$difficulty$en {
	Translations$folio$card$difficulty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Hard'
	String get hard => 'Hard';
}

// Path: folio.chats.groups
class Translations$folio$chats$groups$en {
	Translations$folio$chats$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'This week'
	String get thisWeek => 'This week';

	/// en: 'Earlier'
	String get earlier => 'Earlier';
}

// Path: folio.docs.status
class Translations$folio$docs$status$en {
	Translations$folio$docs$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Uploaded · Folio reads it once connected'
	String get uploaded => 'Uploaded · Folio reads it once connected';

	/// en: 'Folio is reading it'
	String get reading => 'Folio is reading it';

	/// en: 'Ready'
	String get ready => 'Ready';

	/// en: 'Couldn't read this file. Try uploading it again.'
	String get failed => 'Couldn\'t read this file. Try uploading it again.';
}

// Path: folio.format.due
class Translations$folio$format$due$en {
	Translations$folio$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';
}

// Path: folio.greeting.suggest
class Translations$folio$greeting$suggest$en {
	Translations$folio$greeting$suggest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Make a 20 mark test on {chapter} for {className}'
	String testChapter({required Object chapter, required Object className}) => 'Make a 20 mark test on ${chapter} for ${className}';

	/// en: 'Make a 20 mark test for {name}'
	String testClass({required Object name}) => 'Make a 20 mark test for ${name}';

	/// en: 'Make a 20 mark test from my banks'
	String get testAny => 'Make a 20 mark test from my banks';

	/// en: 'Picks from your banks'
	String get testSub => 'Picks from your banks';

	/// en: 'Help me mark {title}'
	String mark({required Object title}) => 'Help me mark ${title}';

	/// en: '(one) {{n} written answer waiting} (other) {{n} written answers waiting}'
	String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} written answer waiting',
		other: '${n} written answers waiting',
	);

	/// en: '{n} to mark in {className}'
	String markCount({required Object n, required Object className}) => '${n} to mark in ${className}';

	/// en: 'Help me write a marking scheme'
	String get markScheme => 'Help me write a marking scheme';

	/// en: 'For a written question'
	String get markSchemeSub => 'For a written question';

	/// en: 'Plan tomorrow’s lesson: {title}'
	String plan({required Object title}) => 'Plan tomorrow’s lesson: ${title}';

	/// en: '{minutes} minutes, with an exit ticket'
	String planMinutes({required Object minutes}) => '${minutes} minutes, with an exit ticket';

	/// en: 'Plan a 40 minute lesson'
	String get planAny => 'Plan a 40 minute lesson';

	/// en: 'With an exit ticket'
	String get planAnySub => 'With an exit ticket';

	/// en: 'Why is {name} slipping on {chapter}?'
	String student({required Object name, required Object chapter}) => 'Why is ${name} slipping on ${chapter}?';

	/// en: 'Looks at their recent work'
	String get studentSub => 'Looks at their recent work';

	/// en: 'Who needs help this week?'
	String get studentAny => 'Who needs help this week?';

	/// en: 'Looks at recent marks across your classes'
	String get studentAnySub => 'Looks at recent marks across your classes';
}

// Path: folioVoice.examples.test
class Translations$folioVoice$examples$test$en {
	Translations$folioVoice$examples$test$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Make an electricity test for tomorrow'
	String get gloss => 'Make an electricity test for tomorrow';

	/// en: 'Folio picks questions from your banks, sets the due date and reads the test back: class, questions, marks, due date and who is told. It is released only when you say “haan”.'
	String get what => 'Folio picks questions from your banks, sets the due date and reads the test back: class, questions, marks, due date and who is told. It is released only when you say “haan”.';
}

// Path: folioVoice.examples.attendance
class Translations$folioVoice$examples$attendance$en {
	Translations$folioVoice$examples$attendance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Take attendance, everyone is here'
	String get gloss => 'Take attendance, everyone is here';

	/// en: 'Folio matches the names to your class list, reads back who is present and absent, and saves it only when you say “haan”.'
	String get what => 'Folio matches the names to your class list, reads back who is present and absent, and saves it only when you say “haan”.';
}

// Path: folioVoice.examples.remind
class Translations$folioVoice$examples$remind$en {
	Translations$folioVoice$examples$remind$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Remind everyone who hasn’t handed in'
	String get gloss => 'Remind everyone who hasn’t handed in';

	/// en: 'Folio finds who hasn’t handed in the latest assignment, reads back the names and the message, and sends it only when you say “haan”.'
	String get what => 'Folio finds who hasn’t handed in the latest assignment, reads back the names and the message, and sends it only when you say “haan”.';
}

// Path: folioVoice.examples.report
class Translations$folioVoice$examples$report$en {
	Translations$folioVoice$examples$report$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How is my class doing?'
	String get gloss => 'How is my class doing?';

	/// en: 'Read only. Folio speaks the averages, the weakest chapter and missed work from Reports. Nothing changes, so there is nothing to confirm.'
	String get what => 'Read only. Folio speaks the averages, the weakest chapter and missed work from Reports. Nothing changes, so there is nothing to confirm.';
}

// Path: folioVoice.examples.doubts
class Translations$folioVoice$examples$doubts$en {
	Translations$folioVoice$examples$doubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where are students getting stuck?'
	String get gloss => 'Where are students getting stuck?';

	/// en: 'Read only. Folio speaks back where students are stuck, from Doubts, with a button to open them.'
	String get what => 'Read only. Folio speaks back where students are stuck, from Doubts, with a button to open them.';
}

// Path: folioVoice.readback.rows
class Translations$folioVoice$readback$rows$en {
	Translations$folioVoice$readback$rows$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What'
	String get change => 'What';

	/// en: 'The change, in one line: a test, attendance, a reminder'
	String get changeHint => 'The change, in one line: a test, attendance, a reminder';

	/// en: 'Class'
	String get classroom => 'Class';

	/// en: 'Which class, and how many students'
	String get classroomHint => 'Which class, and how many students';

	/// en: 'When'
	String get due => 'When';

	/// en: 'The due date or the time'
	String get dueHint => 'The due date or the time';

	/// en: 'Who is told'
	String get told => 'Who is told';

	/// en: 'Students notified, if anyone'
	String get toldHint => 'Students notified, if anyone';
}

// Path: folioVoice.readback.pill
class Translations$folioVoice$readback$pill$en {
	Translations$folioVoice$readback$pill$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing to confirm yet'
	String get none => 'Nothing to confirm yet';

	/// en: 'Waiting for your yes'
	String get waiting => 'Waiting for your yes';

	/// en: 'Confirmed'
	String get confirmed => 'Confirmed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';
}

// Path: folioVoice.stage.hint
class Translations$folioVoice$stage$hint$en {
	Translations$folioVoice$stage$hint$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stopped. Folio is listening.'
	String get interrupted => 'Stopped. Folio is listening.';

	/// en: 'Tap to talk. Speak over Folio any time to stop it.'
	String get idle => 'Tap to talk. Speak over Folio any time to stop it.';

	/// en: 'Connecting to Folio…'
	String get connecting => 'Connecting to Folio…';

	/// en: 'Listening. Tap the mic to end.'
	String get listening => 'Listening. Tap the mic to end.';

	/// en: 'Folio is answering. Speak to interrupt.'
	String get speaking => 'Folio is answering. Speak to interrupt.';

	/// en: 'Folio is building your practice set. It takes about half a minute; keep the call open.'
	String get workingPractice => 'Folio is building your practice set. It takes about half a minute; keep the call open.';

	/// en: 'Folio is working on it. It takes about half a minute; keep the call open.'
	String get working => 'Folio is working on it. It takes about half a minute; keep the call open.';
}

// Path: folioVoice.stage.head
class Translations$folioVoice$stage$head$en {
	Translations$folioVoice$stage$head$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Waiting for the Folio service'
	String get waiting => 'Waiting for the Folio service';

	/// en: 'Tap the mic to talk'
	String get idle => 'Tap the mic to talk';

	/// en: 'Connecting…'
	String get connecting => 'Connecting…';

	/// en: 'Listening'
	String get listening => 'Listening';

	/// en: 'Speaking'
	String get speaking => 'Speaking';

	/// en: 'Working…'
	String get working => 'Working…';
}

// Path: home.doubts.headline
class Translations$home$doubts$headline$en {
	Translations$home$doubts$headline$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No open doubts'
	String get none => 'No open doubts';

	/// en: '(one) {{n} open doubt from your students} (other) {{n} open doubts from your students}'
	String fromStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} open doubt from your students',
		other: '${n} open doubts from your students',
	);

	/// en: '{name}'
	String whoName({required Object name}) => '${name}';

	/// en: '(one) {{n} student} (other) {{n} students}'
	String whoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} student',
		other: '${n} students',
	);

	/// en: '{who} in {className}'
	String inClass({required Object who, required Object className}) => '${who} in ${className}';

	/// en: '{who} has a doubt'
	String hasOne({required Object who}) => '${who} has a doubt';

	/// en: '{who} have doubts'
	String hasMany({required Object who}) => '${who} have doubts';

	/// en: '{who} asked about Q{q}'
	String askedQ({required Object who, required Object q}) => '${who} asked about Q${q}';

	/// en: '{who} asked about {title}'
	String askedTitle({required Object who, required Object title}) => '${who} asked about ${title}';

	/// en: 'the same question'
	String get sameQuestion => 'the same question';
}

// Path: home.doubts.meter
class Translations$home$doubts$meter$en {
	Translations$home$doubts$meter$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} open doubt} (other) {{n} open doubts}'
	String total({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} open doubt',
		other: '${n} open doubts',
	);

	/// en: '{total}, on {title}'
	String onTitle({required Object total, required Object title}) => '${total}, on ${title}';

	/// en: '{n} of {total} are from {className}'
	String fromClass({required Object n, required Object total, required Object className}) => '${n} of ${total} are from ${className}';

	/// en: '{n} of {total} are on {place}'
	String onPlace({required Object n, required Object total, required Object place}) => '${n} of ${total} are on ${place}';
}

// Path: home.folio.suggest
class Translations$home$folio$suggest$en {
	Translations$home$folio$suggest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A 10-minute recap on {chapter}'
	String recap({required Object chapter}) => 'A 10-minute recap on ${chapter}';

	/// en: 'A 10-minute recap on {chapter} for {className}'
	String recapFor({required Object chapter, required Object className}) => 'A 10-minute recap on ${chapter} for ${className}';

	/// en: 'Feedback drafts for {title}'
	String feedback({required Object title}) => 'Feedback drafts for ${title}';

	/// en: 'A warm-up quiz for {title}'
	String warmUp({required Object title}) => 'A warm-up quiz for ${title}';

	/// en: 'Report card for {name}'
	String reportCard({required Object name}) => 'Report card for ${name}';

	List<String> get defaults => [
		'A 10-question practice set',
		'A unit test from my banks',
		'Report cards for a class',
	];
}

// Path: home.format.about
class Translations$home$format$about$en {
	Translations$home$format$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'about {n} min'
	String minutes({required Object n}) => 'about ${n} min';

	/// en: 'about {h} h'
	String hours({required Object h}) => 'about ${h} h';

	/// en: 'about {h} h {m} min'
	String hoursMinutes({required Object h, required Object m}) => 'about ${h} h ${m} min';
}

// Path: home.format.duration
class Translations$home$format$duration$en {
	Translations$home$format$duration$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{m}m'
	String minutes({required Object m}) => '${m}m';

	/// en: '{h}h'
	String hours({required Object h}) => '${h}h';

	/// en: '{h}h {m}m'
	String hoursMinutes({required Object h, required Object m}) => '${h}h ${m}m';
}

// Path: home.greeting.deskSetup
class Translations$home$greeting$deskSetup$en {
	Translations$home$greeting$deskSetup$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Let's'
	String get lead => 'Let\'s';

	/// en: 'get you set up.'
	String get marked => 'get you set up.';
}

// Path: home.greeting.deskClear
class Translations$home$greeting$deskClear$en {
	Translations$home$greeting$deskClear$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The desk'
	String get lead => 'The desk';

	/// en: 'is clear.'
	String get marked => 'is clear.';
}

// Path: home.greeting.deskBusy
class Translations$home$greeting$deskBusy$en {
	Translations$home$greeting$deskBusy$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Let's'
	String get lead => 'Let\'s';

	/// en: 'clear the desk.'
	String get marked => 'clear the desk.';
}

// Path: home.progress.left
class Translations$home$progress$left$en {
	Translations$home$progress$left$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Only a few minutes left.'
	String get fewMinutes => 'Only a few minutes left.';

	/// en: '(one) {About {n} minute left.} (other) {About {n} minutes left.}'
	String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'About ${n} minute left.',
		other: 'About ${n} minutes left.',
	);

	/// en: '(one) {About {n} hour left.} (other) {About {n} hours left.}'
	String hours({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'About ${n} hour left.',
		other: 'About ${n} hours left.',
	);

	/// en: 'About {h} h {m} min left.'
	String hoursMinutes({required Object h, required Object m}) => 'About ${h} h ${m} min left.';
}

// Path: home.tomorrow.headline
class Translations$home$tomorrow$headline$en {
	Translations$home$tomorrow$headline$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No classes tomorrow'
	String get none => 'No classes tomorrow';

	/// en: '(one) {{n} class, ready} (other) {{n} classes, all ready}'
	String allReady({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} class, ready',
		other: '${n} classes, all ready',
	);

	/// en: '(one) {{n} class to prepare} (other) {{n} classes to prepare}'
	String toPrepare({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} class to prepare',
		other: '${n} classes to prepare',
	);

	/// en: '(one) {{n} class, {ready} ready} (other) {{n} classes, {ready} ready}'
	String someReady({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} class, ${ready} ready',
		other: '${n} classes, ${ready} ready',
	);
}

// Path: landing.bento.banks
class Translations$landing$bento$banks$en {
	Translations$landing$bento$banks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question banks'
	String get overline => 'Question banks';

	/// en: 'Every question you've ever set, ready to reuse'
	String get title => 'Every question you\'ve ever set, ready to reuse';

	/// en: 'Sorted by class, chapter and difficulty. Search it, filter it, or let Folio pick a balanced set.'
	String get body => 'Sorted by class, chapter and difficulty. Search it, filter it, or let Folio pick a balanced set.';

	List<String> get tags => [
		'Ohm\'s law',
		'Refraction',
		'Lens formula',
		'Electric power',
		'Magnetism',
		'Class 9',
		'Class 10',
	];
}

// Path: landing.bento.variants
class Translations$landing$bento$variants$en {
	Translations$landing$bento$variants$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Variants'
	String get overline => 'Variants';

	/// en: 'Same method, fresh numbers'
	String get title => 'Same method, fresh numbers';

	/// en: 'Only the values change, and they're always shown, so marking stays fair.'
	String get body => 'Only the values change, and they\'re always shown, so marking stays fair.';

	/// en: 'Resistance'
	String get resistance => 'Resistance';

	/// en: 'Current'
	String get current => 'Current';
}

// Path: landing.bento.marking
class Translations$landing$bento$marking$en {
	Translations$landing$bento$marking$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marking'
	String get overline => 'Marking';

	/// en: 'Folio drafts. You decide.'
	String get title => 'Folio drafts. You decide.';

	/// en: 'Feedback that starts with what went right.'
	String get body => 'Feedback that starts with what went right.';
}

// Path: landing.bento.reports
class Translations$landing$bento$reports$en {
	Translations$landing$bento$reports$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reports'
	String get overline => 'Reports';

	/// en: 'Report cards from real work'
	String get title => 'Report cards from real work';

	/// en: 'Every mark, every comment, one click.'
	String get body => 'Every mark, every comment, one click.';
}

// Path: landing.bento.plans
class Translations$landing$bento$plans$en {
	Translations$landing$bento$plans$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance and plans'
	String get overline => 'Attendance and plans';

	/// en: 'Tomorrow, already sorted'
	String get title => 'Tomorrow, already sorted';

	List<String> get topics => [
		'Refraction, part 2',
		'The lens formula',
		'Unit test review',
	];
}

// Path: landing.chats.folio
class Translations$landing$chats$folio$en {
	Translations$landing$chats$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Class 10 B · Physics'
	String get context => 'Class 10 B · Physics';

	/// en: 'Make 3 variants of Q4 for tomorrow.'
	String get ask => 'Make 3 variants of Q4 for tomorrow.';

	/// en: 'Done. I changed only the numbers, so the method stays the same.'
	String get reply => 'Done. I changed only the numbers, so the method stays the same.';

	/// en: 'Keep all three.'
	String get keep => 'Keep all three.';

	/// en: 'Added to tomorrow's paper. That's 3 of 5 done.'
	String get added => 'Added to tomorrow\'s paper. That\'s 3 of 5 done.';
}

// Path: landing.chats.doodle
class Translations$landing$chats$doodle$en {
	Translations$landing$chats$doodle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Physics · Ohm's law'
	String get context => 'Physics · Ohm\'s law';

	/// en: 'I don't get Q4.'
	String get stuck => 'I don\'t get Q4.';

	/// en: 'Let's take it slowly. Which two values does the question give you?'
	String get slow => 'Let\'s take it slowly. Which two values does the question give you?';

	/// en: 'R = 12 Ω and I = 0.5 A'
	String get values => 'R = 12 Ω and I = 0.5 A';

	/// en: 'Right, both of them. Now, which formula links V, I and R?'
	String get formula => 'Right, both of them. Now, which formula links V, I and R?';
}

// Path: landing.desk.sheet
class Translations$landing$desk$sheet$en {
	Translations$landing$desk$sheet$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Diya S. · Class 10 B'
	String get student => 'Diya S. · Class 10 B';

	/// en: 'Unit test · Ohm's law'
	String get test => 'Unit test · Ohm\'s law';

	/// en: 'Q4. '
	String get q4 => 'Q4. ';

	/// en: 'A wire has resistance {resistance} and carries {current}. Find the voltage.'
	String question({required Object resistance, required Object current}) => 'A wire has resistance ${resistance} and carries ${current}. Find the voltage.';
}

// Path: landing.desk.progress
class Translations$landing$desk$progress$en {
	Translations$landing$desk$progress$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '2 of 5 done today'
	String get title => '2 of 5 done today';

	/// en: 'Then the evening is yours'
	String get line => 'Then the evening is yours';
}

// Path: landing.desk.folio
class Translations$landing$desk$folio$en {
	Translations$landing$desk$folio$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'I made 3 variants of Q4 for 10 B. Keep, edit or discard?'
	String get line => 'I made 3 variants of Q4 for 10 B. Keep, edit or discard?';

	List<String> get chips => [
		'Keep all',
		'Edit',
		'Discard',
	];
}

// Path: landing.desk.doodle
class Translations$landing$desk$doodle$en {
	Translations$landing$desk$doodle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'with Kabir · Q4'
	String get withStudent => 'with Kabir · Q4';

	/// en: 'What did you get for the current? Try I = V / R.'
	String get line => 'What did you get for the current? Try I = V / R.';
}

// Path: landing.footer.company
class Translations$landing$footer$company$en {
	Translations$landing$footer$company$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Company'
	String get title => 'Company';

	/// en: 'About'
	String get about => 'About';

	/// en: 'Contact'
	String get contact => 'Contact';

	/// en: 'Careers'
	String get careers => 'Careers';
}

// Path: landing.footer.help
class Translations$landing$footer$help$en {
	Translations$landing$footer$help$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Help'
	String get title => 'Help';

	/// en: 'Help centre'
	String get helpCentre => 'Help centre';

	/// en: 'Privacy policy'
	String get privacy => 'Privacy policy';

	/// en: 'Terms'
	String get terms => 'Terms';
}

// Path: landing.how.steps.0
class Translations$landing$how$steps$0$en {
	Translations$landing$how$steps$0$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Make'
	String get title => 'Make';

	/// en: 'Pick questions from your bank or ask Folio. Variants keep every student honest without extra work.'
	String get body => 'Pick questions from your bank or ask Folio. Variants keep every student honest without extra work.';
}

// Path: landing.how.steps.1
class Translations$landing$how$steps$1$en {
	Translations$landing$how$steps$1$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mark'
	String get title => 'Mark';

	/// en: 'Students submit on paper or on screen. Folio drafts marks and feedback; you check and release.'
	String get body => 'Students submit on paper or on screen. Folio drafts marks and feedback; you check and release.';
}

// Path: landing.how.steps.2
class Translations$landing$how$steps$2$en {
	Translations$landing$how$steps$2$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Grow'
	String get title => 'Grow';

	/// en: 'Doodle picks up where each student got stuck, and you see who needs you before the next class.'
	String get body => 'Doodle picks up where each student got stuck, and you see who needs you before the next class.';
}

// Path: landing.nav.sections
class Translations$landing$nav$sections$en {
	Translations$landing$nav$sections$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio and Doodle'
	String get ais => 'Folio and Doodle';

	/// en: 'How it works'
	String get how => 'How it works';

	/// en: 'What it does'
	String get features => 'What it does';

	/// en: 'For students'
	String get students => 'For students';
}

// Path: landing.studentDemo.reply
class Translations$landing$studentDemo$reply$en {
	Translations$landing$studentDemo$reply$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.'
	String get right => 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.';

	/// en: 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.'
	String get close => 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.';

	/// en: 'Not quite. Which formula links V, I and R?'
	String get miss => 'Not quite. Which formula links V, I and R?';
}

// Path: papers.labels.type
class Translations$papers$labels$type$en {
	Translations$papers$labels$type$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Group'
	String get group => 'Group';
}

// Path: papers.labels.difficulty
class Translations$papers$labels$difficulty$en {
	Translations$papers$labels$difficulty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Hard'
	String get hard => 'Hard';
}

// Path: papers.time.ago
class Translations$papers$time$ago$en {
	Translations$papers$time$ago$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '{n} min ago'
	String minutes({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hours({required Object n}) => '${n} h ago';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: papers.time.edited
class Translations$papers$time$edited$en {
	Translations$papers$time$edited$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'edited just now'
	String get now => 'edited just now';

	/// en: 'edited yesterday'
	String get yesterday => 'edited yesterday';

	/// en: 'edited {when}'
	String when({required Object when}) => 'edited ${when}';
}

// Path: reports.format.due
class Translations$reports$format$due$en {
	Translations$reports$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';
}

// Path: reports.labels.status
class Translations$reports$labels$status$en {
	Translations$reports$labels$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'On time'
	String get onTime => 'On time';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Missing'
	String get missing => 'Missing';

	/// en: 'Not due yet'
	String get none => 'Not due yet';
}

// Path: reports.labels.type
class Translations$reports$labels$type$en {
	Translations$reports$labels$type$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written'
	String get subjective => 'Written';

	/// en: 'Fill in the blanks'
	String get fillBlank => 'Fill in the blanks';

	/// en: 'Match the following'
	String get match => 'Match the following';

	/// en: 'Put in order'
	String get ordering => 'Put in order';
}

// Path: reports.period.label
class Translations$reports$period$label$en {
	Translations$reports$period$label$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Last month'
	String get w4 => 'Last month';

	/// en: 'Last 2 months'
	String get w8 => 'Last 2 months';

	/// en: 'This term'
	String get w12 => 'This term';

	/// en: 'Last 6 months'
	String get w26 => 'Last 6 months';
}

// Path: reports.period.phrase
class Translations$reports$period$phrase$en {
	Translations$reports$period$phrase$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'last month'
	String get w4 => 'last month';

	/// en: 'last 2 months'
	String get w8 => 'last 2 months';

	/// en: 'this term'
	String get w12 => 'this term';

	/// en: 'last 6 months'
	String get w26 => 'last 6 months';
}

// Path: shell.notifications.tabs
class Translations$shell$notifications$tabs$en {
	Translations$shell$notifications$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Needs you'
	String get needsYou => 'Needs you';

	/// en: 'To do'
	String get toDo => 'To do';

	/// en: 'From Folio'
	String get fromFolio => 'From Folio';

	/// en: 'From Doodle'
	String get fromDoodle => 'From Doodle';
}

// Path: shell.notifications.groups
class Translations$shell$notifications$groups$en {
	Translations$shell$notifications$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'Earlier'
	String get earlier => 'Earlier';
}

// Path: shell.notifications.actions
class Translations$shell$notifications$actions$en {
	Translations$shell$notifications$actions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Review'
	String get review => 'Review';

	/// en: 'Reply'
	String get reply => 'Reply';

	/// en: 'Start'
	String get start => 'Start';

	/// en: 'See marks'
	String get seeMarks => 'See marks';

	/// en: 'Open'
	String get openWork => 'Open';
}

// Path: student.classes.classwork
class Translations$student$classes$classwork$en {
	Translations$student$classes$classwork$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No classwork yet'
	String get emptyTitle => 'No classwork yet';

	/// en: 'Homework, tests and practice from this class show up here.'
	String get emptyBody => 'Homework, tests and practice from this class show up here.';
}

// Path: student.classes.counts
class Translations$student$classes$counts$en {
	Translations$student$classes$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: '(one) {{n} mark} (other) {{n} marks}'
	String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark',
		other: '${n} marks',
	);
}

// Path: student.classes.errors
class Translations$student$classes$errors$en {
	Translations$student$classes$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your classes. Check your connection and try again.'
	String get loadClasses => 'Couldn\'t load your classes. Check your connection and try again.';

	/// en: 'No class with that code. Check it with your teacher.'
	String get noClassForCode => 'No class with that code. Check it with your teacher.';

	/// en: 'Type all 6 letters of the code.'
	String get codeTooShort => 'Type all 6 letters of the code.';

	/// en: 'Couldn't reach Tarklo. Check your connection and try again.'
	String get offline => 'Couldn\'t reach Tarklo. Check your connection and try again.';

	/// en: 'Couldn't join {name}. Check your connection and try again.'
	String join({required Object name}) => 'Couldn\'t join ${name}. Check your connection and try again.';

	/// en: 'Couldn't mute {title}. Check your connection and try again.'
	String mute({required Object title}) => 'Couldn\'t mute ${title}. Check your connection and try again.';

	/// en: 'Couldn't unmute {title}. Check your connection and try again.'
	String unmute({required Object title}) => 'Couldn\'t unmute ${title}. Check your connection and try again.';

	/// en: 'Couldn't leave {title}. Check your connection and try again.'
	String leave({required Object title}) => 'Couldn\'t leave ${title}. Check your connection and try again.';

	/// en: 'Couldn't load the class stream. Check your connection and try again.'
	String get stream => 'Couldn\'t load the class stream. Check your connection and try again.';

	/// en: 'Couldn't load the materials. Check your connection and try again.'
	String get materials => 'Couldn\'t load the materials. Check your connection and try again.';

	/// en: 'Couldn't load who's in this class. Check your connection and try again.'
	String get people => 'Couldn\'t load who\'s in this class. Check your connection and try again.';

	/// en: 'Couldn't post your comment. Check your connection and try again.'
	String get comment => 'Couldn\'t post your comment. Check your connection and try again.';

	/// en: 'Couldn't open {name}. Check your connection and try again.'
	String openFile({required Object name}) => 'Couldn\'t open ${name}. Check your connection and try again.';

	/// en: 'Couldn't open this link. Ask your teacher to check it.'
	String get openLink => 'Couldn\'t open this link. Ask your teacher to check it.';

	/// en: 'Couldn't load the timetable.'
	String get timetable => 'Couldn\'t load the timetable.';
}

// Path: student.classes.format
class Translations$student$classes$format$en {
	Translations$student$classes$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$classes$format$relDay$en relDay = Translations$student$classes$format$relDay$en.internal(_root);
	late final Translations$student$classes$format$due$en due = Translations$student$classes$format$due$en.internal(_root);
}

// Path: student.classes.header
class Translations$student$classes$header$en {
	Translations$student$classes$header$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'code {code}'
	String code({required Object code}) => 'code ${code}';

	/// en: 'Muted'
	String get muted => 'Muted';

	/// en: 'Mute this class'
	String get mute => 'Mute this class';

	/// en: 'Unmute this class'
	String get unmute => 'Unmute this class';

	/// en: 'Leave class'
	String get leave => 'Leave class';

	/// en: 'More for {title}'
	String more({required Object title}) => 'More for ${title}';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';
}

// Path: student.classes.join
class Translations$student$classes$join$en {
	Translations$student$classes$join$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Join a class'
	String get title => 'Join a class';

	/// en: 'Type the 6-letter code from your teacher.'
	String get codeHint => 'Type the 6-letter code from your teacher.';

	/// en: 'Find class'
	String get find => 'Find class';

	/// en: 'Finding…'
	String get finding => 'Finding…';

	/// en: 'Class found'
	String get found => 'Class found';

	/// en: 'You'll see {name}'s homework, and {teacher} sees your work and the doubts you send.'
	String sees({required Object name, required Object teacher}) => 'You\'ll see ${name}\'s homework, and ${teacher} sees your work and the doubts you send.';

	/// en: '(one) {{value} student} (other) {{value} students}'
	String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${value} student',
		other: '${value} students',
	);

	/// en: 'Join'
	String get join => 'Join';

	/// en: 'Joining…'
	String get joining => 'Joining…';

	/// en: 'Not mine'
	String get notMine => 'Not mine';

	/// en: 'You're in {name}'
	String youAreIn({required Object name}) => 'You\'re in ${name}';

	/// en: 'Start homework'
	String get startHomework => 'Start homework';

	/// en: 'Join another class'
	String get another => 'Join another class';

	/// en: 'Open {title}'
	String open({required Object title}) => 'Open ${title}';

	/// en: 'Code letter {n}'
	String codeLetter({required Object n}) => 'Code letter ${n}';
}

// Path: student.classes.kinds
class Translations$student$classes$kinds$en {
	Translations$student$classes$kinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';
}

// Path: student.classes.leave
class Translations$student$classes$leave$en {
	Translations$student$classes$leave$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave {title}?'
	String title({required Object title}) => 'Leave ${title}?';

	/// en: 'You'll stop seeing its homework and posts. Your past marks stay with {teacher}. You can rejoin with the code.'
	String body({required Object teacher}) => 'You\'ll stop seeing its homework and posts. Your past marks stay with ${teacher}. You can rejoin with the code.';

	/// en: 'Leave class'
	String get confirm => 'Leave class';

	/// en: 'your teacher'
	String get yourTeacher => 'your teacher';
}

// Path: student.classes.list
class Translations$student$classes$list$en {
	Translations$student$classes$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{n} to do'
	String toDo({required Object n}) => '${n} to do';

	/// en: 'All done'
	String get allDone => 'All done';

	/// en: 'Muted'
	String get muted => 'Muted';
}

// Path: student.classes.materials
class Translations$student$classes$materials$en {
	Translations$student$classes$materials$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No materials yet'
	String get emptyTitle => 'No materials yet';

	/// en: 'Notes, videos and links from your teacher show up here.'
	String get emptyBody => 'Notes, videos and links from your teacher show up here.';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Opening…'
	String get opening => 'Opening…';

	/// en: 'Ask Doodle about it'
	String get askDoodle => 'Ask Doodle about it';

	/// en: 'Doodle isn't connected yet, so it can't talk you through {title}. Your teacher can still help: ask them from Doubts.'
	String doodleOff({required Object title}) => 'Doodle isn\'t connected yet, so it can\'t talk you through ${title}. Your teacher can still help: ask them from Doubts.';

	/// en: 'File'
	String get kindFile => 'File';

	/// en: 'PDF'
	String get kindPdf => 'PDF';

	/// en: 'Image'
	String get kindImage => 'Image';

	/// en: 'Video'
	String get kindVideo => 'Video';

	/// en: 'Link'
	String get kindLink => 'Link';
}

// Path: student.classes.page
class Translations$student$classes$page$en {
	Translations$student$classes$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Classes'
	String get title => 'Classes';

	/// en: 'Your classes, what your teachers post, and the material they share.'
	String get subtitle => 'Your classes, what your teachers post, and the material they share.';

	/// en: 'Loading your classes…'
	String get loading => 'Loading your classes…';

	/// en: 'You're not in a class yet'
	String get noClassesTitle => 'You\'re not in a class yet';

	/// en: 'Type the 6-letter code from your teacher in Join a class. Their homework and posts show up here.'
	String get noClassesBody => 'Type the 6-letter code from your teacher in Join a class. Their homework and posts show up here.';

	/// en: 'You'
	String get you => 'You';

	/// en: 'Y'
	String get youInitial => 'Y';
}

// Path: student.classes.people
class Translations$student$classes$people$en {
	Translations$student$classes$people$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No one here yet'
	String get emptyTitle => 'No one here yet';

	/// en: 'Your teacher and classmates show up here.'
	String get emptyBody => 'Your teacher and classmates show up here.';

	/// en: 'Teacher'
	String get teacher => 'Teacher';

	/// en: 'Teachers'
	String get teachers => 'Teachers';

	/// en: 'Classmates'
	String get classmates => 'Classmates';

	/// en: 'No classmates yet.'
	String get noClassmates => 'No classmates yet.';

	/// en: '(you)'
	String get you => '(you)';

	/// en: 'Classmates see your first name only. Your marks and Doodle chats are private.'
	String get privacy => 'Classmates see your first name only. Your marks and Doodle chats are private.';
}

// Path: student.classes.status
class Translations$student$classes$status$en {
	Translations$student$classes$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To do'
	String get todo => 'To do';

	/// en: 'Started'
	String get started => 'Started';

	/// en: 'Started · {done} of {total}'
	String startedOf({required Object done, required Object total}) => 'Started · ${done} of ${total}';

	/// en: 'Waiting for marks'
	String get waiting => 'Waiting for marks';

	/// en: 'Handed in late'
	String get handedLate => 'Handed in late';

	/// en: 'Missed'
	String get missed => 'Missed';

	/// en: 'Marked'
	String get marked => 'Marked';

	/// en: 'You can still hand it in until {date}.'
	String canHandIn({required Object date}) => 'You can still hand it in until ${date}.';

	/// en: 'No due date'
	String get noDueDate => 'No due date';

	/// en: 'Today, {time}'
	String todayAt({required Object time}) => 'Today, ${time}';

	/// en: 'Tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Tomorrow, ${time}';
}

// Path: student.classes.stream
class Translations$student$classes$stream$en {
	Translations$student$classes$stream$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No posts yet'
	String get emptyTitle => 'No posts yet';

	/// en: 'Your teacher's notes and homework show up here.'
	String get emptyBody => 'Your teacher\'s notes and homework show up here.';

	/// en: 'Pinned'
	String get pinned => 'Pinned';

	/// en: 'Posting…'
	String get posting => 'Posting…';

	/// en: 'Add a class comment'
	String get addComment => 'Add a class comment';

	/// en: 'Post'
	String get post => 'Post';

	/// en: 'Coming up'
	String get comingUp => 'Coming up';

	/// en: 'Nothing due.'
	String get nothingDue => 'Nothing due.';

	/// en: 'Timetable'
	String get timetable => 'Timetable';

	/// en: 'No classes on the timetable this week.'
	String get noTimetable => 'No classes on the timetable this week.';

	/// en: 'Open {label}'
	String open({required Object label}) => 'Open ${label}';
}

// Path: student.classes.tabs
class Translations$student$classes$tabs$en {
	Translations$student$classes$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stream'
	String get stream => 'Stream';

	/// en: 'Classwork'
	String get classwork => 'Classwork';

	/// en: 'Materials'
	String get materials => 'Materials';

	/// en: 'People'
	String get people => 'People';
}

// Path: student.classes.toasts
class Translations$student$classes$toasts$en {
	Translations$student$classes$toasts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications from {title} muted'
	String muted({required Object title}) => 'Notifications from ${title} muted';

	/// en: 'Notifications from {title} are back on'
	String unmuted({required Object title}) => 'Notifications from ${title} are back on';

	/// en: 'You left {title}'
	String left({required Object title}) => 'You left ${title}';

	/// en: 'Joined {title}'
	String joined({required Object title}) => 'Joined ${title}';

	/// en: 'Comment posted to the class'
	String get commentPosted => 'Comment posted to the class';
}

// Path: student.classes.waiting
class Translations$student$classes$waiting$en {
	Translations$student$classes$waiting$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing is waiting yet. New homework shows up here.'
	String get none => 'Nothing is waiting yet. New homework shows up here.';

	/// en: 'Nothing is waiting yet. Homework from {teacher} shows up here.'
	String noneTeacher({required Object teacher}) => 'Nothing is waiting yet. Homework from ${teacher} shows up here.';

	/// en: '{title} is waiting.'
	String one({required Object title}) => '${title} is waiting.';

	/// en: '{title} is waiting, {due}.'
	String oneDue({required Object title, required Object due}) => '${title} is waiting, ${due}.';

	/// en: '{n} more after that.'
	String more({required Object n}) => '${n} more after that.';
}

// Path: student.doodle.chats
class Translations$student$doodle$chats$en {
	Translations$student$doodle$chats$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No chats yet. What you ask Doodle shows up here.'
	String get empty => 'No chats yet. What you ask Doodle shows up here.';

	/// en: 'New chat'
	String get newChat => 'New chat';

	late final Translations$student$doodle$chats$groups$en groups = Translations$student$doodle$chats$groups$en.internal(_root);

	/// en: 'Talk with Doodle'
	String get untitledVoice => 'Talk with Doodle';

	/// en: 'Chat with Doodle'
	String get untitledChat => 'Chat with Doodle';

	/// en: 'Talk · {when}'
	String talkWhen({required Object when}) => 'Talk · ${when}';
}

// Path: student.doodle.composer
class Translations$student$doodle$composer$en {
	Translations$student$doodle$composer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Add a photo'
	String get addPhoto => 'Add a photo';

	/// en: 'Ask Doodle, in any language'
	String get hint => 'Ask Doodle, in any language';

	/// en: 'Talk'
	String get talk => 'Talk';

	/// en: 'Doodle gives hints, not answers. It asks before passing anything to your teacher.'
	String get footer => 'Doodle gives hints, not answers. It asks before passing anything to your teacher.';

	/// en: 'Send (Enter)'
	String get sendTip => 'Send (Enter)';

	/// en: 'Send'
	String get send => 'Send';
}

// Path: student.doodle.connection
class Translations$student$doodle$connection$en {
	Translations$student$doodle$connection$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doodle isn't connected yet, so it can't reply. Your message is saved here. If you're stuck now, ask your teacher from Doubts.'
	String get reply => 'Doodle isn\'t connected yet, so it can\'t reply. Your message is saved here. If you\'re stuck now, ask your teacher from Doubts.';

	/// en: 'Doodle reads photos of your working once it's connected. For now, type where you got stuck, or ask your teacher from Doubts.'
	String get photo => 'Doodle reads photos of your working once it\'s connected. For now, type where you got stuck, or ask your teacher from Doubts.';

	/// en: 'Talking to Doodle works once Doodle is connected. For now, type your question, or ask your teacher from Doubts.'
	String get voice => 'Talking to Doodle works once Doodle is connected. For now, type your question, or ask your teacher from Doubts.';

	/// en: 'Doodle can make practice sets from the marks you lost once it is connected.'
	String get sets => 'Doodle can make practice sets from the marks you lost once it is connected.';

	/// en: 'Doodle isn't connected yet, so it can't reply. Your message is saved. You can ask your teacher instead.'
	String get question => 'Doodle isn\'t connected yet, so it can\'t reply. Your message is saved. You can ask your teacher instead.';

	/// en: 'Doodle's voice isn't connected yet, so it can't listen or speak. Use Chat to save your questions, or ask your teacher.'
	String get voicePane => 'Doodle\'s voice isn\'t connected yet, so it can\'t listen or speak. Use Chat to save your questions, or ask your teacher.';
}

// Path: student.doodle.conversation
class Translations$student$doodle$conversation$en {
	Translations$student$doodle$conversation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Opening your chat…'
	String get opening => 'Opening your chat…';

	/// en: 'Hints, not answers'
	String get hints => 'Hints, not answers';

	/// en: 'Go to the question'
	String get goToQuestion => 'Go to the question';

	/// en: 'Talk instead'
	String get talkInstead => 'Talk instead';

	/// en: 'What are we learning today?'
	String get helloTitle => 'What are we learning today?';

	/// en: 'What are we learning, {name}?'
	String helloTitleName({required Object name}) => 'What are we learning, ${name}?';

	/// en: 'Ask about your homework, a chapter, or something you got wrong.'
	String get helloSub => 'Ask about your homework, a chapter, or something you got wrong.';

	/// en: 'Nothing in this chat yet. Ask Doodle below.'
	String get empty => 'Nothing in this chat yet. Ask Doodle below.';

	/// en: 'Hint {hint}'
	String hint({required Object hint}) => 'Hint ${hint}';

	/// en: 'Doodle is thinking'
	String get thinking => 'Doodle is thinking';
}

// Path: student.doodle.errors
class Translations$student$doodle$errors$en {
	Translations$student$doodle$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your chats. Check your connection and try again.'
	String get chats => 'Couldn\'t load your chats. Check your connection and try again.';

	/// en: 'Couldn't open this chat. Check your connection and try again.'
	String get thread => 'Couldn\'t open this chat. Check your connection and try again.';

	/// en: 'This chat isn't here any more.'
	String get chatMissing => 'This chat isn\'t here any more.';

	/// en: 'Couldn't send your message. Check your connection and try again.'
	String get send => 'Couldn\'t send your message. Check your connection and try again.';

	/// en: 'Couldn't load your practice sets. Check your connection and try again.'
	String get context => 'Couldn\'t load your practice sets. Check your connection and try again.';

	/// en: 'Couldn't load this question. Check your connection and try again.'
	String get question => 'Couldn\'t load this question. Check your connection and try again.';

	/// en: 'This question isn't here any more.'
	String get questionMissing => 'This question isn\'t here any more.';

	/// en: 'Couldn't send that. Check your connection and try again.'
	String get sendFailed => 'Couldn\'t send that. Check your connection and try again.';

	/// en: 'Couldn't send it to your teacher. Check your connection and try again.'
	String get doubt => 'Couldn\'t send it to your teacher. Check your connection and try again.';

	/// en: 'Couldn't add the photo. Check your connection and try again.'
	String get photo => 'Couldn\'t add the photo. Check your connection and try again.';

	/// en: 'Write what you want to ask.'
	String get writeQuestion => 'Write what you want to ask.';
}

// Path: student.doodle.escalation
class Translations$student$doodle$escalation$en {
	Translations$student$doodle$escalation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sent to your teacher'
	String get sent => 'Sent to your teacher';

	/// en: 'Your teacher can help with this'
	String get canHelp => 'Your teacher can help with this';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Send to my teacher'
	String get sendMine => 'Send to my teacher';

	/// en: 'Ask in Doubts'
	String get askDoubts => 'Ask in Doubts';

	/// en: 'Not now'
	String get notNow => 'Not now';

	/// en: 'Couldn't send it. Try again.'
	String get failed => 'Couldn\'t send it. Try again.';

	/// en: 'Open My doubts'
	String get openDoubts => 'Open My doubts';
}

// Path: student.doodle.format
class Translations$student$doodle$format$en {
	Translations$student$doodle$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: 'after your doubt'
	String get afterDoubt => 'after your doubt';

	/// en: 'Handed in'
	String get handedIn => 'Handed in';
}

// Path: student.doodle.page
class Translations$student$doodle$page$en {
	Translations$student$doodle$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your chats'
	String get chatsTitle => 'Your chats';

	/// en: 'Typed and spoken, with what came of each'
	String get chatsSub => 'Typed and spoken, with what came of each';

	/// en: 'Practice and Doodle'
	String get sideTitle => 'Practice and Doodle';

	/// en: 'Practice sets, your time today and how Doodle works'
	String get sideSub => 'Practice sets, your time today and how Doodle works';

	/// en: 'Practice sets and how Doodle works'
	String get sideButton => 'Practice sets and how Doodle works';
}

// Path: student.doodle.question
class Translations$student$doodle$question$en {
	Translations$student$doodle$question$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$doodle$question$chat$en chat = Translations$student$doodle$question$chat$en.internal(_root);
	late final Translations$student$doodle$question$handoff$en handoff = Translations$student$doodle$question$handoff$en.internal(_root);
	late final Translations$student$doodle$question$note$en note = Translations$student$doodle$question$note$en.internal(_root);
	late final Translations$student$doodle$question$page$en page = Translations$student$doodle$question$page$en.internal(_root);
	late final Translations$student$doodle$question$side$en side = Translations$student$doodle$question$side$en.internal(_root);
	late final Translations$student$doodle$question$voice$en voice = Translations$student$doodle$question$voice$en.internal(_root);
}

// Path: student.doodle.side
class Translations$student$doodle$side$en {
	Translations$student$doodle$side$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice sets'
	String get setsTitle => 'Practice sets';

	/// en: 'From your teachers, sent for you.'
	String get setsSub => 'From your teachers, sent for you.';

	/// en: 'No practice sets from your teachers right now.'
	String get setsEmpty => 'No practice sets from your teachers right now.';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Not tracked yet'
	String get notTracked => 'Not tracked yet';

	/// en: 'Your minutes with Doodle, against your school's daily limit, show here once Doodle is connected.'
	String get todayHelp => 'Your minutes with Doodle, against your school\'s daily limit, show here once Doodle is connected.';

	/// en: 'How Doodle works'
	String get how => 'How Doodle works';

	List<String> get rules => [
		'On homework, Doodle gives hints and asks questions. It doesn\'t give answers.',
		'In a test, Doodle is off if your teacher says so.',
		'When hints aren\'t enough, Doodle offers to pass your doubt to your teacher. Nothing goes without your OK.',
		'Your chats are private. A teacher only sees one if you share it with a doubt.',
	];

	/// en: 'From {teacher}'
	String from({required Object teacher}) => 'From ${teacher}';

	/// en: 'From your teacher'
	String get fromYours => 'From your teacher';

	/// en: 'Continue'
	String get resume => 'Continue';

	/// en: 'Start'
	String get start => 'Start';
}

// Path: student.doodle.suggestions
class Translations$student$doodle$suggestions$en {
	Translations$student$doodle$suggestions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Go over what I lost in {title}'
	String lostTitle({required Object title}) => 'Go over what I lost in ${title}';

	/// en: 'You got {score} of {total}'
	String lostDetail({required Object score, required Object total}) => 'You got ${score} of ${total}';

	/// en: 'Help me understand the marks I lost in {title}.'
	String lostPrompt({required Object title}) => 'Help me understand the marks I lost in ${title}.';

	/// en: 'Revise for {title}'
	String reviseTitle({required Object title}) => 'Revise for ${title}';

	/// en: 'Help me revise for {title}.'
	String revisePrompt({required Object title}) => 'Help me revise for ${title}.';

	/// en: 'Help me finish {title}'
	String finishTitle({required Object title}) => 'Help me finish ${title}';

	/// en: 'Help me start {title}'
	String startTitle({required Object title}) => 'Help me start ${title}';

	/// en: 'Help me finish {title}. Give me a hint, not the answer.'
	String finishPrompt({required Object title}) => 'Help me finish ${title}. Give me a hint, not the answer.';

	/// en: 'Help me start {title}. Give me a hint, not the answer.'
	String startPrompt({required Object title}) => 'Help me start ${title}. Give me a hint, not the answer.';

	/// en: 'Explain something from class'
	String get explainTitle => 'Explain something from class';

	/// en: 'Any chapter, in your language'
	String get explainDetail => 'Any chapter, in your language';

	/// en: 'Can you explain this from class in simple words: '
	String get explainPrompt => 'Can you explain this from class in simple words: ';
}

// Path: student.doubts.actions
class Translations$student$doubts$actions$en {
	Translations$student$doubts$actions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Thanks, got it'
	String get thanks => 'Thanks, got it';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Still confused'
	String get stillConfused => 'Still confused';

	/// en: 'Try it again with Doodle'
	String get tryAgain => 'Try it again with Doodle';

	/// en: 'Add more detail for {teacher}'
	String addDetail({required Object teacher}) => 'Add more detail for ${teacher}';

	/// en: 'Add more detail for your teacher'
	String get addDetailYours => 'Add more detail for your teacher';

	/// en: 'Reply to {teacher}'
	String reply({required Object teacher}) => 'Reply to ${teacher}';

	/// en: 'Reply to your teacher'
	String get replyYours => 'Reply to your teacher';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'I figured it out, withdraw this doubt'
	String get withdraw => 'I figured it out, withdraw this doubt';

	/// en: 'Withdrawing…'
	String get withdrawing => 'Withdrawing…';

	/// en: 'I'm still not sure why '
	String get stillConfusedStart => 'I\'m still not sure why ';
}

// Path: student.doubts.errors
class Translations$student$doubts$errors$en {
	Translations$student$doubts$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your doubts. Check your connection and try again.'
	String get load => 'Couldn\'t load your doubts. Check your connection and try again.';

	/// en: 'Couldn't open this doubt. Check your connection and try again.'
	String get open => 'Couldn\'t open this doubt. Check your connection and try again.';

	/// en: 'This doubt isn't here any more.'
	String get missing => 'This doubt isn\'t here any more.';

	/// en: 'Couldn't mark it as solved. Check your connection and try again.'
	String get solve => 'Couldn\'t mark it as solved. Check your connection and try again.';

	/// en: 'Couldn't withdraw the doubt. Check your connection and try again.'
	String get withdraw => 'Couldn\'t withdraw the doubt. Check your connection and try again.';

	/// en: 'Couldn't send your reply. Check your connection and try again.'
	String get reply => 'Couldn\'t send your reply. Check your connection and try again.';
}

// Path: student.doubts.list
class Translations$student$doubts$list$en {
	Translations$student$doubts$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Open'
	String get openTab => 'Open';

	/// en: 'Solved'
	String get solvedTab => 'Solved';

	/// en: 'Loading your doubts…'
	String get loading => 'Loading your doubts…';

	/// en: 'Nothing open'
	String get openTitle => 'Nothing open';

	/// en: 'When Doodle passes a doubt to your teacher, it shows up here with their reply.'
	String get openBody => 'When Doodle passes a doubt to your teacher, it shows up here with their reply.';

	/// en: 'Nothing solved yet'
	String get solvedTitle => 'Nothing solved yet';

	/// en: 'Doubts you mark as solved move here.'
	String get solvedBody => 'Doubts you mark as solved move here.';

	/// en: 'Ask Doodle first. If hints aren't enough, Doodle offers to pass your doubt on, with where you got stuck. Only that teacher sees it.'
	String get foot => 'Ask Doodle first. If hints aren\'t enough, Doodle offers to pass your doubt on, with where you got stuck. Only that teacher sees it.';
}

// Path: student.doubts.notes
class Translations$student$doubts$notes$en {
	Translations$student$doubts$notes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Waiting for {teacher}. You get a notification when they reply.'
	String waiting({required Object teacher}) => 'Waiting for ${teacher}. You get a notification when they reply.';

	/// en: 'Waiting for your teacher. You get a notification when they reply.'
	String get waitingYours => 'Waiting for your teacher. You get a notification when they reply.';

	/// en: 'Sent to {teacher}. You get a notification when they reply.'
	String sent({required Object teacher}) => 'Sent to ${teacher}. You get a notification when they reply.';

	/// en: 'Sent to your teacher. You get a notification when they reply.'
	String get sentYours => 'Sent to your teacher. You get a notification when they reply.';

	/// en: '{teacher} will go over this in class.'
	String inClass({required Object teacher}) => '${teacher} will go over this in class.';

	/// en: 'your teacher will go over this in class.'
	String get inClassYours => 'your teacher will go over this in class.';
}

// Path: student.doubts.page
class Translations$student$doubts$page$en {
	Translations$student$doubts$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My doubts'
	String get title => 'My doubts';

	/// en: 'Questions Doodle passed to your teachers, and their replies.'
	String get subtitle => 'Questions Doodle passed to your teachers, and their replies.';

	/// en: 'Ask Doodle first'
	String get askDoodle => 'Ask Doodle first';
}

// Path: student.doubts.status
class Translations$student$doubts$status$en {
	Translations$student$doubts$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Waiting'
	String get waiting => 'Waiting';

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'In class'
	String get inClass => 'In class';

	/// en: 'Solved'
	String get solved => 'Solved';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';
}

// Path: student.doubts.thread
class Translations$student$doubts$thread$en {
	Translations$student$doubts$thread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You'
	String get you => 'You';

	/// en: 'Me'
	String get me => 'Me';

	/// en: 'your teacher'
	String get yourTeacher => 'your teacher';

	/// en: 'The question'
	String get theQuestion => 'The question';

	/// en: 'Opening the doubt…'
	String get opening => 'Opening the doubt…';

	/// en: 'No doubt open'
	String get noneTitle => 'No doubt open';

	/// en: 'Stuck on something? Ask Doodle first. If hints are not enough, Doodle can pass it to your teacher.'
	String get noneBody => 'Stuck on something? Ask Doodle first. If hints are not enough, Doodle can pass it to your teacher.';

	/// en: 'Pick one from the list to see the replies.'
	String get nonePick => 'Pick one from the list to see the replies.';

	/// en: 'Open your chat with Doodle'
	String get openChat => 'Open your chat with Doodle';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: ' added, for {teacher}'
	String doodleAdded({required Object teacher}) => ' added, for ${teacher}';

	/// en: ' added, for your teacher'
	String get doodleAddedYours => ' added, for your teacher';
}

// Path: student.doubts.toasts
class Translations$student$doubts$toasts$en {
	Translations$student$doubts$toasts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sent to {teacher}'
	String sent({required Object teacher}) => 'Sent to ${teacher}';

	/// en: 'Sent to your teacher'
	String get sentYours => 'Sent to your teacher';

	/// en: 'Marked as solved'
	String get solved => 'Marked as solved';

	/// en: 'Doubt withdrawn'
	String get withdrawn => 'Doubt withdrawn';
}

// Path: student.doubts.where
class Translations$student$doubts$where$en {
	Translations$student$doubts$where$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About a mark'
	String get aboutMark => 'About a mark';

	/// en: '{base} · about a mark'
	String aboutMarkOf({required Object base}) => '${base} · about a mark';

	/// en: 'Asked for more time'
	String get moreTime => 'Asked for more time';

	/// en: 'More time for {title}'
	String moreTimeFor({required Object title}) => 'More time for ${title}';

	/// en: 'From a chat with Doodle'
	String get fromDoodle => 'From a chat with Doodle';

	/// en: 'Not from homework'
	String get notHomework => 'Not from homework';

	/// en: 'Today, {time}'
	String todayAt({required Object time}) => 'Today, ${time}';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: student.homework.counts
class Translations$student$homework$counts$en {
	Translations$student$homework$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: '(one) {{n} mark} (other) {{n} marks}'
	String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark',
		other: '${n} marks',
	);

	/// en: '(one) {{n} thing} (other) {{n} things}'
	String things({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} thing',
		other: '${n} things',
	);

	/// en: 'about {n} min'
	String aboutMinutes({required Object n}) => 'about ${n} min';

	/// en: 'about {h} h'
	String aboutHours({required Object h}) => 'about ${h} h';

	/// en: 'about {h} h {m} min'
	String aboutHoursMinutes({required Object h, required Object m}) => 'about ${h} h ${m} min';
}

// Path: student.homework.detail
class Translations$student$homework$detail$en {
	Translations$student$homework$detail$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$homework$detail$actions$en actions = Translations$student$homework$detail$actions$en.internal(_root);
	late final Translations$student$homework$detail$ask$en ask = Translations$student$homework$detail$ask$en.internal(_root);
	late final Translations$student$homework$detail$facts$en facts = Translations$student$homework$detail$facts$en.internal(_root);
	late final Translations$student$homework$detail$notes$en notes = Translations$student$homework$detail$notes$en.internal(_root);
}

// Path: student.homework.empty
class Translations$student$homework$empty$en {
	Translations$student$homework$empty$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing to do right now.'
	String get todoTitle => 'Nothing to do right now.';

	/// en: 'New homework from your teachers shows up here.'
	String get todoBody => 'New homework from your teachers shows up here.';

	/// en: 'Nothing handed in yet.'
	String get doneTitle => 'Nothing handed in yet.';

	/// en: 'Work you hand in shows up here, with your marks once they’re out.'
	String get doneBody => 'Work you hand in shows up here, with your marks once they’re out.';

	/// en: 'Nothing missed.'
	String get missedTitle => 'Nothing missed.';

	/// en: 'Everything that was due is handed in.'
	String get missedBody => 'Everything that was due is handed in.';
}

// Path: student.homework.errors
class Translations$student$homework$errors$en {
	Translations$student$homework$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your homework. Check your connection and try again.'
	String get load => 'Couldn\'t load your homework. Check your connection and try again.';

	/// en: 'Couldn't send your message. Check your connection and try again.'
	String get ask => 'Couldn\'t send your message. Check your connection and try again.';

	/// en: 'Write a short message first.'
	String get writeFirst => 'Write a short message first.';

	/// en: 'Couldn't load the teacher's instructions.'
	String get instructions => 'Couldn\'t load the teacher\'s instructions.';

	/// en: 'Try again'
	String get tryAgain => 'Try again';
}

// Path: student.homework.groups
class Translations$student$homework$groups$en {
	Translations$student$homework$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'This week'
	String get thisWeek => 'This week';

	/// en: 'Later'
	String get later => 'Later';
}

// Path: student.homework.kinds
class Translations$student$homework$kinds$en {
	Translations$student$homework$kinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';
}

// Path: student.homework.page
class Translations$student$homework$page$en {
	Translations$student$homework$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading your homework…'
	String get loading => 'Loading your homework…';

	/// en: 'Homework'
	String get title => 'Homework';

	/// en: 'Everything your teachers set, by when it’s due.'
	String get subtitle => 'Everything your teachers set, by when it’s due.';
}

// Path: student.homework.row
class Translations$student$homework$row$en {
	Translations$student$homework$row$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Due'
	String get due => 'Due';

	/// en: 'Was due'
	String get wasDue => 'Was due';

	/// en: 'No due date'
	String get noDueDate => 'No due date';
}

// Path: student.homework.status
class Translations$student$homework$status$en {
	Translations$student$homework$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{done} of {total} done'
	String started({required Object done, required Object total}) => '${done} of ${total} done';

	/// en: 'Not started'
	String get notStarted => 'Not started';

	/// en: 'Marked'
	String get marked => 'Marked';

	/// en: 'Waiting for marks'
	String get waiting => 'Waiting for marks';

	/// en: 'Missed'
	String get missed => 'Missed';
}

// Path: student.homework.tabs
class Translations$student$homework$tabs$en {
	Translations$student$homework$tabs$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To do'
	String get todo => 'To do';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Missed'
	String get missed => 'Missed';

	/// en: 'All classes'
	String get allClasses => 'All classes';
}

// Path: student.homework.week
class Translations$student$homework$week$en {
	Translations$student$homework$week$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{day} · today'
	String todayTag({required Object day}) => '${day} · today';

	/// en: 'Nothing due'
	String get nothingDue => 'Nothing due';

	late final Translations$student$homework$week$label$en label = Translations$student$homework$week$label$en.internal(_root);
}

// Path: student.profile.account
class Translations$student$profile$account$en {
	Translations$student$profile$account$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account'
	String get title => 'Account';

	/// en: 'Signed in on this device'
	String get thisDevice => 'Signed in on this device';

	/// en: 'Signed-in devices aren’t listed yet.'
	String get deviceHelp => 'Signed-in devices aren’t listed yet.';

	/// en: '{email}. Signed-in devices aren’t listed yet.'
	String deviceHelpEmail({required Object email}) => '${email}. Signed-in devices aren’t listed yet.';

	/// en: 'Sign out'
	String get signOut => 'Sign out';

	/// en: 'Download my data'
	String get download => 'Download my data';

	/// en: 'Your profile, settings, classes, answers, doubts and Doodle chats as a JSON file.'
	String get downloadHelp => 'Your profile, settings, classes, answers, doubts and Doodle chats as a JSON file.';

	/// en: 'Saved to {where}.'
	String savedTo({required Object where}) => 'Saved to ${where}.';

	/// en: 'Preparing…'
	String get preparing => 'Preparing…';

	/// en: 'Downloaded'
	String get downloaded => 'Downloaded';

	/// en: 'Downloads'
	String get downloads => 'Downloads';
}

// Path: student.profile.details
class Translations$student$profile$details$en {
	Translations$student$profile$details$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your name'
	String get yourName => 'Your name';

	/// en: 'Signed in as {email}'
	String signedInAs({required Object email}) => 'Signed in as ${email}';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Your teachers see your first and last name.'
	String get lastNameHelp => 'Your teachers see your first and last name.';

	/// en: 'Name classmates see'
	String get classmateName => 'Name classmates see';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Board'
	String get board => 'Board';

	/// en: 'State board'
	String get stateBoard => 'State board';
}

// Path: student.profile.errors
class Translations$student$profile$errors$en {
	Translations$student$profile$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your settings. Check your connection and try again.'
	String get load => 'Couldn\'t load your settings. Check your connection and try again.';

	/// en: 'Couldn't save that. Check your connection and try again.'
	String get save => 'Couldn\'t save that. Check your connection and try again.';

	/// en: 'Couldn't load your family. Check your connection and try again.'
	String get guardians => 'Couldn\'t load your family. Check your connection and try again.';

	/// en: 'Couldn't add them. Check your connection and try again.'
	String get add => 'Couldn\'t add them. Check your connection and try again.';

	/// en: 'Couldn't remove them. Check your connection and try again.'
	String get remove => 'Couldn\'t remove them. Check your connection and try again.';

	/// en: 'Couldn't download your data. Check your connection and try again.'
	String get export => 'Couldn\'t download your data. Check your connection and try again.';
}

// Path: student.profile.family
class Translations$student$profile$family$en {
	Translations$student$profile$family$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$profile$family$code$en code = Translations$student$profile$family$code$en.internal(_root);
	late final Translations$student$profile$family$form$en form = Translations$student$profile$family$form$en.internal(_root);
	late final Translations$student$profile$family$list$en list = Translations$student$profile$family$list$en.internal(_root);
	late final Translations$student$profile$family$removal$en removal = Translations$student$profile$family$removal$en.internal(_root);
}

// Path: student.profile.language
class Translations$student$profile$language$en {
	Translations$student$profile$language$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Language and voice'
	String get title => 'Language and voice';

	/// en: 'The language Doodle answers in. Doodle still understands whatever you speak.'
	String get sub => 'The language Doodle answers in. Doodle still understands whatever you speak.';

	/// en: 'Doodle’s speaking speed'
	String get speed => 'Doodle’s speaking speed';

	/// en: 'Show English under Doodle’s replies'
	String get englishLines => 'Show English under Doodle’s replies';

	/// en: 'Helps when the subject’s words are in English'
	String get englishHelp => 'Helps when the subject’s words are in English';

	late final Translations$student$profile$language$speeds$en speeds = Translations$student$profile$language$speeds$en.internal(_root);
}

// Path: student.profile.notify
class Translations$student$profile$notify$en {
	Translations$student$profile$notify$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'New homework'
	String get newHomework => 'New homework';

	/// en: 'When a teacher sets something'
	String get newHomeworkHelp => 'When a teacher sets something';

	/// en: 'Due tomorrow'
	String get dueTomorrow => 'Due tomorrow';

	/// en: 'A reminder the day before'
	String get dueTomorrowHelp => 'A reminder the day before';

	/// en: 'Marks and feedback'
	String get marks => 'Marks and feedback';

	/// en: 'When marked work comes back'
	String get marksHelp => 'When marked work comes back';

	/// en: 'Replies to my doubts'
	String get doubtReplies => 'Replies to my doubts';

	/// en: 'From your teachers'
	String get doubtRepliesHelp => 'From your teachers';

	/// en: 'Quiet hours'
	String get quiet => 'Quiet hours';

	/// en: 'No notifications between these times.'
	String get quietHelp => 'No notifications between these times.';

	/// en: 'From'
	String get from => 'From';

	/// en: 'to'
	String get to => 'to';

	/// en: 'Quiet from'
	String get quietFrom => 'Quiet from';

	/// en: 'Quiet until'
	String get quietUntil => 'Quiet until';
}

// Path: student.profile.page
class Translations$student$profile$page$en {
	Translations$student$profile$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile and settings'
	String get title => 'Profile and settings';

	/// en: 'Your details, your language, and who sees what.'
	String get sub => 'Your details, your language, and who sees what.';

	/// en: 'Loading your settings…'
	String get loading => 'Loading your settings…';

	/// en: 'Settings sections'
	String get navLabel => 'Settings sections';
}

// Path: student.profile.privacy
class Translations$student$profile$privacy$en {
	Translations$student$profile$privacy$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Who sees what'
	String get title => 'Who sees what';

	/// en: 'Teachers can read my Doodle chats'
	String get teacherChats => 'Teachers can read my Doodle chats';

	/// en: 'Your teachers can open your chats with Doodle.'
	String get teacherChatsOn => 'Your teachers can open your chats with Doodle.';

	/// en: 'Off: they see time spent with Doodle, not the chats.'
	String get teacherChatsOff => 'Off: they see time spent with Doodle, not the chats.';

	/// en: 'Classmates see my full name'
	String get classmateFull => 'Classmates see my full name';

	/// en: 'They see {name}.'
	String seeName({required Object name}) => 'They see ${name}.';

	/// en: 'They see your full name.'
	String get seeFull => 'They see your full name.';

	/// en: 'Off: they see {name}.'
	String offName({required Object name}) => 'Off: they see ${name}.';

	/// en: 'Off: they see the name you chose.'
	String get offChosen => 'Off: they see the name you chose.';
}

// Path: student.profile.sections
class Translations$student$profile$sections$en {
	Translations$student$profile$sections$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Language and voice'
	String get language => 'Language and voice';

	/// en: 'Notifications'
	String get notify => 'Notifications';

	/// en: 'Family'
	String get family => 'Family';

	/// en: 'Who sees what'
	String get privacy => 'Who sees what';

	/// en: 'Account'
	String get account => 'Account';
}

// Path: student.profile.sees
class Translations$student$profile$sees$en {
	Translations$student$profile$sees$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your teachers see'
	String get teachers => 'Your teachers see';

	/// en: 'Your answers, marks and working'
	String get answers => 'Your answers, marks and working';

	/// en: 'Doubts you send them'
	String get doubts => 'Doubts you send them';

	/// en: 'Your Doodle chats'
	String get chats => 'Your Doodle chats';

	/// en: 'Time spent with Doodle, not the chats'
	String get time => 'Time spent with Doodle, not the chats';

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	/// en: 'Only you see'
	String get you => 'Only you see';

	/// en: 'Your Doodle chats, unless you share one with a doubt'
	String get yourChats => 'Your Doodle chats, unless you share one with a doubt';

	/// en: 'Your settings and your downloaded data'
	String get yourData => 'Your settings and your downloaded data';

	/// en: 'Classmates see'
	String get classmates => 'Classmates see';

	/// en: 'Your full name in class lists and comments'
	String get fullName => 'Your full name in class lists and comments';

	/// en: 'The name you chose, in class lists and comments'
	String get chosenName => 'The name you chose, in class lists and comments';
}

// Path: student.profile.shared
class Translations$student$profile$shared$en {
	Translations$student$profile$shared$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Choose'
	String get choose => 'Choose';

	/// en: 'not set'
	String get notSet => 'not set';

	/// en: '{label}: {value}'
	String selectLabel({required Object label, required Object value}) => '${label}: ${value}';

	/// en: 'Try again'
	String get tryAgain => 'Try again';
}

// Path: student.profile.validation
class Translations$student$profile$validation$en {
	Translations$student$profile$validation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add your first name. Your teachers see it on your work.'
	String get firstNameRequired => 'Add your first name. Your teachers see it on your work.';

	/// en: 'Keep it under {max} characters.'
	String tooLong({required Object max}) => 'Keep it under ${max} characters.';

	/// en: 'Add the name classmates see, like your first name.'
	String get classmateRequired => 'Add the name classmates see, like your first name.';

	/// en: 'Use digits only, with + and the country code if you like.'
	String get phoneChars => 'Use digits only, with + and the country code if you like.';

	/// en: 'That number looks too short. Check it and try again.'
	String get phoneShort => 'That number looks too short. Check it and try again.';

	/// en: 'That number looks too long. Check it and try again.'
	String get phoneLong => 'That number looks too long. Check it and try again.';
}

// Path: student.progress.activity
class Translations$student$progress$activity$en {
	Translations$student$progress$activity$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Last 8 weeks'
	String get title => 'Last 8 weeks';

	/// en: 'Homework and answers'
	String get sub => 'Homework and answers';

	/// en: 'No activity in the last 8 weeks.'
	String get none => 'No activity in the last 8 weeks.';

	/// en: 'Active on {days} of the last 56 days, {total} things done.'
	String some({required Object days, required Object total}) => 'Active on ${days} of the last 56 days, ${total} things done.';

	/// en: 'Less'
	String get less => 'Less';

	/// en: 'More'
	String get more => 'More';

	List<String> get weekdays => [
		'M',
		'',
		'W',
		'',
		'F',
		'',
		'',
	];

	/// en: 'Nothing that day'
	String get nothing => 'Nothing that day';

	/// en: '(one) {{n} thing done} (other) {{n} things done}'
	String things({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} thing done',
		other: '${n} things done',
	);
}

// Path: student.progress.chapters
class Translations$student$progress$chapters$en {
	Translations$student$progress$chapters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Chapters'
	String get title => 'Chapters';

	/// en: 'Weakest first'
	String get sub => 'Weakest first';

	/// en: 'Chapters show here once some of your work is marked.'
	String get empty => 'Chapters show here once some of your work is marked.';

	/// en: 'Practise with Doodle'
	String get practise => 'Practise with Doodle';

	/// en: 'Doodle isn't connected yet, so it can't make a practice set on {chapter}. Your teacher can still help: ask them from Doubts.'
	String notConnected({required Object chapter}) => 'Doodle isn\'t connected yet, so it can\'t make a practice set on ${chapter}. Your teacher can still help: ask them from Doubts.';
}

// Path: student.progress.errors
class Translations$student$progress$errors$en {
	Translations$student$progress$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your progress. Check your connection and try again.'
	String get load => 'Couldn\'t load your progress. Check your connection and try again.';

	/// en: 'Couldn't save your goal. Check your connection and try again.'
	String get goal => 'Couldn\'t save your goal. Check your connection and try again.';

	/// en: 'Couldn't save that. Check your connection and try again.'
	String get family => 'Couldn\'t save that. Check your connection and try again.';
}

// Path: student.progress.family
class Translations$student$progress$family$en {
	Translations$student$progress$family$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Share with my family'
	String get title => 'Share with my family';

	/// en: 'Couldn't load your sharing settings. Check your connection and try again.'
	String get loadError => 'Couldn\'t load your sharing settings. Check your connection and try again.';

	/// en: 'Weekly summary'
	String get weekly => 'Weekly summary';

	/// en: 'Your marks and work handed in, once a week. Never your Doodle chats.'
	String get help => 'Your marks and work handed in, once a week. Never your Doodle chats.';

	/// en: '{who} Never your Doodle chats.'
	String helpWho({required Object who}) => '${who} Never your Doodle chats.';

	/// en: 'No one added yet.'
	String get none => 'No one added yet.';

	/// en: 'Waiting for {names} to enter their code.'
	String waiting({required Object names}) => 'Waiting for ${names} to enter their code.';

	/// en: 'Goes to {names}.'
	String goesTo({required Object names}) => 'Goes to ${names}.';

	/// en: 'Add or remove family in Profile'
	String get link => 'Add or remove family in Profile';
}

// Path: student.progress.goal
class Translations$student$progress$goal$en {
	Translations$student$progress$goal$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My goal'
	String get title => 'My goal';

	/// en: 'Couldn't load your goal. Check your connection and try again.'
	String get loadError => 'Couldn\'t load your goal. Check your connection and try again.';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Pick an average to aim for, against your own marks.'
	String get pick => 'Pick an average to aim for, against your own marks.';

	/// en: 'Set a goal'
	String get set => 'Set a goal';

	/// en: 'Average I’m aiming for'
	String get aiming => 'Average I’m aiming for';

	/// en: 'Lower my goal by 5'
	String get lower => 'Lower my goal by 5';

	/// en: 'Raise my goal by 5'
	String get raise => 'Raise my goal by 5';

	/// en: 'Goal {value}%'
	String current({required Object value}) => 'Goal ${value}%';

	/// en: 'Your marks will show against it once some work is marked.'
	String get marksLater => 'Your marks will show against it once some work is marked.';

	/// en: 'You’re at {at}%. That’s at or above your goal.'
	String reached({required Object at}) => 'You’re at ${at}%. That’s at or above your goal.';

	/// en: 'You’re at {at}% in {subject}. That’s at or above your goal.'
	String reachedIn({required Object at, required Object subject}) => 'You’re at ${at}% in ${subject}. That’s at or above your goal.';

	/// en: '(one) {You’re at {at}%. {n} point to go.} (other) {You’re at {at}%. {n} points to go.}'
	String toGo({required num n, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You’re at ${at}%. ${n} point to go.',
		other: 'You’re at ${at}%. ${n} points to go.',
	);

	/// en: '(one) {You’re at {at}% in {subject}. {n} point to go.} (other) {You’re at {at}% in {subject}. {n} points to go.}'
	String toGoIn({required num n, required Object at, required Object subject}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You’re at ${at}% in ${subject}. ${n} point to go.',
		other: 'You’re at ${at}% in ${subject}. ${n} points to go.',
	);
}

// Path: student.progress.lost
class Translations$student$progress$lost$en {
	Translations$student$progress$lost$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where I lose marks'
	String get title => 'Where I lose marks';

	/// en: 'Nothing lost so far in your marked work.'
	String get empty => 'Nothing lost so far in your marked work.';

	/// en: 'Points you miss most'
	String get points => 'Points you miss most';

	/// en: 'From your teachers’ marking points this term.'
	String get source => 'From your teachers’ marking points this term.';

	/// en: '{type}: {share}% of the marks you lost, {lost} of {possible}'
	String label({required Object type, required Object share, required Object lost, required Object possible}) => '${type}: ${share}% of the marks you lost, ${lost} of ${possible}';

	/// en: 'Lost {lost} of {possible} marks'
	String tip({required Object lost, required Object possible}) => 'Lost ${lost} of ${possible} marks';

	/// en: '(one) {once} (other) {{n} times}'
	String times({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'once',
		other: '${n} times',
	);

	late final Translations$student$progress$lost$types$en types = Translations$student$progress$lost$types$en.internal(_root);
}

// Path: student.progress.marks
class Translations$student$progress$marks$en {
	Translations$student$progress$marks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My marks'
	String get title => 'My marks';

	/// en: '(one) {your last piece of work} (other) {last {n} pieces of work}'
	String last({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'your last piece of work',
		other: 'last ${n} pieces of work',
	);

	/// en: 'No marked work yet. Your marks show here once a teacher releases them.'
	String get empty => 'No marked work yet. Your marks show here once a teacher releases them.';

	/// en: 'Marked work'
	String get tipFallback => 'Marked work';

	/// en: '(one) {My marks on the last piece of work, oldest first: {parts}.} (other) {My marks on the last {n} pieces of work, oldest first: {parts}.}'
	String summary({required num n, required Object parts}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'My marks on the last piece of work, oldest first: ${parts}.',
		other: 'My marks on the last ${n} pieces of work, oldest first: ${parts}.',
	);

	/// en: ' Your average is {pct}.'
	String summaryAverage({required Object pct}) => ' Your average is ${pct}.';

	/// en: 'my average {pct}'
	String myAverage({required Object pct}) => 'my average ${pct}';
}

// Path: student.progress.numbers
class Translations$student$progress$numbers$en {
	Translations$student$progress$numbers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My average'
	String get average => 'My average';

	/// en: '{subject} average'
	String subjectAverage({required Object subject}) => '${subject} average';

	/// en: 'Handed in on time'
	String get onTime => 'Handed in on time';

	/// en: 'Not tracked yet'
	String get notTracked => 'Not tracked yet';

	/// en: 'With Doodle this week'
	String get withDoodle => 'With Doodle this week';

	/// en: 'With Doodle on {subject}'
	String withDoodleOn({required Object subject}) => 'With Doodle on ${subject}';

	/// en: 'Shows once Doodle is connected'
	String get connectedNote => 'Shows once Doodle is connected';

	/// en: 'In a row'
	String get inARow => 'In a row';

	/// en: 'Same as the 3 months before'
	String get changeSame => 'Same as the 3 months before';

	/// en: '(one) {Up {n} point on the 3 months before} (other) {Up {n} points on the 3 months before}'
	String changeUp({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Up ${n} point on the 3 months before',
		other: 'Up ${n} points on the 3 months before',
	);

	/// en: '(one) {Down {n} point on the 3 months before} (other) {Down {n} points on the 3 months before}'
	String changeDown({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Down ${n} point on the 3 months before',
		other: 'Down ${n} points on the 3 months before',
	);

	/// en: '(one) {{n} day} (other) {{n} days}'
	String days({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} day',
		other: '${n} days',
	);

	/// en: 'Nothing due yet'
	String get onTimeNone => 'Nothing due yet';

	/// en: 'Missed {n}'
	String onTimeMissed({required Object n}) => 'Missed ${n}';

	/// en: 'Every one so far'
	String get onTimeAll => 'Every one so far';

	/// en: '{n} handed in late'
	String onTimeLate({required Object n}) => '${n} handed in late';

	/// en: 'Hand in or save an answer to start one'
	String get streakNone => 'Hand in or save an answer to start one';

	/// en: 'Start one today'
	String get streakToday => 'Start one today';

	/// en: 'Your best yet'
	String get streakBest => 'Your best yet';

	/// en: 'Best: {days}'
	String streakBestDays({required Object days}) => 'Best: ${days}';
}

// Path: student.progress.page
class Translations$student$progress$page$en {
	Translations$student$progress$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My progress'
	String get title => 'My progress';

	/// en: 'How you’re doing against yourself. Only you, your teachers and family you choose see this.'
	String get sub => 'How you’re doing against yourself. Only you, your teachers and family you choose see this.';

	/// en: 'Loading your progress…'
	String get loading => 'Loading your progress…';

	/// en: 'Nothing to show yet'
	String get emptyTitle => 'Nothing to show yet';

	/// en: 'Join a class and hand in some work. Your progress shows here, against your own past.'
	String get emptyBody => 'Join a class and hand in some work. Your progress shows here, against your own past.';

	/// en: 'Join a class'
	String get join => 'Join a class';

	/// en: 'All subjects'
	String get allSubjects => 'All subjects';

	/// en: 'Try again'
	String get tryAgain => 'Try again';
}

// Path: student.progress.save
class Translations$student$progress$save$en {
	Translations$student$progress$save$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Couldn't save that. Try again.'
	String get failed => 'Couldn\'t save that. Try again.';
}

// Path: student.today.counts
class Translations$student$today$counts$en {
	Translations$student$today$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: '{done} of {total} done'
	String done({required Object done, required Object total}) => '${done} of ${total} done';
}

// Path: student.today.doodle
class Translations$student$today$doodle$en {
	Translations$student$today$doodle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stuck? Ask Doodle.'
	String get title => 'Stuck? Ask Doodle.';

	/// en: 'Type or talk in Hindi, Hinglish, Tamil or English. Doodle gives hints, not answers.'
	String get body => 'Type or talk in Hindi, Hinglish, Tamil or English. Doodle gives hints, not answers.';

	/// en: 'Talk to Doodle'
	String get talk => 'Talk to Doodle';

	/// en: 'Type instead'
	String get type => 'Type instead';
}

// Path: student.today.doubts
class Translations$student$today$doubts$en {
	Translations$student$today$doubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My doubts'
	String get title => 'My doubts';

	/// en: 'All'
	String get all => 'All';

	/// en: '{n} answered'
	String answered({required Object n}) => '${n} answered';

	/// en: '{n} open'
	String open({required Object n}) => '${n} open';

	/// en: 'No doubts yet. When you’re stuck, ask Doodle or your teacher.'
	String get empty => 'No doubts yet. When you’re stuck, ask Doodle or your teacher.';

	/// en: 'Open doubt: {text}'
	String openDoubt({required Object text}) => 'Open doubt: ${text}';

	/// en: 'More time · {name}'
	String moreTime({required Object name}) => 'More time · ${name}';

	late final Translations$student$today$doubts$status$en status = Translations$student$today$doubts$status$en.internal(_root);
}

// Path: student.today.errors
class Translations$student$today$errors$en {
	Translations$student$today$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load your day. Check your connection and try again.'
	String get load => 'Couldn\'t load your day. Check your connection and try again.';
}

// Path: student.today.format
class Translations$student$today$format$en {
	Translations$student$today$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$today$format$relDay$en relDay = Translations$student$today$format$relDay$en.internal(_root);
	late final Translations$student$today$format$due$en due = Translations$student$today$format$due$en.internal(_root);
	late final Translations$student$today$format$ago$en ago = Translations$student$today$format$ago$en.internal(_root);
}

// Path: student.today.homework
class Translations$student$today$homework$en {
	Translations$student$today$homework$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Homework'
	String get title => 'Homework';

	/// en: 'All homework'
	String get all => 'All homework';

	/// en: 'Nothing to do right now. New homework shows up here.'
	String get empty => 'Nothing to do right now. New homework shows up here.';

	/// en: 'Start'
	String get start => 'Start';

	/// en: 'Continue'
	String get continueWork => 'Continue';

	/// en: 'Continue with Q{n}'
	String continueQ({required Object n}) => 'Continue with Q${n}';
}

// Path: student.today.line
class Translations$student$today$line$en {
	Translations$student$today$line$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '. '
	String get join => '. ';

	/// en: '.'
	String get end => '.';

	/// en: 'Nothing due this week'
	String get none => 'Nothing due this week';

	/// en: 'Everything due this week is handed in'
	String get allHandedIn => 'Everything due this week is handed in';

	/// en: '(one) {{n} thing due this week} (other) {{n} things due this week}'
	String left({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} thing due this week',
		other: '${n} things due this week',
	);

	/// en: 'Day 1 of a new streak'
	String get streakStart => 'Day 1 of a new streak';

	/// en: '{n} days in a row'
	String streakDays({required Object n}) => '${n} days in a row';
}

// Path: student.today.marked
class Translations$student$today$marked$en {
	Translations$student$today$marked$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just marked'
	String get title => 'Just marked';

	/// en: 'Your teacher'
	String get yourTeacher => 'Your teacher';

	/// en: '{teacher} marked it. Open it to see where your marks came from.'
	String markedIt({required Object teacher}) => '${teacher} marked it. Open it to see where your marks came from.';

	/// en: '{teacher}: '
	String teacherSays({required Object teacher}) => '${teacher}: ';

	/// en: 'See feedback'
	String get seeFeedback => 'See feedback';
}

// Path: student.today.page
class Translations$student$today$page$en {
	Translations$student$today$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Getting your day ready…'
	String get loading => 'Getting your day ready…';

	/// en: 'Namaste'
	String get namaste => 'Namaste';

	/// en: 'Namaste, {name}'
	String namasteName({required Object name}) => 'Namaste, ${name}';
}

// Path: student.today.posts
class Translations$student$today$posts$en {
	Translations$student$today$posts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'From your classes'
	String get title => 'From your classes';

	/// en: 'All classes'
	String get all => 'All classes';

	/// en: 'No new posts from your classes.'
	String get empty => 'No new posts from your classes.';

	/// en: 'Open {name}'
	String open({required Object name}) => 'Open ${name}';

	/// en: 'Pinned'
	String get pinned => 'Pinned';
}

// Path: student.today.timetable
class Translations$student$today$timetable$en {
	Translations$student$today$timetable$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today’s classes'
	String get title => 'Today’s classes';

	/// en: 'No classes on the timetable today.'
	String get empty => 'No classes on the timetable today.';

	/// en: 'Now'
	String get now => 'Now';

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Absent'
	String get absent => 'Absent';
}

// Path: student.today.week
class Translations$student$today$week$en {
	Translations$student$today$week$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This week'
	String get title => 'This week';

	/// en: 'Handed in'
	String get handedIn => 'Handed in';

	/// en: 'Due this week'
	String get due => 'Due this week';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Average, once marked'
	String get averageOnceMarked => 'Average, once marked';

	/// en: 'With Doodle'
	String get withDoodle => 'With Doodle';

	/// en: 'Not tracked yet'
	String get notTracked => 'Not tracked yet';
}

// Path: student.work.answers
class Translations$student$work$answers$en {
	Translations$student$work$answers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$work$answers$choice$en choice = Translations$student$work$answers$choice$en.internal(_root);
	late final Translations$student$work$answers$fill$en fill = Translations$student$work$answers$fill$en.internal(_root);
	late final Translations$student$work$answers$match$en match = Translations$student$work$answers$match$en.internal(_root);
	late final Translations$student$work$answers$numerical$en numerical = Translations$student$work$answers$numerical$en.internal(_root);
	late final Translations$student$work$answers$ordering$en ordering = Translations$student$work$answers$ordering$en.internal(_root);
	late final Translations$student$work$answers$response$en response = Translations$student$work$answers$response$en.internal(_root);
	late final Translations$student$work$answers$working$en working = Translations$student$work$answers$working$en.internal(_root);
	late final Translations$student$work$answers$written$en written = Translations$student$work$answers$written$en.internal(_root);
}

// Path: student.work.attempt
class Translations$student$work$attempt$en {
	Translations$student$work$attempt$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: '{answered} of {total} answered'
	String answeredOf({required Object answered, required Object total}) => '${answered} of ${total} answered';

	/// en: 'Review and submit'
	String get reviewSubmit => 'Review and submit';

	/// en: 'Your answers save as you go. You can leave and come back any time.'
	String get saves => 'Your answers save as you go. You can leave and come back any time.';

	/// en: 'Your answers save as you go. You can leave and come back before {date}.'
	String savesBefore({required Object date}) => 'Your answers save as you go. You can leave and come back before ${date}.';

	/// en: 'Answered'
	String get legendAnswered => 'Answered';

	/// en: 'Not answered'
	String get legendNotAnswered => 'Not answered';

	/// en: 'Flagged to check'
	String get legendFlagged => 'Flagged to check';

	/// en: 'Question {n}'
	String tileQuestion({required Object n}) => 'Question ${n}';

	/// en: 'answered'
	String get tileAnswered => 'answered';

	/// en: 'not answered'
	String get tileNotAnswered => 'not answered';

	/// en: 'flagged'
	String get tileFlagged => 'flagged';

	/// en: 'current'
	String get tileCurrent => 'current';
}

// Path: student.work.counts
class Translations$student$work$counts$en {
	Translations$student$work$counts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {{n} question} (other) {{n} questions}'
	String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} question',
		other: '${n} questions',
	);

	/// en: '(one) {{n} mark} (other) {{n} marks}'
	String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} mark',
		other: '${n} marks',
	);

	/// en: '(one) {{n} word} (other) {{n} words}'
	String words({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} word',
		other: '${n} words',
	);

	/// en: '{words} · aim for {min}–{max}'
	String wordsRange({required Object words, required Object min, required Object max}) => '${words} · aim for ${min}–${max}';

	/// en: '{words} · aim for at least {min}'
	String wordsAtLeast({required Object words, required Object min}) => '${words} · aim for at least ${min}';

	/// en: '{words} · aim for up to {max}'
	String wordsUpTo({required Object words, required Object max}) => '${words} · aim for up to ${max}';
}

// Path: student.work.errors
class Translations$student$work$errors$en {
	Translations$student$work$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't load this work. Check your connection and try again.'
	String get load => 'Couldn\'t load this work. Check your connection and try again.';

	/// en: 'Couldn't save your answer. Check your connection; it stays here and saves when you're back.'
	String get save => 'Couldn\'t save your answer. Check your connection; it stays here and saves when you\'re back.';

	/// en: 'Couldn't add the photo. Check your connection and try again.'
	String get photo => 'Couldn\'t add the photo. Check your connection and try again.';

	/// en: 'Couldn't hand it in. Check your connection and try again.'
	String get submit => 'Couldn\'t hand it in. Check your connection and try again.';

	/// en: 'Couldn't send your message. Check your connection and try again.'
	String get ask => 'Couldn\'t send your message. Check your connection and try again.';

	/// en: 'This work isn't here any more. Your teacher may have removed it.'
	String get gone => 'This work isn\'t here any more. Your teacher may have removed it.';

	/// en: 'Some answers haven't saved yet, so nothing was handed in. Check your connection and try again.'
	String get unsaved => 'Some answers haven\'t saved yet, so nothing was handed in. Check your connection and try again.';

	/// en: 'Add a photo (PNG, JPEG, WebP or HEIC) or a PDF.'
	String get photoType => 'Add a photo (PNG, JPEG, WebP or HEIC) or a PDF.';

	/// en: 'That file is over 8 MB. Try a smaller photo.'
	String get photoSize => 'That file is over 8 MB. Try a smaller photo.';

	/// en: 'Try again'
	String get tryAgain => 'Try again';
}

// Path: student.work.format
class Translations$student$work$format$en {
	Translations$student$work$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$work$format$due$en due = Translations$student$work$format$due$en.internal(_root);
}

// Path: student.work.handedIn
class Translations$student$work$handedIn$en {
	Translations$student$work$handedIn$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Submitted to {teacher}'
	String submittedTo({required Object teacher}) => 'Submitted to ${teacher}';

	/// en: '{title} · {answered} of {total} answered'
	String summary({required Object title, required Object answered, required Object total}) => '${title} · ${answered} of ${total} answered';

	/// en: ' · {date}, {time}'
	String at({required Object date, required Object time}) => ' · ${date}, ${time}';

	/// en: '{teacher} releases marks after checking the written answers. You'll get a notification, and Doodle can then help you with anything you lost marks on.'
	String releasesWritten({required Object teacher}) => '${teacher} releases marks after checking the written answers. You\'ll get a notification, and Doodle can then help you with anything you lost marks on.';

	/// en: '{teacher} releases marks after checking them. You'll get a notification, and Doodle can then help you with anything you lost marks on.'
	String releases({required Object teacher}) => '${teacher} releases marks after checking them. You\'ll get a notification, and Doodle can then help you with anything you lost marks on.';

	/// en: 'Marks come after {teacher} checks them. You'll get a notification when they're out.'
	String marksLater({required Object teacher}) => 'Marks come after ${teacher} checks them. You\'ll get a notification when they\'re out.';

	/// en: 'Back to homework'
	String get back => 'Back to homework';

	/// en: 'See my answers'
	String get show => 'See my answers';

	/// en: 'Hide my answers'
	String get hide => 'Hide my answers';

	/// en: 'Your answers. You can't change them now.'
	String get yourAnswers => 'Your answers. You can\'t change them now.';
}

// Path: student.work.kinds
class Translations$student$work$kinds$en {
	Translations$student$work$kinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Practice'
	String get practice => 'Practice';

	/// en: 'Worksheet'
	String get worksheet => 'Worksheet';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Quiz'
	String get quiz => 'Quiz';

	/// en: 'Practice set'
	String get practiceSet => 'Practice set';
}

// Path: student.work.page
class Translations$student$work$page$en {
	Translations$student$work$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Opening your work…'
	String get loading => 'Opening your work…';

	/// en: 'Handed in'
	String get handedIn => 'Handed in';

	/// en: 'handed in {date}'
	String handedInOn({required Object date}) => 'handed in ${date}';

	/// en: 'Back to homework'
	String get backToHomework => 'Back to homework';

	/// en: 'No questions here yet.'
	String get noQuestionsTitle => 'No questions here yet.';

	/// en: 'Your teacher hasn’t added any questions to this one.'
	String get noQuestionsBody => 'Your teacher hasn’t added any questions to this one.';

	/// en: 'Missed · {teacher} accepts it until {date}'
	String missedUntil({required Object teacher, required Object date}) => 'Missed · ${teacher} accepts it until ${date}';

	/// en: 'Missed · you can still hand it in'
	String get missedStill => 'Missed · you can still hand it in';

	/// en: 'Doodle is off for this {kind}'
	String doodleOff({required Object kind}) => 'Doodle is off for this ${kind}';
}

// Path: student.work.question
class Translations$student$work$question$en {
	Translations$student$work$question$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get a hint from Doodle'
	String get hint => 'Get a hint from Doodle';

	/// en: 'Previous'
	String get previous => 'Previous';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Flag to check'
	String get flag => 'Flag to check';

	/// en: 'Flagged'
	String get flagged => 'Flagged';

	/// en: 'Flagged to check. Remove the flag'
	String get flagOff => 'Flagged to check. Remove the flag';
}

// Path: student.work.result
class Translations$student$work$result$en {
	Translations$student$work$result$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$student$work$result$box$en box = Translations$student$work$result$box$en.internal(_root);
	late final Translations$student$work$result$list$en list = Translations$student$work$result$list$en.internal(_root);
	late final Translations$student$work$result$question$en question = Translations$student$work$result$question$en.internal(_root);
}

// Path: student.work.review
class Translations$student$work$review$en {
	Translations$student$work$review$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Review before you submit'
	String get title => 'Review before you submit';

	/// en: 'Check anything flagged or blank. After you submit, you can't change your answers.'
	String get intro => 'Check anything flagged or blank. After you submit, you can\'t change your answers.';

	/// en: 'Question'
	String get colQuestion => 'Question';

	/// en: 'Type'
	String get colType => 'Type';

	/// en: 'Marks'
	String get colMarks => 'Marks';

	/// en: 'Status'
	String get colStatus => 'Status';

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'Not answered'
	String get notAnswered => 'Not answered';

	/// en: 'Flagged'
	String get flagged => 'Flagged';

	/// en: 'Go to Q{n}'
	String goTo({required Object n}) => 'Go to Q${n}';

	/// en: '{count} not answered: {list}. You can still submit.'
	String blanks({required Object count, required Object list}) => '${count} not answered: ${list}. You can still submit.';

	/// en: 'Submit {kind}'
	String submitKind({required Object kind}) => 'Submit ${kind}';

	/// en: 'Back to questions'
	String get back => 'Back to questions';

	/// en: 'Submit {title}?'
	String confirmTitle({required Object title}) => 'Submit ${title}?';

	/// en: 'You answered {answered} of {total} questions. Once you submit, you can't change your answers.'
	String confirmBody({required Object answered, required Object total}) => 'You answered ${answered} of ${total} questions. Once you submit, you can\'t change your answers.';

	/// en: 'You answered {answered} of {total} questions and flagged {flagged}. Once you submit, you can't change your answers.'
	String confirmBodyFlagged({required Object answered, required Object total, required Object flagged}) => 'You answered ${answered} of ${total} questions and flagged ${flagged}. Once you submit, you can\'t change your answers.';

	/// en: 'Keep checking'
	String get keepChecking => 'Keep checking';

	/// en: 'Submit'
	String get submit => 'Submit';

	/// en: 'Submitting…'
	String get submitting => 'Submitting…';
}

// Path: student.work.save
class Translations$student$work$save$en {
	Translations$student$work$save$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Not saved yet'
	String get notSaved => 'Not saved yet';

	/// en: 'Try again'
	String get tryAgain => 'Try again';
}

// Path: student.work.teacher
class Translations$student$work$teacher$en {
	Translations$student$work$teacher$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'your teacher'
	String get fallback => 'your teacher';

	/// en: 'Your teacher'
	String get fallbackCap => 'Your teacher';
}

// Path: student.work.types
class Translations$student$work$types$en {
	Translations$student$work$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question group'
	String get group => 'Question group';

	/// en: 'True or false'
	String get trueFalse => 'True or false';

	/// en: 'Assertion and reason'
	String get assertionReason => 'Assertion and reason';

	/// en: 'Essay'
	String get essay => 'Essay';

	/// en: 'Multiple choice'
	String get mcq => 'Multiple choice';

	/// en: 'Pick all that apply'
	String get msq => 'Pick all that apply';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Written answer'
	String get subjective => 'Written answer';

	/// en: 'Fill in the blanks'
	String get fillBlank => 'Fill in the blanks';

	/// en: 'Match the following'
	String get match => 'Match the following';

	/// en: 'Put in order'
	String get ordering => 'Put in order';
}

// Path: system.soon.liveClasses
class Translations$system$soon$liveClasses$en {
	Translations$system$soon$liveClasses$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Live classes'
	String get title => 'Live classes';

	/// en: 'Teach online from Tarklo, with attendance, the recording and the doubts from class kept in one place.'
	String get lead => 'Teach online from Tarklo, with attendance, the recording and the doubts from class kept in one place.';

	/// en: 'early 2027'
	String get planned => 'early 2027';

	/// en: 'Start from a class'
	String get startTitle => 'Start from a class';

	/// en: 'One click from the class page. Students join from their homework list.'
	String get startBody => 'One click from the class page. Students join from their homework list.';

	/// en: 'Attendance on its own'
	String get attendanceTitle => 'Attendance on its own';

	/// en: 'Whoever joins is marked present. You fix the rest.'
	String get attendanceBody => 'Whoever joins is marked present. You fix the rest.';

	/// en: 'Doubts after class'
	String get doubtsTitle => 'Doubts after class';

	/// en: 'Questions in the chat go to Doubts, grouped by Folio.'
	String get doubtsBody => 'Questions in the chat go to Doubts, grouped by Folio.';
}

// Path: system.status.notFound
class Translations$system$status$notFound$en {
	Translations$system$status$notFound$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This page isn't here'
	String get title => 'This page isn\'t here';

	/// en: 'The link may be old, or the page was moved or deleted. Nothing you did went wrong.'
	String get body => 'The link may be old, or the page was moved or deleted. Nothing you did went wrong.';
}

// Path: system.status.serverError
class Translations$system$status$serverError$en {
	Translations$system$status$serverError$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Something went wrong on our side'
	String get title => 'Something went wrong on our side';

	/// en: 'We couldn't load this page. Try again in a moment.'
	String get body => 'We couldn\'t load this page. Try again in a moment.';

	/// en: 'If it keeps happening, send this code to support@tarklo.app.'
	String get contact => 'If it keeps happening, send this code to support@tarklo.app.';
}

// Path: system.status.offline
class Translations$system$status$offline$en {
	Translations$system$status$offline$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You're offline'
	String get title => 'You\'re offline';

	/// en: 'This page needs the internet. Check your connection, then try again.'
	String get body => 'This page needs the internet. Check your connection, then try again.';

	/// en: 'You're back online'
	String get backTitle => 'You\'re back online';

	/// en: 'Tarklo can reach the server again.'
	String get backBody => 'Tarklo can reach the server again.';
}

// Path: system.status.maintenance
class Translations$system$status$maintenance$en {
	Translations$system$status$maintenance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tarklo is being updated'
	String get title => 'Tarklo is being updated';

	/// en: 'We'll be back soon. Nothing is lost.'
	String get soon => 'We\'ll be back soon. Nothing is lost.';

	/// en: 'We'll be back by {time}. Nothing is lost.'
	String by({required Object time}) => 'We\'ll be back by ${time}. Nothing is lost.';
}

// Path: system.status.noAccess
class Translations$system$status$noAccess$en {
	Translations$system$status$noAccess$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You don't have access to this'
	String get title => 'You don\'t have access to this';

	/// en: 'It belongs to a class you're not in, or its owner hasn't shared it with you.'
	String get body => 'It belongs to a class you\'re not in, or its owner hasn\'t shared it with you.';
}

// Path: system.status.expiredLink
class Translations$system$status$expiredLink$en {
	Translations$system$status$expiredLink$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This invite link has expired'
	String get title => 'This invite link has expired';

	/// en: 'Class links stop working after 7 days, or when the teacher makes a new code. Ask for a new one, or type the code from the board.'
	String get body => 'Class links stop working after 7 days, or when the teacher makes a new code. Ask for a new one, or type the code from the board.';
}

// Path: teacherProfile.notify.groups
class Translations$teacherProfile$notify$groups$en {
	Translations$teacherProfile$notify$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Marking'
	String get marking => 'Marking';

	/// en: 'Doubts'
	String get doubts => 'Doubts';

	/// en: 'Summaries'
	String get summaries => 'Summaries';

	/// en: 'Always on'
	String get alwaysOn => 'Always on';
}

// Path: teacherProfile.notify.events
class Translations$teacherProfile$notify$events$en {
	Translations$teacherProfile$notify$events$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$teacherProfile$notify$events$homeworkHandedIn$en homeworkHandedIn = Translations$teacherProfile$notify$events$homeworkHandedIn$en.internal(_root);
	late final Translations$teacherProfile$notify$events$studentsJoined$en studentsJoined = Translations$teacherProfile$notify$events$studentsJoined$en.internal(_root);
	late final Translations$teacherProfile$notify$events$classComments$en classComments = Translations$teacherProfile$notify$events$classComments$en.internal(_root);
	late final Translations$teacherProfile$notify$events$folioDraftedMarks$en folioDraftedMarks = Translations$teacherProfile$notify$events$folioDraftedMarks$en.internal(_root);
	late final Translations$teacherProfile$notify$events$extensionRequests$en extensionRequests = Translations$teacherProfile$notify$events$extensionRequests$en.internal(_root);
	late final Translations$teacherProfile$notify$events$markQuestions$en markQuestions = Translations$teacherProfile$notify$events$markQuestions$en.internal(_root);
	late final Translations$teacherProfile$notify$events$doubtsDigest$en doubtsDigest = Translations$teacherProfile$notify$events$doubtsDigest$en.internal(_root);
	late final Translations$teacherProfile$notify$events$urgentDoubts$en urgentDoubts = Translations$teacherProfile$notify$events$urgentDoubts$en.internal(_root);
	late final Translations$teacherProfile$notify$events$weeklySummary$en weeklySummary = Translations$teacherProfile$notify$events$weeklySummary$en.internal(_root);
	late final Translations$teacherProfile$notify$events$productNews$en productNews = Translations$teacherProfile$notify$events$productNews$en.internal(_root);
	late final Translations$teacherProfile$notify$events$account$en account = Translations$teacherProfile$notify$events$account$en.internal(_root);
	late final Translations$teacherProfile$notify$events$billing$en billing = Translations$teacherProfile$notify$events$billing$en.internal(_root);
}

// Path: teacherProfile.notify.weekly
class Translations$teacherProfile$notify$weekly$en {
	Translations$teacherProfile$notify$weekly$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sunday, 6 pm'
	String get sunday => 'Sunday, 6 pm';

	/// en: 'Saturday, 6 pm'
	String get saturday => 'Saturday, 6 pm';

	/// en: 'Monday, 7 am'
	String get monday => 'Monday, 7 am';
}

// Path: teacherProfile.page.sections
class Translations$teacherProfile$page$sections$en {
	Translations$teacherProfile$page$sections$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Teaching'
	String get teaching => 'Teaching';

	/// en: 'Folio'
	String get folio => 'Folio';

	/// en: 'Notifications'
	String get notify => 'Notifications';

	/// en: 'Plan and billing'
	String get billing => 'Plan and billing';

	/// en: 'School'
	String get school => 'School';

	/// en: 'Sign-in and devices'
	String get account => 'Sign-in and devices';

	/// en: 'Your data'
	String get data => 'Your data';
}

// Path: teacherProfile.profile.suggest
class Translations$teacherProfile$profile$suggest$en {
	Translations$teacherProfile$profile$suggest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{first} {last}'
	String full({required Object first, required Object last}) => '${first} ${last}';

	/// en: '{first}'
	String first({required Object first}) => '${first}';

	/// en: 'Ms {last}'
	String ms({required Object last}) => 'Ms ${last}';

	/// en: 'Mr {last}'
	String mr({required Object last}) => 'Mr ${last}';

	/// en: '{first} ma’am'
	String maam({required Object first}) => '${first} ma’am';

	/// en: '{first} sir'
	String sir({required Object first}) => '${first} sir';
}

// Path: student.classes.format.relDay
class Translations$student$classes$format$relDay$en {
	Translations$student$classes$format$relDay$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: student.classes.format.due
class Translations$student$classes$format$due$en {
	Translations$student$classes$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';
}

// Path: student.doodle.chats.groups
class Translations$student$doodle$chats$groups$en {
	Translations$student$doodle$chats$groups$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'Earlier'
	String get earlier => 'Earlier';
}

// Path: student.doodle.question.chat
class Translations$student$doodle$question$chat$en {
	Translations$student$doodle$question$chat$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ask Doodle about this question.'
	String get askAbout => 'Ask Doodle about this question.';

	/// en: 'Doodle gives hints, not answers.'
	String get hintsNot => 'Doodle gives hints, not answers.';

	/// en: 'Doodle is thinking'
	String get thinking => 'Doodle is thinking';

	/// en: '{teacher} can help with this'
	String canHelp({required Object teacher}) => '${teacher} can help with this';

	/// en: 'Your teacher can help with this'
	String get canHelpYours => 'Your teacher can help with this';

	/// en: 'Ask {teacher}'
	String ask({required Object teacher}) => 'Ask ${teacher}';

	/// en: 'Ask Your teacher'
	String get askYours => 'Ask Your teacher';

	/// en: 'Not now'
	String get notNow => 'Not now';

	/// en: 'hint {hint}'
	String hint({required Object hint}) => 'hint ${hint}';

	/// en: 'Doodle se poocho…'
	String get input => 'Doodle se poocho…';

	/// en: 'Send to Doodle'
	String get sendToDoodle => 'Send to Doodle';

	late final Translations$student$doodle$question$chat$quick$en quick = Translations$student$doodle$question$chat$quick$en.internal(_root);
}

// Path: student.doodle.question.handoff
class Translations$student$doodle$question$handoff$en {
	Translations$student$doodle$question$handoff$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your question'
	String get yourQuestion => 'Your question';

	/// en: 'What do you want to ask {teacher}?'
	String ask({required Object teacher}) => 'What do you want to ask ${teacher}?';

	/// en: 'What do you want to ask Your teacher?'
	String get askYours => 'What do you want to ask Your teacher?';

	/// en: 'Doodle adds'
	String get doodleAdds => 'Doodle adds';

	/// en: 'Share my chat with Doodle for this question'
	String get share => 'Share my chat with Doodle for this question';

	/// en: 'Nothing to share yet.'
	String get nothingToShare => 'Nothing to share yet.';

	/// en: 'Send to {teacher}'
	String sendTo({required Object teacher}) => 'Send to ${teacher}';

	/// en: 'Send to Your teacher'
	String get sendToYours => 'Send to Your teacher';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Not now'
	String get notNow => 'Not now';

	/// en: '{teacher} replied. Read it below.'
	String replied({required Object teacher}) => '${teacher} replied. Read it below.';

	/// en: 'Your teacher replied. Read it below.'
	String get repliedYours => 'Your teacher replied. Read it below.';

	/// en: 'Sent to {teacher}. Their reply shows up here.'
	String sent({required Object teacher}) => 'Sent to ${teacher}. Their reply shows up here.';

	/// en: 'Sent to Your teacher. Their reply shows up here.'
	String get sentYours => 'Sent to Your teacher. Their reply shows up here.';

	/// en: 'Try the next question meanwhile'
	String get tryNext => 'Try the next question meanwhile';
}

// Path: student.doodle.question.note
class Translations$student$doodle$question$note$en {
	Translations$student$doodle$question$note$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Answer so far: {summary}'
	String answerSoFar({required Object summary}) => 'Answer so far: ${summary}';

	/// en: 'With a photo of the working'
	String get photo => 'With a photo of the working';

	/// en: '(one) {Had {n} hint from Doodle} (other) {Had {n} hints from Doodle}'
	String hints({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Had ${n} hint from Doodle',
		other: 'Had ${n} hints from Doodle',
	);
}

// Path: student.doodle.question.page
class Translations$student$doodle$question$page$en {
	Translations$student$doodle$question$page$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Opening the question…'
	String get opening => 'Opening the question…';

	/// en: 'Hints, not answers'
	String get hints => 'Hints, not answers';

	/// en: 'Tap the mic and talk'
	String get tapTalk => 'Tap the mic and talk';

	/// en: 'Chat'
	String get chatTab => 'Chat';

	/// en: 'Voice'
	String get voiceTab => 'Voice';
}

// Path: student.doodle.question.side
class Translations$student$doodle$question$side$en {
	Translations$student$doodle$question$side$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Back to the work'
	String get back => 'Back to the work';

	/// en: 'Handed in, so this answer stays as it is. Doodle and {teacher} can still help you understand it.'
	String readOnly({required Object teacher}) => 'Handed in, so this answer stays as it is. Doodle and ${teacher} can still help you understand it.';

	/// en: 'Handed in, so this answer stays as it is. Doodle and Your teacher can still help you understand it.'
	String get readOnlyYours => 'Handed in, so this answer stays as it is. Doodle and Your teacher can still help you understand it.';

	/// en: 'Check'
	String get check => 'Check';

	/// en: 'Saved. Doodle will check it once it’s connected.'
	String get saved => 'Saved. Doodle will check it once it’s connected.';

	/// en: 'Couldn't save your answer. Check your connection and try again.'
	String get saveFailed => 'Couldn\'t save your answer. Check your connection and try again.';

	/// en: 'Your working'
	String get working => 'Your working';

	/// en: '{teacher} asks for your working on this one. Doodle reads it to see where you are.'
	String workingAsked({required Object teacher}) => '${teacher} asks for your working on this one. Doodle reads it to see where you are.';

	/// en: 'Your teacher asks for your working on this one. Doodle reads it to see where you are.'
	String get workingAskedYours => 'Your teacher asks for your working on this one. Doodle reads it to see where you are.';

	/// en: 'Optional. Doodle reads it to see where you are, and {teacher} sees it if you ask.'
	String workingOptional({required Object teacher}) => 'Optional. Doodle reads it to see where you are, and ${teacher} sees it if you ask.';

	/// en: 'Optional. Doodle reads it to see where you are, and Your teacher sees it if you ask.'
	String get workingOptionalYours => 'Optional. Doodle reads it to see where you are, and Your teacher sees it if you ask.';

	/// en: 'No photo of your working.'
	String get noPhoto => 'No photo of your working.';

	/// en: 'Question {number}'
	String step({required Object number}) => 'Question ${number}';

	/// en: ', done'
	String get stepDone => ', done';

	/// en: ', current'
	String get stepCurrent => ', current';

	/// en: 'Your teacher'
	String get yourTeacher => 'Your teacher';
}

// Path: student.doodle.question.voice
class Translations$student$doodle$question$voice$en {
	Translations$student$doodle$question$voice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Talk it through with Doodle'
	String get title => 'Talk it through with Doodle';

	/// en: 'In any language. Doodle reads your working, gives a hint at a time, and reads your answer back before anything is submitted.'
	String get body => 'In any language. Doodle reads your working, gives a hint at a time, and reads your answer back before anything is submitted.';

	/// en: 'Use Chat instead'
	String get useChat => 'Use Chat instead';

	/// en: 'Doodle can't listen yet. Nothing was recorded or sent.'
	String get tried => 'Doodle can\'t listen yet. Nothing was recorded or sent.';

	/// en: 'Tap to talk, in any language. Nothing is submitted without your yes.'
	String get prompt => 'Tap to talk, in any language. Nothing is submitted without your yes.';

	/// en: 'Talk to Doodle'
	String get mic => 'Talk to Doodle';
}

// Path: student.homework.detail.actions
class Translations$student$homework$detail$actions$en {
	Translations$student$homework$detail$actions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Start test'
	String get startTest => 'Start test';

	/// en: 'Start'
	String get start => 'Start';

	/// en: 'Continue'
	String get continueWork => 'Continue';

	/// en: 'See marks'
	String get seeMarks => 'See marks';

	/// en: 'See my answers'
	String get seeAnswers => 'See my answers';

	/// en: 'Do it now'
	String get doNow => 'Do it now';

	/// en: 'Ask for more time'
	String get askMore => 'Ask for more time';

	/// en: 'You asked {teacher} for more time. The reply comes to My doubts.'
	String asked({required Object teacher}) => 'You asked ${teacher} for more time. The reply comes to My doubts.';

	/// en: 'Open My doubts'
	String get openDoubts => 'Open My doubts';
}

// Path: student.homework.detail.ask
class Translations$student$homework$detail$ask$en {
	Translations$student$homework$detail$ask$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ask {teacher} for more time'
	String title({required Object teacher}) => 'Ask ${teacher} for more time';

	/// en: '{title}. Say why you need more time, and when you can hand it in.'
	String body({required Object title}) => '${title}. Say why you need more time, and when you can hand it in.';

	/// en: '{title} was due {date}. Say why you need more time, and when you can hand it in.'
	String bodyDue({required Object title, required Object date}) => '${title} was due ${date}. Say why you need more time, and when you can hand it in.';

	/// en: 'I was absent that week. Can I hand it in by Friday?'
	String get hint => 'I was absent that week. Can I hand it in by Friday?';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Send to {teacher}'
	String send({required Object teacher}) => 'Send to ${teacher}';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Sent to {teacher}'
	String sent({required Object teacher}) => 'Sent to ${teacher}';
}

// Path: student.homework.detail.facts
class Translations$student$homework$detail$facts$en {
	Translations$student$homework$detail$facts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'About {n} minutes'
	String timeValue({required Object n}) => 'About ${n} minutes';

	/// en: 'Score'
	String get score => 'Score';

	/// en: 'Why'
	String get why => 'Why';

	/// en: 'Sent after one of your doubts'
	String get whyValue => 'Sent after one of your doubts';

	/// en: 'Late work'
	String get lateWork => 'Late work';

	/// en: '{teacher} still accepts it'
	String lateStill({required Object teacher}) => '${teacher} still accepts it';

	/// en: '{teacher} accepts it until {date}'
	String lateUntil({required Object teacher, required Object date}) => '${teacher} accepts it until ${date}';
}

// Path: student.homework.detail.notes
class Translations$student$homework$detail$notes$en {
	Translations$student$homework$detail$notes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'your teacher'
	String get yourTeacher => 'your teacher';

	/// en: 'Your teacher'
	String get yourTeacherCap => 'Your teacher';

	/// en: 'From {teacher}'
	String from({required Object teacher}) => 'From ${teacher}';

	/// en: 'Note from {teacher}'
	String noteFrom({required Object teacher}) => 'Note from ${teacher}';

	/// en: 'Doodle can help with hints on this. It won’t give answers.'
	String get doodleOn => 'Doodle can help with hints on this. It won’t give answers.';

	/// en: 'Doodle is off for this test.'
	String get doodleOffTest => 'Doodle is off for this test.';

	/// en: 'Doodle is off for this one.'
	String get doodleOff => 'Doodle is off for this one.';
}

// Path: student.homework.week.label
class Translations$student$homework$week$label$en {
	Translations$student$homework$week$label$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{date}: {what}'
	String day({required Object date, required Object what}) => '${date}: ${what}';

	/// en: '{date}, today: {what}'
	String dayToday({required Object date, required Object what}) => '${date}, today: ${what}';

	/// en: 'nothing due'
	String get nothing => 'nothing due';

	/// en: '{count} due, {names}'
	String some({required Object count, required Object names}) => '${count} due, ${names}';
}

// Path: student.profile.family.code
class Translations$student$profile$family$code$en {
	Translations$student$profile$family$code$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{title} added'
	String added({required Object title}) => '${title} added';

	/// en: 'Ask them to enter this in Tarklo.'
	String get askEnter => 'Ask them to enter this in Tarklo.';

	/// en: 'Tarklo can’t send it to {contact} yet, so share it yourself. Once they enter it, they get your weekly summary.'
	String cantSend({required Object contact}) => 'Tarklo can’t send it to ${contact} yet, so share it yourself. Once they enter it, they get your weekly summary.';

	/// en: 'Tarklo can’t send it to them yet, so share it yourself. Once they enter it, they get your weekly summary.'
	String get cantSendThem => 'Tarklo can’t send it to them yet, so share it yourself. Once they enter it, they get your weekly summary.';

	/// en: 'Copy the code'
	String get copy => 'Copy the code';

	/// en: 'Code copied'
	String get copied => 'Code copied';

	/// en: 'Done'
	String get done => 'Done';
}

// Path: student.profile.family.form
class Translations$student$profile$family$form$en {
	Translations$student$profile$family$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add a family member'
	String get title => 'Add a family member';

	/// en: 'Who'
	String get who => 'Who';

	/// en: 'Their name'
	String get theirName => 'Their name';

	/// en: 'Phone or email'
	String get phoneOrEmail => 'Phone or email';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Add and get their code'
	String get addGetCode => 'Add and get their code';

	/// en: 'Adding…'
	String get adding => 'Adding…';

	/// en: 'Add their name.'
	String get nameRequired => 'Add their name.';

	/// en: 'Add their phone number or email.'
	String get contactRequired => 'Add their phone number or email.';

	/// en: 'Check the number or email and try again.'
	String get contactCheck => 'Check the number or email and try again.';
}

// Path: student.profile.family.list
class Translations$student$profile$family$list$en {
	Translations$student$profile$family$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Family'
	String get title => 'Family';

	/// en: 'People who get your weekly summary. They never see your Doodle chats.'
	String get sub => 'People who get your weekly summary. They never see your Doodle chats.';

	/// en: 'Weekly summary'
	String get weekly => 'Weekly summary';

	/// en: 'Your marks and work handed in, once a week, to everyone linked here.'
	String get weeklyHelp => 'Your marks and work handed in, once a week, to everyone linked here.';

	/// en: 'No one added yet.'
	String get noOne => 'No one added yet.';

	/// en: 'Add someone'
	String get addTitle => 'Add someone';

	/// en: 'They get a code to enter in Tarklo'
	String get addHelp => 'They get a code to enter in Tarklo';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Removing…'
	String get removing => 'Removing…';

	/// en: 'Linked'
	String get linked => 'Linked';

	/// en: 'Waiting for their code'
	String get waitingCode => 'Waiting for their code';

	/// en: 'Ask them to enter this in Tarklo'
	String get askEnter => 'Ask them to enter this in Tarklo';

	late final Translations$student$profile$family$list$relations$en relations = Translations$student$profile$family$list$relations$en.internal(_root);
}

// Path: student.profile.family.removal
class Translations$student$profile$family$removal$en {
	Translations$student$profile$family$removal$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Remove {name}?'
	String title({required Object name}) => 'Remove ${name}?';

	/// en: 'Remove them?'
	String get titleThem => 'Remove them?';

	/// en: 'They’ll stop getting your weekly summary. You can add them again later.'
	String get body => 'They’ll stop getting your weekly summary. You can add them again later.';

	/// en: '{name} won’t get your summary now'
	String toast({required Object name}) => '${name} won’t get your summary now';

	/// en: 'They won’t get your summary now'
	String get toastThey => 'They won’t get your summary now';
}

// Path: student.profile.language.speeds
class Translations$student$profile$language$speeds$en {
	Translations$student$profile$language$speeds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Slow'
	String get slow => 'Slow';

	/// en: 'Normal'
	String get normal => 'Normal';

	/// en: 'Fast'
	String get fast => 'Fast';
}

// Path: student.progress.lost.types
class Translations$student$progress$lost$types$en {
	Translations$student$progress$lost$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'MCQ'
	String get mcq => 'MCQ';

	/// en: 'MSQ'
	String get msq => 'MSQ';

	/// en: 'Numerical'
	String get nat => 'Numerical';

	/// en: 'Blanks'
	String get fillBlank => 'Blanks';

	/// en: 'Match'
	String get match => 'Match';

	/// en: 'Ordering'
	String get ordering => 'Ordering';

	/// en: 'Written'
	String get subjective => 'Written';
}

// Path: student.today.doubts.status
class Translations$student$today$doubts$status$en {
	Translations$student$today$doubts$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'Solved'
	String get solved => 'Solved';

	/// en: 'In class'
	String get inClass => 'In class';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';

	/// en: 'Waiting'
	String get waiting => 'Waiting';
}

// Path: student.today.format.relDay
class Translations$student$today$format$relDay$en {
	Translations$student$today$format$relDay$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: student.today.format.due
class Translations$student$today$format$due$en {
	Translations$student$today$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';
}

// Path: student.today.format.ago
class Translations$student$today$format$ago$en {
	Translations$student$today$format$ago$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '{n} min ago'
	String minutes({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hours({required Object n}) => '${n} h ago';
}

// Path: student.work.answers.choice
class Translations$student$work$answers$choice$en {
	Translations$student$work$answers$choice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick every option that is right.'
	String get pickEvery => 'Pick every option that is right.';

	/// en: 'Option {letter}: {text}'
	String option({required Object letter, required Object text}) => 'Option ${letter}: ${text}';
}

// Path: student.work.answers.fill
class Translations$student$work$answers$fill$en {
	Translations$student$work$answers$fill$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Blank {n}'
	String blank({required Object n}) => 'Blank ${n}';
}

// Path: student.work.answers.match
class Translations$student$work$answers$match$en {
	Translations$student$work$answers$match$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'List I'
	String get listOne => 'List I';

	/// en: 'List II'
	String get listTwo => 'List II';

	/// en: 'An item in List I can match more than one in List II.'
	String get many => 'An item in List I can match more than one in List II.';

	/// en: 'Pick'
	String get pick => 'Pick';

	/// en: 'Pick all that match'
	String get pickAll => 'Pick all that match';

	/// en: 'Match for {row}: not picked'
	String matchNone({required Object row}) => 'Match for ${row}: not picked';

	/// en: 'Match for {row}: {picked}'
	String matchSome({required Object row, required Object picked}) => 'Match for ${row}: ${picked}';
}

// Path: student.work.answers.numerical
class Translations$student$work$answers$numerical$en {
	Translations$student$work$answers$numerical$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your answer, the number'
	String get label => 'Your answer, the number';

	/// en: 'Answer'
	String get hint => 'Answer';

	/// en: 'No unit'
	String get noUnit => 'No unit';

	/// en: 'Unit'
	String get unit => 'Unit';

	/// en: 'Unit: none. Pick a unit'
	String get unitNone => 'Unit: none. Pick a unit';

	/// en: 'Unit: {unit}. Pick a unit'
	String unitSome({required Object unit}) => 'Unit: ${unit}. Pick a unit';

	/// en: 'Write the number only. Pick the unit from the list.'
	String get help => 'Write the number only. Pick the unit from the list.';
}

// Path: student.work.answers.ordering
class Translations$student$work$answers$ordering$en {
	Translations$student$work$answers$ordering$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Move "{item}" up'
	String up({required Object item}) => 'Move "${item}" up';

	/// en: 'Move "{item}" down'
	String down({required Object item}) => 'Move "${item}" down';

	/// en: 'Use the arrows to move a step up or down.'
	String get help => 'Use the arrows to move a step up or down.';

	/// en: 'This order is right'
	String get right => 'This order is right';
}

// Path: student.work.answers.response
class Translations$student$work$answers$response$en {
	Translations$student$work$answers$response$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No answer'
	String get none => 'No answer';
}

// Path: student.work.answers.working
class Translations$student$work$answers$working$en {
	Translations$student$work$answers$working$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Photo of your working'
	String get photo => 'Photo of your working';

	/// en: 'Add a photo of your working'
	String get add => 'Add a photo of your working';

	/// en: 'Add another photo'
	String get another => 'Add another photo';

	/// en: 'Adding the photo…'
	String get adding => 'Adding the photo…';

	/// en: 'Remove {name}'
	String remove({required Object name}) => 'Remove ${name}';

	/// en: '{teacher} asks for your working on this one.'
	String required({required Object teacher}) => '${teacher} asks for your working on this one.';

	/// en: '{teacher} marks the method too, so a photo of your rough work helps.'
	String method({required Object teacher}) => '${teacher} marks the method too, so a photo of your rough work helps.';

	/// en: 'A photo of your rough work helps {teacher} see your method.'
	String optional({required Object teacher}) => 'A photo of your rough work helps ${teacher} see your method.';

	/// en: 'Add a photo of your working'
	String get pickerTitle => 'Add a photo of your working';
}

// Path: student.work.answers.written
class Translations$student$work$answers$written$en {
	Translations$student$work$answers$written$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your answer'
	String get label => 'Your answer';

	/// en: 'Write your answer'
	String get hint => 'Write your answer';

	/// en: 'Working and answer'
	String get hintCompact => 'Working and answer';
}

// Path: student.work.format.due
class Translations$student$work$format$due$en {
	Translations$student$work$format$due$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No due date'
	String get none => 'No due date';

	/// en: 'Due today, {time}'
	String todayAt({required Object time}) => 'Due today, ${time}';

	/// en: 'Due tomorrow, {time}'
	String tomorrowAt({required Object time}) => 'Due tomorrow, ${time}';

	/// en: 'Due {date}'
	String on({required Object date}) => 'Due ${date}';

	/// en: 'Closed yesterday'
	String get closedYesterday => 'Closed yesterday';

	/// en: 'Closed {date}'
	String closed({required Object date}) => 'Closed ${date}';
}

// Path: student.work.result.box
class Translations$student$work$result$box$en {
	Translations$student$work$result$box$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your last {n} in {subject}'
	String lastN({required Object n, required Object subject}) => 'Your last ${n} in ${subject}';

	/// en: '{teacher}’s note'
	String noteFrom({required Object teacher}) => '${teacher}’s note';

	/// en: 'Full marks on every question.'
	String get fullMarks => 'Full marks on every question.';

	/// en: 'Where the {marks} went'
	String whereWent({required Object marks}) => 'Where the ${marks} went';

	/// en: 'Get those {marks} back'
	String getBack({required Object marks}) => 'Get those ${marks} back';

	/// en: 'Doodle can make a short practice on exactly what you lost.'
	String get doodleOffer => 'Doodle can make a short practice on exactly what you lost.';

	/// en: 'Practise with Doodle'
	String get practise => 'Practise with Doodle';

	/// en: 'Doodle isn't connected yet, so it can't make this practice. You can still ask your teacher about a mark below.'
	String get doodleOff => 'Doodle isn\'t connected yet, so it can\'t make this practice. You can still ask your teacher about a mark below.';
}

// Path: student.work.result.list
class Translations$student$work$result$list$en {
	Translations$student$work$result$list$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question by question'
	String get title => 'Question by question';

	/// en: 'All {n}'
	String all({required Object n}) => 'All ${n}';

	/// en: 'Where I lost marks'
	String get lostOnly => 'Where I lost marks';

	/// en: 'No marks lost'
	String get noLostTitle => 'No marks lost';

	/// en: 'Full marks on every question. Well done.'
	String get noLostBody => 'Full marks on every question. Well done.';
}

// Path: student.work.result.question
class Translations$student$work$result$question$en {
	Translations$student$work$result$question$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Not marked'
	String get notMarked => 'Not marked';

	/// en: 'Your answer'
	String get yourAnswer => 'Your answer';

	/// en: 'Marking points'
	String get markingPoints => 'Marking points';

	/// en: 'Not marked yet.'
	String get notMarkedYet => 'Not marked yet.';

	/// en: 'Right answer'
	String get rightAnswer => 'Right answer';

	/// en: 'Part of it is right: {marks} of {points}'
	String partRight({required Object marks, required Object points}) => 'Part of it is right: ${marks} of ${points}';

	/// en: 'Not all of it matched the answer'
	String get partNotAll => 'Not all of it matched the answer';

	/// en: 'Didn't match the answer this time'
	String get noMatch => 'Didn\'t match the answer this time';

	/// en: 'Answer: {answer}'
	String answerKey({required Object answer}) => 'Answer: ${answer}';

	/// en: 'Practise this with Doodle'
	String get practiseThis => 'Practise this with Doodle';

	/// en: 'Ask about this mark'
	String get askAbout => 'Ask about this mark';

	/// en: 'Ask {teacher} about {label}'
	String askTitle({required Object teacher, required Object label}) => 'Ask ${teacher} about ${label}';

	/// en: '{teacher} sees your answer and the marking points with your question. The mark only changes if your teacher decides.'
	String askBody({required Object teacher}) => '${teacher} sees your answer and the marking points with your question. The mark only changes if your teacher decides.';

	/// en: 'Can you explain why this lost a mark?'
	String get askSeed => 'Can you explain why this lost a mark?';

	/// en: 'What do you want to ask?'
	String get askHint => 'What do you want to ask?';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Send to {teacher}'
	String send({required Object teacher}) => 'Send to ${teacher}';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Sent to {teacher}. You'll see the reply in Doubts.'
	String sent({required Object teacher}) => 'Sent to ${teacher}. You\'ll see the reply in Doubts.';

	/// en: 'Open in Doubts'
	String get openDoubts => 'Open in Doubts';
}

// Path: teacherProfile.notify.events.homeworkHandedIn
class Translations$teacherProfile$notify$events$homeworkHandedIn$en {
	Translations$teacherProfile$notify$events$homeworkHandedIn$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Homework handed in'
	String get title => 'Homework handed in';

	/// en: 'When students hand in, bundled per assignment'
	String get detail => 'When students hand in, bundled per assignment';
}

// Path: teacherProfile.notify.events.studentsJoined
class Translations$teacherProfile$notify$events$studentsJoined$en {
	Translations$teacherProfile$notify$events$studentsJoined$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Students joined a class'
	String get title => 'Students joined a class';

	/// en: 'Once a day, if anyone joined with the code'
	String get detail => 'Once a day, if anyone joined with the code';
}

// Path: teacherProfile.notify.events.classComments
class Translations$teacherProfile$notify$events$classComments$en {
	Translations$teacherProfile$notify$events$classComments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Comments on class posts'
	String get title => 'Comments on class posts';

	/// en: ''
	String get detail => '';
}

// Path: teacherProfile.notify.events.folioDraftedMarks
class Translations$teacherProfile$notify$events$folioDraftedMarks$en {
	Translations$teacherProfile$notify$events$folioDraftedMarks$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Folio drafted marks'
	String get title => 'Folio drafted marks';

	/// en: 'Written answers ready for you to review'
	String get detail => 'Written answers ready for you to review';
}

// Path: teacherProfile.notify.events.extensionRequests
class Translations$teacherProfile$notify$events$extensionRequests$en {
	Translations$teacherProfile$notify$events$extensionRequests$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Asked for more time'
	String get title => 'Asked for more time';

	/// en: 'A student requested an extension'
	String get detail => 'A student requested an extension';
}

// Path: teacherProfile.notify.events.markQuestions
class Translations$teacherProfile$notify$events$markQuestions$en {
	Translations$teacherProfile$notify$events$markQuestions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Asked about a mark'
	String get title => 'Asked about a mark';

	/// en: 'A student questioned a mark'
	String get detail => 'A student questioned a mark';
}

// Path: teacherProfile.notify.events.doubtsDigest
class Translations$teacherProfile$notify$events$doubtsDigest$en {
	Translations$teacherProfile$notify$events$doubtsDigest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doubts digest'
	String get title => 'Doubts digest';

	/// en: 'Open doubts grouped by Folio, once a day'
	String get detail => 'Open doubts grouped by Folio, once a day';
}

// Path: teacherProfile.notify.events.urgentDoubts
class Translations$teacherProfile$notify$events$urgentDoubts$en {
	Translations$teacherProfile$notify$events$urgentDoubts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Urgent doubts'
	String get title => 'Urgent doubts';

	/// en: 'Many students stuck before a test is due'
	String get detail => 'Many students stuck before a test is due';
}

// Path: teacherProfile.notify.events.weeklySummary
class Translations$teacherProfile$notify$events$weeklySummary$en {
	Translations$teacherProfile$notify$events$weeklySummary$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Weekly summary'
	String get title => 'Weekly summary';

	/// en: 'Time given back, and where classes are stuck'
	String get detail => 'Time given back, and where classes are stuck';
}

// Path: teacherProfile.notify.events.productNews
class Translations$teacherProfile$notify$events$productNews$en {
	Translations$teacherProfile$notify$events$productNews$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Product news'
	String get title => 'Product news';

	/// en: 'New features. At most twice a month'
	String get detail => 'New features. At most twice a month';
}

// Path: teacherProfile.notify.events.account
class Translations$teacherProfile$notify$events$account$en {
	Translations$teacherProfile$notify$events$account$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account and security'
	String get title => 'Account and security';

	/// en: 'Sign-in alerts, password and email changes'
	String get detail => 'Sign-in alerts, password and email changes';
}

// Path: teacherProfile.notify.events.billing
class Translations$teacherProfile$notify$events$billing$en {
	Translations$teacherProfile$notify$events$billing$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Billing'
	String get title => 'Billing';

	/// en: 'Receipts, failed payments, trial ending'
	String get detail => 'Receipts, failed payments, trial ending';
}

// Path: student.doodle.question.chat.quick
class Translations$student$doodle$question$chat$quick$en {
	Translations$student$doodle$question$chat$quick$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ek aur hint'
	String get hint => 'Ek aur hint';

	/// en: 'Yeh kyun?'
	String get why => 'Yeh kyun?';

	/// en: 'Teacher se poochna hai'
	String get ask => 'Teacher se poochna hai';
}

// Path: student.profile.family.list.relations
class Translations$student$profile$family$list$relations$en {
	Translations$student$profile$family$list$relations$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mother'
	String get mother => 'Mother';

	/// en: 'Father'
	String get father => 'Father';

	/// en: 'Guardian'
	String get guardian => 'Guardian';

	/// en: 'Other'
	String get other => 'Other';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'assignments.assigned.title' => ({required Object names}) => 'Assigned to ${names}',
			'assignments.assigned.body' => ({required Object students, required Object title}) => '${students} can see ${title} now. Hand-ins show up in Classes → Assignments.',
			'assignments.assigned.bodyDue' => ({required Object students, required Object title, required Object due}) => '${students} can see ${title} now. It\'s due ${due}, and hand-ins show up in Classes → Assignments.',
			'assignments.assigned.open' => 'Open in Classes',
			'assignments.assigned.alsoSave' => 'Also save as a paper',
			'assignments.assigned.saving' => 'Saving…',
			'assignments.assigned.savedToPapers' => 'Saved to Papers',
			'assignments.assigned.savedToast' => 'Saved to Papers so you can print it or reuse it',
			'assignments.assigned.setAnother' => 'Set another',
			'assignments.assigned.openClass' => ({required Object name}) => 'Open ${name}',
			'assignments.assigned.done' => 'Done',
			'assignments.basket.title' => 'In this assignment',
			'assignments.basket.empty' => 'Questions you pick show up here.',
			'assignments.basket.drag' => 'Drag to reorder',
			'assignments.basket.remove' => ({required Object n}) => 'Remove question ${n}',
			'assignments.basket.up' => ({required Object n}) => 'Move question ${n} up',
			'assignments.basket.down' => ({required Object n}) => 'Move question ${n} down',
			'assignments.basket.marksFor' => ({required Object n}) => 'Marks for question ${n}',
			'assignments.basket.less' => ({required Object n}) => 'One mark less for question ${n}',
			'assignments.basket.more' => ({required Object n}) => 'One mark more for question ${n}',
			'assignments.classStep.title' => 'Who is it for?',
			'assignments.classStep.lead' => 'Pick one class or several. Each class gets its own copy, so marks stay separate.',
			'assignments.classStep.loading' => 'Loading your classes…',
			'assignments.classStep.emptyTitle' => 'No classes yet.',
			'assignments.classStep.emptyBody' => 'Make a class first, then set work for it.',
			'assignments.classStep.goToClasses' => 'Go to Classes',
			'assignments.classStep.tip' => 'Started from a class page? That class is already ticked.',
			'assignments.classStep.nothingDue' => 'Nothing due yet',
			'assignments.classStep.nextDue' => ({required Object title}) => 'Next due: ${title}',
			'assignments.counts.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} student', other: '${value} students', ), 
			'assignments.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} question', other: '${value} questions', ), 
			'assignments.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} mark', other: '${value} marks', ), 
			'assignments.counts.parts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} part', other: '${value} parts', ), 
			'assignments.counts.groups' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} group', other: '${value} groups', ), 
			'assignments.counts.markUnit' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'mark', other: 'marks', ), 
			'assignments.due.label' => 'Due',
			'assignments.due.pickDate' => 'Pick a date',
			'assignments.due.pickDateSemantic' => 'Pick a due date',
			'assignments.due.semantic' => ({required Object date, required Object time}) => 'Due ${date}, ${time}. Change the date',
			'assignments.due.presets.tomorrow' => 'Tomorrow',
			'assignments.due.presets.monday' => 'Monday',
			'assignments.due.presets.week' => 'In a week',
			'assignments.due.presets.custom' => 'Pick a date',
			'assignments.due.times.morning' => '9:00 am',
			'assignments.due.times.afternoon' => '5:00 pm',
			'assignments.due.times.night' => '11:59 pm',
			'assignments.due.picker.help' => 'Due date',
			'assignments.due.picker.confirm' => 'Set due date',
			'assignments.due.latePicker.help' => 'Accept late work until',
			'assignments.due.latePicker.confirm' => 'Set date',
			'assignments.errors.classes' => 'Pick at least one class.',
			'assignments.errors.questions' => 'Add at least one question.',
			'assignments.errors.title' => 'Give the assignment a title.',
			'assignments.errors.dueMissing' => 'Pick a due date.',
			'assignments.errors.duePassed' => 'Pick a due date that hasn\'t passed.',
			'assignments.errors.lateBeforeDue' => 'Late work has to be accepted until after the due date.',
			'assignments.errors.load.classes' => 'Couldn\'t load your classes. Check your connection and try again.',
			'assignments.errors.load.papers' => 'Couldn\'t load your papers. Check your connection and try again.',
			'assignments.errors.load.paper' => 'Couldn\'t load that paper. Check your connection and try again.',
			'assignments.errors.load.banks' => 'Couldn\'t load your question banks. Check your connection and try again.',
			'assignments.errors.load.questions' => 'Couldn\'t load questions. Check your connection and try again.',
			'assignments.errors.load.past' => 'Couldn\'t load past assignments. Check your connection and try again.',
			'assignments.errors.assign' => 'Couldn\'t assign it. Check your connection and try again.',
			'assignments.errors.draft' => 'Couldn\'t save the draft. Check your connection and try again.',
			'assignments.errors.paperSave' => 'Couldn\'t save it to Papers. Check your connection and try again.',
			'assignments.folio.title' => 'Folio\'s check',
			'assignments.folio.body' => 'Folio can read it through before it goes out: how long it takes, what needs marking by hand, and whether the mix of easy and hard is fair.',
			'assignments.folio.ask' => 'Ask Folio to check it',
			'assignments.footer.next' => 'Continue',
			'assignments.footer.back' => 'Back',
			'assignments.footer.assign' => 'Assign',
			'assignments.footer.assignTo' => ({required Object name}) => 'Assign to ${name}',
			'assignments.footer.assignToMany' => ({required Object count}) => 'Assign to ${count} classes',
			'assignments.footer.assigning' => 'Assigning…',
			'assignments.footer.assigned' => 'Assigned',
			'assignments.footer.saveDraft' => 'Save as draft',
			'assignments.footer.saving' => 'Saving…',
			'assignments.footer.saved' => 'Saved',
			'assignments.footer.noClass' => 'No class yet',
			'assignments.footer.due' => ({required Object date}) => 'due ${date}',
			'assignments.kinds.practice' => 'Practice',
			'assignments.kinds.worksheet' => 'Worksheet',
			'assignments.kinds.test' => 'Test',
			'assignments.kinds.quiz' => 'Quiz',
			'assignments.kinds.practiceSet' => 'Practice set',
			'assignments.kinds.help.practice' => 'Low stakes, for practising at home.',
			'assignments.kinds.help.worksheet' => 'Classwork or homework.',
			'assignments.kinds.help.test' => 'Doodle\'s hints start off for a test.',
			'assignments.kinds.help.quiz' => 'A short check on one topic.',
			'assignments.kinds.help.practiceSet' => 'Extra practice on something a student asked about.',
			'assignments.labels.type.mcq' => 'MCQ',
			'assignments.labels.type.msq' => 'MSQ',
			'assignments.labels.type.nat' => 'Numerical',
			'assignments.labels.type.subjective' => 'Written',
			'assignments.labels.type.fillBlank' => 'Blanks',
			'assignments.labels.type.match' => 'Match',
			'assignments.labels.type.ordering' => 'Ordering',
			'assignments.labels.type.group' => 'Group',
			'assignments.labels.difficulty.easy' => 'Easy',
			'assignments.labels.difficulty.medium' => 'Medium',
			'assignments.labels.difficulty.hard' => 'Hard',
			'assignments.options.lateTitle' => 'Accept late work',
			'assignments.options.lateHelp' => 'Marked late in Classes; students can still hand in.',
			'assignments.options.lateUntil' => 'Accept late work until',
			'assignments.options.anyTime' => 'Any time',
			'assignments.options.shuffleTitle' => 'Shuffle questions and options for each student',
			'assignments.options.shuffleHelp' => 'Neighbours get different orders.',
			'assignments.options.doodleTitle' => 'Let Doodle give hints',
			'assignments.options.doodleHelp' => 'Doodle nudges without giving answers. Hints used show up in Reports.',
			'assignments.options.answersTitle' => 'Show answers after the due date',
			'assignments.options.answersHelp' => 'Students see the right answers once it closes.',
			'assignments.page.title' => 'New assignment',
			'assignments.page.titleSent' => 'Assignment sent',
			'assignments.page.classes' => 'Classes',
			'assignments.page.backToClasses' => 'Back to Classes',
			'assignments.page.gettingReady' => 'Getting things ready…',
			'assignments.page.draftSaved' => 'Saved as a draft in Classes → Assignments',
			'assignments.page.draftKept' => 'Back to Classes. Your draft is kept.',
			'assignments.page.draftRestored' => 'Picked up your draft where you left off.',
			'assignments.pick.inGroup' => 'in a group you picked',
			'assignments.pick.groupLine' => ({required Object parts, required Object marks}) => 'Group · ${parts} · ${marks}',
			'assignments.preview.title' => 'What a student sees',
			'assignments.preview.notStarted' => 'Not started',
			'assignments.preview.hint' => 'Stuck? Doodle can give you a hint.',
			'assignments.preview.questionOf' => ({required Object count}) => 'Question 1 of ${count}',
			'assignments.preview.partA' => 'Part (a)',
			'assignments.preview.typeAnswer' => 'Type your answer',
			'assignments.preview.writeAnswer' => 'Write your answer',
			'assignments.preview.choose' => 'Choose',
			'assignments.questions.title' => 'Which questions?',
			'assignments.questions.lead' => 'Start from a paper you\'ve built, pick from your banks, or reuse questions from earlier assignments.',
			'assignments.questions.search' => 'Search questions',
			'assignments.questions.tabs.paper' => 'A paper',
			'assignments.questions.tabs.bank' => 'Question banks',
			'assignments.questions.tabs.past' => 'Past assignments',
			'assignments.questions.tabs.paperShort' => 'Paper',
			'assignments.questions.tabs.bankShort' => 'Banks',
			'assignments.questions.tabs.pastShort' => 'Past work',
			'assignments.review.title' => 'Check and assign',
			'assignments.review.lead' => 'This is what goes out. Change anything with Edit.',
			'assignments.review.edit' => 'Edit',
			'assignments.review.noDue' => 'No due date',
			'assignments.review.rows.classes' => 'Classes',
			'assignments.review.rows.questions' => 'Questions',
			'assignments.review.rows.marks' => 'Marks',
			'assignments.review.rows.title' => 'Title',
			'assignments.review.rows.kind' => 'Kind',
			'assignments.review.rows.instructions' => 'Instructions',
			'assignments.review.rows.due' => 'Due',
			'assignments.review.rows.options' => 'Options',
			'assignments.review.editRow.classes' => 'Edit classes',
			'assignments.review.editRow.questions' => 'Edit questions',
			'assignments.review.editRow.marks' => 'Edit marks',
			'assignments.review.editRow.title' => 'Edit title',
			'assignments.review.editRow.kind' => 'Edit kind',
			'assignments.review.editRow.instructions' => 'Edit instructions',
			'assignments.review.editRow.due' => 'Edit due',
			'assignments.review.editRow.options' => 'Edit options',
			'assignments.settings.title' => 'When and how?',
			'assignments.settings.lead' => 'Students see the title, instructions and due date.',
			'assignments.settings.titleLabel' => 'Title',
			'assignments.settings.titleHint' => 'Lens formula practice',
			'assignments.settings.instructionsLabel' => 'Instructions',
			'assignments.settings.instructionsHint' => 'Show your working for numericals.',
			'assignments.settings.kind' => 'Kind',
			'assignments.settings.marks' => 'Marks',
			'assignments.settings.marksHelp' => 'Adds up from the questions you picked.',
			'assignments.settings.options' => 'Options',
			'assignments.sources.bank.loading' => 'Loading your banks…',
			'assignments.sources.bank.emptyTitle' => 'No question banks yet.',
			'assignments.sources.bank.emptyBody' => 'Add questions to a bank, then pick them here.',
			'assignments.sources.bank.openBanks' => 'Open Question banks',
			'assignments.sources.bank.allBanks' => 'All banks',
			'assignments.sources.bank.allTypes' => 'All types',
			'assignments.sources.bank.noMatch' => 'No questions match.',
			'assignments.sources.bank.noneInBank' => 'No questions in this bank yet.',
			'assignments.sources.paper.loading' => 'Loading your papers…',
			'assignments.sources.paper.emptyTitle' => 'No papers here yet.',
			'assignments.sources.paper.emptyBody' => 'Build one in Papers, or pick from your banks.',
			'assignments.sources.paper.openPapers' => 'Open Papers',
			'assignments.sources.paper.tip' => 'Using a paper adds all its questions. You can still remove or add single ones.',
			'assignments.sources.paper.allIn' => ({required Object title}) => 'Every question from ${title} is already in.',
			'assignments.sources.paper.added' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question added from ${title}', other: '${n} questions added from ${title}', ), 
			'assignments.sources.paper.draft' => 'Draft',
			'assignments.sources.paper.addedButton' => 'Added',
			'assignments.sources.paper.use' => 'Use this paper',
			'assignments.sources.paper.adding' => 'Adding…',
			'assignments.sources.paper.open' => ({required Object title, required Object meta}) => 'Open ${title}, ${meta}',
			'assignments.sources.paper.loadingOne' => 'Loading the paper…',
			'assignments.sources.paper.allAdded' => 'All added',
			'assignments.sources.paper.addAll' => ({required Object count}) => 'Add all ${count}',
			'assignments.sources.paper.noQuestions' => 'This paper has no questions yet.',
			'assignments.sources.paper.allPapers' => 'All papers',
			'assignments.sources.past.loading' => 'Loading past assignments…',
			'assignments.sources.past.emptyTitle' => 'No past assignments yet.',
			'assignments.sources.past.emptyBody' => 'Once an assignment closes, its questions show up here with how many got each right.',
			'assignments.sources.past.noQuestions' => 'This assignment had no questions.',
			'assignments.sources.past.noMatch' => 'No questions match.',
			'assignments.sources.past.noAnswers' => ({required Object name}) => 'No answers yet from ${name}',
			'assignments.sources.past.right' => ({required Object rate, required Object name}) => '${rate} of ${name} got it right',
			'assignments.sources.past.rightOn' => ({required Object rate, required Object name, required Object date}) => '${rate} of ${name} got it right on ${date}',
			'assignments.steps.group' => 'Steps',
			'assignments.steps.classes' => 'Class',
			'assignments.steps.questions' => 'Questions',
			'assignments.steps.settings' => 'Settings',
			'assignments.steps.review' => 'Review',
			'assignments.steps.assigned' => 'Assigned',
			'assignments.steps.plain' => ({required Object n, required Object name}) => 'Step ${n}, ${name}',
			'assignments.steps.done' => ({required Object n, required Object name}) => 'Step ${n}, ${name}, done',
			'assignments.steps.current' => ({required Object n, required Object name}) => 'Step ${n}, ${name}, current step',
			'assignments.summary.and' => 'and',
			'assignments.summary.mix.mcq' => ({required Object n}) => '${n} MCQ',
			'assignments.summary.mix.msq' => ({required Object n}) => '${n} MSQ',
			'assignments.summary.mix.nat' => ({required Object n}) => '${n} numerical',
			'assignments.summary.mix.subjective' => ({required Object n}) => '${n} written',
			'assignments.summary.mix.fillBlank' => ({required Object n}) => '${n} fill in the blanks',
			'assignments.summary.mix.match' => ({required Object n}) => '${n} match the following',
			'assignments.summary.mix.ordering' => ({required Object n}) => '${n} put in order',
			'assignments.summary.mix.groups' => ({required Object groups, required Object parts}) => '${groups} of ${parts}',
			'assignments.summary.options.late' => 'late work accepted',
			'assignments.summary.options.lateUntil' => ({required Object date}) => 'late work accepted until ${date}',
			'assignments.summary.options.shuffle' => 'shuffled for each student',
			'assignments.summary.options.doodle' => 'Doodle hints on',
			'assignments.summary.options.answers' => 'answers shown after it closes',
			'assignments.summary.options.none' => 'None',
			'assignments.summary.due.today' => 'Due today',
			'assignments.summary.due.tomorrow' => 'Due tomorrow',
			'assignments.summary.due.day' => ({required Object day}) => 'Due ${day}',
			'assignments.summary.due.on' => ({required Object date}) => 'Due ${date}',
			'auth.a11y.language' => 'Language',
			'auth.a11y.showPassword' => 'Show password',
			'auth.a11y.hidePassword' => 'Hide password',
			'auth.a11y.countryCode' => 'Country code',
			'auth.a11y.codeLabel' => '6-digit code',
			'auth.errors.email' => 'Enter a valid email address.',
			'auth.errors.password' => 'Use at least 8 characters.',
			'auth.errors.passwordSignIn' => 'Enter your password.',
			'auth.errors.name' => 'Enter your name.',
			'auth.errors.phone' => 'Enter a 10-digit phone number.',
			'auth.errors.code' => 'Enter all 6 digits.',
			'auth.errors.credentials' => 'That email and password don’t match. Try again or reset your password.',
			'auth.errors.googleAccount' => 'This email signs in with Google. Use Continue with Google.',
			'auth.errors.emailTaken' => 'An account with this email already exists. Sign in instead.',
			'auth.errors.google' => 'Google sign-in didn’t finish. Try again.',
			'auth.errors.offline' => 'Couldn’t reach Tarklo. Check your connection and try again.',
			'auth.errors.generic' => 'Something went wrong. Try again in a moment.',
			'auth.errors.tooSoon' => 'Too many emails sent for now. Try again in a little while.',
			'auth.errors.phoneUnavailable' => 'Phone sign-in isn’t available yet. Use email or Google for now.',
			'auth.forgot.title' => 'Reset your password',
			'auth.forgot.sub' => 'We’ll email you a link to set a new one.',
			'auth.forgot.sendLink' => 'Send reset link',
			'auth.forgot.sentSub' => 'Follow the link to choose a new password.',
			'auth.forgot.sentBody' => ({required Object email}) => 'We sent a reset link to ${email}. It works for 1 hour.',
			'auth.form.welcome' => 'Welcome back',
			'auth.form.welcomeUp' => 'Join your classroom',
			'auth.form.sub' => 'Sign in to pick up where you left off.',
			'auth.form.subUp' => 'Create your account in under a minute.',
			'auth.form.tabSignIn' => 'Sign in',
			'auth.form.tabCreate' => 'Create account',
			'auth.form.google' => 'Continue with Google',
			'auth.form.or' => 'or',
			'auth.form.name' => 'Full name',
			'auth.form.email' => 'Email',
			'auth.form.password' => 'Password',
			'auth.form.forgot' => 'Forgot password?',
			'auth.form.signIn' => 'Sign in',
			'auth.form.create' => 'Create account',
			'auth.form.usePhone' => 'Use phone number instead',
			'auth.form.useEmail' => 'Use email instead',
			'auth.form.phone' => 'Phone number',
			'auth.form.sendCode' => 'Send code',
			'auth.form.codeSent' => ({required Object number}) => 'Enter the 6-digit code we sent to ${number}.',
			'auth.form.verify' => 'Verify and sign in',
			'auth.form.resend' => 'Send a new code',
			'auth.form.back' => 'Back to sign in',
			'auth.form.changeNumber' => 'Change number',
			'auth.form.busy.signIn' => 'Signing in…',
			'auth.form.busy.create' => 'Creating your account…',
			'auth.form.busy.send' => 'Sending…',
			'auth.form.busy.verify' => 'Checking…',
			'auth.form.done' => 'You’re in',
			'auth.hero.pre' => 'Teaching is more than ',
			'auth.hero.mark' => 'paperwork',
			'auth.hero.post' => '.',
			'auth.hero.sub' => 'One classroom for teachers and students. Tarklo takes the paperwork, so you keep the teaching.',
			'auth.hero.folioCap' => 'for teachers. Marks, drafts and plans with you.',
			'auth.hero.doodleCap' => 'for students. A patient tutor, one step at a time.',
			'auth.judges.welcome' => 'Welcome, judges',
			'auth.judges.body' => 'To make your journey easy, we have set up ready-made accounts with a classroom already in it. Prefer to start from scratch? Create an account or sign in below. You have both options.',
			'auth.judges.signingIn' => 'Signing in…',
			'auth.judges.asMeera' => 'Sign in as Meera',
			'auth.judges.asAarav' => 'Sign in as Aarav',
			'auth.judges.note' => 'Meera is a teacher (Physics). Aarav is one of her students.',
			'auth.legal.pre' => 'By continuing you agree to our ',
			'auth.legal.terms' => 'Terms',
			'auth.legal.mid' => ' and ',
			'auth.legal.privacy' => 'Privacy policy',
			'auth.legal.post' => '.',
			'auth.reset.changedTitle' => 'Password changed',
			'auth.reset.changedSub' => 'You can sign in with it now.',
			'auth.reset.chooseTitle' => 'Choose a new password',
			'auth.reset.badLinkSub' => 'Reset links work once, for 1 hour.',
			'auth.reset.chooseSub' => 'Use at least 8 characters. You’ll sign in with it next time.',
			'auth.reset.newPassword' => 'New password',
			'auth.reset.confirmPassword' => 'Confirm password',
			'auth.reset.save' => 'Save new password',
			'auth.reset.saving' => 'Saving…',
			'auth.reset.requestLink' => 'Request a new link',
			'auth.reset.missingCode' => 'This reset link is missing its code. Ask for a new link and open it from the email.',
			'auth.reset.mismatch' => 'The two passwords don’t match.',
			'auth.reset.expired' => 'This reset link has expired or was already used. Ask for a new one.',
			'auth.reset.failed' => 'Couldn’t change your password. Try again in a moment.',
			'auth.toast.emailResent' => 'Email sent again',
			'auth.toast.codeResent' => 'New code sent',
			'auth.verifyEmail.title' => 'Check your inbox',
			'auth.verifyEmail.sub' => 'One last step.',
			'auth.verifyEmail.body' => ({required Object email}) => 'We sent a link to ${email}. Open it to finish creating your account.',
			'auth.verifyEmail.openGmail' => 'Open Gmail',
			'auth.verifyEmail.verified' => 'I’ve verified, continue',
			'auth.verifyEmail.resend' => 'Resend email',
			'auth.verifyEmail.resendIn' => ({required Object time}) => 'Resend in ${time}',
			'auth.verifyEmail.otherEmail' => 'Use a different email',
			'auth.verifyEmail.waiting' => 'Waiting for you to open the link',
			'auth.verifyEmail.spam' => 'Can’t find it? Check spam or promotions.',
			'banks.bankForm.newTitle' => 'New question bank',
			'banks.bankForm.editTitle' => 'Edit bank',
			'banks.bankForm.newSub' => 'A bank holds questions on one topic. You can add questions now or later.',
			'banks.bankForm.editSub' => 'Change its name, subject, class or tags.',
			'banks.bankForm.name' => 'Name',
			'banks.bankForm.namePlaceholder' => 'Current electricity',
			'banks.bankForm.nameRequired' => 'Give the bank a name.',
			'banks.bankForm.nameTooLong' => 'Keep the name under 120 characters.',
			'banks.bankForm.subject' => 'Subject',
			'banks.bankForm.subjectPlaceholder' => 'Physics',
			'banks.bankForm.grade' => 'Class',
			'banks.bankForm.saveChanges' => 'Save changes',
			'banks.bankForm.create' => 'Create bank',
			'banks.bankForm.creating' => 'Creating…',
			'banks.bulk.selected' => 'selected',
			'banks.bulk.ariaSelected' => 'Selected questions',
			'banks.bulk.move' => 'Move',
			'banks.bulk.clearSelection' => 'Clear selection',
			'banks.bulk.moveTitle' => ({required Object n}) => 'Move ${n} to',
			'banks.bulk.noOtherBanks' => 'No other banks yet.',
			'banks.bulk.papersFailed' => 'Couldn\'t load your papers.',
			'banks.bulk.papersLoading' => 'Loading your draft papers…',
			'banks.bulk.noPapers' => 'No draft papers yet.',
			'banks.bulk.openPapers' => 'Open Papers',
			'banks.bulk.addTitle' => ({required Object n}) => 'Add ${n} to',
			'banks.bulk.back' => 'Back',
			'banks.card.isNew' => 'New',
			'banks.card.open' => 'Open question',
			'banks.card.close' => 'Close question',
			'banks.card.select' => 'Select question',
			'banks.card.answer' => ({required Object value}) => 'Answer ${value}',
			'banks.card.markedIdeal' => 'Marked against the ideal answer',
			'banks.card.markedPoints' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Marked against ${count} point', other: 'Marked against ${count} points', ), 
			'banks.card.words' => ({required Object range}) => '${range} words',
			'banks.card.accepts' => 'Accepts',
			'banks.card.matrixMatch' => 'Matrix match',
			'banks.card.key' => 'Key',
			'banks.card.scored' => ({required Object how}) => 'scored ${how}',
			'banks.card.orderingNote' => ({required Object how}) => 'Shown shuffled to students · scored by ${how}',
			'banks.card.noParts' => 'No parts yet. Add them with Edit.',
			'banks.card.working' => 'working',
			'banks.card.workingRequired' => 'Working required',
			'banks.card.workingOptional' => 'Working optional',
			'banks.card.workingMarks' => ({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${what} · ${n} mark', other: '${what} · ${n} marks', ), 
			'banks.card.rightAnswer' => 'Right answer',
			'banks.cardMenu.makeVariants' => 'Make variants',
			'banks.cardMenu.split' => 'Split into parts',
			'banks.cardMenu.duplicate' => 'Duplicate',
			'banks.cardMenu.convert' => 'Convert to MCQ',
			'banks.cardMenu.moveToBank' => 'Move to another bank',
			'banks.cardMenu.more' => 'More',
			'banks.cardMenu.noOtherTitle' => 'No other banks yet',
			'banks.cardMenu.noOtherBody' => 'Make another bank to move questions into it.',
			'banks.cardMenu.moveTo' => 'Move to',
			'banks.cardMenu.papersFailedTitle' => 'Couldn\'t load your papers',
			'banks.cardMenu.papersFailedBody' => 'Check your connection and try again.',
			'banks.cardMenu.papersLoading' => 'Loading your draft papers…',
			'banks.cardMenu.noPapersTitle' => 'No draft papers yet',
			'banks.cardMenu.noPapersBody' => 'Start one in Papers, then add questions here.',
			'banks.cardMenu.openPapers' => 'Open Papers',
			'banks.cardMenu.addToDraft' => 'Add to a draft paper',
			'banks.common.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} mark', other: '${value} marks', ), 
			'banks.common.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'banks.common.today' => 'Today',
			'banks.common.tomorrow' => 'Tomorrow',
			'banks.common.yesterday' => 'Yesterday',
			'banks.common.classGrade' => ({required Object grade}) => 'Class ${grade}',
			'banks.common.untitledPaper' => 'Untitled paper',
			'banks.common.notSavedYet' => 'not saved yet',
			'banks.common.cancel' => 'Cancel',
			'banks.common.tryAgain' => 'Try again',
			'banks.common.dismiss' => 'Dismiss',
			'banks.common.saving' => 'Saving…',
			'banks.common.edit' => 'Edit',
			'banks.common.delete' => 'Delete',
			'banks.common.addToPaper' => 'Add to a paper',
			'banks.common.listI' => 'List I',
			'banks.common.listII' => 'List II',
			'banks.detail.updated' => ({required Object when}) => 'updated ${when}',
			'banks.detail.renameBank' => 'Rename bank',
			'banks.detail.editTags' => 'Edit tags',
			'banks.detail.deleteBank' => 'Delete bank',
			'banks.detail.bankOptions' => 'Bank options',
			'banks.detail.addQuestion' => 'Add question',
			'banks.detail.sort' => ({required Object sort}) => 'Sort: ${sort}',
			'banks.detail.loading' => 'Loading the questions…',
			'banks.detail.readyMade' => 'Ready-made formats',
			'banks.detail.labelImage' => 'Label the image',
			'banks.detail.passageParts' => 'passage + parts',
			'banks.detail.labelImageSoon' => 'Label the image is coming soon: students will label parts of a diagram or place pins on a map.',
			'banks.detail.emptyTitle' => 'No questions yet',
			'banks.detail.emptyBody' => 'Add your first question, or ask Folio to draft a few from the topic.',
			'banks.detail.askFolio' => 'Ask Folio',
			'banks.detail.noMatchTitle' => ({required Object query}) => 'Nothing matches “${query}”',
			'banks.detail.noMatchBody' => 'Try another word, or clear the search.',
			'banks.detail.clearSearch' => 'Clear search',
			'banks.detail.hereTitle' => 'No questions here yet',
			'banks.detail.hereGroups' => 'No question groups here yet',
			'banks.detail.hereType' => ({required Object type}) => 'No ${type} questions here yet',
			'banks.detail.hereBody' => 'Switch to All, or add one of this type.',
			'banks.detail.showAll' => 'Show all',
			'banks.detail.addType' => ({required Object type}) => 'Add ${type}',
			'banks.editor.assertion.assertion' => 'Assertion (A)',
			'banks.editor.assertion.assertionHint' => 'Copper is used for household wiring.',
			'banks.editor.assertion.reason' => 'Reason (R)',
			'banks.editor.assertion.reasonHint' => 'Copper has a low resistivity.',
			'banks.editor.assertion.correct' => 'Correct option',
			'banks.editor.assertion.help' => 'The four standard options are filled in for you. It stays editable in this form.',
			'banks.editor.assertion.writeAssertion' => 'Write the assertion.',
			'banks.editor.assertion.writeReason' => 'Write the reason.',
			'banks.editor.assertion.options.0' => 'A and R are true, R explains A',
			'banks.editor.assertion.options.1' => 'A and R are true, R does not explain A',
			'banks.editor.assertion.options.2' => 'A is true, R is false',
			'banks.editor.assertion.options.3' => 'A is false, R is true',
			'banks.editor.blanks.sentence' => 'Sentence',
			'banks.editor.blanks.hint' => ({required Object blank}) => 'The SI unit of charge is the ${blank}.',
			'banks.editor.blanks.insert' => 'Insert blank at cursor',
			'banks.editor.blanks.insertHelp' => ({required Object a, required Object b}) => 'Blanks show as ${a}, ${b}. One blank also works as a one-word answer.',
			'banks.editor.blanks.accepted' => 'Accepted answers',
			'banks.editor.blanks.addFirst' => 'Add a blank to the sentence to set its answers.',
			'banks.editor.blanks.matchHelp' => 'Text is matched without case or extra spaces. Numbers accept a tolerance you set.',
			'banks.editor.blanks.preview' => 'Your sentence shows here.',
			'banks.editor.blanks.text' => 'Text',
			'banks.editor.blanks.number' => 'Number',
			'banks.editor.blanks.separate' => 'Separate answers with commas',
			'banks.editor.blanks.tolerance' => 'Tolerance ±',
			'banks.editor.blanks.writeSentence' => 'Write the sentence.',
			'banks.editor.blanks.addBlank' => ({required Object button}) => 'Add at least one blank with ${button}.',
			'banks.editor.blanks.gaps' => ({required Object first, required Object last}) => 'Number the blanks ${first} to ${last} with no gaps.',
			'banks.editor.blanks.needAnswer' => 'Give at least one accepted answer.',
			'banks.editor.blanks.numbersOnly' => 'A number blank accepts numbers only.',
			'banks.editor.blanks.tolZero' => 'Use a tolerance of 0 or more.',
			'banks.editor.choice.mcqHint' => 'Which instrument measures current in a circuit?',
			'banks.editor.choice.msqHint' => 'Which of these does resistance depend on? Pick all that apply.',
			'banks.editor.choice.options' => 'Options',
			'banks.editor.choice.tickMany' => 'Tick every right answer.',
			'banks.editor.choice.tickOne' => 'Tick the right answer.',
			'banks.editor.choice.option' => ({required Object letter}) => 'Option ${letter}',
			'banks.editor.choice.optionRight' => ({required Object letter}) => 'Option ${letter} is right',
			'banks.editor.choice.removeOption' => ({required Object letter}) => 'Remove option ${letter}',
			'banks.editor.choice.addOption' => 'Add option',
			'banks.editor.choice.rightAnswer' => 'Right answer',
			'banks.editor.choice.markRight' => 'Mark as right',
			'banks.editor.choice.needTwo' => 'Add at least 2 options.',
			'banks.editor.choice.pickRight' => 'Pick the right answer.',
			'banks.editor.choice.tickOneRight' => 'Tick at least one right answer.',
			'banks.editor.fields.question' => 'Question',
			'banks.editor.fields.writeQuestion' => 'Write the question.',
			'banks.editor.fields.answer' => 'Answer',
			'banks.editor.fields.marking' => 'Marking',
			'banks.editor.fields.studentsSee' => 'Students see',
			'banks.editor.fields.fillEvery' => 'Fill in every item, or remove the empty ones.',
			'banks.editor.group.needTitle' => 'Give the group a title or a passage.',
			'banks.editor.group.title' => 'Title',
			'banks.editor.group.titleHint' => 'Reading a circuit',
			'banks.editor.group.passage' => 'Passage, data or diagram',
			'banks.editor.group.passageHint' => 'A student connects a 6 V battery and two resistors in series with an ammeter…',
			'banks.editor.group.passageHelp' => 'Printed once, above the parts.',
			'banks.editor.group.parts' => 'Parts',
			'banks.editor.group.noParts' => 'No parts yet. Add the first one by its type.',
			'banks.editor.group.addPart' => 'Add a part',
			'banks.editor.group.partsHelp' => 'Parts print as (a), (b), (c) under one number. Marks add up from the parts. A part you take out stays in the bank as its own question.',
			'banks.editor.group.save' => 'Save group',
			'banks.editor.group.untitledPart' => 'Untitled part',
			'banks.editor.group.editPart' => ({required Object part}) => 'Edit part ${part}',
			'banks.editor.group.moveUp' => ({required Object part}) => 'Move part ${part} up',
			'banks.editor.group.moveDown' => ({required Object part}) => 'Move part ${part} down',
			'banks.editor.group.takeOut' => ({required Object part}) => 'Take part ${part} out of the group',
			'banks.editor.match.hint' => 'Match each quantity in List I with its SI unit in List II.',
			'banks.editor.match.kind' => 'Kind',
			'banks.editor.match.oneToOne' => 'One to one',
			'banks.editor.match.matrix' => 'Matrix match',
			'banks.editor.match.oneHelp' => 'Each item in List II is used once, like most board papers.',
			'banks.editor.match.manyHelp' => 'A row can match several items, like JEE matrix match.',
			'banks.editor.match.lengths' => 'Lists can be different lengths.',
			'banks.editor.match.key' => 'Answer key',
			'banks.editor.match.keyHelp' => 'Tick where a List I row matches a List II item.',
			'banks.editor.match.wrongTick' => 'A wrong extra tick cancels one right one.',
			'banks.editor.match.item' => ({required Object label}) => 'Item ${label}',
			'banks.editor.match.remove' => ({required Object label}) => 'Remove ${label}',
			'banks.editor.match.addToI' => 'Add to List I',
			'banks.editor.match.addToII' => 'Add to List II',
			'banks.editor.match.matches' => ({required Object a, required Object b}) => '${a} matches ${b}',
			'banks.editor.match.tickOne' => 'Tick at least one match in the answer key.',
			'banks.editor.nat.hint' => 'A wire of resistance 12 Ω carries 0.5 A. Find the potential difference across it.',
			'banks.editor.nat.tolerance' => 'Tolerance',
			'banks.editor.nat.toleranceHelp' => '± allowed either side',
			'banks.editor.nat.note' => 'Students get the marks for any answer within the tolerance. Write the unit if it matters.',
			_ => null,
		} ?? switch (path) {
			'banks.editor.nat.giveAnswer' => 'Give the answer.',
			'banks.editor.nat.numberZero' => 'Use a number, 0 or more.',
			'banks.editor.ordering.hint' => 'Put the stages of the water cycle in order.',
			'banks.editor.ordering.items' => 'Items, in the correct order',
			'banks.editor.ordering.addItem' => 'Add an item',
			'banks.editor.ordering.help' => 'The order you type is the answer. Students see them shuffled. Drag the grip, or use the arrows, to reorder.',
			'banks.editor.ordering.adjacent' => 'Each neighbouring pair in the right order earns a share, so one early slip costs little.',
			'banks.editor.ordering.perPosition' => 'Each item in its exact place earns a share.',
			'banks.editor.ordering.allOrNothing' => 'Marks only for the whole sequence right.',
			'banks.editor.ordering.dontConvert' => 'Don\'t convert',
			'banks.editor.ordering.convert' => 'Convert to MCQ',
			'banks.editor.ordering.drag' => 'Drag to reorder',
			'banks.editor.ordering.item' => ({required Object n}) => 'Item ${n}',
			'banks.editor.ordering.moveUp' => ({required Object n}) => 'Move item ${n} up',
			'banks.editor.ordering.moveDown' => ({required Object n}) => 'Move item ${n} down',
			'banks.editor.ordering.remove' => ({required Object n}) => 'Remove item ${n}',
			'banks.editor.ordering.needThree' => 'An MCQ needs at least 3 items to make four different sequences.',
			'banks.editor.ordering.fillAll' => 'Fill in every item to see the four sequences.',
			'banks.editor.ordering.savedNote' => 'Saved as a separate MCQ in this bank when you save. The right sequence is in green.',
			'banks.editor.ordering.needTwo' => 'Add at least 2 items.',
			'banks.editor.ordering.convertNeed' => 'An MCQ needs at least 3 items.',
			'banks.editor.points.title' => 'Marking points',
			'banks.editor.points.help' => 'What a full answer has to say, and the marks for each.',
			'banks.editor.points.placeholder' => 'Ammeter in series',
			'banks.editor.points.remove' => ({required Object n}) => 'Remove marking point ${n}',
			'banks.editor.points.add' => 'Add a marking point',
			'banks.editor.points.sum' => ({required num n, required Object sum, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'The points add up to ${sum} of ${total} mark.', other: 'The points add up to ${sum} of ${total} marks.', ), 
			'banks.editor.shell.edit' => ({required Object kind}) => 'Edit · ${kind}',
			'banks.editor.shell.create' => ({required Object kind}) => 'New · ${kind}',
			'banks.editor.shell.partOf' => ({required Object group, required Object bank}) => '${group} in ${bank}',
			'banks.editor.shell.loading' => 'Loading the question…',
			'banks.editor.shell.save' => 'Save question',
			'banks.editor.shell.variables' => 'Variables',
			'banks.editor.shell.variablesNote' => 'Folio changes these between variants. Keep their names in braces as they are.',
			'banks.editor.shell.marks' => 'Marks',
			'banks.editor.shell.difficulty' => 'Difficulty',
			'banks.editor.trueFalse.statement' => 'Statement',
			'banks.editor.trueFalse.hint' => 'Light travels faster in glass than in air.',
			'banks.editor.trueFalse.isLabel' => 'The statement is',
			'banks.editor.trueFalse.trueLabel' => 'True',
			'banks.editor.trueFalse.falseLabel' => 'False',
			'banks.editor.trueFalse.help' => 'Saved as an MCQ with two options, so it prints and marks like one.',
			'banks.editor.trueFalse.write' => 'Write the statement.',
			'banks.editor.working.title' => 'Student working',
			'banks.editor.working.help' => 'Ask students to upload a photo or PDF of their method. The auto-marked answer is unaffected.',
			'banks.editor.working.notNeeded' => 'Not needed',
			'banks.editor.working.optionalLabel' => 'Optional',
			'banks.editor.working.requiredLabel' => 'Required',
			'banks.editor.working.marksFor' => 'Marks for working',
			'banks.editor.working.ofPoints' => ({required Object points}) => 'of ${points}',
			'banks.editor.working.files' => 'Images or PDF · up to 3 files · you mark the working',
			'banks.editor.written.hint' => 'State Ohm\'s law and describe an experiment to verify it.',
			'banks.editor.written.essayHint' => 'Explain how a fuse protects a household circuit.',
			'banks.editor.written.fewest' => 'Fewest words',
			'banks.editor.written.most' => 'Most words',
			'banks.editor.written.linesHelp' => 'The paper leaves about one line per 12 words.',
			'banks.editor.written.strong' => 'What a strong answer covers',
			'banks.editor.written.ideal' => 'Ideal answer',
			'banks.editor.written.essayIdealHint' => 'A fuse melts when the current is too high, breaking the circuit before wires overheat…',
			'banks.editor.written.idealHint' => 'The current through a conductor is proportional to the potential difference across it…',
			'banks.editor.written.sayStrong' => 'Say what a strong answer covers.',
			'banks.editor.written.writeIdeal' => 'Write the ideal answer.',
			'banks.editor.written.wholeNumber' => 'Use a whole number.',
			'banks.editor.written.atLeastFewest' => 'At least the fewest.',
			'banks.errors.loadBanks' => 'Couldn\'t load your question banks. Check your connection and try again.',
			'banks.errors.loadQuestions' => 'Couldn\'t load the questions in this bank. Check your connection and try again.',
			'banks.errors.loadQuestion' => 'Couldn\'t load the question. Check your connection and try again.',
			'banks.errors.saveBank' => 'Couldn\'t save the bank. Check your connection and try again.',
			'banks.errors.deleteBank' => ({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.',
			'banks.errors.deleteQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Couldn\'t delete the question. Check your connection and try again.', other: 'Couldn\'t delete the questions. Check your connection and try again.', ), 
			'banks.errors.moveQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Couldn\'t move the question. Check your connection and try again.', other: 'Couldn\'t move the questions. Check your connection and try again.', ), 
			'banks.errors.addToPaper' => ({required Object paper}) => 'Couldn\'t add to ${paper}. Check your connection and try again.',
			'banks.errors.duplicate' => 'Couldn\'t duplicate the question. Check your connection and try again.',
			'banks.errors.makeMcqReason' => ({required Object reason}) => 'Couldn\'t make the MCQ: ${reason}',
			'banks.errors.makeMcq' => 'Couldn\'t make the MCQ. Check your connection and try again.',
			'banks.errors.removeMcq' => 'Couldn\'t remove the MCQ. Check your connection and try again.',
			'banks.errors.saveQuestion' => 'Couldn\'t save the question. Check your connection and try again.',
			'banks.errors.saveGroup' => 'Couldn\'t save the group. Check your connection and try again.',
			'banks.errors.reorderParts' => 'Couldn\'t reorder the parts. Check your connection and try again.',
			'banks.errors.takePartOut' => 'Couldn\'t take the part out. Check your connection and try again.',
			'banks.folio.original' => 'Original',
			'banks.folio.makingVariants' => 'Folio is making variants',
			'banks.folio.splitting' => 'Folio is splitting the question',
			'banks.folio.whenVariables' => 'When it is, Folio changes only the values in blue and works out each new answer. You pick which variants to keep.',
			'banks.folio.whenOptions' => 'When it is, Folio reshuffles the options so the answer moves with them. You pick which variants to keep.',
			'banks.folio.whenSplit' => 'When it is, Folio splits this into parts with marks for each, and saves the ones you keep under the original.',
			'banks.folio.saveVariants' => 'Save variants',
			'banks.folio.saveNew' => 'Save as new questions',
			'banks.labels.sort.newest' => 'Newest first',
			'banks.labels.sort.hardest' => 'Hardest first',
			'banks.labels.sort.mostMarks' => 'Most marks first',
			'banks.labels.sort.byType' => 'By type',
			'banks.labels.difficulty.easy' => 'Easy',
			'banks.labels.difficulty.medium' => 'Medium',
			'banks.labels.difficulty.hard' => 'Hard',
			'banks.labels.essay' => 'Essay',
			'banks.list.ariaBanks' => 'Question banks',
			'banks.list.noMatch' => 'No banks match that search.',
			'banks.list.count' => ({required Object count}) => '${count} Q',
			'banks.list.countOf' => ({required Object hits, required Object count}) => '${hits} of ${count} Q',
			'banks.list.tileLabel' => ({required Object name, required Object count}) => '${name}, ${count}',
			'banks.more.passage' => 'Passage',
			'banks.more.passageEmpty' => 'Printed once, then the parts under one number.',
			'banks.more.passageParts' => ({required Object parts}) => 'Printed once, then the parts as ${parts} under one number.',
			'banks.more.marks' => 'Marks',
			'banks.more.marksEmpty' => 'Added up from the parts.',
			'banks.more.marksSum' => ({required Object sum, required Object total}) => '${sum} = ${total}, added up from the parts.',
			'banks.more.variables' => 'Variables',
			'banks.more.howVariants' => 'How variants work',
			'banks.more.howVariantsBody' => 'Folio changes only the values in blue and works out the new answer, so the method stays the same.',
			'banks.more.markingPoints' => 'Marking points',
			'banks.more.noMarkingPoints' => 'No marking points yet. Add them with Edit.',
			'banks.more.idealAnswer' => 'Ideal answer',
			'banks.more.notWritten' => 'Not written yet.',
			'banks.more.answer' => 'Answer',
			'banks.more.noAnswer' => 'No answer set.',
			'banks.more.variants' => 'Variants',
			'banks.more.reshuffle' => 'Folio reshuffles the options so neighbours don\'t share answers.',
			'banks.more.noTags' => 'No tags yet.',
			'banks.more.blanks' => 'Blanks',
			'banks.more.kindNumber' => 'Number',
			'banks.more.kindNumberTol' => ({required Object tol}) => 'Number · ± ${tol}',
			'banks.more.kindTextCase' => 'Text · case sensitive',
			'banks.more.kindTextNoCase' => 'Text · not case sensitive',
			'banks.more.marking' => 'Marking',
			'banks.more.blanksMarking' => 'Marks split evenly across blanks. Answers are trimmed and matched without case.',
			'banks.more.loadFailed' => 'Couldn\'t load the variables.',
			'banks.more.loadingVars' => 'Loading the variables…',
			'banks.more.noVariables' => 'No variables.',
			'banks.moreHow.howMarked' => 'How it\'s marked',
			'banks.moreHow.matchMany' => 'Each row can match several items.',
			'banks.moreHow.matchOne' => 'Each item in List II is used once.',
			'banks.moreHow.onPaper' => 'On the paper',
			'banks.moreHow.printedTable' => 'Printed as a List I / List II table.',
			'banks.moreHow.printedGrid' => 'Printed as a List I / List II table with a grid to tick.',
			'banks.moreHow.perPosition' => 'Per position: each item in its exact place earns a share.',
			'banks.moreHow.allOrNothing' => 'All or nothing: marks only for the whole sequence right.',
			'banks.moreHow.adjacent' => 'Adjacent pairs: each pair in the right order earns a share, so one early slip doesn\'t cost everything.',
			'banks.moreHow.examStyle' => 'Exam style',
			'banks.moreHow.examStyleBody' => 'Convert to MCQ makes four sequences to choose from.',
			'banks.page.overline' => 'Question banks',
			'banks.page.title' => 'Every question you\'ve set',
			'banks.page.banks' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${count} bank', other: '${count} banks', ), 
			'banks.page.questions' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${count} question', other: '${count} questions', ), 
			'banks.page.searchHint' => 'Search banks and questions',
			'banks.page.newBank' => 'New bank',
			'banks.page.loading' => 'Loading your question banks…',
			'banks.page.emptyTitle' => 'No question banks yet',
			'banks.page.emptyBody' => 'A bank holds questions on one topic, like Ohm\'s law. Make one, then add questions by type.',
			'banks.scoring.name.perPair' => 'Per pair',
			'banks.scoring.name.perRow' => 'Per row',
			'banks.scoring.name.adjacentPairs' => 'Adjacent pairs',
			'banks.scoring.name.perPosition' => 'Per position',
			'banks.scoring.name.allOrNothing' => 'All or nothing',
			'banks.scoring.matchRule.perPair' => 'Every correct pair earns its share.',
			'banks.scoring.matchRule.perRow' => 'A row earns its marks only if every match in it is right.',
			'banks.scoring.matchRule.allOrNothing' => 'Marks only if every match is right.',
			'banks.stats.questions' => 'Questions',
			'banks.stats.totalMarks' => 'Total marks',
			'banks.stats.about' => ({required Object value}) => 'About ${value} marks a question',
			'banks.stats.difficulty' => 'Difficulty',
			'banks.stats.tip' => 'Pick any question and I can make fresh variants of it, or split a long written question into parts.',
			'banks.tags.label' => 'Tags',
			'banks.tags.tooMany' => ({required Object max}) => 'You can add at most ${max} tags.',
			'banks.tags.typeOne' => 'Type a tag and press Enter',
			'banks.tags.another' => 'Add another',
			'banks.tags.upTo' => ({required Object max}) => 'Up to ${max} tags.',
			'banks.tags.bankHelp' => 'Up to 5 tags. They help you and Folio find questions later.',
			'banks.tags.editorHelp' => 'Tags help you and Folio find questions later.',
			'banks.tags.fewer' => ({required Object what}) => 'Fewer ${what}',
			'banks.tags.more' => ({required Object what}) => 'More ${what}',
			'banks.tags.marksNoun' => 'marks',
			'banks.tags.methodNoun' => 'method marks',
			'banks.toasts.created' => ({required Object name}) => '${name} created',
			'banks.toasts.saved' => 'Bank saved',
			'banks.toasts.deleted' => ({required Object name}) => '${name} deleted',
			'banks.toasts.questionUpdated' => 'Question updated',
			'banks.toasts.kindSaved' => ({required Object kind}) => '${kind} saved',
			'banks.toasts.kindSavedTo' => ({required Object kind, required Object bank}) => '${kind} saved to ${bank}',
			'banks.toasts.groupSaved' => ({required Object bank}) => 'Question group saved to ${bank}',
			'banks.toasts.groupUpdated' => 'Question group updated',
			'banks.toasts.mcqMade' => ({required Object bank}) => 'MCQ made in ${bank}',
			'banks.toasts.theBank' => 'the bank',
			'banks.toasts.then' => ({required Object first, required Object second}) => '${first}. ${second}',
			'banks.toasts.questionsDeleted' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Question deleted', other: '${n} questions deleted', ), 
			'banks.toasts.moved' => ({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Moved to ${bank}', other: '${n} questions moved to ${bank}', ), 
			'banks.toasts.thePaper' => 'the paper',
			'banks.toasts.alreadyIn' => ({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Already in ${paper}', other: 'All of them are already in ${paper}', ), 
			'banks.toasts.added' => ({required Object paper}) => 'Added to ${paper}',
			'banks.toasts.addedSome' => ({required num n, required Object added, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Added ${added} to ${paper}. ${n} was already there.', other: 'Added ${added} to ${paper}. ${n} were already there.', ), 
			'banks.toasts.duplicated' => 'Question duplicated',
			'banks.types.long.mcq' => 'Multiple choice',
			'banks.types.long.msq' => 'Pick all that apply',
			'banks.types.long.nat' => 'Numerical answer',
			'banks.types.long.subjective' => 'Written answer',
			'banks.types.long.fillBlank' => 'Fill in the blanks',
			'banks.types.long.match' => 'Match the following',
			'banks.types.long.ordering' => 'Put in order',
			'banks.types.long.group' => 'Question group',
			'banks.types.short.mcq' => 'MCQ',
			'banks.types.short.msq' => 'MSQ',
			'banks.types.short.nat' => 'Numerical',
			'banks.types.short.subjective' => 'Written',
			'banks.types.short.fillBlank' => 'Blanks',
			'banks.types.short.match' => 'Match',
			'banks.types.short.ordering' => 'Ordering',
			'banks.types.short.group' => 'Group',
			'banks.types.all' => 'All',
			'banks.types.groups' => 'Groups',
			'banks.types.kind.trueFalse' => 'True or false',
			'banks.types.kind.assertionReason' => 'Assertion and reason',
			'banks.types.kind.essay' => 'Essay or long answer',
			'classes.assignment.chip.missing' => 'missing',
			'classes.assignment.chip.notIn' => 'not in',
			'classes.assignment.chip.toMark' => 'to mark',
			'classes.assignment.chip.handedIn' => 'handed in',
			'classes.assignment.chip.handedInLate' => 'handed in late',
			'classes.assignment.chip.notHandedIn' => 'not handed in yet',
			'classes.assignment.chip.scoreOf' => ({required Object score, required Object points}) => '${score} of ${points}',
			'classes.assignment.chip.released' => 'released',
			'classes.assignment.chip.reminded' => 'reminded',
			'classes.assignment.chip.openAnswers' => ({required Object tip}) => '${tip}. Open their answers',
			'classes.assignment.detail.tryAgain' => 'Try again',
			'classes.assignment.detail.openName' => 'Open a name to see their answers and leave a note.',
			'classes.assignment.detail.noStudents' => ({required Object name}) => 'No students in ${name} yet.',
			'classes.assignment.detail.remind' => ({required Object n}) => 'Remind ${n} who haven\'t handed in',
			'classes.assignment.detail.reminding' => 'Reminding…',
			'classes.assignment.detail.release' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Release ${n} mark', other: 'Release ${n} marks', ), 
			'classes.assignment.detail.releasing' => 'Releasing…',
			'classes.assignment.detail.noNewMarks' => 'No new marks to release',
			'classes.assignment.detail.releasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Released marks to ${n} student', other: 'Released marks to ${n} students', ), 
			'classes.assignment.detail.marksReleasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Marks released to ${n} student', other: 'Marks released to ${n} students', ), 
			'classes.assignment.detail.review' => 'Review marks',
			'classes.assignment.detail.delete' => 'Delete assignment',
			'classes.assignment.detail.options' => 'Assignment options',
			'classes.assignment.detail.deleted' => ({required Object title}) => '${title} deleted',
			'classes.assignment.draft.asSet' => 'As set',
			'classes.assignment.draft.assigned' => ({required Object name, required Object date}) => 'Assigned to ${name}, due ${date}',
			'classes.assignment.draft.deleted' => 'Draft deleted',
			'classes.assignment.draft.hint' => ({required Object name}) => 'Not assigned yet. Pick a due date to send it to ${name}.',
			'classes.assignment.draft.assign' => ({required Object name}) => 'Assign to ${name}',
			'classes.assignment.draft.assigning' => 'Assigning…',
			'classes.assignment.draft.delete' => 'Delete draft',
			'classes.assignment.draft.options' => 'Draft options',
			'classes.assignments.loading' => 'Loading assignments…',
			'classes.assignments.noneTitle' => 'No assignments yet',
			'classes.assignments.noneBody' => 'Set work from a paper or your question banks. Hand-ins and marks show up here.',
			'classes.assignments.marksSaved' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark saved to ${title}', other: '${n} marks saved to ${title}', ), 
			'classes.assignments.rowLabel' => ({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}',
			'classes.assignments.open' => 'Open',
			'classes.assignments.close' => 'Close',
			'classes.assignments.draft' => 'Draft',
			'classes.assignments.nothingIn' => 'Nothing handed in',
			'classes.assignments.released' => 'Released',
			'classes.assignments.markWithFolio' => 'Mark with Folio',
			'classes.assignments.notAssigned' => 'Not assigned yet',
			'classes.assignments.handedIn' => ({required Object count, required Object total}) => '${count} of ${total} handed in',
			'classes.assignments.late' => ({required Object n}) => '${n} late',
			'classes.assignments.missing' => ({required Object n}) => '${n} missing',
			'classes.attendance.saved' => 'Attendance saved',
			'classes.attendance.allMarked' => ({required Object total}) => 'All ${total} marked present',
			'classes.attendance.moreMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} more student marked present', other: '${n} more students marked present', ), 
			'classes.attendance.loading' => 'Loading attendance…',
			'classes.attendance.allPresent' => 'All present',
			'classes.attendance.saving' => 'Saving…',
			'classes.attendance.byVoice' => 'Take by voice',
			'classes.attendance.noneTitle' => 'No students yet',
			'classes.attendance.noneBody' => ({required Object name}) => 'The register fills in once students join ${name}.',
			'classes.attendance.cols.student' => 'Student',
			'classes.attendance.cols.session' => 'This session',
			'classes.attendance.cols.month' => 'This month',
			'classes.attendance.cols.last5' => 'Last 5',
			'classes.attendance.roll' => ({required Object rollNo}) => 'Roll ${rollNo}',
			'classes.attendance.lastDays' => ({required Object n, required Object words}) => 'Last ${n}: ${words}',
			'classes.cards.noStudents' => 'No students yet',
			'classes.cards.allMarked' => 'All marked',
			'classes.cards.toMark' => ({required Object n}) => '${n} to mark',
			'classes.cards.nextDue' => ({required Object next}) => 'next due ${next}',
			'classes.cards.newClass' => 'New class',
			'classes.common.dismiss' => 'Dismiss',
			'classes.common.joinCodeLabel' => ({required Object code}) => 'Join code ${code}',
			'classes.common.joinCodeCopied' => 'Join code copied',
			'classes.counts.student' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student', other: '${n} students', ), 
			'classes.counts.answer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} answer', other: '${n} answers', ), 
			'classes.counts.mark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark', other: '${n} marks', ), 
			'classes.counts.comment' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} comment', other: '${n} comments', ), 
			'classes.counts.methodMark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} method mark', other: '${n} method marks', ), 
			'classes.csv.toMark' => 'To mark',
			'classes.csv.missing' => 'Missing',
			'classes.csv.rollNo' => 'Roll no',
			'classes.csv.student' => 'Student',
			'classes.csv.average' => 'Average (%)',
			'classes.csv.classAverage' => ({required Object unit}) => 'Class average (${unit})',
			'classes.csv.unitMarks' => 'marks',
			'classes.csv.columnMarks' => ({required Object title, required Object points}) => '${title} (${points} marks)',
			'classes.errors.loadClasses' => 'Couldn\'t load your classes. Check your connection and try again.',
			'classes.errors.archive' => ({required Object name}) => 'Couldn\'t archive ${name}. Check your connection and try again.',
			'classes.errors.restore' => ({required Object name}) => 'Couldn\'t bring back ${name}. Try again from archived classes.',
			'classes.errors.delete' => ({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.',
			'classes.errors.deleteUnnamed' => 'Couldn\'t delete the class. Check your connection and try again.',
			'classes.errors.loadAssignment' => 'Couldn\'t load this assignment. Check your connection and try again.',
			'classes.errors.loadAssignments' => 'Couldn\'t load the assignments. Check your connection and try again.',
			'classes.errors.remind' => 'Couldn\'t send the reminder. Check your connection and try again.',
			'classes.errors.release' => 'Couldn\'t release the marks. Check your connection and try again.',
			'classes.errors.assign' => 'Couldn\'t assign it. Check your connection and try again.',
			'classes.errors.deleteAssignment' => 'Couldn\'t delete the assignment. Check your connection and try again.',
			'classes.errors.saveNote' => 'Couldn\'t save the note. Check your connection and try again.',
			'classes.errors.saveAttendance' => 'Couldn\'t save attendance. Check your connection and try again.',
			'classes.errors.loadAttendance' => 'Couldn\'t load attendance. Check your connection and try again.',
			'classes.errors.loadDay' => 'Couldn\'t load this day\'s register. Check your connection and try again.',
			'classes.errors.loadAnswers' => 'Couldn\'t load the answers. Check your connection and try again.',
			'classes.errors.saveMark' => 'Couldn\'t save the mark. Try again.',
			'classes.errors.loadMarks' => 'Couldn\'t load the marks. Check your connection and try again.',
			'classes.errors.pasteLink' => 'Paste the link.',
			'classes.errors.fullLink' => 'Paste a full link, starting with https://',
			'classes.errors.chooseFile' => 'Choose an image (PNG, JPEG, WebP or HEIC) or a PDF.',
			'classes.errors.tooBig' => 'That file is over 8 MB. Choose a smaller one.',
			'classes.errors.loadMaterials' => 'Couldn\'t load the materials. Check your connection and try again.',
			'classes.errors.addMaterial' => 'Couldn\'t add it. Check your connection and try again.',
			'classes.errors.uploadFile' => 'Couldn\'t upload the file. Check your connection and try again.',
			'classes.errors.deleteMaterial' => ({required Object title}) => 'Couldn\'t delete ${title}. Check your connection and try again.',
			'classes.errors.loadStream' => 'Couldn\'t load the stream. Check your connection and try again.',
			'classes.errors.unpin' => 'Couldn\'t unpin the post. Check your connection and try again.',
			'classes.errors.pin' => 'Couldn\'t pin the post. Check your connection and try again.',
			'classes.errors.deletePost' => 'Couldn\'t delete the post. Check your connection and try again.',
			'classes.errors.sendComment' => 'Couldn\'t send the comment. Try again.',
			'classes.errors.deleteComment' => 'Couldn\'t delete the comment. Check your connection and try again.',
			'classes.errors.loadStudents' => 'Couldn\'t load the students. Check your connection and try again.',
			'classes.errors.removeStudent' => 'Couldn\'t remove the student. Check your connection and try again.',
			'classes.folio.ready' => ({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student hasn\'t handed in ${title}, ${due}. Want me to send them a nudge?', other: '${n} students haven\'t handed in ${title}, ${due}. Want me to send them a nudge?', ), 
			'classes.folio.working' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Getting a nudge ready for ${n} student…', other: 'Getting a nudge ready for ${n} students…', ), 
			'classes.folio.reminded' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Reminded ${n} student', other: 'Reminded ${n} students', ), 
			'classes.folio.sendNudge' => 'Send nudge',
			'classes.folio.notNow' => 'Not now',
			'classes.folio.sendReminder' => 'Send a reminder instead',
			'classes.folio.sending' => 'Sending…',
			'classes.form.newTitle' => 'New class',
			'classes.form.editTitle' => 'Edit class',
			'classes.form.readyBody' => ({required Object name}) => '${name} is ready. Students join with this code.',
			'classes.form.editBody' => 'Change the name, subject or tags.',
			'classes.form.newBody' => 'Name it the way you say it in the staff room.',
			'classes.form.done' => 'Done',
			'classes.form.cancel' => 'Cancel',
			'classes.form.saveChanges' => 'Save changes',
			'classes.form.make' => 'Make class',
			'classes.form.saving' => 'Saving…',
			'classes.form.making' => 'Making…',
			'classes.form.nameRequired' => 'Give the class a name, like 10 B.',
			'classes.form.nameTooLong' => 'Keep the name under 120 characters.',
			'classes.form.saved' => ({required Object name}) => 'Saved changes to ${name}',
			'classes.form.saveFailed' => 'Couldn\'t save the class. Check your connection and try again.',
			'classes.form.makeFailed' => 'Couldn\'t make the class. Check your connection and try again.',
			'classes.form.name' => 'Name',
			'classes.form.subject' => 'Subject',
			'classes.form.subjectHint' => 'Physics',
			'classes.form.tags' => 'Tags',
			'classes.form.tagHint' => 'Add a tag and press Enter',
			'classes.form.tagHelp' => 'Tags help you tell classes apart: board exam, section B.',
			'classes.format.relDay.today' => 'Today',
			'classes.format.relDay.tomorrow' => 'Tomorrow',
			'classes.format.relDay.yesterday' => 'Yesterday',
			'classes.format.due.none' => 'No due date',
			'classes.format.due.today' => 'Due today',
			'classes.format.due.tomorrow' => 'Due tomorrow',
			'classes.format.due.inDays' => ({required Object days}) => 'Due in ${days} days',
			'classes.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'classes.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'classes.format.due.on' => ({required Object date}) => 'Due ${date}',
			'classes.format.due.closedYesterday' => 'Closed yesterday',
			'classes.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'classes.format.ago.now' => 'Just now',
			'classes.format.ago.minutes' => ({required Object n}) => '${n} min ago',
			'classes.format.ago.hours' => ({required Object n}) => '${n} h ago',
			'classes.format.preset.tomorrow' => 'Tomorrow',
			'classes.format.preset.in3Days' => 'In 3 days',
			'classes.format.preset.inAWeek' => 'In a week',
			'classes.format.todayAt' => ({required Object time}) => 'Today · ${time}',
			'classes.format.lateWork.accepted' => 'Late work accepted',
			'classes.format.lateWork.until' => ({required Object date, required Object time}) => 'Late work until ${date}, ${time}',
			'classes.header.edit' => 'Edit class',
			'classes.header.archive' => 'Archive class',
			'classes.header.delete' => 'Delete class',
			'classes.header.options' => 'Class options',
			'classes.header.invite' => 'Invite students',
			'classes.header.newAssignment' => 'New assignment',
			'classes.header.owner' => 'owner',
			'classes.header.coTeacher' => 'co-teacher',
			'classes.header.joinCode' => 'join code',
			'classes.header.taughtBy' => ({required Object names}) => 'Taught by ${names}',
			'classes.header.tabs.stream' => 'Stream',
			'classes.header.tabs.assignments' => 'Assignments',
			'classes.header.tabs.students' => 'Students',
			'classes.header.tabs.attendance' => 'Attendance',
			'classes.header.tabs.marks' => 'Marks',
			'classes.header.tabs.materials' => 'Materials',
			'classes.invite.title' => 'Invite students',
			'classes.invite.subtitle' => ({required Object name}) => 'Students enter this code in the app to join ${name}.',
			'classes.invite.done' => 'Done',
			'classes.invite.copy' => 'Copy code',
			'classes.invite.copied' => 'Copied',
			'classes.invite.newCode' => 'New code',
			'classes.invite.making' => 'Making…',
			'classes.invite.newCodeMade' => 'New code made. The old one no longer works.',
			'classes.invite.newCodeFailed' => 'Couldn\'t make a new code. Try again.',
			'classes.invite.noteNew' => ({required Object name}) => 'A new code stops the old one from working. Students already in ${name} stay in.',
			'classes.invite.noteFound' => 'You can find this code again under Invite students.',
			'classes.labels.attendance.present' => 'Present',
			'classes.labels.attendance.late' => 'Late',
			'classes.labels.attendance.absent' => 'Absent',
			'classes.labels.attendance.notMarked' => 'not marked',
			'classes.labels.kind.practice' => 'Practice',
			'classes.labels.kind.worksheet' => 'Worksheet',
			'classes.labels.kind.test' => 'Test',
			'classes.labels.kind.quiz' => 'Quiz',
			'classes.labels.kind.practiceSet' => 'Practice set',
			'classes.labels.group.toMark' => 'To mark',
			'classes.labels.group.comingUp' => 'Coming up',
			'classes.labels.group.done' => 'Done',
			'classes.labels.group.drafts' => 'Drafts',
			'classes.labels.type.mcq' => 'MCQ',
			'classes.labels.type.msq' => 'MSQ',
			'classes.labels.type.nat' => 'Numerical',
			'classes.labels.type.subjective' => 'Written',
			'classes.labels.type.fillBlank' => 'Fill in the blanks',
			'classes.labels.type.match' => 'Match the following',
			'classes.labels.type.ordering' => 'Put in order',
			'classes.labels.type.group' => 'Question group',
			'classes.labels.preset.trueFalse' => 'True or false',
			'classes.labels.preset.assertionReason' => 'Assertion and reason',
			'classes.labels.preset.essay' => 'Essay',
			'classes.marking.answer.noAnswerWritten' => 'No answer written.',
			'classes.marking.answer.noAnswer' => 'No answer',
			'classes.marking.answer.tickRight' => 'right',
			'classes.marking.answer.tickWrong' => 'wrong',
			'classes.marking.answer.key' => 'Key',
			'classes.marking.answer.keyLine' => ({required Object items}) => 'Key: ${items}',
			'classes.marking.answer.rightOrder' => 'Right order',
			'classes.marking.answer.rightOrderLine' => ({required Object items}) => 'Right order: ${items}',
			'classes.marking.answer.blank' => ({required Object id, required Object answer, required Object verdict}) => 'Blank ${id}: ${answer}, ${verdict}',
			'classes.marking.answer.leftEmpty' => 'left empty',
			'classes.marking.answer.empty' => 'empty',
			'classes.marking.answer.notMatched' => 'Not matched',
			'classes.marking.answer.shared' => 'Shared by every part',
			'classes.marking.answer.working' => 'Working',
			'classes.marking.answer.workingMissing' => 'Working missing',
			'classes.marking.answer.workingPhoto' => ({required Object name}) => 'Working photo ${name}',
			'classes.marking.answer.close' => 'Close',
			'classes.marking.answer.downloaded' => ({required Object name}) => 'Downloaded ${name}',
			'classes.marking.answer.downloadFailed' => ({required Object name}) => 'Couldn\'t download ${name}. Try again.',
			'classes.marking.answer.download' => ({required Object name}) => 'Download ${name}',
			'classes.marking.card.marked' => 'Marked',
			'classes.marking.card.toMark' => 'To mark',
			'classes.marking.card.setMark' => 'Set a mark to save',
			'classes.marking.card.feedbackHint' => 'Feedback for the student (optional)',
			'classes.marking.card.saveChanges' => 'Save changes',
			'classes.marking.card.saveMark' => 'Save mark',
			'classes.marking.card.saving' => 'Saving…',
			'classes.marking.card.saved' => 'Saved',
			'classes.marking.card.correct' => 'Correct',
			'classes.marking.card.partlyRight' => 'Partly right',
			'classes.marking.card.notCorrect' => 'Not correct',
			'classes.marking.card.autoMarked' => 'Auto-marked',
			'classes.marking.card.autoScore' => ({required num n, required Object auto, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Auto-marked ${auto} of ${total} — the method mark is yours', other: 'Auto-marked ${auto} of ${total} — the ${n} method marks are yours', ), 
			'classes.marking.drawer.title' => 'Mark with Folio',
			'classes.marking.drawer.loading' => 'Loading the answers…',
			'classes.marking.drawer.noneTitle' => 'Nothing handed in yet',
			'classes.marking.drawer.noneBody' => 'Answers show here as students hand in.',
			'classes.marking.drawer.toMarkSubtitle' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${title} · ${n} answer to mark', other: '${title} · ${n} answers to mark', ), 
			'classes.marking.drawer.markedOf' => ({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${done} of ${n} answer marked', other: '${done} of ${n} answers marked', ), 
			'classes.marking.drawer.done' => 'Done',
			'classes.marking.drawer.reviewLater' => 'Review later',
			'classes.marking.drawer.autoMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'The answer is marked automatically. Check each student\'s working, add the method mark, then save.', other: 'The answer is marked automatically. Check each student\'s working, add the ${n} method marks, then save.', ), 
			'classes.marking.drawer.subjectiveNoPoints' => 'Set each mark with the stepper, add a line of feedback, then save.',
			'classes.marking.drawer.subjectivePoints' => 'Tick the marking points each answer meets. The mark follows the ticks until you change it with the stepper.',
			'classes.marking.drawer.autoOnly' => ({required Object type}) => '${type} answers are marked automatically when students hand in.',
			'classes.marking.drawer.noAnswers' => 'No answers to this question yet.',
			'classes.marking.drawer.chipPending' => ({required Object type, required Object pending, required Object total}) => '${type} · ${pending} of ${total} to mark',
			'classes.marking.drawer.chipDone' => ({required Object type}) => '${type} · all marked',
			'classes.marking.drawer.workingRequired' => 'Working required',
			'classes.marking.drawer.workingOptional' => 'Working optional',
			'classes.marking.drawer.markingPoints' => 'Marking points',
			'classes.marking.drawer.modelAnswer' => 'Model answer',
			'classes.marking.handIn.handedInAt' => ({required Object date, required Object time}) => 'handed in ${date}, ${time}',
			'classes.marking.handIn.late' => 'late',
			'classes.marking.handIn.noAnswers' => ({required Object name}) => 'No answers from ${name} yet.',
			'classes.marking.handIn.theirAnswer' => 'Their answer',
			'classes.marking.handIn.score' => ({required Object score, required Object points}) => '${score} of ${points}',
			'classes.marking.handIn.scoreReleased' => ({required Object score, required Object points}) => '${score} of ${points} · released',
			'classes.marking.handIn.close' => 'Close',
			'classes.marking.handIn.noteTitle' => 'Note to the student',
			'classes.marking.handIn.noteReleased' => ({required Object name}) => 'Marks are released, so ${name} sees this note straight away.',
			'classes.marking.handIn.noteHeld' => ({required Object name}) => '${name} sees this note when you release the marks.',
			'classes.marking.handIn.noteHint' => 'What went well, and what to work on next',
			'classes.marking.handIn.saveNote' => 'Save note',
			'classes.marking.handIn.saving' => 'Saving…',
			'classes.marking.handIn.saved' => 'Saved',
			'classes.marks.exported' => ({required Object name}) => 'Marks for ${name} exported as a spreadsheet',
			'classes.marks.exportFailed' => 'Couldn\'t export the marks. Try again.',
			'classes.marks.loading' => 'Loading marks…',
			'classes.marks.noneTitle' => 'No marks yet',
			'classes.marks.noStudentsBody' => ({required Object name}) => 'Marks show here once students join ${name} and hand in work.',
			'classes.marks.noAssignmentsBody' => 'Marks show here once you set an assignment and students hand it in.',
			'classes.marks.percent' => 'Percent',
			'classes.marks.marks' => 'Marks',
			'classes.marks.export' => 'Export',
			'classes.marks.exporting' => 'Exporting…',
			'classes.marks.exportDone' => 'Exported',
			'classes.marks.legend' => 'Colour scale: lighter is lower, darker is higher',
			'classes.marks.low' => 'Low',
			'classes.marks.high' => 'High',
			'classes.marks.average' => 'Average',
			'classes.marks.classAverage' => 'Class average',
			_ => null,
		} ?? switch (path) {
			'classes.marks.cell.toMark' => 'To mark',
			'classes.marks.cell.missing' => 'Missing',
			'classes.marks.cell.notIn' => 'Not in',
			'classes.marks.detail.score' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)',
			'classes.marks.detail.scoreLate' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), late',
			'classes.marks.detail.toMark' => 'handed in, to mark',
			'classes.marks.detail.missing' => 'missing',
			'classes.marks.detail.notIn' => 'not handed in yet',
			'classes.materials.deleteTitle' => ({required Object title}) => 'Delete ${title}?',
			'classes.materials.deleteBody' => ({required Object name}) => 'Students in ${name} won\'t see it in Materials any more.',
			'classes.materials.delete' => 'Delete',
			'classes.materials.loading' => 'Loading materials…',
			'classes.materials.noneTitle' => 'No materials yet',
			'classes.materials.noneBody' => ({required Object name}) => 'Add notes, worksheets, videos or links. Students in ${name} find them in their Materials tab.',
			'classes.materials.add' => 'Add material',
			'classes.materials.seenIn' => 'Students see these in their Materials tab.',
			'classes.materials.downloaded' => ({required Object file}) => 'Downloaded ${file}',
			'classes.materials.downloadFailed' => 'Couldn\'t download it. Try again.',
			'classes.materials.openFailed' => 'Couldn\'t open that link.',
			'classes.materials.download' => ({required Object title}) => 'Download ${title}',
			'classes.materials.open' => ({required Object title}) => 'Open ${title}',
			'classes.materials.options' => ({required Object title}) => 'Options for ${title}',
			'classes.materials.pickTitle' => 'Choose a file for the class',
			'classes.materials.openFileFailed' => 'Couldn\'t open that file. Try another one.',
			'classes.materials.readFileFailed' => 'Couldn\'t read that file. Try another one.',
			'classes.materials.titleRequired' => 'Give it a title.',
			'classes.materials.fileRequired' => 'Choose a file to upload.',
			'classes.materials.added' => ({required Object title}) => '${title} added to Materials',
			'classes.materials.tabLink' => 'Link',
			'classes.materials.tabVideo' => 'Video',
			'classes.materials.tabFile' => 'File',
			'classes.materials.title' => 'Title',
			'classes.materials.titleHint' => 'e.g. Lens formula notes',
			'classes.materials.videoLink' => 'Video link',
			'classes.materials.chooseFile' => 'Choose a file',
			'classes.materials.chooseAnother' => 'Choose another',
			'classes.materials.fileHelp' => 'An image or a PDF, up to 8 MB.',
			'classes.materials.cancel' => 'Cancel',
			'classes.materials.addBtn' => 'Add',
			'classes.materials.uploading' => 'Uploading…',
			'classes.materials.adding' => 'Adding…',
			'classes.page.overline' => 'Classes',
			'classes.page.title' => 'Your classes',
			'classes.page.loading' => 'Loading your classes…',
			'classes.page.archived' => ({required Object name}) => '${name} archived',
			'classes.page.deleteTitle' => ({required Object name}) => 'Delete ${name}?',
			'classes.page.deleteBody' => 'This deletes the class\'s stream, assignments and marks for everyone in it. It can\'t be undone. Archive it instead to keep its records.',
			'classes.page.deleteConfirm' => 'Delete class',
			'classes.page.deleted' => ({required Object name}) => 'Deleted ${name}',
			'classes.page.classWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'class', other: 'classes', ), 
			'classes.page.studentWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'student', other: 'students', ), 
			'classes.page.toMarkWord' => 'to mark',
			'classes.page.noneTitle' => 'No classes yet',
			'classes.page.noneBody' => 'Make your first class, then share its join code so students can join.',
			'classes.page.newClass' => 'New class',
			'classes.post.pinToTop' => 'Pin to top',
			'classes.post.unpin' => 'Unpin',
			'classes.post.delete' => 'Delete post',
			'classes.post.options' => 'Post options',
			'classes.post.pinned' => 'Pinned',
			'classes.post.deleted' => 'Post deleted',
			'classes.post.commentDeleted' => 'Comment deleted',
			'classes.post.newAssignment' => 'New assignment:',
			'classes.post.postedAgo' => ({required Object ago}) => 'posted ${ago}',
			'classes.post.openIn' => ({required Object title}) => 'Open ${title} in Assignments',
			'classes.post.comment' => 'Comment',
			'classes.post.hideComments' => 'Hide comments',
			'classes.post.writeComment' => 'Write a comment',
			'classes.post.send' => 'Send',
			'classes.post.sending' => 'Sending…',
			'classes.post.deleteComment' => 'Delete comment',
			'classes.stream.loading' => 'Loading the stream…',
			'classes.stream.empty' => 'Nothing posted yet. Share a note to get the class started.',
			'classes.stream.posted' => ({required Object name}) => 'Posted to ${name}',
			'classes.stream.postFailed' => 'Couldn\'t post that. Check your connection and try again.',
			'classes.stream.titleHint' => 'Title (optional)',
			'classes.stream.bodyHint' => 'Share something with the class',
			'classes.stream.attachHint' => 'Attachment name, e.g. Unit test syllabus.pdf',
			'classes.stream.removeAttach' => 'Remove the attachment name',
			'classes.stream.addAttach' => 'Add an attachment name',
			'classes.stream.dontPin' => 'Don\'t pin',
			'classes.stream.pinnedToTop' => 'Pinned to top',
			'classes.stream.cancel' => 'Cancel',
			'classes.stream.post' => 'Post',
			'classes.stream.posting' => 'Posting…',
			'classes.stream.comingUp' => 'Coming up',
			'classes.stream.loadDueFailed' => 'Couldn\'t load what\'s due.',
			'classes.stream.nothingDue' => 'Nothing due.',
			'classes.stream.noDate' => 'No date',
			'classes.stream.joinCode' => 'Join code',
			'classes.stream.copyCode' => 'Copy code',
			'classes.stream.teachers' => 'Teachers',
			'classes.stream.owner' => 'Owner',
			'classes.stream.coTeacher' => 'Co-teacher',
			'classes.students.removed' => ({required Object student, required Object name}) => 'Removed ${student} from ${name}',
			'classes.students.loading' => 'Loading students…',
			'classes.students.noneTitle' => 'No students yet',
			'classes.students.noneBody' => ({required Object name}) => 'Students join ${name} with this code in the Tarklo app.',
			'classes.students.searchHint' => 'Search students',
			'classes.students.noMatch' => ({required Object query}) => 'No students match “${query}”.',
			'classes.students.cols.roll' => 'Roll',
			'classes.students.cols.student' => 'Student',
			'classes.students.cols.average' => 'Average',
			'classes.students.cols.onTime' => 'On time',
			'classes.students.cols.trend' => 'Trend',
			'classes.students.cols.flags' => 'Flags',
			'classes.students.cols.lastSeen' => 'Last seen',
			'classes.students.noMarks' => 'No marks yet',
			'classes.students.notYet' => 'Not yet',
			'classes.students.report' => 'Report',
			'classes.students.removeFromClass' => 'Remove from class',
			'classes.students.options' => ({required Object name}) => 'Options for ${name}',
			'classes.students.flagMissing' => 'Missing work',
			'classes.students.flagLate' => 'Late',
			'classes.students.flagDropping' => 'Dropping',
			'classes.students.trendLabel' => ({required Object values}) => 'Trend ${values}',
			'classes.typeMix.none' => 'No questions',
			'classes.typeMix.mcq' => ({required Object n}) => '${n} MCQ',
			'classes.typeMix.msq' => ({required Object n}) => '${n} MSQ',
			'classes.typeMix.nat' => ({required Object n}) => '${n} numerical',
			'classes.typeMix.subjective' => ({required Object n}) => '${n} written',
			'classes.typeMix.fillBlank' => ({required Object n}) => '${n} blanks',
			'classes.typeMix.match' => ({required Object n}) => '${n} match',
			'classes.typeMix.ordering' => ({required Object n}) => '${n} ordering',
			'classes.typeMix.group' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} group', other: '${n} groups', ), 
			'common.enums.questionType.mcq' => 'MCQ',
			'common.enums.questionType.msq' => 'MSQ',
			'common.enums.questionType.nat' => 'Numerical',
			'common.enums.questionType.subjective' => 'Written',
			'common.enums.questionType.fillBlank' => 'Fill in the blanks',
			'common.enums.questionType.match' => 'Match the following',
			'common.enums.questionType.ordering' => 'Put in order',
			'common.enums.questionType.group' => 'Question group',
			'common.enums.typeShort.mcq' => 'MCQ',
			'common.enums.typeShort.msq' => 'MSQ',
			'common.enums.typeShort.nat' => 'Numerical',
			'common.enums.typeShort.subjective' => 'Written',
			'common.enums.typeShort.fillBlank' => 'Blanks',
			'common.enums.typeShort.match' => 'Match',
			'common.enums.typeShort.ordering' => 'Ordering',
			'common.enums.typeShort.group' => 'Group',
			'common.enums.difficulty.easy' => 'Easy',
			'common.enums.difficulty.medium' => 'Medium',
			'common.enums.difficulty.hard' => 'Hard',
			'common.enums.preset.trueFalse' => 'True or false',
			'common.enums.preset.assertionReason' => 'Assertion and reason',
			'common.enums.preset.essay' => 'Essay',
			'common.enums.assignmentKind.practice' => 'Practice',
			'common.enums.assignmentKind.worksheet' => 'Worksheet',
			'common.enums.assignmentKind.test' => 'Test',
			'common.enums.assignmentKind.quiz' => 'Quiz',
			'common.enums.assignmentKind.practiceSet' => 'Practice set',
			'common.enums.attendance.present' => 'Present',
			'common.enums.attendance.late' => 'Late',
			'common.enums.attendance.absent' => 'Absent',
			'common.enums.doubtKind.doubt' => 'Doubt',
			'common.enums.doubtKind.moreTime' => 'More time',
			'common.enums.doubtKind.markQuery' => 'Mark query',
			'common.format.relDay.today' => 'Today',
			'common.format.relDay.tomorrow' => 'Tomorrow',
			'common.format.relDay.yesterday' => 'Yesterday',
			'common.format.due.none' => 'No due date',
			'common.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'common.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'common.format.due.closedYesterday' => 'Closed yesterday',
			'common.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'common.format.due.on' => ({required Object date}) => 'Due ${date}',
			'common.format.ago.now' => 'Just now',
			'common.format.ago.minutes' => ({required Object n}) => '${n} min ago',
			'common.format.ago.hours' => ({required Object n}) => '${n} h ago',
			'common.format.about.minutes' => ({required Object n}) => 'about ${n} min',
			'common.format.about.hours' => ({required Object h}) => 'about ${h} h',
			'common.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'about ${h} h ${m} min',
			'common.format.duration.minutes' => ({required Object m}) => '${m}m',
			'common.format.duration.hours' => ({required Object h}) => '${h}h',
			'common.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h}h ${m}m',
			'common.format.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark', other: '${n} marks', ), 
			'common.ui.tryAgain' => 'Try again',
			'common.ui.cancel' => 'Cancel',
			'common.ui.undo' => 'Undo',
			'common.ui.close' => 'Close',
			'common.ui.soon' => 'Soon',
			'common.ui.search' => 'Search',
			'common.ui.stepLess' => 'One step less',
			'common.ui.stepMore' => 'One step more',
			'common.ui.remove' => ({required Object label}) => 'Remove ${label}',
			'common.ui.folioNotConnected' => 'Folio isn\'t connected yet. This will work once the Folio service is live.',
			'common.ui.doodleNotConnected' => 'Doodle isn\'t connected yet. Your teacher can still help: ask them from Doubts.',
			'common.ui.people' => ({required Object n}) => '${n} people',
			'common.ui.morePeople' => ({required Object n}) => 'Show ${n} more',
			'common.ui.peopleFailed' => 'Couldn\'t load the list.',
			'doubts.common.draft' => 'Draft with Folio',
			'doubts.common.sending' => 'Sending…',
			'doubts.common.marking' => 'Marking…',
			'doubts.common.cancel' => 'Cancel',
			'doubts.common.dismiss' => 'Dismiss',
			'doubts.detail.opening' => 'Opening the thread…',
			'doubts.detail.replyHint' => ({required Object name}) => 'Reply to ${name}. They see it in their doubts.',
			'doubts.detail.reply' => 'Reply',
			'doubts.detail.inClass' => 'In class',
			'doubts.detail.inClassNote' => ({required Object name}) => 'In class tells ${name} you’ll go over it in class.',
			'doubts.detail.doodleChat' => ({required Object name}) => 'Doodle chat · shared by ${name}',
			'doubts.detail.notShared' => ({required Object name}) => '${name} asked from a Doodle chat but didn’t share it.',
			'doubts.detail.thread' => 'Thread',
			'doubts.detail.noReplies' => 'No replies yet. Yours is the first.',
			'doubts.detail.doodle' => 'DOODLE',
			'doubts.detail.doodleHint' => ({required Object hint}) => 'DOODLE · HINT ${hint}',
			'doubts.detail.teacherTag' => ({required Object name}) => '${name} · teacher',
			'doubts.errors.load' => 'Couldn\'t load your doubts. Check your connection and try again.',
			'doubts.errors.detail' => 'Couldn\'t open this doubt. Check your connection and try again.',
			'doubts.errors.send' => 'Couldn\'t send your reply. Check your connection and try again.',
			'doubts.errors.inClass' => 'Couldn\'t mark this for class. Check your connection and try again.',
			'doubts.folio.reading' => 'Folio is reading their doubts…',
			'doubts.folio.reteach' => ({required Object text}) => 'Re-teach: ${text}',
			'doubts.folio.drafting' => 'Folio is drafting…',
			'doubts.folio.unavailable' => 'Folio couldn\'t answer just now. Try again in a minute.',
			'doubts.folio.failed' => 'That didn\'t work. Try again.',
			'doubts.folio.noVoice' => 'This browser can\'t read aloud.',
			'doubts.folio.stop' => 'Stop',
			'doubts.folio.asking' => 'Asking Folio…',
			'doubts.folio.retry' => 'Try again',
			'doubts.format.about.minutes' => ({required Object n}) => 'about ${n} min',
			'doubts.format.about.hours' => ({required Object h}) => 'about ${h} h',
			'doubts.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'about ${h} h ${m} min',
			'doubts.format.ago.now' => 'Just now',
			'doubts.format.ago.minutes' => ({required Object n}) => '${n} min ago',
			'doubts.format.ago.hours' => ({required Object n}) => '${n} h ago',
			'doubts.format.ago.today' => 'Today',
			'doubts.format.ago.tomorrow' => 'Tomorrow',
			'doubts.format.ago.yesterday' => 'Yesterday',
			'doubts.groups.title' => 'Where they’re stuck',
			'doubts.groups.subtitle' => 'Open doubts, grouped by class and question',
			'doubts.groups.none' => 'No open doubts here. New ones group here by class and question as students ask.',
			'doubts.groups.noQuestion' => 'Doubts not tied to an assignment question',
			'doubts.groups.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student', other: '${n} students', ), 
			'doubts.groups.moreDoubts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '· ${n} doubt', other: '· ${n} doubts', ), 
			'doubts.groups.practiceMany' => ({required Object n}) => 'Make a practice set for these ${n}',
			'doubts.groups.practiceOne' => ({required Object name}) => 'Make a practice set for ${name}',
			'doubts.groups.replyMany' => ({required Object n}) => 'Reply to all ${n}',
			'doubts.groups.replyOne' => ({required Object name}) => 'Reply to ${name}',
			'doubts.groups.teachInClass' => 'I’ll teach it in class',
			'doubts.groups.showAll' => 'Show all doubts',
			'doubts.groups.showTheirs' => 'Show their doubts',
			'doubts.groups.inClassNote' => 'In class marks these doubts for class, and each student gets a note that you’ll go over it.',
			'doubts.inbox.title' => 'Inbox',
			'doubts.inbox.open' => 'Open',
			'doubts.inbox.answered' => 'Answered',
			'doubts.inbox.answeredCount' => ({required Object n}) => 'Answered · ${n}',
			'doubts.inbox.emptyOpen' => 'Nothing open here.',
			'doubts.inbox.emptyAnswered' => 'No answered doubts yet. Your replies show up here.',
			'doubts.inbox.showAll' => 'Show all doubts',
			'doubts.inbox.doodlePrefix' => 'Doodle:',
			'doubts.inbox.openDoubt' => ({required Object name}) => 'Open the doubt from ${name}',
			'doubts.inbox.closeDoubt' => ({required Object name}) => 'Close the doubt from ${name}',
			'doubts.labels.theStudent' => 'the student',
			'doubts.labels.assignment' => 'Assignment',
			'doubts.labels.noAssignment' => 'Not in an assignment',
			'doubts.labels.namesAnd' => ({required Object names, required Object last}) => '${names} and ${last}',
			'doubts.labels.namesMore' => ({required Object names, required Object n}) => '${names} and ${n} more',
			'doubts.labels.kind.extension' => 'Asks for more time',
			'doubts.labels.kind.markQuery' => 'Asks about a mark',
			'doubts.labels.status.answered' => 'Answered',
			'doubts.labels.status.inClass' => 'In class',
			'doubts.labels.status.solved' => 'Solved',
			'doubts.labels.status.withdrawn' => 'Withdrawn',
			'doubts.labels.status.open' => 'Open',
			'doubts.page.title' => 'Doubts',
			'doubts.page.subtitle' => 'What students asked and passed on to you, grouped by where they got stuck.',
			'doubts.page.allClasses' => 'All classes',
			'doubts.page.loading' => 'Loading doubts…',
			'doubts.page.emptyTitle' => 'No classes yet',
			'doubts.page.emptyBody' => 'Doubts arrive here once students in your classes ask. Start with a class.',
			'doubts.page.createClass' => 'Create a class',
			'doubts.replyAll.title' => ({required Object names}) => 'One reply to ${names}',
			'doubts.replyAll.hint' => 'Write one reply. Each student sees it in their doubts.',
			'doubts.replyAll.sendOne' => 'Send',
			'doubts.replyAll.sendMany' => ({required Object n}) => 'Send to ${n}',
			'doubts.stats.notTracked' => 'Not tracked yet',
			'doubts.stats.settled' => 'Doubts Doodle settled itself this week',
			'doubts.stats.passedOn' => 'Passed to you, still open',
			'doubts.stats.noReplies' => 'No replies yet',
			'doubts.stats.median' => 'Median time to your reply',
			'doubts.summary.caughtUp' => 'All caught up. New doubts from students land here.',
			'doubts.summary.open' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} open doubt', other: '${n} open doubts', ), 
			'doubts.summary.places' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} place', other: '${n} places', ), 
			'doubts.summary.count' => ({required Object doubts}) => '${doubts}.',
			'doubts.summary.inPlaces' => ({required Object doubts, required Object places}) => '${doubts}, in ${places}.',
			'doubts.summary.mostIn' => ({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${doubts}, in ${places}. The most: ${n} student in ${className} on ${where}.', other: '${doubts}, in ${places}. The most: ${n} students in ${className} on ${where}.', ), 
			'doubts.summary.explainer' => 'Grouped by class and assignment question.',
			'doubts.summary.hear' => 'Hear it',
			'doubts.toasts.sent' => ({required Object name}) => 'Sent. ${name} sees it in their doubts',
			'doubts.toasts.replied' => ({required Object name}) => '${name} sees your reply in their doubts',
			'doubts.toasts.markedOne' => ({required Object name}) => 'Marked for class. ${name} gets a note that you’ll go over it',
			'doubts.toasts.markedMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Marked for class. The ${n} student gets a note that you’ll go over it', other: 'Marked for class. The ${n} students get a note that you’ll go over it', ), 
			'doubts.toasts.groupSentOne' => ({required Object name}) => 'Sent. ${name} sees your reply in their doubts',
			'doubts.toasts.groupSentMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Sent. ${n} student sees your reply in their doubts', other: 'Sent. ${n} students see your reply in their doubts', ), 
			'errors.api.offline' => 'Couldn\'t reach Tarklo. Check your connection and try again.',
			'errors.api.server' => 'Tarklo ran into a problem. Please try again in a moment.',
			'errors.api.failed' => 'Something went wrong. Please try again.',
			'errors.api.cancelled' => 'Request cancelled.',
			'errors.api.requestFailed' => 'Request failed',
			'errors.auth.register' => 'Failed to register.',
			'errors.auth.signIn' => 'Failed to sign in.',
			'errors.auth.google' => 'Failed to sign in with Google.',
			'errors.auth.googleToken' => 'Google sign-in did not return an ID token.',
			'errors.auth.refresh' => 'Failed to refresh session.',
			'errors.auth.noRefreshToken' => 'Missing refresh token.',
			'errors.auth.me' => 'Failed to fetch current user.',
			'errors.auth.createUser' => 'Failed to create user.',
			'errors.auth.getUser' => 'Failed to fetch user.',
			'errors.auth.deleteUser' => 'Failed to delete user.',
			'errors.auth.getUsers' => 'Failed to fetch users.',
			'errors.auth.updateUser' => 'Failed to update user.',
			'errors.auth.weakPassword' => 'The password provided is too weak.',
			'errors.auth.emailInUse' => 'The account already exists for that email.',
			'errors.auth.userNotFound' => 'No user found for that email.',
			'errors.auth.wrongPassword' => 'Wrong password provided for that user.',
			'errors.auth.invalidEmail' => 'The email address is not valid.',
			'errors.auth.userDisabled' => 'The user account has been disabled.',
			'errors.auth.tooManyRequests' => 'Too many requests. Try again later.',
			'errors.auth.notEnabled' => 'Signing in with Email and Password is not enabled.',
			'errors.auth.invalidCredential' => 'The supplied account is malformed or has expired.',
			'errors.auth.unknown' => 'An unknown error occurred.',
			'errors.auth.signUpUnexpected' => 'An unexpected error occurred during sign up',
			'errors.auth.signInUnexpected' => 'An unexpected error occurred during sign in',
			'errors.auth.resetUnexpected' => 'An unexpected error occurred while sending password reset email',
			'errors.auth.signOutFailed' => 'An error occurred while signing out',
			'folio.approval.waiting' => 'Waiting for your approval',
			'folio.approval.afterCall' => 'Folio hasn\'t changed anything. Approve it here after the call.',
			'folio.approval.approved' => 'Approved',
			'folio.approval.rejected' => 'Rejected',
			'folio.approval.approve' => 'Approve',
			'folio.approval.reject' => 'Reject',
			'folio.approval.approving' => 'Doing it…',
			'folio.approval.failed' => 'That didn\'t work. Try again.',
			'folio.approval.pendingTitle' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} change to approve', other: '${n} changes to approve', ), 
			'folio.card.saveToBank' => 'Save to a bank',
			'folio.card.addToPaper' => 'Add to a paper',
			'folio.card.edit' => 'Edit',
			'folio.card.report' => 'Report',
			'folio.card.practiceBoth' => 'Make practice sets for both',
			'folio.card.practice' => 'Make practice sets',
			'folio.card.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} mark', other: '${value} marks', ), 
			'folio.card.types.mcq' => 'MCQ',
			'folio.card.types.msq' => 'MSQ',
			'folio.card.types.nat' => 'Numerical',
			'folio.card.types.subjective' => 'Written',
			'folio.card.types.fillBlank' => 'Blanks',
			'folio.card.types.match' => 'Match',
			'folio.card.types.ordering' => 'Ordering',
			'folio.card.types.group' => 'Group',
			'folio.card.difficulty.easy' => 'Easy',
			'folio.card.difficulty.medium' => 'Medium',
			'folio.card.difficulty.hard' => 'Hard',
			'folio.chats.newChat' => 'New chat',
			'folio.chats.search' => 'Search chats',
			'folio.chats.loading' => 'Loading your chats…',
			'folio.chats.noMatchTitle' => ({required Object q}) => 'No chats match “${q}”.',
			'folio.chats.noMatchBody' => 'Try other words from the title or the messages.',
			'folio.chats.clearSearch' => 'Clear search',
			'folio.chats.emptyTitle' => 'No chats yet.',
			'folio.chats.emptyBody' => 'Ask Folio something and the chat lands here.',
			'folio.chats.deleted' => 'Chat deleted',
			'folio.chats.noMessages' => 'No messages yet',
			'folio.chats.rename' => 'Rename',
			'folio.chats.delete' => 'Delete',
			'folio.chats.moreFor' => ({required Object title}) => 'More for ${title}',
			'folio.chats.rowOpen' => ({required Object title}) => '${title}, open',
			'folio.chats.titleHint' => 'Chat title',
			'folio.chats.groups.today' => 'Today',
			'folio.chats.groups.yesterday' => 'Yesterday',
			'folio.chats.groups.thisWeek' => 'This week',
			'folio.chats.groups.earlier' => 'Earlier',
			'folio.composer.addContext' => 'Add context',
			'folio.composer.hint' => 'Ask Folio, or attach a class, student or file',
			'folio.composer.disclaimer' => 'Folio drafts; you decide. Nothing goes to students until you send it.',
			'folio.composer.stop' => 'Stop',
			'folio.composer.send' => 'Send',
			'folio.composer.stopTip' => 'Stop waiting for Folio',
			'folio.composer.sendTip' => 'Send (Enter)',
			'folio.composer.talk' => 'Talk to Folio',
			'folio.context.title' => 'What Folio is using',
			'folio.context.sub' => 'Context for this chat. Remove anything that doesn\'t belong.',
			'folio.context.empty' => 'Nothing yet. Use + in the message box to add a class, student, assignment or file.',
			'folio.context.remove' => ({required Object label}) => 'Remove ${label}',
			'folio.context.removed' => ({required Object label}) => '${label} removed from this chat',
			'folio.context.onlySees' => 'Folio only sees your classes, banks and the documents here.',
			'folio.context.added' => ({required Object label}) => '${label}, added',
			'folio.context.dismiss' => 'Dismiss',
			'folio.docs.title' => 'Your documents',
			'folio.docs.upload' => 'Upload',
			'folio.docs.uploading' => 'Uploading…',
			'folio.docs.sub' => 'Folio reads these and cites the page it used.',
			'folio.docs.emptyTitle' => 'No documents yet.',
			'folio.docs.emptyBody' => 'Upload a syllabus, a chapter or a worksheet for Folio to read.',
			'folio.docs.deleteTitle' => 'Delete this document?',
			'folio.docs.deleteBody' => ({required Object name}) => '${name} leaves your documents, and Folio stops using it. Chats that cited it keep their text.',
			'folio.docs.deleteConfirm' => 'Delete document',
			'folio.docs.delete' => ({required Object name}) => 'Delete ${name}',
			'folio.docs.pages' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} page', other: '${n} pages', ), 
			'folio.docs.status.uploaded' => 'Uploaded · Folio reads it once connected',
			'folio.docs.status.reading' => 'Folio is reading it',
			'folio.docs.status.ready' => 'Ready',
			'folio.docs.status.failed' => 'Couldn\'t read this file. Try uploading it again.',
			'folio.errors.chatsLoad' => 'Couldn\'t load your chats. Check your connection and try again.',
			'folio.errors.threadLoad' => 'Couldn\'t open this chat. Check your connection and try again.',
			'folio.errors.chatMissing' => 'This chat isn\'t here any more. It may have been deleted.',
			'folio.errors.send' => 'Couldn\'t send your message. Check your connection and try again.',
			'folio.errors.contextSave' => 'Couldn\'t update what Folio is using. Check your connection and try again.',
			'folio.errors.rename' => 'Couldn\'t rename the chat. Check your connection and try again.',
			'folio.errors.delete' => 'Couldn\'t delete the chat. Check your connection and try again.',
			'folio.errors.docsLoad' => 'Couldn\'t load your documents. Check your connection and try again.',
			'folio.errors.classesLoad' => 'Couldn\'t load your classes. Check your connection and try again.',
			'folio.errors.studentsLoad' => 'Couldn\'t load the students. Check your connection and try again.',
			'folio.errors.assignmentsLoad' => 'Couldn\'t load the assignments. Check your connection and try again.',
			'folio.errors.upload' => ({required Object name}) => 'Couldn\'t upload ${name}. Check your connection and try again.',
			'folio.errors.deleteDoc' => ({required Object name}) => 'Couldn\'t delete ${name}. Check your connection and try again.',
			'folio.format.due.none' => 'No due date',
			'folio.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'folio.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'folio.format.due.closedYesterday' => 'Closed yesterday',
			'folio.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'folio.format.due.on' => ({required Object date}) => 'Due ${date}',
			'folio.greeting.title' => 'What shall we work on?',
			'folio.greeting.titleNamed' => ({required Object name}) => 'What shall we work on, ${name}?',
			'folio.greeting.sub' => 'Ask anything about your classes, or start with one of these.',
			'folio.greeting.suggest.testChapter' => ({required Object chapter, required Object className}) => 'Make a 20 mark test on ${chapter} for ${className}',
			'folio.greeting.suggest.testClass' => ({required Object name}) => 'Make a 20 mark test for ${name}',
			'folio.greeting.suggest.testAny' => 'Make a 20 mark test from my banks',
			'folio.greeting.suggest.testSub' => 'Picks from your banks',
			'folio.greeting.suggest.mark' => ({required Object title}) => 'Help me mark ${title}',
			'folio.greeting.suggest.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} written answer waiting', other: '${n} written answers waiting', ), 
			'folio.greeting.suggest.markCount' => ({required Object n, required Object className}) => '${n} to mark in ${className}',
			'folio.greeting.suggest.markScheme' => 'Help me write a marking scheme',
			'folio.greeting.suggest.markSchemeSub' => 'For a written question',
			'folio.greeting.suggest.plan' => ({required Object title}) => 'Plan tomorrow’s lesson: ${title}',
			'folio.greeting.suggest.planMinutes' => ({required Object minutes}) => '${minutes} minutes, with an exit ticket',
			'folio.greeting.suggest.planAny' => 'Plan a 40 minute lesson',
			'folio.greeting.suggest.planAnySub' => 'With an exit ticket',
			'folio.greeting.suggest.student' => ({required Object name, required Object chapter}) => 'Why is ${name} slipping on ${chapter}?',
			'folio.greeting.suggest.studentSub' => 'Looks at their recent work',
			'folio.greeting.suggest.studentAny' => 'Who needs help this week?',
			'folio.greeting.suggest.studentAnySub' => 'Looks at recent marks across your classes',
			'folio.page.uploadDialog' => 'Upload a document for Folio',
			'folio.page.openFailed' => 'Couldn\'t open that file. Try another one.',
			'folio.page.uploaded' => ({required Object name}) => '${name} uploaded',
			'folio.page.uploadedToChat' => ({required Object name}) => '${name} uploaded and added to this chat',
			'folio.page.contextTitle' => 'Context and documents',
			'folio.page.contextSub' => 'What Folio uses for this chat',
			'folio.page.contextLabel' => 'Context and documents',
			'folio.page.contextLabelUsed' => ({required Object n}) => 'Context and documents, ${n} in use',
			'folio.page.contextButton' => 'Context',
			'folio.page.contextButtonUsed' => ({required Object n}) => 'Context · ${n}',
			'folio.page.chats' => 'Chats',
			'folio.page.closeChats' => 'Close chats',
			'folio.page.chatsTitle' => ({required Object title}) => 'Chats: ${title}',
			'folio.picker.aClass' => 'A class',
			'folio.picker.aStudent' => 'A student',
			'folio.picker.anAssignment' => 'An assignment',
			'folio.picker.aDocument' => 'A document',
			'folio.picker.pickClassForStudent' => 'A student · pick their class',
			'folio.picker.pickClassForAssignment' => 'An assignment · pick the class',
			'folio.picker.pickClass' => 'Pick a class',
			'folio.picker.noClasses' => 'No classes yet. Make one in Classes.',
			'folio.picker.studentsIn' => ({required Object name}) => 'Students in ${name}',
			'folio.picker.noStudents' => ({required Object name}) => 'No students in ${name} yet.',
			'folio.picker.rollNo' => ({required Object rollNo}) => 'Roll no ${rollNo}',
			'folio.picker.assignmentsIn' => ({required Object name}) => 'Assignments in ${name}',
			'folio.picker.noAssignments' => ({required Object name}) => 'No assignments in ${name} yet.',
			'folio.picker.draft' => 'Draft',
			'folio.picker.documents' => 'Your documents',
			'folio.picker.noDocuments' => 'No documents yet.',
			'folio.picker.uploadFile' => 'Upload a file',
			'folio.picker.back' => 'Back',
			'folio.picker.tryAgain' => 'Try again',
			'folio.picker.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student', other: '${n} students', ), 
			'folio.status.ready' => 'Ready',
			'folio.status.reading' => 'Reading your message',
			'folio.status.writing' => 'Writing',
			'folio.status.done' => 'Done',
			'folio.status.notConnected' => 'Not connected yet',
			'folio.thread.opening' => 'Opening the chat…',
			'folio.thread.missingTitle' => 'This chat isn\'t here any more.',
			'folio.thread.missingBody' => 'It may have been deleted.',
			'folio.thread.startNew' => 'Start a new chat',
			'folio.thread.emptyTitle' => 'Nothing here yet.',
			'folio.thread.emptyBody' => 'Ask Folio something below. Add a class, student or file with + so it knows what you mean.',
			'folio.thread.sending' => 'Sending…',
			'folio.thread.stoppedMine' => 'Stopped. Folio won’t answer this one.',
			'folio.thread.tryAgain' => 'Try again',
			'folio.thread.copy' => 'Copy',
			'folio.thread.copied' => 'Copied',
			'folio.thread.source' => ({required Object label}) => 'Source: ${label}',
			'folio.thread.sourceOpen' => ({required Object label}) => 'Source: ${label}. Show the document',
			'folio.thread.hideSteps' => 'Hide how Folio did it',
			'folio.thread.showSteps' => 'Show how Folio did it',
			'folio.thread.stepsHeader' => ({required Object steps}) => 'How Folio did it · ${steps}',
			'folio.thread.steps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} step', other: '${n} steps', ), 
			'folio.thread.readingNote' => 'Folio is reading your message',
			'folio.thread.stoppedNote' => 'Stopped. Folio may still finish this in the background; reopen the chat to see it.',
			'folio.thread.cutOffNote' => 'The connection dropped before Folio finished. Reopen the chat in a moment to see the full reply.',
			'folio.thread.failed' => 'Folio couldn\'t finish this reply. Please ask again.',
			'folioVoice.examples.test.gloss' => 'Make an electricity test for tomorrow',
			'folioVoice.examples.test.what' => 'Folio picks questions from your banks, sets the due date and reads the test back: class, questions, marks, due date and who is told. It is released only when you say “haan”.',
			'folioVoice.examples.attendance.gloss' => 'Take attendance, everyone is here',
			'folioVoice.examples.attendance.what' => 'Folio matches the names to your class list, reads back who is present and absent, and saves it only when you say “haan”.',
			'folioVoice.examples.remind.gloss' => 'Remind everyone who hasn’t handed in',
			'folioVoice.examples.remind.what' => 'Folio finds who hasn’t handed in the latest assignment, reads back the names and the message, and sends it only when you say “haan”.',
			'folioVoice.examples.report.gloss' => 'How is my class doing?',
			'folioVoice.examples.report.what' => 'Read only. Folio speaks the averages, the weakest chapter and missed work from Reports. Nothing changes, so there is nothing to confirm.',
			'folioVoice.examples.doubts.gloss' => 'Where are students getting stuck?',
			'folioVoice.examples.doubts.what' => 'Read only. Folio speaks back where students are stuck, from Doubts, with a button to open them.',
			_ => null,
		} ?? switch (path) {
			'folioVoice.intro.title' => 'Talk to Folio in Hindi, Hinglish or English',
			'folioVoice.intro.body' => 'Say what you need: set a test, take attendance, remind students who haven’t handed in, or ask how a class is doing. Your words appear here as Folio hears them, and Folio’s answers under them.',
			'folioVoice.intro.ifYouSay' => 'If you say',
			'folioVoice.intro.changes' => 'Changes something',
			'folioVoice.intro.readOnly' => 'Read only',
			'folioVoice.intro.explains' => 'This explains what Folio will do. Tap the mic and say it; nothing has been done yet.',
			'folioVoice.intro.trySaying' => 'Try saying',
			'folioVoice.mic.tipEnd' => 'End',
			'folioVoice.mic.tipTalk' => 'Talk',
			'folioVoice.mic.labelEnd' => 'End the conversation with Folio',
			'folioVoice.mic.labelTalk' => 'Talk to Folio',
			'folioVoice.page.title' => 'Talk to Folio',
			'folioVoice.page.back' => 'Back to the Folio chat',
			'folioVoice.page.typeInstead' => 'Type instead',
			'folioVoice.page.languageToast' => ({required Object language}) => 'Folio will answer in ${language} when you speak it. You can mix languages too.',
			'folioVoice.page.languageLabel' => ({required Object language}) => 'Folio answers in ${language}. Change language',
			'folioVoice.page.chatTitle' => 'Talking to Folio',
			'folioVoice.page.mixed' => 'Mixed',
			'folioVoice.readback.rows.change' => 'What',
			'folioVoice.readback.rows.changeHint' => 'The change, in one line: a test, attendance, a reminder',
			'folioVoice.readback.rows.classroom' => 'Class',
			'folioVoice.readback.rows.classroomHint' => 'Which class, and how many students',
			'folioVoice.readback.rows.due' => 'When',
			'folioVoice.readback.rows.dueHint' => 'The due date or the time',
			'folioVoice.readback.rows.told' => 'Who is told',
			'folioVoice.readback.rows.toldHint' => 'Students notified, if anyone',
			'folioVoice.readback.pill.none' => 'Nothing to confirm yet',
			'folioVoice.readback.pill.waiting' => 'Waiting for your yes',
			'folioVoice.readback.pill.confirmed' => 'Confirmed',
			'folioVoice.readback.pill.cancelled' => 'Cancelled',
			'folioVoice.readback.titleLive' => 'Folio will do this once you say yes',
			'folioVoice.readback.titleIdle' => 'Before any change, Folio reads it back',
			'folioVoice.readback.yes' => 'Haan, go ahead',
			'folioVoice.readback.cancel' => 'Cancel',
			'folioVoice.readback.orSay' => 'Or say “haan” or “nahi”',
			'folioVoice.readback.note' => 'Nothing changes until you say yes. Questions that only read, like how a class is doing, get an answer and no card.',
			'folioVoice.readback.view' => 'View what Folio made',
			'folioVoice.readback.viewTitle' => 'What Folio made',
			'folioVoice.readback.viewSub' => 'Look it over. Nothing is saved until you say yes.',
			'folioVoice.side.responseTitle' => 'Response time',
			'folioVoice.side.responseSub' => 'From when you stop speaking to Folio’s first word.',
			'folioVoice.side.lastTurn' => 'Last turn',
			'folioVoice.side.median' => 'Median',
			'folioVoice.side.bars' => 'A bar for each turn appears here.',
			'folioVoice.side.didTitle' => 'What Folio did',
			'folioVoice.side.didSub' => 'Every step Folio took, as it happened.',
			'folioVoice.side.stepsEmptyTitle' => 'Steps appear here as Folio works.',
			'folioVoice.side.stepsEmptyBody' => 'Each step shows its time. Changes wait for your yes.',
			'folioVoice.side.foot' => 'Changes wait for your yes. Folio only sees your classes and banks.',
			'folioVoice.stage.unavailable' => 'Folio can\'t listen right now: the Folio service didn\'t answer. Try again in a moment, or type to Folio in the chat.',
			'folioVoice.stage.noMic' => 'Folio needs your microphone. Allow it in the browser’s address bar, then tap the mic again.',
			'folioVoice.stage.unsupported' => 'Talking to Folio works in Chrome on a computer for now. On this device, type to Folio in the chat.',
			'folioVoice.stage.hint.interrupted' => 'Stopped. Folio is listening.',
			'folioVoice.stage.hint.idle' => 'Tap to talk. Speak over Folio any time to stop it.',
			'folioVoice.stage.hint.connecting' => 'Connecting to Folio…',
			'folioVoice.stage.hint.listening' => 'Listening. Tap the mic to end.',
			'folioVoice.stage.hint.speaking' => 'Folio is answering. Speak to interrupt.',
			'folioVoice.stage.hint.workingPractice' => 'Folio is building your practice set. It takes about half a minute; keep the call open.',
			'folioVoice.stage.hint.working' => 'Folio is working on it. It takes about half a minute; keep the call open.',
			'folioVoice.stage.head.waiting' => 'Waiting for the Folio service',
			'folioVoice.stage.head.idle' => 'Tap the mic to talk',
			'folioVoice.stage.head.connecting' => 'Connecting…',
			'folioVoice.stage.head.listening' => 'Listening',
			'folioVoice.stage.head.speaking' => 'Speaking',
			'folioVoice.stage.head.working' => 'Working…',
			'folioVoice.stage.you' => 'You',
			'home.doubts.overline' => 'Doubts from Doodle',
			'home.doubts.empty' => 'When Doodle can\'t settle a student\'s question with hints, the doubt comes to you here.',
			'home.doubts.open' => 'Open Doubts',
			'home.doubts.faceLabel' => ({required Object name}) => 'Open ${name}\'s doubts',
			'home.doubts.headline.none' => 'No open doubts',
			'home.doubts.headline.fromStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} open doubt from your students', other: '${n} open doubts from your students', ), 
			'home.doubts.headline.whoName' => ({required Object name}) => '${name}',
			'home.doubts.headline.whoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student', other: '${n} students', ), 
			'home.doubts.headline.inClass' => ({required Object who, required Object className}) => '${who} in ${className}',
			'home.doubts.headline.hasOne' => ({required Object who}) => '${who} has a doubt',
			'home.doubts.headline.hasMany' => ({required Object who}) => '${who} have doubts',
			'home.doubts.headline.askedQ' => ({required Object who, required Object q}) => '${who} asked about Q${q}',
			'home.doubts.headline.askedTitle' => ({required Object who, required Object title}) => '${who} asked about ${title}',
			'home.doubts.headline.sameQuestion' => 'the same question',
			'home.doubts.meter.total' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} open doubt', other: '${n} open doubts', ), 
			'home.doubts.meter.onTitle' => ({required Object total, required Object title}) => '${total}, on ${title}',
			'home.doubts.meter.fromClass' => ({required Object n, required Object total, required Object className}) => '${n} of ${total} are from ${className}',
			'home.doubts.meter.onPlace' => ({required Object n, required Object total, required Object place}) => '${n} of ${total} are on ${place}',
			'home.firstClass.overline' => 'Getting started',
			'home.firstClass.title' => 'Start with your first class.',
			'home.firstClass.body' => 'Create a class and share its join code. Once your students hand work in, today\'s marking, tomorrow\'s timetable and who needs a hand all show up here.',
			'home.firstClass.button' => 'Create a class',
			'home.folio.questionTonight' => 'What should we make tonight?',
			'home.folio.questionToday' => 'What should we make today?',
			'home.folio.open' => 'Open Folio',
			'home.folio.ask' => ({required Object label}) => 'Ask Folio: ${label}',
			'home.folio.hint' => 'Ask, or attach a student, paper or file',
			'home.folio.send' => 'Send to Folio',
			'home.folio.suggest.recap' => ({required Object chapter}) => 'A 10-minute recap on ${chapter}',
			'home.folio.suggest.recapFor' => ({required Object chapter, required Object className}) => 'A 10-minute recap on ${chapter} for ${className}',
			'home.folio.suggest.feedback' => ({required Object title}) => 'Feedback drafts for ${title}',
			'home.folio.suggest.warmUp' => ({required Object title}) => 'A warm-up quiz for ${title}',
			'home.folio.suggest.reportCard' => ({required Object name}) => 'Report card for ${name}',
			'home.folio.suggest.defaults.0' => 'A 10-question practice set',
			'home.folio.suggest.defaults.1' => 'A unit test from my banks',
			'home.folio.suggest.defaults.2' => 'Report cards for a class',
			'home.format.about.minutes' => ({required Object n}) => 'about ${n} min',
			'home.format.about.hours' => ({required Object h}) => 'about ${h} h',
			'home.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'about ${h} h ${m} min',
			'home.format.duration.minutes' => ({required Object m}) => '${m}m',
			'home.format.duration.hours' => ({required Object h}) => '${h}h',
			'home.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h}h ${m}m',
			'home.givenBack.overline' => 'Given back this week',
			'home.givenBack.none' => 'Objective answers are marked for you as they come in. The time adds up here.',
			'home.givenBack.evening' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'One whole evening, from ${n} answer marked for you.', other: 'One whole evening, from ${n} answers marked for you.', ), 
			'home.givenBack.from' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'From ${n} answer marked for you.', other: 'From ${n} answers marked for you.', ), 
			'home.givenBack.chart' => ({required Object summary}) => 'Answers marked for you each day: ${summary}',
			'home.givenBack.today' => 'Today',
			'home.givenBack.todayLower' => 'today',
			'home.givenBack.tip' => ({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${day} · ${n} answer marked for you', other: '${day} · ${n} answers marked for you', ), 
			'home.givenBack.letters.0' => 'M',
			'home.givenBack.letters.1' => 'T',
			'home.givenBack.letters.2' => 'W',
			'home.givenBack.letters.3' => 'T',
			'home.givenBack.letters.4' => 'F',
			'home.givenBack.letters.5' => 'S',
			'home.givenBack.letters.6' => 'S',
			'home.greeting.morning' => 'Morning',
			'home.greeting.afternoon' => 'Afternoon',
			'home.greeting.evening' => 'Evening',
			'home.greeting.named' => ({required Object part, required Object name}) => '${part}, ${name}.',
			'home.greeting.plain' => ({required Object part}) => '${part}.',
			'home.greeting.deskSetup.lead' => 'Let\'s',
			'home.greeting.deskSetup.marked' => 'get you set up.',
			'home.greeting.deskClear.lead' => 'The desk',
			'home.greeting.deskClear.marked' => 'is clear.',
			'home.greeting.deskBusy.lead' => 'Let\'s',
			'home.greeting.deskBusy.marked' => 'clear the desk.',
			'home.nextUp.overline' => 'Up next',
			'home.nextUp.overlineAbout' => ({required Object about}) => 'Up next · ${about}',
			'home.nextUp.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Mark ${n} written answer', other: 'Mark ${n} written answers', ), 
			'home.nextUp.markHandIns' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Mark ${n} hand-in', other: 'Mark ${n} hand-ins', ), 
			'home.nextUp.waiting' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} hand-in is waiting for you.', other: '${n} hand-ins are waiting for you.', ), 
			'home.nextUp.start' => 'Start marking',
			'home.nextUp.later' => 'Later',
			'home.nextUp.nothingTitle' => 'Nothing to mark.',
			'home.nextUp.nothingBody' => 'Every hand-in that\'s due has been marked. New ones land here once they\'re due.',
			'home.nextUp.setNew' => 'Set new work',
			'home.page.loading' => 'Getting your day ready…',
			'home.page.loadFailed' => 'Couldn\'t load your day. Check your connection and try again.',
			'home.page.later' => 'Moved to later. It\'s back next time you open Today.',
			'home.progress.nothingTitle' => 'Nothing on today',
			'home.progress.nothingLine' => 'No marking or classes waiting. The evening is yours.',
			'home.progress.doneToday' => ({required Object done, required Object total}) => '${done} of ${total} done today',
			'home.progress.allDone' => 'Nothing else is waiting. The evening is yours.',
			'home.progress.thenEvening' => ({required Object left}) => '${left} Then the evening is yours.',
			'home.progress.left.fewMinutes' => 'Only a few minutes left.',
			'home.progress.left.minutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'About ${n} minute left.', other: 'About ${n} minutes left.', ), 
			'home.progress.left.hours' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'About ${n} hour left.', other: 'About ${n} hours left.', ), 
			'home.progress.left.hoursMinutes' => ({required Object h, required Object m}) => 'About ${h} h ${m} min left.',
			'home.tomorrow.overline' => ({required Object date}) => 'Tomorrow · ${date}',
			'home.tomorrow.empty' => 'Nothing on the timetable. Add a session from a class when you plan one.',
			'home.tomorrow.openClasses' => 'Open classes',
			'home.tomorrow.more' => ({required Object n}) => '${n} more in Classes',
			'home.tomorrow.rowLabel' => ({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. Open the class',
			'home.tomorrow.rowLabelReady' => ({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} ready. Open the class',
			'home.tomorrow.headline.none' => 'No classes tomorrow',
			'home.tomorrow.headline.allReady' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} class, ready', other: '${n} classes, all ready', ), 
			'home.tomorrow.headline.toPrepare' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} class to prepare', other: '${n} classes to prepare', ), 
			'home.tomorrow.headline.someReady' => ({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} class, ${ready} ready', other: '${n} classes, ${ready} ready', ), 
			'landing.ais.overline' => 'Two AIs, one classroom',
			'landing.ais.title' => 'Folio works with the teacher. Doodle sits with the student.',
			'landing.ais.lede' => 'They never swap places. Folio drafts and the teacher decides. Doodle hints and the student works it out.',
			'landing.ais.folioTag' => 'Your sharp colleague in the staff room',
			'landing.ais.folioPoints.0' => 'Builds a paper from your question bank in minutes',
			'landing.ais.folioPoints.1' => 'Makes fresh variants of any question, with the changes marked',
			'landing.ais.folioPoints.2' => 'Drafts marks and feedback. You check, tweak and release',
			'landing.ais.folioPoints.3' => 'Writes report cards from the term’s real work',
			'landing.ais.doodleTag' => 'A patient older classmate, any time',
			'landing.ais.doodlePoints.0' => 'Gives a hint before it ever gives an answer',
			'landing.ais.doodlePoints.1' => 'Asks what you tried, and starts from what you got right',
			'landing.ais.doodlePoints.2' => 'Goes one step at a time, at your pace',
			'landing.ais.doodlePoints.3' => 'Explains in the language you think in',
			'landing.audience.teacher' => 'I\'m a teacher',
			'landing.audience.student' => 'I\'m a student',
			'landing.bento.banks.overline' => 'Question banks',
			'landing.bento.banks.title' => 'Every question you\'ve ever set, ready to reuse',
			'landing.bento.banks.body' => 'Sorted by class, chapter and difficulty. Search it, filter it, or let Folio pick a balanced set.',
			'landing.bento.banks.tags.0' => 'Ohm\'s law',
			'landing.bento.banks.tags.1' => 'Refraction',
			'landing.bento.banks.tags.2' => 'Lens formula',
			'landing.bento.banks.tags.3' => 'Electric power',
			'landing.bento.banks.tags.4' => 'Magnetism',
			'landing.bento.banks.tags.5' => 'Class 9',
			'landing.bento.banks.tags.6' => 'Class 10',
			'landing.bento.variants.overline' => 'Variants',
			'landing.bento.variants.title' => 'Same method, fresh numbers',
			'landing.bento.variants.body' => 'Only the values change, and they\'re always shown, so marking stays fair.',
			'landing.bento.variants.resistance' => 'Resistance',
			'landing.bento.variants.current' => 'Current',
			'landing.bento.marking.overline' => 'Marking',
			'landing.bento.marking.title' => 'Folio drafts. You decide.',
			'landing.bento.marking.body' => 'Feedback that starts with what went right.',
			'landing.bento.reports.overline' => 'Reports',
			'landing.bento.reports.title' => 'Report cards from real work',
			'landing.bento.reports.body' => 'Every mark, every comment, one click.',
			'landing.bento.plans.overline' => 'Attendance and plans',
			'landing.bento.plans.title' => 'Tomorrow, already sorted',
			'landing.bento.plans.topics.0' => 'Refraction, part 2',
			'landing.bento.plans.topics.1' => 'The lens formula',
			'landing.bento.plans.topics.2' => 'Unit test review',
			'landing.chats.folio.context' => 'Class 10 B · Physics',
			'landing.chats.folio.ask' => 'Make 3 variants of Q4 for tomorrow.',
			'landing.chats.folio.reply' => 'Done. I changed only the numbers, so the method stays the same.',
			'landing.chats.folio.keep' => 'Keep all three.',
			'landing.chats.folio.added' => 'Added to tomorrow\'s paper. That\'s 3 of 5 done.',
			'landing.chats.doodle.context' => 'Physics · Ohm\'s law',
			'landing.chats.doodle.stuck' => 'I don\'t get Q4.',
			'landing.chats.doodle.slow' => 'Let\'s take it slowly. Which two values does the question give you?',
			'landing.chats.doodle.values' => 'R = 12 Ω and I = 0.5 A',
			'landing.chats.doodle.formula' => 'Right, both of them. Now, which formula links V, I and R?',
			'landing.closing.title' => 'Give your evenings back.',
			'landing.closing.lede' => 'Set up your first class in a few minutes. Bring your own questions, or start with Folio.',
			'landing.closing.getStarted' => 'Get started',
			'landing.closing.signIn' => 'Sign in',
			'landing.desk.sheet.student' => 'Diya S. · Class 10 B',
			'landing.desk.sheet.test' => 'Unit test · Ohm\'s law',
			'landing.desk.sheet.q4' => 'Q4. ',
			'landing.desk.sheet.question' => ({required Object resistance, required Object current}) => 'A wire has resistance ${resistance} and carries ${current}. Find the voltage.',
			'landing.desk.progress.title' => '2 of 5 done today',
			'landing.desk.progress.line' => 'Then the evening is yours',
			'landing.desk.folio.line' => 'I made 3 variants of Q4 for 10 B. Keep, edit or discard?',
			'landing.desk.folio.chips.0' => 'Keep all',
			'landing.desk.folio.chips.1' => 'Edit',
			'landing.desk.folio.chips.2' => 'Discard',
			'landing.desk.doodle.withStudent' => 'with Kabir · Q4',
			'landing.desk.doodle.line' => 'What did you get for the current? Try I = V / R.',
			'landing.features.overline' => 'What it does',
			'landing.features.title' => 'Everything between the lesson and the report card.',
			'landing.footer.line' => 'Teaching is more than paperwork. Tarklo, read as तर्क लो: reason it out.',
			'landing.footer.madeFor' => 'Made for teachers and students',
			'landing.footer.productTitle' => 'Product',
			'landing.footer.folio' => 'Folio for teachers',
			'landing.footer.doodle' => 'Doodle for students',
			'landing.footer.features' => 'What it does',
			'landing.footer.how' => 'How it works',
			'landing.footer.comingSoon' => 'Coming soon',
			'landing.footer.company.title' => 'Company',
			'landing.footer.company.about' => 'About',
			'landing.footer.company.contact' => 'Contact',
			'landing.footer.company.careers' => 'Careers',
			'landing.footer.help.title' => 'Help',
			'landing.footer.help.helpCentre' => 'Help centre',
			'landing.footer.help.privacy' => 'Privacy policy',
			'landing.footer.help.terms' => 'Terms',
			'landing.hero.badge' => 'Meet Folio and Doodle',
			'landing.hero.eyebrow' => 'One classroom for teachers and students',
			'landing.hero.headlineLead' => 'Teaching is more than ',
			'landing.hero.headlineMark' => 'paperwork.',
			'landing.hero.headlineTail' => '',
			'landing.hero.lede' => 'Tarklo makes the papers, drafts the marking and writes the reports, so teachers get their evenings back. Students get a patient tutor that helps them reason it out, one step at a time.',
			'landing.hero.getStarted' => 'Get started',
			'landing.hero.seeHow' => 'See how it works',
			'landing.hero.claims.0' => 'Free to start',
			'landing.hero.claims.1' => 'English, हिन्दी, मराठी, தமிழ்',
			'landing.hero.claims.2' => 'Web, Android and iOS',
			'landing.how.overline' => 'How it works',
			'landing.how.title' => 'Make it. Mark it. Watch them grow.',
			'landing.how.steps.0.title' => 'Make',
			'landing.how.steps.0.body' => 'Pick questions from your bank or ask Folio. Variants keep every student honest without extra work.',
			'landing.how.steps.1.title' => 'Mark',
			'landing.how.steps.1.body' => 'Students submit on paper or on screen. Folio drafts marks and feedback; you check and release.',
			'landing.how.steps.2.title' => 'Grow',
			'landing.how.steps.2.body' => 'Doodle picks up where each student got stuck, and you see who needs you before the next class.',
			'landing.marquee.jobs.0' => 'Question papers',
			'landing.marquee.jobs.1' => 'Fresh variants',
			'landing.marquee.jobs.2' => 'Marking and feedback',
			'landing.marquee.jobs.3' => 'Report cards',
			'landing.marquee.jobs.4' => 'Attendance',
			'landing.marquee.jobs.5' => 'Lesson plans',
			'landing.marquee.jobs.6' => 'Question banks',
			'landing.marquee.jobs.7' => 'One-to-one tutoring',
			'landing.nav.sections.ais' => 'Folio and Doodle',
			'landing.nav.sections.how' => 'How it works',
			'landing.nav.sections.features' => 'What it does',
			'landing.nav.sections.students' => 'For students',
			'landing.nav.getStarted' => 'Get started',
			'landing.nav.signIn' => 'Sign in',
			'landing.nav.openMenu' => 'Open menu',
			'landing.nav.closeMenu' => 'Close menu',
			'landing.nav.home' => 'Tarklo home',
			'landing.nav.language' => 'Language',
			'landing.studentDemo.place' => 'Physics · Question 4 of 10',
			'landing.studentDemo.time' => 'About 3 min',
			'landing.studentDemo.question' => ({required Object resistance, required Object current}) => 'A wire has resistance ${resistance} and carries ${current}. What is the voltage across it?',
			'landing.studentDemo.reply.right' => 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.',
			'landing.studentDemo.reply.close' => 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.',
			'landing.studentDemo.reply.miss' => 'Not quite. Which formula links V, I and R?',
			'landing.students.overline' => 'For students',
			'landing.students.title' => 'One question at a time. No red badges.',
			'landing.students.lede' => 'Student screens stay calm on purpose. Tap an answer to see how Doodle responds.',
			'landing.students.points.0' => 'One task per screen, with how long it takes',
			'landing.students.points.1' => 'Feedback starts with what went right',
			'landing.students.points.2' => '“Due Thursday”, never “overdue”',
			'papers.common.tryAgain' => 'Try again',
			'papers.common.dismiss' => 'Dismiss',
			'papers.common.cancel' => 'Cancel',
			'papers.counts.papers' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} paper', other: '${value} papers', ), 
			'papers.counts.drafts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} draft', other: '${value} drafts', ), 
			'papers.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} question', other: '${value} questions', ), 
			'papers.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} mark', other: '${value} marks', ), 
			'papers.counts.parts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} part', other: '${n} parts', ), 
			'papers.detail.pick' => 'Pick a paper to see it here.',
			'papers.detail.opening' => 'Opening the paper…',
			'papers.detail.give' => 'Give to a class',
			'papers.detail.delete' => 'Delete paper',
			'papers.detail.options' => 'Paper options',
			'papers.detail.download' => 'Download PDF',
			'papers.detail.preparing' => 'Preparing PDF…',
			'papers.detail.downloaded' => 'Downloaded',
			'papers.drawer.title' => 'Add questions',
			'papers.drawer.banks' => 'Question banks',
			'papers.drawer.past' => 'Past assignments',
			'papers.drawer.search' => 'Search questions',
			'papers.drawer.anyDifficulty' => 'Any difficulty',
			'papers.drawer.addN' => ({required Object questions, required Object marks}) => 'Add ${questions} · ${marks}',
			'papers.drawer.loadingBanks' => 'Loading your banks…',
			'papers.drawer.bankEmptyTitle' => 'No question banks yet.',
			'papers.drawer.bankEmptyBody' => 'Make a bank and add questions to it, then pick them here.',
			'papers.drawer.openBanks' => 'Open question banks',
			'papers.drawer.allBanks' => 'All banks',
			'papers.drawer.allAssignments' => 'All assignments',
			'papers.drawer.allTypes' => 'All types',
			'papers.drawer.loadingPast' => 'Loading past assignments…',
			'papers.drawer.pastEmptyTitle' => 'No past assignments yet.',
			'papers.drawer.pastEmptyBody' => 'Assignments show here once their due date has passed, with how many got each question right.',
			'papers.drawer.noMatch' => 'No questions match.',
			'papers.drawer.noAnswers' => 'No answers yet',
			'papers.drawer.gotRight' => ({required Object pct}) => '${pct} got it right',
			'papers.drawer.gone' => 'no longer in your banks',
			'papers.drawer.used' => 'already in this paper',
			'papers.errors.checkConnection' => 'Check your connection and try again.',
			'papers.errors.loadPapers' => 'Couldn\'t load your papers.',
			'papers.errors.openPaper' => 'Couldn\'t open this paper.',
			'papers.errors.createPaper' => 'Couldn\'t create the paper.',
			'papers.errors.deletePaper' => 'Couldn\'t delete the paper.',
			'papers.errors.saveChange' => 'Couldn\'t save that change.',
			'papers.errors.makeSetB' => 'Couldn\'t make Set B.',
			'papers.errors.gone' => 'This paper isn\'t here any more. It may have been deleted.',
			'papers.errors.pdf' => 'Couldn\'t make the PDF. Try again.',
			'papers.errors.markReady' => 'The PDF is saved, but the paper couldn\'t be marked ready. Check your connection and try again.',
			'papers.errors.loadBanks' => 'Couldn\'t load your question banks. Check your connection and try again.',
			'papers.errors.loadPast' => 'Couldn\'t load past assignments. Check your connection and try again.',
			'papers.folio.draftLine' => ({required Object marks}) => 'Want me to draft this paper? I\'ll pick questions from your banks to fit ${marks} marks, with a mix of easy, medium and hard.',
			'papers.folio.draftNotConnected' => 'Folio isn\'t connected yet. This will work once the Folio service is live.',
			'papers.folio.setBReady' => 'Set B is ready: the same questions and marks, with every option list in a new order. The answer key follows.',
			'papers.folio.setBNotConnected' => 'Changing the numbers in Set B needs Folio, which isn\'t connected yet. This will work once the Folio service is live.',
			'papers.folio.setBOffer' => 'Want a second set so neighbours get different papers? I\'ll reshuffle options and change the numbers.',
			'papers.folio.draftButton' => 'Draft with Folio',
			'papers.folio.setBButton' => 'Make Set B',
			'papers.folio.makingSetB' => 'Making Set B…',
			'papers.form.title' => 'New paper',
			'papers.form.lead' => 'Set the basics. You can change anything later.',
			'papers.form.titleLabel' => 'Title',
			'papers.form.titleHint' => 'Monthly test · November',
			'papers.form.classLabel' => 'Class',
			'papers.form.time' => 'Time (min)',
			'papers.form.marks' => 'Total marks',
			'papers.form.folioTitle' => 'Let Folio draft it',
			'papers.form.folioBody' => 'Folio picks questions from your banks to fit the marks, with a mix of easy, medium and hard.',
			'papers.form.create' => 'Create paper',
			'papers.form.creating' => 'Creating…',
			'papers.form.titleMissing' => 'Give the paper a title.',
			'papers.form.minutesInvalid' => 'Enter the time in minutes, up to 600.',
			'papers.form.marksInvalid' => 'Enter the total marks, up to 1000.',
			'papers.labels.type.mcq' => 'MCQ',
			'papers.labels.type.msq' => 'MSQ',
			'papers.labels.type.nat' => 'Numerical',
			'papers.labels.type.subjective' => 'Written',
			'papers.labels.type.fillBlank' => 'Blanks',
			'papers.labels.type.match' => 'Match',
			'papers.labels.type.ordering' => 'Ordering',
			'papers.labels.type.group' => 'Group',
			'papers.labels.difficulty.easy' => 'Easy',
			'papers.labels.difficulty.medium' => 'Medium',
			'papers.labels.difficulty.hard' => 'Hard',
			'papers.list.all' => 'All',
			'papers.list.drafts' => 'Drafts',
			'papers.list.ready' => 'Ready',
			'papers.list.empty' => 'No papers here yet.',
			'papers.list.group' => 'Papers',
			'papers.list.statusReady' => 'Ready',
			'papers.list.statusDraft' => 'Draft',
			'papers.meter.adds' => 'Marks add up',
			'papers.meter.over' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark over', other: '${n} marks over', ), 
			'papers.meter.toGo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark to go', other: '${n} marks to go', ), 
			'papers.meter.ofTotal' => ({required Object total, required Object target}) => '${total} of ${target} marks',
			'papers.meter.semantic' => ({required Object total, required Object target, required Object easy, required Object medium, required Object hard}) => '${total} of ${target} marks. ${easy} easy, ${medium} medium, ${hard} hard.',
			'papers.meter.easy' => ({required Object value}) => '${value} easy',
			'papers.meter.medium' => ({required Object value}) => '${value} medium',
			'papers.meter.hard' => ({required Object value}) => '${value} hard',
			'papers.meter.none' => 'No questions yet',
			'papers.meter.toAnswer' => ({required Object about}) => '${about} to answer',
			'papers.page.overline' => 'Papers',
			'papers.page.title' => 'Question papers',
			'papers.page.newPaper' => 'New paper',
			'papers.page.loading' => 'Loading your papers…',
			'papers.page.emptyTitle' => 'No papers yet.',
			'papers.page.emptyBody' => 'Set the title, class and marks, then add questions from your banks or past assignments.',
			'papers.page.created' => ({required Object title}) => '${title} created',
			'papers.page.deleted' => 'Paper deleted',
			'papers.page.removed' => 'Question removed',
			'papers.page.saved' => ({required Object file}) => '${file} saved',
			'papers.page.savedWithKey' => ({required Object file}) => '${file} saved with the answer key',
			'papers.page.added' => ({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question added to ${section}', other: '${n} questions added to ${section}', ), 
			'papers.page.deleteTitle' => 'Delete this paper?',
			'papers.page.deleteBody' => ({required Object title}) => '${title} and its sections will be deleted. The questions stay in your banks.',
			'papers.page.deleteConfirm' => 'Delete paper',
			'papers.preview.setA' => 'Set A',
			'papers.preview.setB' => 'Set B',
			'papers.preview.label' => 'Preview',
			'papers.preview.answerKey' => 'Answer key',
			'papers.preview.empty' => 'Questions you add appear here.',
			'papers.sections.empty' => 'No questions in this section yet.',
			'papers.sections.add' => 'Add from banks or past assignments',
			'papers.sections.rename' => ({required Object name}) => 'Rename ${name}',
			'papers.sections.nameMissing' => 'Give the section a name.',
			'papers.sections.nameHint' => 'Section A',
			'papers.sections.noteHint' => 'Objective questions',
			'papers.sections.save' => 'Save section',
			'papers.sections.up' => 'Move up',
			'papers.sections.down' => 'Move down',
			'papers.sections.remove' => 'Remove',
			'papers.time.min' => ({required Object n}) => '${n} min',
			'papers.time.hours' => ({required Object h}) => '${h} h',
			'papers.time.hoursMinutes' => ({required Object h, required Object m}) => '${h} h ${m} min',
			'papers.time.aboutMin' => ({required Object n}) => 'about ${n} min',
			'papers.time.aboutHours' => ({required Object h}) => 'about ${h} h',
			'papers.time.aboutHoursMinutes' => ({required Object h, required Object m}) => 'about ${h} h ${m} min',
			'papers.time.ago.now' => 'Just now',
			'papers.time.ago.minutes' => ({required Object n}) => '${n} min ago',
			'papers.time.ago.hours' => ({required Object n}) => '${n} h ago',
			'papers.time.ago.today' => 'Today',
			'papers.time.ago.tomorrow' => 'Tomorrow',
			'papers.time.ago.yesterday' => 'Yesterday',
			'papers.time.edited.now' => 'edited just now',
			'papers.time.edited.yesterday' => 'edited yesterday',
			'papers.time.edited.when' => ({required Object when}) => 'edited ${when}',
			'reports.assignments.title' => 'Assignments',
			'reports.assignments.sub' => 'Newest first',
			'reports.assignments.empty' => 'No assignments yet',
			'reports.assignments.colAssignment' => 'Assignment',
			'reports.assignments.colScore' => 'Score',
			'reports.assignments.colAgainst' => 'Against class',
			'reports.assignments.colHandedIn' => 'Handed in',
			'reports.assignments.notMarked' => 'Not marked',
			'reports.assignments.noScore' => 'No score',
			'reports.assignments.classPct' => ({required Object pct}) => 'class ${pct}',
			'reports.chapters.title' => 'By chapter',
			'reports.chapters.sub' => 'Average score. Click one to ask Folio about it.',
			'reports.chapters.emptyTitle' => 'No chapters yet',
			'reports.chapters.emptyBody' => 'Chapters fill in as answers are marked.',
			'reports.chapters.ask' => ({required Object name}) => 'Ask Folio about ${name}',
			'reports.chapters.paler' => 'Paler bars are under 60%.',
			'reports.chapters.tip' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${name}: ${pct} over ${n} answer', other: '${name}: ${pct} over ${n} answers', ), 
			'reports.chapters.rowLabel' => ({required Object name, required Object pct}) => '${name}, ${pct}. Ask Folio about it',
			'reports.chapters.studentSub' => ({required Object name}) => 'Bar: ${name}. Line: the class.',
			'reports.chapters.studentTip' => ({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (class ${classPct})',
			'reports.csv.title' => 'Tarklo report',
			'reports.csv.period' => 'Period',
			'reports.csv.range' => ({required Object from, required Object to}) => '${from} to ${to}',
			'reports.csv.summary' => 'Summary',
			'reports.csv.measure' => 'Measure',
			'reports.csv.value' => 'Value',
			'reports.csv.change' => 'Change vs last month (pts)',
			'reports.csv.average' => 'Average (%)',
			'reports.csv.onTimeRate' => 'Handed in on time (%)',
			'reports.csv.answersMarked' => 'Answers marked',
			'reports.csv.autoMarked' => 'Marked automatically',
			'reports.csv.toWatch' => 'Students to watch',
			'reports.csv.weekly' => 'Weekly average (%)',
			'reports.csv.weekStarting' => 'Week starting',
			'reports.csv.chapters' => 'Chapters',
			'reports.csv.chapter' => 'Chapter',
			'reports.csv.answers' => 'Answers',
			'reports.csv.byType' => 'Average by question type',
			'reports.csv.type' => 'Type',
			'reports.csv.latestTest' => 'Latest test',
			'reports.csv.score' => 'Score (%)',
			'reports.csv.needLook' => 'Students who need a look',
			'reports.csv.student' => 'Student',
			'reports.csv.className' => 'Class',
			'reports.csv.pointsDown' => 'Points down',
			'reports.csv.trend' => 'Trend (%)',
			'reports.csv.weakestChapter' => 'Weakest chapter',
			'reports.csv.rollNo' => 'Roll no',
			'reports.csv.classAverage' => 'Class average (%)',
			'reports.csv.handedIn' => 'Handed in',
			'reports.csv.onTime' => 'On time',
			'reports.csv.late' => 'Late',
			'reports.csv.missing' => 'Missing',
			'reports.csv.standing' => 'Standing',
			'reports.csv.standingOf' => ({required Object rank, required Object total}) => '${rank} of ${total}',
			'reports.csv.work' => 'Work',
			'reports.csv.assignment' => 'Assignment',
			'reports.csv.due' => 'Due',
			'reports.csv.status' => 'Status',
			'reports.csv.lostByType' => 'Marks lost by question type',
			'reports.csv.lost' => 'Lost',
			'reports.csv.possible' => 'Possible',
			'reports.empty.title' => 'Reports fill in once marks are released',
			'reports.empty.body' => ({required Object period}) => 'Nothing has been marked ${period}. Release marks from an assignment, or look further back.',
			'reports.empty.bodyIn' => ({required Object className, required Object period}) => 'Nothing has been marked in ${className} ${period}. Release marks from an assignment, or look further back.',
			'reports.empty.showSixMonths' => 'Show the last 6 months',
			'reports.errors.classes' => 'Couldn\'t load your classes. Check your connection and try again.',
			'reports.errors.overview' => 'Couldn\'t load the report. Check your connection and try again.',
			_ => null,
		} ?? switch (path) {
			'reports.errors.student' => 'Couldn\'t load this student\'s report. Check your connection and try again.',
			'reports.errors.rosters' => 'Couldn\'t load your students. Check your connection and try again.',
			'reports.errors.studentNotFound' => 'Couldn\'t find that student in your classes.',
			'reports.errors.reportCards' => 'Couldn\'t make the report cards. Check your connection and try again.',
			'reports.errors.file' => 'Couldn\'t save the file. Try again in a moment.',
			'reports.errors.noStudents' => ({required Object className}) => 'No students in ${className} yet.',
			'reports.export.export' => 'Export',
			'reports.export.exporting' => 'Exporting…',
			'reports.export.reportAsPdf' => 'Report as PDF',
			'reports.export.marksSheet' => 'Marks as a spreadsheet',
			'reports.export.cardAsPdf' => 'Report card as PDF',
			'reports.export.cardForEach' => 'Report card for each student',
			'reports.export.pickClass' => 'Pick a class',
			'reports.export.tryAgain' => 'Try again',
			'reports.export.close' => 'Close',
			'reports.export.cancel' => 'Cancel',
			'reports.export.whichClass' => 'Report cards for which class?',
			'reports.export.oneClassAtATime' => 'Report cards are made one class at a time, a page for each student.',
			'reports.export.making' => ({required Object className}) => 'Making report cards for ${className}',
			'reports.export.finding' => ({required Object className}) => 'Finding the students in ${className}…',
			'reports.export.progress' => ({required Object done, required Object total}) => '${done} of ${total}',
			'reports.export.savedCards' => ({required Object className, required Object file}) => 'Report cards for ${className} saved as ${file}',
			'reports.export.saved' => ({required Object file}) => 'Saved ${file}',
			'reports.filters.classes' => 'Classes',
			'reports.filters.oneStudent' => 'One student',
			'reports.filters.allClasses' => 'All classes',
			'reports.folio.action' => 'Make a practice set',
			'reports.folio.asking' => 'Asking Folio…',
			'reports.folio.weakest' => 'Weakest chapter',
			'reports.folio.focusOverline' => ({required Object name}) => 'Folio · ${name}',
			'reports.folio.focusAll' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${name} averages ${pct} over ${n} answer. Folio can make a short practice set on it, easiest questions first.', other: '${name} averages ${pct} over ${n} answers. Folio can make a short practice set on it, easiest questions first.', ), 
			'reports.folio.focusIn' => ({required num n, required Object name, required Object pct, required Object className}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${name} averages ${pct} over ${n} answer in ${className}. Folio can make a short practice set on it, easiest questions first.', other: '${name} averages ${pct} over ${n} answers in ${className}. Folio can make a short practice set on it, easiest questions first.', ), 
			'reports.folio.weakAll' => ({required Object name, required Object pct}) => 'Across your classes, ${name} is the weakest chapter at ${pct}. Folio can make a short practice set on it before the next test.',
			'reports.folio.weakAllIn' => ({required Object name, required Object pct, required Object className}) => 'Across your classes, ${name} is the weakest chapter at ${pct} (${className}). Folio can make a short practice set on it before the next test.',
			'reports.folio.weakIn' => ({required Object className, required Object name, required Object pct}) => 'In ${className}, ${name} is the weakest chapter at ${pct}. Folio can make a short practice set on it before the next test.',
			'reports.folio.none' => 'No chapter stands out yet. Once more answers are marked, the one to revisit shows here.',
			'reports.folio.studentRead' => ({required Object name}) => 'Folio\'s read on ${name}',
			'reports.folio.studentBody' => ({required Object name}) => 'Folio\'s read on ${name} goes here: what\'s going well, the chapter to work on, and a practice set to match.',
			'reports.folio.reading' => ({required Object name}) => 'Folio is reading ${name}\'s report…',
			'reports.folio.nextStep' => ({required Object text}) => 'Next: ${text}',
			'reports.folio.openChat' => 'Open in Folio',
			'reports.folio.unavailable' => 'Folio couldn\'t answer just now. Try again in a minute.',
			'reports.folio.failed' => 'That didn\'t work. Try again.',
			'reports.folio.retry' => 'Try again',
			'reports.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'reports.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'reports.format.due.closedYesterday' => 'Closed yesterday',
			'reports.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'reports.format.due.on' => ({required Object date}) => 'Due ${date}',
			'reports.header.overline' => 'Reports',
			'reports.header.titleClasses' => 'How your classes are doing',
			'reports.header.titleStudent' => ({required Object name}) => 'How ${name} is doing',
			'reports.header.thisStudent' => 'This student',
			'reports.header.roll' => ({required Object no}) => 'roll ${no}',
			'reports.header.summaryAll' => ({required Object classes, required Object students}) => '${classes}, ${students}',
			'reports.header.summaryOne' => ({required Object className, required Object students}) => '${className} · ${students}',
			'reports.header.classCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} class', other: '${n} classes', ), 
			'reports.header.studentCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student', other: '${n} students', ), 
			'reports.kpi.average' => 'Average',
			'reports.kpi.classAverage' => 'Class average',
			'reports.kpi.onTime' => 'Handed in on time',
			'reports.kpi.answersMarked' => 'Answers marked',
			'reports.kpi.toWatch' => 'Students to watch',
			'reports.kpi.autoMarked' => ({required Object count}) => '${count} marked for you automatically',
			'reports.kpi.keepingUp' => 'Everyone is keeping up',
			'reports.kpi.watchRule' => '10+ points below class, or dropping',
			'reports.kpi.noEarlier' => 'No earlier marks to compare',
			'reports.kpi.noChange' => 'No change',
			'reports.kpi.noChangeNote' => ({required Object note}) => 'No change ${note}',
			'reports.kpi.vsLastMonth' => 'vs last month',
			'reports.kpi.points' => ({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${sign}${n} pt', other: '${sign}${n} pts', ), 
			'reports.labels.status.onTime' => 'On time',
			'reports.labels.status.late' => 'Late',
			'reports.labels.status.missing' => 'Missing',
			'reports.labels.status.none' => 'Not due yet',
			'reports.labels.type.mcq' => 'MCQ',
			'reports.labels.type.msq' => 'MSQ',
			'reports.labels.type.nat' => 'Numerical',
			'reports.labels.type.subjective' => 'Written',
			'reports.labels.type.fillBlank' => 'Fill in the blanks',
			'reports.labels.type.match' => 'Match the following',
			'reports.labels.type.ordering' => 'Put in order',
			'reports.labels.standingTop' => ({required Object pct}) => 'Top ${pct}%',
			'reports.labels.standingLower' => ({required Object pct}) => 'Lower ${pct}%',
			'reports.labels.ordinal' => ({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('en'))(n, one: '${n}st', two: '${n}nd', few: '${n}rd', other: '${n}th', ), 
			'reports.lost.title' => 'Where marks are lost',
			'reports.lost.sub' => ({required Object name, required Object period}) => 'Of the marks ${name} dropped ${period}, by question type',
			'reports.lost.noAnswers' => 'No marked answers yet.',
			'reports.lost.noneLost' => 'No marks lost so far.',
			'reports.lost.lost' => 'lost',
			'reports.lost.ofMarks' => ({required Object lost, required Object possible}) => '${lost} of ${possible}',
			'reports.lost.label' => ({required Object type, required Object lost, required Object possible}) => '${type}: ${lost} of ${possible} marks lost',
			'reports.page.loading' => 'Loading your reports…',
			'reports.page.loadingReport' => 'Loading the report…',
			'reports.page.emptyTitle' => 'No classes yet',
			'reports.page.emptyBody' => 'Reports fill in once you have a class and its marked work. Start with a class.',
			'reports.page.createClass' => 'Create a class',
			'reports.period.label.w4' => 'Last month',
			'reports.period.label.w8' => 'Last 2 months',
			'reports.period.label.w12' => 'This term',
			'reports.period.label.w26' => 'Last 6 months',
			'reports.period.phrase.w4' => 'last month',
			'reports.period.phrase.w8' => 'last 2 months',
			'reports.period.phrase.w12' => 'this term',
			'reports.period.phrase.w26' => 'last 6 months',
			'reports.period.lastWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Last ${n} week', other: 'Last ${n} weeks', ), 
			'reports.period.weeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} week', other: '${n} weeks', ), 
			'reports.period.semantic' => ({required Object label}) => 'Period: ${label}',
			'reports.picker.pick' => 'Pick a student',
			'reports.picker.label' => ({required Object name}) => 'Choose a student. Now showing ${name}',
			'reports.picker.find' => 'Find a student',
			'reports.picker.toWatch' => 'to watch',
			'reports.picker.none' => 'No students have joined your classes yet.',
			'reports.picker.noMatch' => ({required Object query}) => 'No one matches "${query}".',
			'reports.picker.item' => ({required Object name, required Object className}) => '${name}, ${className}',
			'reports.spread.title' => 'Score spread',
			'reports.spread.subNone' => 'The latest marked test shows here.',
			'reports.spread.sub' => ({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${title} · ${className} · ${n} student · average ${pct} (the solid bar)', other: '${title} · ${className} · ${n} students · average ${pct} (the solid bar)', ), 
			'reports.spread.emptyTitle' => 'No marked test yet',
			'reports.spread.emptyBody' => 'Once a test is marked, its scores spread out here.',
			'reports.spread.byType' => 'By question type',
			'reports.spread.noType' => 'No answers marked by type yet.',
			'reports.spread.band' => ({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} student scored ${range}', other: '${n} students scored ${range}', ), 
			'reports.spread.typeValue' => ({required Object type, required Object pct}) => '${type}: ${pct}',
			'reports.student.noStudentsTitle' => 'No students yet',
			'reports.student.noStudentsBody' => 'Students show here once they join one of your classes with its code.',
			'reports.student.goClasses' => 'Go to Classes',
			'reports.student.noWorkTitle' => ({required Object name}) => 'No work from ${name} yet',
			'reports.student.noWorkBody' => ({required Object className}) => 'Scores show here once an assignment for ${className} is marked and released.',
			'reports.student.draftNote' => 'Draft a note to parents',
			'reports.student.card' => 'Report card',
			'reports.student.making' => 'Making it…',
			'reports.student.drafting' => ({required Object name}) => 'Folio is drafting a note about ${name}',
			'reports.student.noteTitle' => 'Note for parents',
			'reports.student.noteBody' => ({required Object name}) => 'Folio drafts the note from ${name}\'s report; you edit it before it goes to the parent contact on ${name}\'s profile.',
			'reports.student.onTimeOf' => ({required Object done, required Object total}) => '${done} of ${total}',
			'reports.student.nothingDue' => 'Nothing due yet',
			'reports.student.neverLate' => 'Never late',
			'reports.student.late' => ({required Object n}) => '${n} late',
			'reports.student.missing' => ({required Object n}) => '${n} missing',
			'reports.student.classAverage' => ({required Object pct}) => 'Class average ${pct}',
			'reports.student.doodle' => 'Practice with Doodle',
			'reports.student.notTracked' => 'Not tracked yet',
			'reports.student.doodleNote' => 'Minutes with Doodle show here once practice is tracked',
			'reports.student.standing' => 'Standing in class',
			'reports.student.standingNone' => 'Not enough marks yet',
			'reports.student.standingLine' => ({required Object rank, required Object total, required Object className}) => '${rank} of ${total} in ${className}, by average',
			'reports.student.noteHint' => ({required Object name}) => 'Folio wrote this from ${name}\'s report. Check it, then copy it into your message to the parents.',
			'reports.student.copy' => 'Copy',
			'reports.student.copied' => 'Note copied',
			'reports.student.again' => 'Write again',
			'reports.watchlist.title' => 'Students who need a look',
			'reports.watchlist.sub' => '10 or more points below their class, or dropping over recent work',
			'reports.watchlist.none' => 'Nobody needs a look right now. No one is 10 points below their class or dropping.',
			'reports.watchlist.student' => 'Student',
			'reports.watchlist.average' => 'Average',
			'reports.watchlist.trend' => 'Trend',
			'reports.watchlist.weakest' => 'Weakest',
			'reports.watchlist.openReport' => ({required Object name}) => 'Open ${name}\'s report',
			'reports.watchlist.avgLabel' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Average ${pct}, down ${n} point', other: 'Average ${pct}, down ${n} points', ), 
			'reports.watchlist.trendLabel' => ({required Object values}) => 'Trend ${values}',
			'reports.watchlist.practice' => 'Practice set',
			'reports.watchlist.working' => 'Folio is on it',
			'reports.watchlist.makePractice' => 'Make a practice set',
			'reports.weekly.title' => 'Average over time',
			'reports.weekly.sub' => 'Weekly average on marked work',
			'reports.weekly.all' => 'All',
			'reports.weekly.noMarks' => 'No marks',
			'reports.weekly.weekOf' => ({required Object date}) => 'Week of ${date}',
			'reports.weekly.chart' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Weekly average chart, ${n} week. Latest week ${pct}. Use the left and right arrow keys to read each week.', other: 'Weekly average chart, ${n} weeks. Latest week ${pct}. Use the left and right arrow keys to read each week.', ), 
			'reports.weekly.showNumbers' => 'Show the numbers',
			'reports.weekly.hideNumbers' => 'Hide the numbers',
			'reports.weekly.emptyTitle' => 'No weeks to show',
			'reports.weekly.emptyBody' => 'Marked work shows here week by week.',
			'reports.weekly.colWeek' => 'WEEK OF',
			'reports.weekly.colAll' => 'ALL',
			'reports.weekly.showAll' => 'Show all classes',
			'reports.weekly.show' => ({required Object className}) => 'Show ${className}',
			'reports.work.title' => 'Every piece of work',
			'reports.work.sub' => 'Score on each assignment against the class average',
			'reports.work.classAverage' => 'Class average',
			'reports.work.missing' => 'Missing',
			'reports.work.emptyTitle' => 'Nothing to plot yet',
			'reports.work.emptyBody' => 'Work shows here once it is due.',
			'reports.work.notMarkedYet' => 'Not marked yet',
			'reports.work.classShort' => 'Class',
			'reports.work.handedLate' => 'Handed in late',
			'reports.work.chart' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${name}\'s scores on ${n} piece of work against the class average. Use the arrow keys to read each one.', other: '${name}\'s scores on ${n} pieces of work against the class average. Use the arrow keys to read each one.', ), 
			'shell.account.account' => 'Account',
			'shell.account.profile' => 'Profile and settings',
			'shell.account.myProgress' => 'My progress',
			'shell.account.searchQuestions' => 'Search questions',
			'shell.account.language' => ({required Object name}) => 'Language · ${name}',
			'shell.account.languageTitle' => 'Language',
			'shell.account.dayTheme' => 'Day theme',
			'shell.account.eveningTheme' => 'Evening theme',
			'shell.account.signOut' => 'Sign out',
			'shell.nav.today' => 'Today',
			'shell.nav.classes' => 'Classes',
			'shell.nav.doubts' => 'Doubts',
			'shell.nav.banks' => 'Question banks',
			'shell.nav.banksShort' => 'Banks',
			'shell.nav.papers' => 'Papers',
			'shell.nav.reports' => 'Reports',
			'shell.nav.homework' => 'Homework',
			'shell.nav.progress' => 'Progress',
			'shell.nav.home' => 'Tarklo, go to Today',
			'shell.notifications.title' => 'Notifications',
			'shell.notifications.unread' => ({required Object n}) => 'Notifications, ${n} unread',
			'shell.notifications.failedTitle' => 'Couldn\'t load notifications.',
			'shell.notifications.failedBody' => 'Check your connection and try again.',
			'shell.notifications.emptyTitle' => 'All caught up',
			'shell.notifications.open' => 'Open',
			'shell.notifications.newCount' => ({required Object n}) => '${n} new',
			'shell.notifications.markAll' => 'Mark all read',
			'shell.notifications.markedAll' => 'All marked as read',
			'shell.notifications.help' => 'What these mean',
			'shell.notifications.settings' => 'Notification settings',
			'shell.notifications.tabs.all' => 'All',
			'shell.notifications.tabs.needsYou' => 'Needs you',
			'shell.notifications.tabs.toDo' => 'To do',
			'shell.notifications.tabs.fromFolio' => 'From Folio',
			'shell.notifications.tabs.fromDoodle' => 'From Doodle',
			'shell.notifications.groups.today' => 'Today',
			'shell.notifications.groups.yesterday' => 'Yesterday',
			'shell.notifications.groups.earlier' => 'Earlier',
			'shell.notifications.retry' => 'Try again',
			'shell.notifications.emptyTeacher' => 'Nothing needs you right now. Folio will tap you when marks are drafted or students get stuck.',
			'shell.notifications.emptyStudent' => 'Nothing new. Doodle will tell you when your teacher replies or marks come back.',
			'shell.notifications.emptyTab' => 'Nothing here',
			'shell.notifications.emptyTabBody' => 'Nothing in this list right now.',
			'shell.notifications.older' => 'See older',
			'shell.notifications.quiet' => 'Quiet until 7 am',
			'shell.notifications.quietOn' => 'Quiet until 7 am · on',
			'shell.notifications.quietOnToast' => 'No pop-ups until 7 am. Everything still lands here.',
			'shell.notifications.quietOffToast' => 'Pop-ups are back on',
			'shell.notifications.more' => 'More',
			'shell.notifications.markRead' => 'Mark as read',
			'shell.notifications.markUnread' => 'Mark as unread',
			'shell.notifications.remove' => 'Remove this one',
			'shell.notifications.removed' => 'Removed',
			'shell.notifications.actionFailed' => 'That didn\'t work. Try again.',
			'shell.notifications.dismiss' => 'Dismiss',
			'shell.notifications.close' => 'Close',
			'shell.notifications.justNow' => 'just now',
			'shell.notifications.actions.review' => 'Review',
			'shell.notifications.actions.reply' => 'Reply',
			'shell.notifications.actions.start' => 'Start',
			'shell.notifications.actions.seeMarks' => 'See marks',
			'shell.notifications.actions.openWork' => 'Open',
			'shell.notificationsHelp.back' => 'Back to notifications',
			'shell.notificationsHelp.teacherIntro' => 'Each kind of notification has its own colour, so you can tell at a glance what it is before you read it.',
			'shell.notificationsHelp.studentIntro' => 'Each kind has its own colour, so you can tell at a glance what it is.',
			'shell.notificationsHelp.folio' => 'Folio',
			'shell.notificationsHelp.folioBody' => 'Practice sets and drafts Folio finished. Open it to review; nothing is applied on its own.',
			'shell.notificationsHelp.needsYou' => 'Needs you',
			'shell.notificationsHelp.needsYouBody' => 'Students\' doubts and follow-ups. These sit under Needs you.',
			'shell.notificationsHelp.workIn' => 'Work in',
			'shell.notificationsHelp.workInBody' => 'Hand-ins as they arrive.',
			'shell.notificationsHelp.schedule' => 'Schedule',
			'shell.notificationsHelp.scheduleBody' => 'Reminders, deadlines and marks going out.',
			'shell.notificationsHelp.activity' => 'Class activity',
			'shell.notificationsHelp.activityBody' => 'Posts, joins and everything else.',
			'shell.notificationsHelp.doodle' => 'Doodle',
			'shell.notificationsHelp.doodleBody' => 'Practice and help from Doodle. Never a nag.',
			'shell.notificationsHelp.teachers' => 'Teachers',
			'shell.notificationsHelp.teachersBody' => 'Replies to your doubts and new homework.',
			'shell.notificationsHelp.goodNews' => 'Good news',
			'shell.notificationsHelp.goodNewsBody' => 'Marks back and more time given.',
			'shell.notificationsHelp.posts' => 'Class posts',
			'shell.notificationsHelp.postsBody' => 'Announcements from your classes.',
			'shell.notificationsHelp.tipsTitle' => 'Handy to know',
			'shell.notificationsHelp.tipOpen' => 'Opening an item marks it read.',
			'shell.notificationsHelp.tipMenu' => 'Use … on an item to mark it unread or remove it.',
			'shell.notificationsHelp.tipQuiet' => 'Quiet until 7 am pauses the pop-ups. Everything still lands here.',
			'shell.notificationsHelp.tipSettings' => ({required Object place}) => 'Choose what reaches you by email in ${place} → Notifications.',
			'shell.notificationsHelp.placeTeacher' => 'Profile and settings',
			'shell.notificationsHelp.placeStudent' => 'Profile',
			'shell.roles.teacher' => 'Teacher',
			'shell.roles.student' => 'Student',
			'student.classes.classwork.emptyTitle' => 'No classwork yet',
			'student.classes.classwork.emptyBody' => 'Homework, tests and practice from this class show up here.',
			'student.classes.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'student.classes.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark', other: '${n} marks', ), 
			'student.classes.errors.loadClasses' => 'Couldn\'t load your classes. Check your connection and try again.',
			'student.classes.errors.noClassForCode' => 'No class with that code. Check it with your teacher.',
			'student.classes.errors.codeTooShort' => 'Type all 6 letters of the code.',
			'student.classes.errors.offline' => 'Couldn\'t reach Tarklo. Check your connection and try again.',
			'student.classes.errors.join' => ({required Object name}) => 'Couldn\'t join ${name}. Check your connection and try again.',
			'student.classes.errors.mute' => ({required Object title}) => 'Couldn\'t mute ${title}. Check your connection and try again.',
			'student.classes.errors.unmute' => ({required Object title}) => 'Couldn\'t unmute ${title}. Check your connection and try again.',
			'student.classes.errors.leave' => ({required Object title}) => 'Couldn\'t leave ${title}. Check your connection and try again.',
			'student.classes.errors.stream' => 'Couldn\'t load the class stream. Check your connection and try again.',
			'student.classes.errors.materials' => 'Couldn\'t load the materials. Check your connection and try again.',
			'student.classes.errors.people' => 'Couldn\'t load who\'s in this class. Check your connection and try again.',
			'student.classes.errors.comment' => 'Couldn\'t post your comment. Check your connection and try again.',
			'student.classes.errors.openFile' => ({required Object name}) => 'Couldn\'t open ${name}. Check your connection and try again.',
			'student.classes.errors.openLink' => 'Couldn\'t open this link. Ask your teacher to check it.',
			'student.classes.errors.timetable' => 'Couldn\'t load the timetable.',
			'student.classes.format.relDay.today' => 'Today',
			'student.classes.format.relDay.tomorrow' => 'Tomorrow',
			'student.classes.format.relDay.yesterday' => 'Yesterday',
			'student.classes.format.due.none' => 'No due date',
			'student.classes.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'student.classes.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'student.classes.format.due.on' => ({required Object date}) => 'Due ${date}',
			'student.classes.format.due.closedYesterday' => 'Closed yesterday',
			'student.classes.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'student.classes.header.code' => ({required Object code}) => 'code ${code}',
			'student.classes.header.muted' => 'Muted',
			'student.classes.header.mute' => 'Mute this class',
			'student.classes.header.unmute' => 'Unmute this class',
			'student.classes.header.leave' => 'Leave class',
			'student.classes.header.more' => ({required Object title}) => 'More for ${title}',
			'student.classes.header.dismiss' => 'Dismiss',
			'student.classes.join.title' => 'Join a class',
			'student.classes.join.codeHint' => 'Type the 6-letter code from your teacher.',
			'student.classes.join.find' => 'Find class',
			'student.classes.join.finding' => 'Finding…',
			'student.classes.join.found' => 'Class found',
			'student.classes.join.sees' => ({required Object name, required Object teacher}) => 'You\'ll see ${name}\'s homework, and ${teacher} sees your work and the doubts you send.',
			'student.classes.join.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${value} student', other: '${value} students', ), 
			'student.classes.join.join' => 'Join',
			'student.classes.join.joining' => 'Joining…',
			'student.classes.join.notMine' => 'Not mine',
			'student.classes.join.youAreIn' => ({required Object name}) => 'You\'re in ${name}',
			'student.classes.join.startHomework' => 'Start homework',
			'student.classes.join.another' => 'Join another class',
			'student.classes.join.open' => ({required Object title}) => 'Open ${title}',
			'student.classes.join.codeLetter' => ({required Object n}) => 'Code letter ${n}',
			'student.classes.kinds.practice' => 'Practice',
			'student.classes.kinds.worksheet' => 'Worksheet',
			'student.classes.kinds.test' => 'Test',
			'student.classes.kinds.quiz' => 'Quiz',
			'student.classes.kinds.practiceSet' => 'Practice set',
			'student.classes.leave.title' => ({required Object title}) => 'Leave ${title}?',
			'student.classes.leave.body' => ({required Object teacher}) => 'You\'ll stop seeing its homework and posts. Your past marks stay with ${teacher}. You can rejoin with the code.',
			'student.classes.leave.confirm' => 'Leave class',
			'student.classes.leave.yourTeacher' => 'your teacher',
			'student.classes.list.toDo' => ({required Object n}) => '${n} to do',
			'student.classes.list.allDone' => 'All done',
			'student.classes.list.muted' => 'Muted',
			'student.classes.materials.emptyTitle' => 'No materials yet',
			'student.classes.materials.emptyBody' => 'Notes, videos and links from your teacher show up here.',
			'student.classes.materials.open' => 'Open',
			'student.classes.materials.opening' => 'Opening…',
			'student.classes.materials.askDoodle' => 'Ask Doodle about it',
			'student.classes.materials.doodleOff' => ({required Object title}) => 'Doodle isn\'t connected yet, so it can\'t talk you through ${title}. Your teacher can still help: ask them from Doubts.',
			'student.classes.materials.kindFile' => 'File',
			'student.classes.materials.kindPdf' => 'PDF',
			'student.classes.materials.kindImage' => 'Image',
			'student.classes.materials.kindVideo' => 'Video',
			'student.classes.materials.kindLink' => 'Link',
			'student.classes.page.title' => 'Classes',
			'student.classes.page.subtitle' => 'Your classes, what your teachers post, and the material they share.',
			'student.classes.page.loading' => 'Loading your classes…',
			'student.classes.page.noClassesTitle' => 'You\'re not in a class yet',
			'student.classes.page.noClassesBody' => 'Type the 6-letter code from your teacher in Join a class. Their homework and posts show up here.',
			'student.classes.page.you' => 'You',
			'student.classes.page.youInitial' => 'Y',
			'student.classes.people.emptyTitle' => 'No one here yet',
			'student.classes.people.emptyBody' => 'Your teacher and classmates show up here.',
			'student.classes.people.teacher' => 'Teacher',
			'student.classes.people.teachers' => 'Teachers',
			'student.classes.people.classmates' => 'Classmates',
			'student.classes.people.noClassmates' => 'No classmates yet.',
			'student.classes.people.you' => '(you)',
			'student.classes.people.privacy' => 'Classmates see your first name only. Your marks and Doodle chats are private.',
			'student.classes.status.todo' => 'To do',
			'student.classes.status.started' => 'Started',
			'student.classes.status.startedOf' => ({required Object done, required Object total}) => 'Started · ${done} of ${total}',
			'student.classes.status.waiting' => 'Waiting for marks',
			'student.classes.status.handedLate' => 'Handed in late',
			'student.classes.status.missed' => 'Missed',
			'student.classes.status.marked' => 'Marked',
			'student.classes.status.canHandIn' => ({required Object date}) => 'You can still hand it in until ${date}.',
			'student.classes.status.noDueDate' => 'No due date',
			'student.classes.status.todayAt' => ({required Object time}) => 'Today, ${time}',
			'student.classes.status.tomorrowAt' => ({required Object time}) => 'Tomorrow, ${time}',
			'student.classes.stream.emptyTitle' => 'No posts yet',
			'student.classes.stream.emptyBody' => 'Your teacher\'s notes and homework show up here.',
			'student.classes.stream.pinned' => 'Pinned',
			'student.classes.stream.posting' => 'Posting…',
			'student.classes.stream.addComment' => 'Add a class comment',
			'student.classes.stream.post' => 'Post',
			'student.classes.stream.comingUp' => 'Coming up',
			'student.classes.stream.nothingDue' => 'Nothing due.',
			'student.classes.stream.timetable' => 'Timetable',
			'student.classes.stream.noTimetable' => 'No classes on the timetable this week.',
			'student.classes.stream.open' => ({required Object label}) => 'Open ${label}',
			'student.classes.tabs.stream' => 'Stream',
			'student.classes.tabs.classwork' => 'Classwork',
			'student.classes.tabs.materials' => 'Materials',
			'student.classes.tabs.people' => 'People',
			'student.classes.toasts.muted' => ({required Object title}) => 'Notifications from ${title} muted',
			'student.classes.toasts.unmuted' => ({required Object title}) => 'Notifications from ${title} are back on',
			'student.classes.toasts.left' => ({required Object title}) => 'You left ${title}',
			'student.classes.toasts.joined' => ({required Object title}) => 'Joined ${title}',
			'student.classes.toasts.commentPosted' => 'Comment posted to the class',
			'student.classes.waiting.none' => 'Nothing is waiting yet. New homework shows up here.',
			'student.classes.waiting.noneTeacher' => ({required Object teacher}) => 'Nothing is waiting yet. Homework from ${teacher} shows up here.',
			'student.classes.waiting.one' => ({required Object title}) => '${title} is waiting.',
			'student.classes.waiting.oneDue' => ({required Object title, required Object due}) => '${title} is waiting, ${due}.',
			'student.classes.waiting.more' => ({required Object n}) => '${n} more after that.',
			'student.doodle.chats.empty' => 'No chats yet. What you ask Doodle shows up here.',
			'student.doodle.chats.newChat' => 'New chat',
			'student.doodle.chats.groups.today' => 'Today',
			'student.doodle.chats.groups.yesterday' => 'Yesterday',
			'student.doodle.chats.groups.earlier' => 'Earlier',
			'student.doodle.chats.untitledVoice' => 'Talk with Doodle',
			'student.doodle.chats.untitledChat' => 'Chat with Doodle',
			'student.doodle.chats.talkWhen' => ({required Object when}) => 'Talk · ${when}',
			'student.doodle.composer.close' => 'Close',
			'student.doodle.composer.addPhoto' => 'Add a photo',
			'student.doodle.composer.hint' => 'Ask Doodle, in any language',
			'student.doodle.composer.talk' => 'Talk',
			'student.doodle.composer.footer' => 'Doodle gives hints, not answers. It asks before passing anything to your teacher.',
			'student.doodle.composer.sendTip' => 'Send (Enter)',
			'student.doodle.composer.send' => 'Send',
			'student.doodle.connection.reply' => 'Doodle isn\'t connected yet, so it can\'t reply. Your message is saved here. If you\'re stuck now, ask your teacher from Doubts.',
			'student.doodle.connection.photo' => 'Doodle reads photos of your working once it\'s connected. For now, type where you got stuck, or ask your teacher from Doubts.',
			'student.doodle.connection.voice' => 'Talking to Doodle works once Doodle is connected. For now, type your question, or ask your teacher from Doubts.',
			'student.doodle.connection.sets' => 'Doodle can make practice sets from the marks you lost once it is connected.',
			'student.doodle.connection.question' => 'Doodle isn\'t connected yet, so it can\'t reply. Your message is saved. You can ask your teacher instead.',
			'student.doodle.connection.voicePane' => 'Doodle\'s voice isn\'t connected yet, so it can\'t listen or speak. Use Chat to save your questions, or ask your teacher.',
			'student.doodle.conversation.opening' => 'Opening your chat…',
			'student.doodle.conversation.hints' => 'Hints, not answers',
			'student.doodle.conversation.goToQuestion' => 'Go to the question',
			'student.doodle.conversation.talkInstead' => 'Talk instead',
			'student.doodle.conversation.helloTitle' => 'What are we learning today?',
			'student.doodle.conversation.helloTitleName' => ({required Object name}) => 'What are we learning, ${name}?',
			'student.doodle.conversation.helloSub' => 'Ask about your homework, a chapter, or something you got wrong.',
			'student.doodle.conversation.empty' => 'Nothing in this chat yet. Ask Doodle below.',
			'student.doodle.conversation.hint' => ({required Object hint}) => 'Hint ${hint}',
			'student.doodle.conversation.thinking' => 'Doodle is thinking',
			'student.doodle.errors.chats' => 'Couldn\'t load your chats. Check your connection and try again.',
			'student.doodle.errors.thread' => 'Couldn\'t open this chat. Check your connection and try again.',
			'student.doodle.errors.chatMissing' => 'This chat isn\'t here any more.',
			'student.doodle.errors.send' => 'Couldn\'t send your message. Check your connection and try again.',
			'student.doodle.errors.context' => 'Couldn\'t load your practice sets. Check your connection and try again.',
			'student.doodle.errors.question' => 'Couldn\'t load this question. Check your connection and try again.',
			'student.doodle.errors.questionMissing' => 'This question isn\'t here any more.',
			'student.doodle.errors.sendFailed' => 'Couldn\'t send that. Check your connection and try again.',
			'student.doodle.errors.doubt' => 'Couldn\'t send it to your teacher. Check your connection and try again.',
			'student.doodle.errors.photo' => 'Couldn\'t add the photo. Check your connection and try again.',
			'student.doodle.errors.writeQuestion' => 'Write what you want to ask.',
			'student.doodle.escalation.sent' => 'Sent to your teacher',
			'student.doodle.escalation.canHelp' => 'Your teacher can help with this',
			'student.doodle.escalation.sending' => 'Sending…',
			'student.doodle.escalation.sendMine' => 'Send to my teacher',
			'student.doodle.escalation.askDoubts' => 'Ask in Doubts',
			'student.doodle.escalation.notNow' => 'Not now',
			'student.doodle.escalation.failed' => 'Couldn\'t send it. Try again.',
			'student.doodle.escalation.openDoubts' => 'Open My doubts',
			'student.doodle.format.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'student.doodle.format.afterDoubt' => 'after your doubt',
			'student.doodle.format.handedIn' => 'Handed in',
			'student.doodle.page.chatsTitle' => 'Your chats',
			'student.doodle.page.chatsSub' => 'Typed and spoken, with what came of each',
			'student.doodle.page.sideTitle' => 'Practice and Doodle',
			'student.doodle.page.sideSub' => 'Practice sets, your time today and how Doodle works',
			'student.doodle.page.sideButton' => 'Practice sets and how Doodle works',
			'student.doodle.question.chat.askAbout' => 'Ask Doodle about this question.',
			'student.doodle.question.chat.hintsNot' => 'Doodle gives hints, not answers.',
			'student.doodle.question.chat.thinking' => 'Doodle is thinking',
			'student.doodle.question.chat.canHelp' => ({required Object teacher}) => '${teacher} can help with this',
			'student.doodle.question.chat.canHelpYours' => 'Your teacher can help with this',
			'student.doodle.question.chat.ask' => ({required Object teacher}) => 'Ask ${teacher}',
			'student.doodle.question.chat.askYours' => 'Ask Your teacher',
			'student.doodle.question.chat.notNow' => 'Not now',
			'student.doodle.question.chat.hint' => ({required Object hint}) => 'hint ${hint}',
			'student.doodle.question.chat.input' => 'Doodle se poocho…',
			'student.doodle.question.chat.sendToDoodle' => 'Send to Doodle',
			'student.doodle.question.chat.quick.hint' => 'Ek aur hint',
			'student.doodle.question.chat.quick.why' => 'Yeh kyun?',
			'student.doodle.question.chat.quick.ask' => 'Teacher se poochna hai',
			'student.doodle.question.handoff.yourQuestion' => 'Your question',
			'student.doodle.question.handoff.ask' => ({required Object teacher}) => 'What do you want to ask ${teacher}?',
			'student.doodle.question.handoff.askYours' => 'What do you want to ask Your teacher?',
			'student.doodle.question.handoff.doodleAdds' => 'Doodle adds',
			'student.doodle.question.handoff.share' => 'Share my chat with Doodle for this question',
			'student.doodle.question.handoff.nothingToShare' => 'Nothing to share yet.',
			'student.doodle.question.handoff.sendTo' => ({required Object teacher}) => 'Send to ${teacher}',
			'student.doodle.question.handoff.sendToYours' => 'Send to Your teacher',
			'student.doodle.question.handoff.sending' => 'Sending…',
			'student.doodle.question.handoff.notNow' => 'Not now',
			'student.doodle.question.handoff.replied' => ({required Object teacher}) => '${teacher} replied. Read it below.',
			'student.doodle.question.handoff.repliedYours' => 'Your teacher replied. Read it below.',
			'student.doodle.question.handoff.sent' => ({required Object teacher}) => 'Sent to ${teacher}. Their reply shows up here.',
			'student.doodle.question.handoff.sentYours' => 'Sent to Your teacher. Their reply shows up here.',
			'student.doodle.question.handoff.tryNext' => 'Try the next question meanwhile',
			'student.doodle.question.note.answerSoFar' => ({required Object summary}) => 'Answer so far: ${summary}',
			'student.doodle.question.note.photo' => 'With a photo of the working',
			'student.doodle.question.note.hints' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Had ${n} hint from Doodle', other: 'Had ${n} hints from Doodle', ), 
			'student.doodle.question.page.opening' => 'Opening the question…',
			'student.doodle.question.page.hints' => 'Hints, not answers',
			'student.doodle.question.page.tapTalk' => 'Tap the mic and talk',
			'student.doodle.question.page.chatTab' => 'Chat',
			'student.doodle.question.page.voiceTab' => 'Voice',
			'student.doodle.question.side.back' => 'Back to the work',
			'student.doodle.question.side.readOnly' => ({required Object teacher}) => 'Handed in, so this answer stays as it is. Doodle and ${teacher} can still help you understand it.',
			'student.doodle.question.side.readOnlyYours' => 'Handed in, so this answer stays as it is. Doodle and Your teacher can still help you understand it.',
			'student.doodle.question.side.check' => 'Check',
			'student.doodle.question.side.saved' => 'Saved. Doodle will check it once it’s connected.',
			'student.doodle.question.side.saveFailed' => 'Couldn\'t save your answer. Check your connection and try again.',
			'student.doodle.question.side.working' => 'Your working',
			'student.doodle.question.side.workingAsked' => ({required Object teacher}) => '${teacher} asks for your working on this one. Doodle reads it to see where you are.',
			'student.doodle.question.side.workingAskedYours' => 'Your teacher asks for your working on this one. Doodle reads it to see where you are.',
			'student.doodle.question.side.workingOptional' => ({required Object teacher}) => 'Optional. Doodle reads it to see where you are, and ${teacher} sees it if you ask.',
			'student.doodle.question.side.workingOptionalYours' => 'Optional. Doodle reads it to see where you are, and Your teacher sees it if you ask.',
			'student.doodle.question.side.noPhoto' => 'No photo of your working.',
			'student.doodle.question.side.step' => ({required Object number}) => 'Question ${number}',
			_ => null,
		} ?? switch (path) {
			'student.doodle.question.side.stepDone' => ', done',
			'student.doodle.question.side.stepCurrent' => ', current',
			'student.doodle.question.side.yourTeacher' => 'Your teacher',
			'student.doodle.question.voice.title' => 'Talk it through with Doodle',
			'student.doodle.question.voice.body' => 'In any language. Doodle reads your working, gives a hint at a time, and reads your answer back before anything is submitted.',
			'student.doodle.question.voice.useChat' => 'Use Chat instead',
			'student.doodle.question.voice.tried' => 'Doodle can\'t listen yet. Nothing was recorded or sent.',
			'student.doodle.question.voice.prompt' => 'Tap to talk, in any language. Nothing is submitted without your yes.',
			'student.doodle.question.voice.mic' => 'Talk to Doodle',
			'student.doodle.side.setsTitle' => 'Practice sets',
			'student.doodle.side.setsSub' => 'From your teachers, sent for you.',
			'student.doodle.side.setsEmpty' => 'No practice sets from your teachers right now.',
			'student.doodle.side.today' => 'Today',
			'student.doodle.side.notTracked' => 'Not tracked yet',
			'student.doodle.side.todayHelp' => 'Your minutes with Doodle, against your school\'s daily limit, show here once Doodle is connected.',
			'student.doodle.side.how' => 'How Doodle works',
			'student.doodle.side.rules.0' => 'On homework, Doodle gives hints and asks questions. It doesn\'t give answers.',
			'student.doodle.side.rules.1' => 'In a test, Doodle is off if your teacher says so.',
			'student.doodle.side.rules.2' => 'When hints aren\'t enough, Doodle offers to pass your doubt to your teacher. Nothing goes without your OK.',
			'student.doodle.side.rules.3' => 'Your chats are private. A teacher only sees one if you share it with a doubt.',
			'student.doodle.side.from' => ({required Object teacher}) => 'From ${teacher}',
			'student.doodle.side.fromYours' => 'From your teacher',
			'student.doodle.side.resume' => 'Continue',
			'student.doodle.side.start' => 'Start',
			'student.doodle.suggestions.lostTitle' => ({required Object title}) => 'Go over what I lost in ${title}',
			'student.doodle.suggestions.lostDetail' => ({required Object score, required Object total}) => 'You got ${score} of ${total}',
			'student.doodle.suggestions.lostPrompt' => ({required Object title}) => 'Help me understand the marks I lost in ${title}.',
			'student.doodle.suggestions.reviseTitle' => ({required Object title}) => 'Revise for ${title}',
			'student.doodle.suggestions.revisePrompt' => ({required Object title}) => 'Help me revise for ${title}.',
			'student.doodle.suggestions.finishTitle' => ({required Object title}) => 'Help me finish ${title}',
			'student.doodle.suggestions.startTitle' => ({required Object title}) => 'Help me start ${title}',
			'student.doodle.suggestions.finishPrompt' => ({required Object title}) => 'Help me finish ${title}. Give me a hint, not the answer.',
			'student.doodle.suggestions.startPrompt' => ({required Object title}) => 'Help me start ${title}. Give me a hint, not the answer.',
			'student.doodle.suggestions.explainTitle' => 'Explain something from class',
			'student.doodle.suggestions.explainDetail' => 'Any chapter, in your language',
			'student.doodle.suggestions.explainPrompt' => 'Can you explain this from class in simple words: ',
			'student.doubts.actions.thanks' => 'Thanks, got it',
			'student.doubts.actions.saving' => 'Saving…',
			'student.doubts.actions.stillConfused' => 'Still confused',
			'student.doubts.actions.tryAgain' => 'Try it again with Doodle',
			'student.doubts.actions.addDetail' => ({required Object teacher}) => 'Add more detail for ${teacher}',
			'student.doubts.actions.addDetailYours' => 'Add more detail for your teacher',
			'student.doubts.actions.reply' => ({required Object teacher}) => 'Reply to ${teacher}',
			'student.doubts.actions.replyYours' => 'Reply to your teacher',
			'student.doubts.actions.send' => 'Send',
			'student.doubts.actions.sending' => 'Sending…',
			'student.doubts.actions.withdraw' => 'I figured it out, withdraw this doubt',
			'student.doubts.actions.withdrawing' => 'Withdrawing…',
			'student.doubts.actions.stillConfusedStart' => 'I\'m still not sure why ',
			'student.doubts.errors.load' => 'Couldn\'t load your doubts. Check your connection and try again.',
			'student.doubts.errors.open' => 'Couldn\'t open this doubt. Check your connection and try again.',
			'student.doubts.errors.missing' => 'This doubt isn\'t here any more.',
			'student.doubts.errors.solve' => 'Couldn\'t mark it as solved. Check your connection and try again.',
			'student.doubts.errors.withdraw' => 'Couldn\'t withdraw the doubt. Check your connection and try again.',
			'student.doubts.errors.reply' => 'Couldn\'t send your reply. Check your connection and try again.',
			'student.doubts.list.openTab' => 'Open',
			'student.doubts.list.solvedTab' => 'Solved',
			'student.doubts.list.loading' => 'Loading your doubts…',
			'student.doubts.list.openTitle' => 'Nothing open',
			'student.doubts.list.openBody' => 'When Doodle passes a doubt to your teacher, it shows up here with their reply.',
			'student.doubts.list.solvedTitle' => 'Nothing solved yet',
			'student.doubts.list.solvedBody' => 'Doubts you mark as solved move here.',
			'student.doubts.list.foot' => 'Ask Doodle first. If hints aren\'t enough, Doodle offers to pass your doubt on, with where you got stuck. Only that teacher sees it.',
			'student.doubts.notes.waiting' => ({required Object teacher}) => 'Waiting for ${teacher}. You get a notification when they reply.',
			'student.doubts.notes.waitingYours' => 'Waiting for your teacher. You get a notification when they reply.',
			'student.doubts.notes.sent' => ({required Object teacher}) => 'Sent to ${teacher}. You get a notification when they reply.',
			'student.doubts.notes.sentYours' => 'Sent to your teacher. You get a notification when they reply.',
			'student.doubts.notes.inClass' => ({required Object teacher}) => '${teacher} will go over this in class.',
			'student.doubts.notes.inClassYours' => 'your teacher will go over this in class.',
			'student.doubts.page.title' => 'My doubts',
			'student.doubts.page.subtitle' => 'Questions Doodle passed to your teachers, and their replies.',
			'student.doubts.page.askDoodle' => 'Ask Doodle first',
			'student.doubts.status.waiting' => 'Waiting',
			'student.doubts.status.answered' => 'Answered',
			'student.doubts.status.inClass' => 'In class',
			'student.doubts.status.solved' => 'Solved',
			'student.doubts.status.withdrawn' => 'Withdrawn',
			'student.doubts.thread.you' => 'You',
			'student.doubts.thread.me' => 'Me',
			'student.doubts.thread.yourTeacher' => 'your teacher',
			'student.doubts.thread.theQuestion' => 'The question',
			'student.doubts.thread.opening' => 'Opening the doubt…',
			'student.doubts.thread.noneTitle' => 'No doubt open',
			'student.doubts.thread.noneBody' => 'Stuck on something? Ask Doodle first. If hints are not enough, Doodle can pass it to your teacher.',
			'student.doubts.thread.nonePick' => 'Pick one from the list to see the replies.',
			'student.doubts.thread.openChat' => 'Open your chat with Doodle',
			'student.doubts.thread.sending' => 'Sending…',
			'student.doubts.thread.doodleAdded' => ({required Object teacher}) => ' added, for ${teacher}',
			'student.doubts.thread.doodleAddedYours' => ' added, for your teacher',
			'student.doubts.toasts.sent' => ({required Object teacher}) => 'Sent to ${teacher}',
			'student.doubts.toasts.sentYours' => 'Sent to your teacher',
			'student.doubts.toasts.solved' => 'Marked as solved',
			'student.doubts.toasts.withdrawn' => 'Doubt withdrawn',
			'student.doubts.where.aboutMark' => 'About a mark',
			'student.doubts.where.aboutMarkOf' => ({required Object base}) => '${base} · about a mark',
			'student.doubts.where.moreTime' => 'Asked for more time',
			'student.doubts.where.moreTimeFor' => ({required Object title}) => 'More time for ${title}',
			'student.doubts.where.fromDoodle' => 'From a chat with Doodle',
			'student.doubts.where.notHomework' => 'Not from homework',
			'student.doubts.where.todayAt' => ({required Object time}) => 'Today, ${time}',
			'student.doubts.where.yesterday' => 'Yesterday',
			'student.homework.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'student.homework.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark', other: '${n} marks', ), 
			'student.homework.counts.things' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} thing', other: '${n} things', ), 
			'student.homework.counts.aboutMinutes' => ({required Object n}) => 'about ${n} min',
			'student.homework.counts.aboutHours' => ({required Object h}) => 'about ${h} h',
			'student.homework.counts.aboutHoursMinutes' => ({required Object h, required Object m}) => 'about ${h} h ${m} min',
			'student.homework.detail.actions.startTest' => 'Start test',
			'student.homework.detail.actions.start' => 'Start',
			'student.homework.detail.actions.continueWork' => 'Continue',
			'student.homework.detail.actions.seeMarks' => 'See marks',
			'student.homework.detail.actions.seeAnswers' => 'See my answers',
			'student.homework.detail.actions.doNow' => 'Do it now',
			'student.homework.detail.actions.askMore' => 'Ask for more time',
			'student.homework.detail.actions.asked' => ({required Object teacher}) => 'You asked ${teacher} for more time. The reply comes to My doubts.',
			'student.homework.detail.actions.openDoubts' => 'Open My doubts',
			'student.homework.detail.ask.title' => ({required Object teacher}) => 'Ask ${teacher} for more time',
			'student.homework.detail.ask.body' => ({required Object title}) => '${title}. Say why you need more time, and when you can hand it in.',
			'student.homework.detail.ask.bodyDue' => ({required Object title, required Object date}) => '${title} was due ${date}. Say why you need more time, and when you can hand it in.',
			'student.homework.detail.ask.hint' => 'I was absent that week. Can I hand it in by Friday?',
			'student.homework.detail.ask.cancel' => 'Cancel',
			'student.homework.detail.ask.send' => ({required Object teacher}) => 'Send to ${teacher}',
			'student.homework.detail.ask.sending' => 'Sending…',
			'student.homework.detail.ask.sent' => ({required Object teacher}) => 'Sent to ${teacher}',
			'student.homework.detail.facts.type' => 'Type',
			'student.homework.detail.facts.questions' => 'Questions',
			'student.homework.detail.facts.time' => 'Time',
			'student.homework.detail.facts.timeValue' => ({required Object n}) => 'About ${n} minutes',
			'student.homework.detail.facts.score' => 'Score',
			'student.homework.detail.facts.why' => 'Why',
			'student.homework.detail.facts.whyValue' => 'Sent after one of your doubts',
			'student.homework.detail.facts.lateWork' => 'Late work',
			'student.homework.detail.facts.lateStill' => ({required Object teacher}) => '${teacher} still accepts it',
			'student.homework.detail.facts.lateUntil' => ({required Object teacher, required Object date}) => '${teacher} accepts it until ${date}',
			'student.homework.detail.notes.yourTeacher' => 'your teacher',
			'student.homework.detail.notes.yourTeacherCap' => 'Your teacher',
			'student.homework.detail.notes.from' => ({required Object teacher}) => 'From ${teacher}',
			'student.homework.detail.notes.noteFrom' => ({required Object teacher}) => 'Note from ${teacher}',
			'student.homework.detail.notes.doodleOn' => 'Doodle can help with hints on this. It won’t give answers.',
			'student.homework.detail.notes.doodleOffTest' => 'Doodle is off for this test.',
			'student.homework.detail.notes.doodleOff' => 'Doodle is off for this one.',
			'student.homework.empty.todoTitle' => 'Nothing to do right now.',
			'student.homework.empty.todoBody' => 'New homework from your teachers shows up here.',
			'student.homework.empty.doneTitle' => 'Nothing handed in yet.',
			'student.homework.empty.doneBody' => 'Work you hand in shows up here, with your marks once they’re out.',
			'student.homework.empty.missedTitle' => 'Nothing missed.',
			'student.homework.empty.missedBody' => 'Everything that was due is handed in.',
			'student.homework.errors.load' => 'Couldn\'t load your homework. Check your connection and try again.',
			'student.homework.errors.ask' => 'Couldn\'t send your message. Check your connection and try again.',
			'student.homework.errors.writeFirst' => 'Write a short message first.',
			'student.homework.errors.instructions' => 'Couldn\'t load the teacher\'s instructions.',
			'student.homework.errors.tryAgain' => 'Try again',
			'student.homework.groups.today' => 'Today',
			'student.homework.groups.thisWeek' => 'This week',
			'student.homework.groups.later' => 'Later',
			'student.homework.kinds.practice' => 'Practice',
			'student.homework.kinds.worksheet' => 'Worksheet',
			'student.homework.kinds.test' => 'Test',
			'student.homework.kinds.quiz' => 'Quiz',
			'student.homework.kinds.practiceSet' => 'Practice set',
			'student.homework.page.loading' => 'Loading your homework…',
			'student.homework.page.title' => 'Homework',
			'student.homework.page.subtitle' => 'Everything your teachers set, by when it’s due.',
			'student.homework.row.due' => 'Due',
			'student.homework.row.wasDue' => 'Was due',
			'student.homework.row.noDueDate' => 'No due date',
			'student.homework.status.started' => ({required Object done, required Object total}) => '${done} of ${total} done',
			'student.homework.status.notStarted' => 'Not started',
			'student.homework.status.marked' => 'Marked',
			'student.homework.status.waiting' => 'Waiting for marks',
			'student.homework.status.missed' => 'Missed',
			'student.homework.tabs.todo' => 'To do',
			'student.homework.tabs.done' => 'Done',
			'student.homework.tabs.missed' => 'Missed',
			'student.homework.tabs.allClasses' => 'All classes',
			'student.homework.week.todayTag' => ({required Object day}) => '${day} · today',
			'student.homework.week.nothingDue' => 'Nothing due',
			'student.homework.week.label.day' => ({required Object date, required Object what}) => '${date}: ${what}',
			'student.homework.week.label.dayToday' => ({required Object date, required Object what}) => '${date}, today: ${what}',
			'student.homework.week.label.nothing' => 'nothing due',
			'student.homework.week.label.some' => ({required Object count, required Object names}) => '${count} due, ${names}',
			'student.profile.account.title' => 'Account',
			'student.profile.account.thisDevice' => 'Signed in on this device',
			'student.profile.account.deviceHelp' => 'Signed-in devices aren’t listed yet.',
			'student.profile.account.deviceHelpEmail' => ({required Object email}) => '${email}. Signed-in devices aren’t listed yet.',
			'student.profile.account.signOut' => 'Sign out',
			'student.profile.account.download' => 'Download my data',
			'student.profile.account.downloadHelp' => 'Your profile, settings, classes, answers, doubts and Doodle chats as a JSON file.',
			'student.profile.account.savedTo' => ({required Object where}) => 'Saved to ${where}.',
			'student.profile.account.preparing' => 'Preparing…',
			'student.profile.account.downloaded' => 'Downloaded',
			'student.profile.account.downloads' => 'Downloads',
			'student.profile.details.yourName' => 'Your name',
			'student.profile.details.signedInAs' => ({required Object email}) => 'Signed in as ${email}',
			'student.profile.details.firstName' => 'First name',
			'student.profile.details.lastName' => 'Last name',
			'student.profile.details.lastNameHelp' => 'Your teachers see your first and last name.',
			'student.profile.details.classmateName' => 'Name classmates see',
			'student.profile.details.phone' => 'Phone',
			'student.profile.details.board' => 'Board',
			'student.profile.details.stateBoard' => 'State board',
			'student.profile.errors.load' => 'Couldn\'t load your settings. Check your connection and try again.',
			'student.profile.errors.save' => 'Couldn\'t save that. Check your connection and try again.',
			'student.profile.errors.guardians' => 'Couldn\'t load your family. Check your connection and try again.',
			'student.profile.errors.add' => 'Couldn\'t add them. Check your connection and try again.',
			'student.profile.errors.remove' => 'Couldn\'t remove them. Check your connection and try again.',
			'student.profile.errors.export' => 'Couldn\'t download your data. Check your connection and try again.',
			'student.profile.family.code.added' => ({required Object title}) => '${title} added',
			'student.profile.family.code.askEnter' => 'Ask them to enter this in Tarklo.',
			'student.profile.family.code.cantSend' => ({required Object contact}) => 'Tarklo can’t send it to ${contact} yet, so share it yourself. Once they enter it, they get your weekly summary.',
			'student.profile.family.code.cantSendThem' => 'Tarklo can’t send it to them yet, so share it yourself. Once they enter it, they get your weekly summary.',
			'student.profile.family.code.copy' => 'Copy the code',
			'student.profile.family.code.copied' => 'Code copied',
			'student.profile.family.code.done' => 'Done',
			'student.profile.family.form.title' => 'Add a family member',
			'student.profile.family.form.who' => 'Who',
			'student.profile.family.form.theirName' => 'Their name',
			'student.profile.family.form.phoneOrEmail' => 'Phone or email',
			'student.profile.family.form.cancel' => 'Cancel',
			'student.profile.family.form.addGetCode' => 'Add and get their code',
			'student.profile.family.form.adding' => 'Adding…',
			'student.profile.family.form.nameRequired' => 'Add their name.',
			'student.profile.family.form.contactRequired' => 'Add their phone number or email.',
			'student.profile.family.form.contactCheck' => 'Check the number or email and try again.',
			'student.profile.family.list.title' => 'Family',
			'student.profile.family.list.sub' => 'People who get your weekly summary. They never see your Doodle chats.',
			'student.profile.family.list.weekly' => 'Weekly summary',
			'student.profile.family.list.weeklyHelp' => 'Your marks and work handed in, once a week, to everyone linked here.',
			'student.profile.family.list.noOne' => 'No one added yet.',
			'student.profile.family.list.addTitle' => 'Add someone',
			'student.profile.family.list.addHelp' => 'They get a code to enter in Tarklo',
			'student.profile.family.list.add' => 'Add',
			'student.profile.family.list.remove' => 'Remove',
			'student.profile.family.list.removing' => 'Removing…',
			'student.profile.family.list.linked' => 'Linked',
			'student.profile.family.list.waitingCode' => 'Waiting for their code',
			'student.profile.family.list.askEnter' => 'Ask them to enter this in Tarklo',
			'student.profile.family.list.relations.mother' => 'Mother',
			'student.profile.family.list.relations.father' => 'Father',
			'student.profile.family.list.relations.guardian' => 'Guardian',
			'student.profile.family.list.relations.other' => 'Other',
			'student.profile.family.removal.title' => ({required Object name}) => 'Remove ${name}?',
			'student.profile.family.removal.titleThem' => 'Remove them?',
			'student.profile.family.removal.body' => 'They’ll stop getting your weekly summary. You can add them again later.',
			'student.profile.family.removal.toast' => ({required Object name}) => '${name} won’t get your summary now',
			'student.profile.family.removal.toastThey' => 'They won’t get your summary now',
			'student.profile.language.title' => 'Language and voice',
			'student.profile.language.sub' => 'The language Doodle answers in. Doodle still understands whatever you speak.',
			'student.profile.language.speed' => 'Doodle’s speaking speed',
			'student.profile.language.englishLines' => 'Show English under Doodle’s replies',
			'student.profile.language.englishHelp' => 'Helps when the subject’s words are in English',
			'student.profile.language.speeds.slow' => 'Slow',
			'student.profile.language.speeds.normal' => 'Normal',
			'student.profile.language.speeds.fast' => 'Fast',
			'student.profile.notify.title' => 'Notifications',
			'student.profile.notify.newHomework' => 'New homework',
			'student.profile.notify.newHomeworkHelp' => 'When a teacher sets something',
			'student.profile.notify.dueTomorrow' => 'Due tomorrow',
			'student.profile.notify.dueTomorrowHelp' => 'A reminder the day before',
			'student.profile.notify.marks' => 'Marks and feedback',
			'student.profile.notify.marksHelp' => 'When marked work comes back',
			'student.profile.notify.doubtReplies' => 'Replies to my doubts',
			'student.profile.notify.doubtRepliesHelp' => 'From your teachers',
			'student.profile.notify.quiet' => 'Quiet hours',
			'student.profile.notify.quietHelp' => 'No notifications between these times.',
			'student.profile.notify.from' => 'From',
			'student.profile.notify.to' => 'to',
			'student.profile.notify.quietFrom' => 'Quiet from',
			'student.profile.notify.quietUntil' => 'Quiet until',
			'student.profile.page.title' => 'Profile and settings',
			'student.profile.page.sub' => 'Your details, your language, and who sees what.',
			'student.profile.page.loading' => 'Loading your settings…',
			'student.profile.page.navLabel' => 'Settings sections',
			'student.profile.privacy.title' => 'Who sees what',
			'student.profile.privacy.teacherChats' => 'Teachers can read my Doodle chats',
			'student.profile.privacy.teacherChatsOn' => 'Your teachers can open your chats with Doodle.',
			'student.profile.privacy.teacherChatsOff' => 'Off: they see time spent with Doodle, not the chats.',
			'student.profile.privacy.classmateFull' => 'Classmates see my full name',
			'student.profile.privacy.seeName' => ({required Object name}) => 'They see ${name}.',
			'student.profile.privacy.seeFull' => 'They see your full name.',
			'student.profile.privacy.offName' => ({required Object name}) => 'Off: they see ${name}.',
			'student.profile.privacy.offChosen' => 'Off: they see the name you chose.',
			'student.profile.sections.profile' => 'Profile',
			'student.profile.sections.language' => 'Language and voice',
			'student.profile.sections.notify' => 'Notifications',
			'student.profile.sections.family' => 'Family',
			'student.profile.sections.privacy' => 'Who sees what',
			'student.profile.sections.account' => 'Account',
			'student.profile.sees.teachers' => 'Your teachers see',
			'student.profile.sees.answers' => 'Your answers, marks and working',
			'student.profile.sees.doubts' => 'Doubts you send them',
			'student.profile.sees.chats' => 'Your Doodle chats',
			'student.profile.sees.time' => 'Time spent with Doodle, not the chats',
			'student.profile.sees.attendance' => 'Attendance',
			'student.profile.sees.you' => 'Only you see',
			'student.profile.sees.yourChats' => 'Your Doodle chats, unless you share one with a doubt',
			'student.profile.sees.yourData' => 'Your settings and your downloaded data',
			'student.profile.sees.classmates' => 'Classmates see',
			'student.profile.sees.fullName' => 'Your full name in class lists and comments',
			'student.profile.sees.chosenName' => 'The name you chose, in class lists and comments',
			'student.profile.shared.saving' => 'Saving…',
			'student.profile.shared.saved' => 'Saved',
			'student.profile.shared.choose' => 'Choose',
			'student.profile.shared.notSet' => 'not set',
			'student.profile.shared.selectLabel' => ({required Object label, required Object value}) => '${label}: ${value}',
			'student.profile.shared.tryAgain' => 'Try again',
			'student.profile.validation.firstNameRequired' => 'Add your first name. Your teachers see it on your work.',
			'student.profile.validation.tooLong' => ({required Object max}) => 'Keep it under ${max} characters.',
			'student.profile.validation.classmateRequired' => 'Add the name classmates see, like your first name.',
			'student.profile.validation.phoneChars' => 'Use digits only, with + and the country code if you like.',
			'student.profile.validation.phoneShort' => 'That number looks too short. Check it and try again.',
			'student.profile.validation.phoneLong' => 'That number looks too long. Check it and try again.',
			'student.progress.activity.title' => 'Last 8 weeks',
			'student.progress.activity.sub' => 'Homework and answers',
			'student.progress.activity.none' => 'No activity in the last 8 weeks.',
			'student.progress.activity.some' => ({required Object days, required Object total}) => 'Active on ${days} of the last 56 days, ${total} things done.',
			'student.progress.activity.less' => 'Less',
			'student.progress.activity.more' => 'More',
			'student.progress.activity.weekdays.0' => 'M',
			'student.progress.activity.weekdays.1' => '',
			'student.progress.activity.weekdays.2' => 'W',
			'student.progress.activity.weekdays.3' => '',
			'student.progress.activity.weekdays.4' => 'F',
			'student.progress.activity.weekdays.5' => '',
			'student.progress.activity.weekdays.6' => '',
			'student.progress.activity.nothing' => 'Nothing that day',
			'student.progress.activity.things' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} thing done', other: '${n} things done', ), 
			'student.progress.chapters.title' => 'Chapters',
			'student.progress.chapters.sub' => 'Weakest first',
			'student.progress.chapters.empty' => 'Chapters show here once some of your work is marked.',
			'student.progress.chapters.practise' => 'Practise with Doodle',
			'student.progress.chapters.notConnected' => ({required Object chapter}) => 'Doodle isn\'t connected yet, so it can\'t make a practice set on ${chapter}. Your teacher can still help: ask them from Doubts.',
			'student.progress.errors.load' => 'Couldn\'t load your progress. Check your connection and try again.',
			'student.progress.errors.goal' => 'Couldn\'t save your goal. Check your connection and try again.',
			'student.progress.errors.family' => 'Couldn\'t save that. Check your connection and try again.',
			'student.progress.family.title' => 'Share with my family',
			'student.progress.family.loadError' => 'Couldn\'t load your sharing settings. Check your connection and try again.',
			'student.progress.family.weekly' => 'Weekly summary',
			'student.progress.family.help' => 'Your marks and work handed in, once a week. Never your Doodle chats.',
			'student.progress.family.helpWho' => ({required Object who}) => '${who} Never your Doodle chats.',
			'student.progress.family.none' => 'No one added yet.',
			'student.progress.family.waiting' => ({required Object names}) => 'Waiting for ${names} to enter their code.',
			'student.progress.family.goesTo' => ({required Object names}) => 'Goes to ${names}.',
			'student.progress.family.link' => 'Add or remove family in Profile',
			'student.progress.goal.title' => 'My goal',
			'student.progress.goal.loadError' => 'Couldn\'t load your goal. Check your connection and try again.',
			'student.progress.goal.remove' => 'Remove',
			'student.progress.goal.pick' => 'Pick an average to aim for, against your own marks.',
			'student.progress.goal.set' => 'Set a goal',
			'student.progress.goal.aiming' => 'Average I’m aiming for',
			'student.progress.goal.lower' => 'Lower my goal by 5',
			'student.progress.goal.raise' => 'Raise my goal by 5',
			'student.progress.goal.current' => ({required Object value}) => 'Goal ${value}%',
			'student.progress.goal.marksLater' => 'Your marks will show against it once some work is marked.',
			'student.progress.goal.reached' => ({required Object at}) => 'You’re at ${at}%. That’s at or above your goal.',
			'student.progress.goal.reachedIn' => ({required Object at, required Object subject}) => 'You’re at ${at}% in ${subject}. That’s at or above your goal.',
			'student.progress.goal.toGo' => ({required num n, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You’re at ${at}%. ${n} point to go.', other: 'You’re at ${at}%. ${n} points to go.', ), 
			'student.progress.goal.toGoIn' => ({required num n, required Object at, required Object subject}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You’re at ${at}% in ${subject}. ${n} point to go.', other: 'You’re at ${at}% in ${subject}. ${n} points to go.', ), 
			'student.progress.lost.title' => 'Where I lose marks',
			'student.progress.lost.empty' => 'Nothing lost so far in your marked work.',
			'student.progress.lost.points' => 'Points you miss most',
			'student.progress.lost.source' => 'From your teachers’ marking points this term.',
			'student.progress.lost.label' => ({required Object type, required Object share, required Object lost, required Object possible}) => '${type}: ${share}% of the marks you lost, ${lost} of ${possible}',
			'student.progress.lost.tip' => ({required Object lost, required Object possible}) => 'Lost ${lost} of ${possible} marks',
			'student.progress.lost.times' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'once', other: '${n} times', ), 
			'student.progress.lost.types.mcq' => 'MCQ',
			'student.progress.lost.types.msq' => 'MSQ',
			'student.progress.lost.types.nat' => 'Numerical',
			'student.progress.lost.types.fillBlank' => 'Blanks',
			'student.progress.lost.types.match' => 'Match',
			'student.progress.lost.types.ordering' => 'Ordering',
			'student.progress.lost.types.subjective' => 'Written',
			'student.progress.marks.title' => 'My marks',
			'student.progress.marks.last' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'your last piece of work', other: 'last ${n} pieces of work', ), 
			'student.progress.marks.empty' => 'No marked work yet. Your marks show here once a teacher releases them.',
			'student.progress.marks.tipFallback' => 'Marked work',
			'student.progress.marks.summary' => ({required num n, required Object parts}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'My marks on the last piece of work, oldest first: ${parts}.', other: 'My marks on the last ${n} pieces of work, oldest first: ${parts}.', ), 
			'student.progress.marks.summaryAverage' => ({required Object pct}) => ' Your average is ${pct}.',
			'student.progress.marks.myAverage' => ({required Object pct}) => 'my average ${pct}',
			'student.progress.numbers.average' => 'My average',
			'student.progress.numbers.subjectAverage' => ({required Object subject}) => '${subject} average',
			'student.progress.numbers.onTime' => 'Handed in on time',
			'student.progress.numbers.notTracked' => 'Not tracked yet',
			'student.progress.numbers.withDoodle' => 'With Doodle this week',
			'student.progress.numbers.withDoodleOn' => ({required Object subject}) => 'With Doodle on ${subject}',
			'student.progress.numbers.connectedNote' => 'Shows once Doodle is connected',
			'student.progress.numbers.inARow' => 'In a row',
			'student.progress.numbers.changeSame' => 'Same as the 3 months before',
			'student.progress.numbers.changeUp' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Up ${n} point on the 3 months before', other: 'Up ${n} points on the 3 months before', ), 
			'student.progress.numbers.changeDown' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Down ${n} point on the 3 months before', other: 'Down ${n} points on the 3 months before', ), 
			'student.progress.numbers.days' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} day', other: '${n} days', ), 
			'student.progress.numbers.onTimeNone' => 'Nothing due yet',
			'student.progress.numbers.onTimeMissed' => ({required Object n}) => 'Missed ${n}',
			'student.progress.numbers.onTimeAll' => 'Every one so far',
			'student.progress.numbers.onTimeLate' => ({required Object n}) => '${n} handed in late',
			'student.progress.numbers.streakNone' => 'Hand in or save an answer to start one',
			'student.progress.numbers.streakToday' => 'Start one today',
			'student.progress.numbers.streakBest' => 'Your best yet',
			'student.progress.numbers.streakBestDays' => ({required Object days}) => 'Best: ${days}',
			'student.progress.page.title' => 'My progress',
			'student.progress.page.sub' => 'How you’re doing against yourself. Only you, your teachers and family you choose see this.',
			'student.progress.page.loading' => 'Loading your progress…',
			'student.progress.page.emptyTitle' => 'Nothing to show yet',
			'student.progress.page.emptyBody' => 'Join a class and hand in some work. Your progress shows here, against your own past.',
			'student.progress.page.join' => 'Join a class',
			'student.progress.page.allSubjects' => 'All subjects',
			'student.progress.page.tryAgain' => 'Try again',
			'student.progress.save.saving' => 'Saving…',
			'student.progress.save.saved' => 'Saved',
			'student.progress.save.failed' => 'Couldn\'t save that. Try again.',
			'student.today.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'student.today.counts.done' => ({required Object done, required Object total}) => '${done} of ${total} done',
			'student.today.doodle.title' => 'Stuck? Ask Doodle.',
			'student.today.doodle.body' => 'Type or talk in Hindi, Hinglish, Tamil or English. Doodle gives hints, not answers.',
			'student.today.doodle.talk' => 'Talk to Doodle',
			'student.today.doodle.type' => 'Type instead',
			'student.today.doubts.title' => 'My doubts',
			'student.today.doubts.all' => 'All',
			'student.today.doubts.answered' => ({required Object n}) => '${n} answered',
			'student.today.doubts.open' => ({required Object n}) => '${n} open',
			'student.today.doubts.empty' => 'No doubts yet. When you’re stuck, ask Doodle or your teacher.',
			'student.today.doubts.openDoubt' => ({required Object text}) => 'Open doubt: ${text}',
			'student.today.doubts.moreTime' => ({required Object name}) => 'More time · ${name}',
			'student.today.doubts.status.answered' => 'Answered',
			'student.today.doubts.status.solved' => 'Solved',
			'student.today.doubts.status.inClass' => 'In class',
			'student.today.doubts.status.withdrawn' => 'Withdrawn',
			'student.today.doubts.status.waiting' => 'Waiting',
			'student.today.errors.load' => 'Couldn\'t load your day. Check your connection and try again.',
			'student.today.format.relDay.today' => 'Today',
			'student.today.format.relDay.tomorrow' => 'Tomorrow',
			'student.today.format.relDay.yesterday' => 'Yesterday',
			'student.today.format.due.none' => 'No due date',
			'student.today.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'student.today.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'student.today.format.due.on' => ({required Object date}) => 'Due ${date}',
			'student.today.format.due.closedYesterday' => 'Closed yesterday',
			'student.today.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'student.today.format.ago.now' => 'Just now',
			'student.today.format.ago.minutes' => ({required Object n}) => '${n} min ago',
			'student.today.format.ago.hours' => ({required Object n}) => '${n} h ago',
			'student.today.homework.title' => 'Homework',
			'student.today.homework.all' => 'All homework',
			'student.today.homework.empty' => 'Nothing to do right now. New homework shows up here.',
			'student.today.homework.start' => 'Start',
			'student.today.homework.continueWork' => 'Continue',
			'student.today.homework.continueQ' => ({required Object n}) => 'Continue with Q${n}',
			'student.today.line.join' => '. ',
			'student.today.line.end' => '.',
			'student.today.line.none' => 'Nothing due this week',
			'student.today.line.allHandedIn' => 'Everything due this week is handed in',
			'student.today.line.left' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} thing due this week', other: '${n} things due this week', ), 
			'student.today.line.streakStart' => 'Day 1 of a new streak',
			'student.today.line.streakDays' => ({required Object n}) => '${n} days in a row',
			'student.today.marked.title' => 'Just marked',
			'student.today.marked.yourTeacher' => 'Your teacher',
			'student.today.marked.markedIt' => ({required Object teacher}) => '${teacher} marked it. Open it to see where your marks came from.',
			'student.today.marked.teacherSays' => ({required Object teacher}) => '${teacher}: ',
			'student.today.marked.seeFeedback' => 'See feedback',
			'student.today.page.loading' => 'Getting your day ready…',
			'student.today.page.namaste' => 'Namaste',
			'student.today.page.namasteName' => ({required Object name}) => 'Namaste, ${name}',
			'student.today.posts.title' => 'From your classes',
			'student.today.posts.all' => 'All classes',
			'student.today.posts.empty' => 'No new posts from your classes.',
			'student.today.posts.open' => ({required Object name}) => 'Open ${name}',
			'student.today.posts.pinned' => 'Pinned',
			'student.today.timetable.title' => 'Today’s classes',
			'student.today.timetable.empty' => 'No classes on the timetable today.',
			'student.today.timetable.now' => 'Now',
			'student.today.timetable.present' => 'Present',
			'student.today.timetable.late' => 'Late',
			'student.today.timetable.absent' => 'Absent',
			'student.today.week.title' => 'This week',
			'student.today.week.handedIn' => 'Handed in',
			'student.today.week.due' => 'Due this week',
			'student.today.week.average' => 'Average',
			'student.today.week.averageOnceMarked' => 'Average, once marked',
			'student.today.week.withDoodle' => 'With Doodle',
			'student.today.week.notTracked' => 'Not tracked yet',
			'student.work.answers.choice.pickEvery' => 'Pick every option that is right.',
			'student.work.answers.choice.option' => ({required Object letter, required Object text}) => 'Option ${letter}: ${text}',
			'student.work.answers.fill.blank' => ({required Object n}) => 'Blank ${n}',
			'student.work.answers.match.listOne' => 'List I',
			'student.work.answers.match.listTwo' => 'List II',
			'student.work.answers.match.many' => 'An item in List I can match more than one in List II.',
			'student.work.answers.match.pick' => 'Pick',
			'student.work.answers.match.pickAll' => 'Pick all that match',
			'student.work.answers.match.matchNone' => ({required Object row}) => 'Match for ${row}: not picked',
			'student.work.answers.match.matchSome' => ({required Object row, required Object picked}) => 'Match for ${row}: ${picked}',
			'student.work.answers.numerical.label' => 'Your answer, the number',
			'student.work.answers.numerical.hint' => 'Answer',
			'student.work.answers.numerical.noUnit' => 'No unit',
			'student.work.answers.numerical.unit' => 'Unit',
			'student.work.answers.numerical.unitNone' => 'Unit: none. Pick a unit',
			'student.work.answers.numerical.unitSome' => ({required Object unit}) => 'Unit: ${unit}. Pick a unit',
			'student.work.answers.numerical.help' => 'Write the number only. Pick the unit from the list.',
			'student.work.answers.ordering.up' => ({required Object item}) => 'Move "${item}" up',
			'student.work.answers.ordering.down' => ({required Object item}) => 'Move "${item}" down',
			'student.work.answers.ordering.help' => 'Use the arrows to move a step up or down.',
			'student.work.answers.ordering.right' => 'This order is right',
			'student.work.answers.response.none' => 'No answer',
			'student.work.answers.working.photo' => 'Photo of your working',
			'student.work.answers.working.add' => 'Add a photo of your working',
			'student.work.answers.working.another' => 'Add another photo',
			'student.work.answers.working.adding' => 'Adding the photo…',
			'student.work.answers.working.remove' => ({required Object name}) => 'Remove ${name}',
			'student.work.answers.working.required' => ({required Object teacher}) => '${teacher} asks for your working on this one.',
			'student.work.answers.working.method' => ({required Object teacher}) => '${teacher} marks the method too, so a photo of your rough work helps.',
			'student.work.answers.working.optional' => ({required Object teacher}) => 'A photo of your rough work helps ${teacher} see your method.',
			'student.work.answers.working.pickerTitle' => 'Add a photo of your working',
			'student.work.answers.written.label' => 'Your answer',
			_ => null,
		} ?? switch (path) {
			'student.work.answers.written.hint' => 'Write your answer',
			'student.work.answers.written.hintCompact' => 'Working and answer',
			'student.work.attempt.questions' => 'Questions',
			'student.work.attempt.answeredOf' => ({required Object answered, required Object total}) => '${answered} of ${total} answered',
			'student.work.attempt.reviewSubmit' => 'Review and submit',
			'student.work.attempt.saves' => 'Your answers save as you go. You can leave and come back any time.',
			'student.work.attempt.savesBefore' => ({required Object date}) => 'Your answers save as you go. You can leave and come back before ${date}.',
			'student.work.attempt.legendAnswered' => 'Answered',
			'student.work.attempt.legendNotAnswered' => 'Not answered',
			'student.work.attempt.legendFlagged' => 'Flagged to check',
			'student.work.attempt.tileQuestion' => ({required Object n}) => 'Question ${n}',
			'student.work.attempt.tileAnswered' => 'answered',
			'student.work.attempt.tileNotAnswered' => 'not answered',
			'student.work.attempt.tileFlagged' => 'flagged',
			'student.work.attempt.tileCurrent' => 'current',
			'student.work.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} question', other: '${n} questions', ), 
			'student.work.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} mark', other: '${n} marks', ), 
			'student.work.counts.words' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} word', other: '${n} words', ), 
			'student.work.counts.wordsRange' => ({required Object words, required Object min, required Object max}) => '${words} · aim for ${min}–${max}',
			'student.work.counts.wordsAtLeast' => ({required Object words, required Object min}) => '${words} · aim for at least ${min}',
			'student.work.counts.wordsUpTo' => ({required Object words, required Object max}) => '${words} · aim for up to ${max}',
			'student.work.errors.load' => 'Couldn\'t load this work. Check your connection and try again.',
			'student.work.errors.save' => 'Couldn\'t save your answer. Check your connection; it stays here and saves when you\'re back.',
			'student.work.errors.photo' => 'Couldn\'t add the photo. Check your connection and try again.',
			'student.work.errors.submit' => 'Couldn\'t hand it in. Check your connection and try again.',
			'student.work.errors.ask' => 'Couldn\'t send your message. Check your connection and try again.',
			'student.work.errors.gone' => 'This work isn\'t here any more. Your teacher may have removed it.',
			'student.work.errors.unsaved' => 'Some answers haven\'t saved yet, so nothing was handed in. Check your connection and try again.',
			'student.work.errors.photoType' => 'Add a photo (PNG, JPEG, WebP or HEIC) or a PDF.',
			'student.work.errors.photoSize' => 'That file is over 8 MB. Try a smaller photo.',
			'student.work.errors.tryAgain' => 'Try again',
			'student.work.format.due.none' => 'No due date',
			'student.work.format.due.todayAt' => ({required Object time}) => 'Due today, ${time}',
			'student.work.format.due.tomorrowAt' => ({required Object time}) => 'Due tomorrow, ${time}',
			'student.work.format.due.on' => ({required Object date}) => 'Due ${date}',
			'student.work.format.due.closedYesterday' => 'Closed yesterday',
			'student.work.format.due.closed' => ({required Object date}) => 'Closed ${date}',
			'student.work.handedIn.submittedTo' => ({required Object teacher}) => 'Submitted to ${teacher}',
			'student.work.handedIn.summary' => ({required Object title, required Object answered, required Object total}) => '${title} · ${answered} of ${total} answered',
			'student.work.handedIn.at' => ({required Object date, required Object time}) => ' · ${date}, ${time}',
			'student.work.handedIn.releasesWritten' => ({required Object teacher}) => '${teacher} releases marks after checking the written answers. You\'ll get a notification, and Doodle can then help you with anything you lost marks on.',
			'student.work.handedIn.releases' => ({required Object teacher}) => '${teacher} releases marks after checking them. You\'ll get a notification, and Doodle can then help you with anything you lost marks on.',
			'student.work.handedIn.marksLater' => ({required Object teacher}) => 'Marks come after ${teacher} checks them. You\'ll get a notification when they\'re out.',
			'student.work.handedIn.back' => 'Back to homework',
			'student.work.handedIn.show' => 'See my answers',
			'student.work.handedIn.hide' => 'Hide my answers',
			'student.work.handedIn.yourAnswers' => 'Your answers. You can\'t change them now.',
			'student.work.kinds.practice' => 'Practice',
			'student.work.kinds.worksheet' => 'Worksheet',
			'student.work.kinds.test' => 'Test',
			'student.work.kinds.quiz' => 'Quiz',
			'student.work.kinds.practiceSet' => 'Practice set',
			'student.work.page.loading' => 'Opening your work…',
			'student.work.page.handedIn' => 'Handed in',
			'student.work.page.handedInOn' => ({required Object date}) => 'handed in ${date}',
			'student.work.page.backToHomework' => 'Back to homework',
			'student.work.page.noQuestionsTitle' => 'No questions here yet.',
			'student.work.page.noQuestionsBody' => 'Your teacher hasn’t added any questions to this one.',
			'student.work.page.missedUntil' => ({required Object teacher, required Object date}) => 'Missed · ${teacher} accepts it until ${date}',
			'student.work.page.missedStill' => 'Missed · you can still hand it in',
			'student.work.page.doodleOff' => ({required Object kind}) => 'Doodle is off for this ${kind}',
			'student.work.question.hint' => 'Get a hint from Doodle',
			'student.work.question.previous' => 'Previous',
			'student.work.question.next' => 'Next',
			'student.work.question.flag' => 'Flag to check',
			'student.work.question.flagged' => 'Flagged',
			'student.work.question.flagOff' => 'Flagged to check. Remove the flag',
			'student.work.result.box.lastN' => ({required Object n, required Object subject}) => 'Your last ${n} in ${subject}',
			'student.work.result.box.noteFrom' => ({required Object teacher}) => '${teacher}’s note',
			'student.work.result.box.fullMarks' => 'Full marks on every question.',
			'student.work.result.box.whereWent' => ({required Object marks}) => 'Where the ${marks} went',
			'student.work.result.box.getBack' => ({required Object marks}) => 'Get those ${marks} back',
			'student.work.result.box.doodleOffer' => 'Doodle can make a short practice on exactly what you lost.',
			'student.work.result.box.practise' => 'Practise with Doodle',
			'student.work.result.box.doodleOff' => 'Doodle isn\'t connected yet, so it can\'t make this practice. You can still ask your teacher about a mark below.',
			'student.work.result.list.title' => 'Question by question',
			'student.work.result.list.all' => ({required Object n}) => 'All ${n}',
			'student.work.result.list.lostOnly' => 'Where I lost marks',
			'student.work.result.list.noLostTitle' => 'No marks lost',
			'student.work.result.list.noLostBody' => 'Full marks on every question. Well done.',
			'student.work.result.question.notMarked' => 'Not marked',
			'student.work.result.question.yourAnswer' => 'Your answer',
			'student.work.result.question.markingPoints' => 'Marking points',
			'student.work.result.question.notMarkedYet' => 'Not marked yet.',
			'student.work.result.question.rightAnswer' => 'Right answer',
			'student.work.result.question.partRight' => ({required Object marks, required Object points}) => 'Part of it is right: ${marks} of ${points}',
			'student.work.result.question.partNotAll' => 'Not all of it matched the answer',
			'student.work.result.question.noMatch' => 'Didn\'t match the answer this time',
			'student.work.result.question.answerKey' => ({required Object answer}) => 'Answer: ${answer}',
			'student.work.result.question.practiseThis' => 'Practise this with Doodle',
			'student.work.result.question.askAbout' => 'Ask about this mark',
			'student.work.result.question.askTitle' => ({required Object teacher, required Object label}) => 'Ask ${teacher} about ${label}',
			'student.work.result.question.askBody' => ({required Object teacher}) => '${teacher} sees your answer and the marking points with your question. The mark only changes if your teacher decides.',
			'student.work.result.question.askSeed' => 'Can you explain why this lost a mark?',
			'student.work.result.question.askHint' => 'What do you want to ask?',
			'student.work.result.question.cancel' => 'Cancel',
			'student.work.result.question.send' => ({required Object teacher}) => 'Send to ${teacher}',
			'student.work.result.question.sending' => 'Sending…',
			'student.work.result.question.sent' => ({required Object teacher}) => 'Sent to ${teacher}. You\'ll see the reply in Doubts.',
			'student.work.result.question.openDoubts' => 'Open in Doubts',
			'student.work.review.title' => 'Review before you submit',
			'student.work.review.intro' => 'Check anything flagged or blank. After you submit, you can\'t change your answers.',
			'student.work.review.colQuestion' => 'Question',
			'student.work.review.colType' => 'Type',
			'student.work.review.colMarks' => 'Marks',
			'student.work.review.colStatus' => 'Status',
			'student.work.review.answered' => 'Answered',
			'student.work.review.notAnswered' => 'Not answered',
			'student.work.review.flagged' => 'Flagged',
			'student.work.review.goTo' => ({required Object n}) => 'Go to Q${n}',
			'student.work.review.blanks' => ({required Object count, required Object list}) => '${count} not answered: ${list}. You can still submit.',
			'student.work.review.submitKind' => ({required Object kind}) => 'Submit ${kind}',
			'student.work.review.back' => 'Back to questions',
			'student.work.review.confirmTitle' => ({required Object title}) => 'Submit ${title}?',
			'student.work.review.confirmBody' => ({required Object answered, required Object total}) => 'You answered ${answered} of ${total} questions. Once you submit, you can\'t change your answers.',
			'student.work.review.confirmBodyFlagged' => ({required Object answered, required Object total, required Object flagged}) => 'You answered ${answered} of ${total} questions and flagged ${flagged}. Once you submit, you can\'t change your answers.',
			'student.work.review.keepChecking' => 'Keep checking',
			'student.work.review.submit' => 'Submit',
			'student.work.review.submitting' => 'Submitting…',
			'student.work.save.saving' => 'Saving…',
			'student.work.save.saved' => 'Saved',
			'student.work.save.notSaved' => 'Not saved yet',
			'student.work.save.tryAgain' => 'Try again',
			'student.work.teacher.fallback' => 'your teacher',
			'student.work.teacher.fallbackCap' => 'Your teacher',
			'student.work.types.group' => 'Question group',
			'student.work.types.trueFalse' => 'True or false',
			'student.work.types.assertionReason' => 'Assertion and reason',
			'student.work.types.essay' => 'Essay',
			'student.work.types.mcq' => 'Multiple choice',
			'student.work.types.msq' => 'Pick all that apply',
			'student.work.types.nat' => 'Numerical',
			'student.work.types.subjective' => 'Written answer',
			'student.work.types.fillBlank' => 'Fill in the blanks',
			'student.work.types.match' => 'Match the following',
			'student.work.types.ordering' => 'Put in order',
			'system.banner.back' => 'Back online.',
			'system.banner.checking' => 'Checking…',
			'system.banner.offline' => 'You\'re offline. We\'ll keep trying to reach Tarklo.',
			'system.banner.tryNow' => 'Try now',
			'system.soon.badge' => 'COMING SOON',
			'system.soon.planned' => ({required Object when}) => 'Planned for ${when}. Plans can change.',
			'system.soon.back' => 'Back to Today',
			'system.soon.liveClasses.title' => 'Live classes',
			'system.soon.liveClasses.lead' => 'Teach online from Tarklo, with attendance, the recording and the doubts from class kept in one place.',
			'system.soon.liveClasses.planned' => 'early 2027',
			'system.soon.liveClasses.startTitle' => 'Start from a class',
			'system.soon.liveClasses.startBody' => 'One click from the class page. Students join from their homework list.',
			'system.soon.liveClasses.attendanceTitle' => 'Attendance on its own',
			'system.soon.liveClasses.attendanceBody' => 'Whoever joins is marked present. You fix the rest.',
			'system.soon.liveClasses.doubtsTitle' => 'Doubts after class',
			'system.soon.liveClasses.doubtsBody' => 'Questions in the chat go to Doubts, grouped by Folio.',
			'system.status.goToToday' => 'Go to Today',
			'system.status.tryAgain' => 'Try again',
			'system.status.trying' => 'Trying',
			'system.status.goBack' => 'Go back',
			'system.status.continueButton' => 'Continue',
			'system.status.copy' => 'Copy',
			'system.status.copyCode' => 'Copy error code',
			'system.status.codeCopied' => 'Error code copied',
			'system.status.errorId' => ({required Object id}) => 'Error ${id}',
			'system.status.typeAll' => ({required Object n}) => 'Type all ${n} letters',
			'system.status.joinWithCode' => 'Join with code',
			'system.status.notFound.title' => 'This page isn\'t here',
			'system.status.notFound.body' => 'The link may be old, or the page was moved or deleted. Nothing you did went wrong.',
			'system.status.serverError.title' => 'Something went wrong on our side',
			'system.status.serverError.body' => 'We couldn\'t load this page. Try again in a moment.',
			'system.status.serverError.contact' => 'If it keeps happening, send this code to support@tarklo.app.',
			'system.status.offline.title' => 'You\'re offline',
			'system.status.offline.body' => 'This page needs the internet. Check your connection, then try again.',
			'system.status.offline.backTitle' => 'You\'re back online',
			'system.status.offline.backBody' => 'Tarklo can reach the server again.',
			'system.status.maintenance.title' => 'Tarklo is being updated',
			'system.status.maintenance.soon' => 'We\'ll be back soon. Nothing is lost.',
			'system.status.maintenance.by' => ({required Object time}) => 'We\'ll be back by ${time}. Nothing is lost.',
			'system.status.noAccess.title' => 'You don\'t have access to this',
			'system.status.noAccess.body' => 'It belongs to a class you\'re not in, or its owner hasn\'t shared it with you.',
			'system.status.expiredLink.title' => 'This invite link has expired',
			'system.status.expiredLink.body' => 'Class links stop working after 7 days, or when the teacher makes a new code. Ask for a new one, or type the code from the board.',
			'teacherProfile.account.title' => 'Sign-in and devices',
			'teacherProfile.account.signedIn' => 'Signed in as',
			'teacherProfile.account.password' => 'Password',
			'teacherProfile.account.passwordHelp' => ({required Object email}) => 'Set or change it by email. We send a link to ${email}.',
			'teacherProfile.account.passwordButton' => 'Email me a link',
			'teacherProfile.account.passwordSending' => 'Sending…',
			'teacherProfile.account.passwordSent' => 'We’ve emailed you a link to set a password',
			'teacherProfile.account.passwordError' => 'Couldn’t send the email. Check your connection and try again.',
			'teacherProfile.account.email' => 'Email address',
			'teacherProfile.account.emailHelp' => 'Changing it sends a confirmation to the new address. The old one keeps working until then.',
			'teacherProfile.account.devices' => 'Signed in on',
			'teacherProfile.account.thisDevice' => 'This browser',
			'teacherProfile.account.thisDevicePill' => 'This device',
			'teacherProfile.account.otherDevices' => 'Other devices are not listed yet.',
			'teacherProfile.account.signOut' => 'Sign out',
			'teacherProfile.account.changeEmail' => 'Change email',
			'teacherProfile.billing.title' => 'Plan and billing',
			'teacherProfile.billing.sub' => 'Students are never charged and never lose access to their marked work.',
			'teacherProfile.billing.soonTitle' => 'Billing is not open yet',
			'teacherProfile.billing.soonBody' => 'Nothing is being charged. When plans open, this is where you will see your plan, renewals, invoices and your payment method.',
			'teacherProfile.billing.points.0' => 'Your plan and when it renews',
			'teacherProfile.billing.points.1' => 'Folio actions used this month',
			'teacherProfile.billing.points.2' => 'Invoices with GST downloads',
			'teacherProfile.billing.points.3' => 'Payment method',
			'teacherProfile.data.title' => 'Your data',
			'teacherProfile.data.download' => 'Download my data',
			'teacherProfile.data.downloadHelp' => 'Your profile, settings, classes, assignments and doubts as one file.',
			'teacherProfile.data.downloadButton' => 'Download',
			'teacherProfile.data.downloading' => 'Preparing…',
			'teacherProfile.data.downloaded' => 'Downloaded',
			'teacherProfile.data.downloadError' => 'Couldn\'t download your data. Check your connection and try again.',
			'teacherProfile.data.delete' => 'Delete my account',
			'teacherProfile.data.deleteHelp' => 'Deleting an account is not available in the app yet.',
			'teacherProfile.folio.title' => 'Folio',
			'teacherProfile.folio.introTitle' => 'Folio drafts; you decide.',
			'teacherProfile.folio.introBody' => 'Nothing reaches students until you send it. These settings change how Folio talks and what it gets ready for you.',
			'teacherProfile.folio.language' => 'Folio’s language',
			'teacherProfile.folio.languageHelp' => 'For replies and voice. You can still speak any language.',
			'teacherProfile.folio.langEn' => 'English',
			'teacherProfile.folio.langHinglish' => 'Hinglish',
			'teacherProfile.folio.langHi' => 'Hindi',
			'teacherProfile.folio.readBack' => 'Read back before every change',
			'teacherProfile.folio.readBackHelp' => 'Folio says what it will create, send or mark, and waits for your yes. Always on.',
			'teacherProfile.folio.draftMarks' => 'Draft marks for written answers when they come in',
			'teacherProfile.folio.draftMarksHelp' => 'Ready for you to review in Classes. Students see nothing until you release.',
			'teacherProfile.folio.groupDoubts' => 'Group student doubts into themes',
			'teacherProfile.folio.groupDoubtsHelp' => 'Doubts shows where students stop, with a suggested re-teach.',
			'teacherProfile.folio.readDocs' => 'Let Folio read my uploaded documents',
			'teacherProfile.folio.readDocsHelp' => 'Your syllabus, notes and NCERT chapters, so answers cite the page.',
			'teacherProfile.folio.voiceSpeed' => 'Folio’s voice speed',
			'teacherProfile.folio.voiceSpeedHelp' => 'For Talk to Folio',
			'teacherProfile.folio.slower' => 'Slower',
			'teacherProfile.folio.normal' => 'Normal',
			'teacherProfile.folio.faster' => 'Faster',
			'teacherProfile.notify.title' => 'Notifications',
			'teacherProfile.notify.sub' => 'Choose where each one reaches you. Account and security emails always come, so you never miss a sign-in alert or a receipt.',
			'teacherProfile.notify.colWhat' => 'What',
			'teacherProfile.notify.colApp' => 'In Tarklo',
			'teacherProfile.notify.colEmail' => 'Email',
			'teacherProfile.notify.required' => 'Required',
			'teacherProfile.notify.inApp' => ({required Object what}) => '${what} in Tarklo',
			'teacherProfile.notify.byEmail' => ({required Object what}) => '${what} by email',
			'teacherProfile.notify.groups.classes' => 'Classes',
			'teacherProfile.notify.groups.marking' => 'Marking',
			'teacherProfile.notify.groups.doubts' => 'Doubts',
			'teacherProfile.notify.groups.summaries' => 'Summaries',
			'teacherProfile.notify.groups.alwaysOn' => 'Always on',
			'teacherProfile.notify.events.homeworkHandedIn.title' => 'Homework handed in',
			'teacherProfile.notify.events.homeworkHandedIn.detail' => 'When students hand in, bundled per assignment',
			'teacherProfile.notify.events.studentsJoined.title' => 'Students joined a class',
			'teacherProfile.notify.events.studentsJoined.detail' => 'Once a day, if anyone joined with the code',
			'teacherProfile.notify.events.classComments.title' => 'Comments on class posts',
			'teacherProfile.notify.events.classComments.detail' => '',
			'teacherProfile.notify.events.folioDraftedMarks.title' => 'Folio drafted marks',
			'teacherProfile.notify.events.folioDraftedMarks.detail' => 'Written answers ready for you to review',
			'teacherProfile.notify.events.extensionRequests.title' => 'Asked for more time',
			'teacherProfile.notify.events.extensionRequests.detail' => 'A student requested an extension',
			'teacherProfile.notify.events.markQuestions.title' => 'Asked about a mark',
			'teacherProfile.notify.events.markQuestions.detail' => 'A student questioned a mark',
			'teacherProfile.notify.events.doubtsDigest.title' => 'Doubts digest',
			'teacherProfile.notify.events.doubtsDigest.detail' => 'Open doubts grouped by Folio, once a day',
			'teacherProfile.notify.events.urgentDoubts.title' => 'Urgent doubts',
			'teacherProfile.notify.events.urgentDoubts.detail' => 'Many students stuck before a test is due',
			'teacherProfile.notify.events.weeklySummary.title' => 'Weekly summary',
			'teacherProfile.notify.events.weeklySummary.detail' => 'Time given back, and where classes are stuck',
			'teacherProfile.notify.events.productNews.title' => 'Product news',
			'teacherProfile.notify.events.productNews.detail' => 'New features. At most twice a month',
			'teacherProfile.notify.events.account.title' => 'Account and security',
			'teacherProfile.notify.events.account.detail' => 'Sign-in alerts, password and email changes',
			'teacherProfile.notify.events.billing.title' => 'Billing',
			'teacherProfile.notify.events.billing.detail' => 'Receipts, failed payments, trial ending',
			'teacherProfile.notify.digestBefore' => 'Send the doubts digest at',
			'teacherProfile.notify.digestLabel' => 'Digest time',
			'teacherProfile.notify.weeklyBefore' => 'Weekly summary on',
			'teacherProfile.notify.weeklyLabel' => 'Weekly summary day',
			'teacherProfile.notify.weekly.sunday' => 'Sunday, 6 pm',
			'teacherProfile.notify.weekly.saturday' => 'Saturday, 6 pm',
			'teacherProfile.notify.weekly.monday' => 'Monday, 7 am',
			'teacherProfile.notify.quiet' => 'Quiet hours',
			'teacherProfile.notify.quietHelp' => ({required Object from, required Object to}) => 'No notifications or emails between ${from} and ${to}.',
			'teacherProfile.page.title' => 'Profile and settings',
			'teacherProfile.page.sub' => 'Your details, how Folio works for you, what we email you, and your plan.',
			'teacherProfile.page.loading' => 'Loading your settings…',
			'teacherProfile.page.loadError' => 'Couldn\'t load your settings. Check your connection and try again.',
			'teacherProfile.page.saveError' => 'Couldn\'t save that. Check your connection and try again.',
			'teacherProfile.page.navLabel' => 'Settings sections',
			'teacherProfile.page.soon' => 'Soon',
			'teacherProfile.page.sections.profile' => 'Profile',
			'teacherProfile.page.sections.teaching' => 'Teaching',
			'teacherProfile.page.sections.folio' => 'Folio',
			'teacherProfile.page.sections.notify' => 'Notifications',
			'teacherProfile.page.sections.billing' => 'Plan and billing',
			'teacherProfile.page.sections.school' => 'School',
			'teacherProfile.page.sections.account' => 'Sign-in and devices',
			'teacherProfile.page.sections.data' => 'Your data',
			'teacherProfile.profile.teacher' => 'Teacher',
			'teacherProfile.profile.signedInAs' => ({required Object email}) => 'Signed in as ${email}',
			'teacherProfile.profile.changePhoto' => 'Change photo',
			'teacherProfile.profile.photoSoon' => 'Photos are not supported yet',
			'teacherProfile.profile.displayName' => 'Name students see',
			'teacherProfile.profile.displayNameHelp' => 'Shown on class posts and replies. Pick one below or type your own.',
			'teacherProfile.profile.firstName' => 'First name',
			'teacherProfile.profile.lastName' => 'Last name',
			'teacherProfile.profile.phone' => 'Phone',
			'teacherProfile.profile.email' => 'Email',
			'teacherProfile.profile.emailHelp' => 'To change it, see Sign-in and devices.',
			'teacherProfile.profile.language' => 'Language for Tarklo',
			'teacherProfile.profile.languageHelp' => 'Buttons, menus and what Doodle says. Hinglish keeps the app in English.',
			'teacherProfile.profile.languageHinglish' => 'Hinglish',
			'teacherProfile.profile.bio' => 'A line for students and parents',
			'teacherProfile.profile.bioHint' => 'Physics, Classes 9 and 10. Ask your doubts through Doodle; I reply by the next morning.',
			'teacherProfile.profile.firstNameRequired' => 'Add your first name.',
			'teacherProfile.profile.tooLong' => ({required Object max}) => 'Keep it under ${max} characters.',
			'teacherProfile.profile.phoneChars' => 'Use digits only, with + and the country code if you like.',
			'teacherProfile.profile.phoneLength' => 'That number does not look right. Check it and try again.',
			'teacherProfile.profile.suggest.full' => ({required Object first, required Object last}) => '${first} ${last}',
			'teacherProfile.profile.suggest.first' => ({required Object first}) => '${first}',
			'teacherProfile.profile.suggest.ms' => ({required Object last}) => 'Ms ${last}',
			'teacherProfile.profile.suggest.mr' => ({required Object last}) => 'Mr ${last}',
			'teacherProfile.profile.suggest.maam' => ({required Object first}) => '${first} ma’am',
			'teacherProfile.profile.suggest.sir' => ({required Object first}) => '${first} sir',
			'teacherProfile.school.title' => 'School',
			'teacherProfile.school.sub' => 'Shared banks and timetables come from your school. Your own classes and banks stay yours.',
			'teacherProfile.school.soonTitle' => 'Schools are not connected yet',
			'teacherProfile.school.soonBody' => 'When your school joins Tarklo you will see it here, with the banks and the timetable it shares with you. Your own classes and banks always stay yours.',
			'teacherProfile.teaching.title' => 'Teaching',
			'teacherProfile.teaching.sub' => 'Folio uses this to pick questions, set papers and match your marking.',
			'teacherProfile.teaching.subjects' => 'Subjects',
			'teacherProfile.teaching.noSubjects' => 'No subjects yet',
			'teacherProfile.teaching.addSubject' => 'Add subject',
			'teacherProfile.teaching.removeSubject' => ({required Object subject}) => 'Remove ${subject}',
			'teacherProfile.teaching.addTitle' => 'Add a subject',
			'teacherProfile.teaching.addBody' => 'Folio uses it to suggest banks and papers.',
			'teacherProfile.teaching.addHint' => 'For example: Chemistry (Class 10)',
			'teacherProfile.teaching.add' => 'Add',
			'teacherProfile.teaching.cancel' => 'Cancel',
			'teacherProfile.teaching.board' => 'Board',
			'teacherProfile.teaching.boardOther' => 'State board, other',
			'teacherProfile.teaching.paperFormat' => 'Usual paper format',
			'teacherProfile.teaching.formatSections' => 'Sections A, B, C (board style)',
			'teacherProfile.teaching.formatList' => 'One list of questions',
			'teacherProfile.teaching.roundMarks' => 'Round marks to',
			'teacherProfile.teaching.roundWhole' => 'Whole marks',
			'teacherProfile.teaching.roundHalf' => 'Half marks',
			'teacherProfile.teaching.lateWork' => 'Late work',
			'teacherProfile.teaching.lateSeven' => 'Accept for 7 days, marked late',
			'teacherProfile.teaching.lateUntil' => 'Accept until I close it',
			'teacherProfile.teaching.lateNone' => 'Don’t accept',
			_ => null,
		};
	}
}
