///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsTa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ta,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ta>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTa _root = this; // ignore: unused_field

	@override 
	TranslationsTa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$assignments$ta assignments = _Translations$assignments$ta._(_root);
	@override late final _Translations$auth$ta auth = _Translations$auth$ta._(_root);
	@override late final _Translations$banks$ta banks = _Translations$banks$ta._(_root);
	@override late final _Translations$classes$ta classes = _Translations$classes$ta._(_root);
	@override late final _Translations$doubts$ta doubts = _Translations$doubts$ta._(_root);
	@override late final _Translations$home$ta home = _Translations$home$ta._(_root);
	@override late final _Translations$landing$ta landing = _Translations$landing$ta._(_root);
	@override late final _Translations$papers$ta papers = _Translations$papers$ta._(_root);
	@override late final _Translations$reports$ta reports = _Translations$reports$ta._(_root);
	@override late final _Translations$teacherProfile$ta teacherProfile = _Translations$teacherProfile$ta._(_root);
}

// Path: assignments
class _Translations$assignments$ta extends Translations$assignments$en {
	_Translations$assignments$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$assigned$ta assigned = _Translations$assignments$assigned$ta._(_root);
	@override late final _Translations$assignments$basket$ta basket = _Translations$assignments$basket$ta._(_root);
	@override late final _Translations$assignments$classStep$ta classStep = _Translations$assignments$classStep$ta._(_root);
	@override late final _Translations$assignments$counts$ta counts = _Translations$assignments$counts$ta._(_root);
	@override late final _Translations$assignments$due$ta due = _Translations$assignments$due$ta._(_root);
	@override late final _Translations$assignments$errors$ta errors = _Translations$assignments$errors$ta._(_root);
	@override late final _Translations$assignments$footer$ta footer = _Translations$assignments$footer$ta._(_root);
	@override late final _Translations$assignments$kinds$ta kinds = _Translations$assignments$kinds$ta._(_root);
	@override late final _Translations$assignments$labels$ta labels = _Translations$assignments$labels$ta._(_root);
	@override late final _Translations$assignments$options$ta options = _Translations$assignments$options$ta._(_root);
	@override late final _Translations$assignments$page$ta page = _Translations$assignments$page$ta._(_root);
	@override late final _Translations$assignments$pick$ta pick = _Translations$assignments$pick$ta._(_root);
	@override late final _Translations$assignments$preview$ta preview = _Translations$assignments$preview$ta._(_root);
	@override late final _Translations$assignments$questions$ta questions = _Translations$assignments$questions$ta._(_root);
	@override late final _Translations$assignments$review$ta review = _Translations$assignments$review$ta._(_root);
	@override late final _Translations$assignments$settings$ta settings = _Translations$assignments$settings$ta._(_root);
	@override late final _Translations$assignments$sources$ta sources = _Translations$assignments$sources$ta._(_root);
	@override late final _Translations$assignments$steps$ta steps = _Translations$assignments$steps$ta._(_root);
	@override late final _Translations$assignments$summary$ta summary = _Translations$assignments$summary$ta._(_root);
	@override late final _Translations$assignments$zuro$ta zuro = _Translations$assignments$zuro$ta._(_root);
}

// Path: auth
class _Translations$auth$ta extends Translations$auth$en {
	_Translations$auth$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$auth$a11y$ta a11y = _Translations$auth$a11y$ta._(_root);
	@override late final _Translations$auth$errors$ta errors = _Translations$auth$errors$ta._(_root);
	@override late final _Translations$auth$forgot$ta forgot = _Translations$auth$forgot$ta._(_root);
	@override late final _Translations$auth$form$ta form = _Translations$auth$form$ta._(_root);
	@override late final _Translations$auth$hero$ta hero = _Translations$auth$hero$ta._(_root);
	@override late final _Translations$auth$legal$ta legal = _Translations$auth$legal$ta._(_root);
	@override late final _Translations$auth$toast$ta toast = _Translations$auth$toast$ta._(_root);
	@override late final _Translations$auth$verifyEmail$ta verifyEmail = _Translations$auth$verifyEmail$ta._(_root);
}

// Path: banks
class _Translations$banks$ta extends Translations$banks$en {
	_Translations$banks$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$bankForm$ta bankForm = _Translations$banks$bankForm$ta._(_root);
	@override late final _Translations$banks$bulk$ta bulk = _Translations$banks$bulk$ta._(_root);
	@override late final _Translations$banks$card$ta card = _Translations$banks$card$ta._(_root);
	@override late final _Translations$banks$cardMenu$ta cardMenu = _Translations$banks$cardMenu$ta._(_root);
	@override late final _Translations$banks$common$ta common = _Translations$banks$common$ta._(_root);
	@override late final _Translations$banks$detail$ta detail = _Translations$banks$detail$ta._(_root);
	@override late final _Translations$banks$editor$ta editor = _Translations$banks$editor$ta._(_root);
	@override late final _Translations$banks$errors$ta errors = _Translations$banks$errors$ta._(_root);
	@override late final _Translations$banks$labels$ta labels = _Translations$banks$labels$ta._(_root);
	@override late final _Translations$banks$list$ta list = _Translations$banks$list$ta._(_root);
	@override late final _Translations$banks$more$ta more = _Translations$banks$more$ta._(_root);
	@override late final _Translations$banks$moreHow$ta moreHow = _Translations$banks$moreHow$ta._(_root);
	@override late final _Translations$banks$page$ta page = _Translations$banks$page$ta._(_root);
	@override late final _Translations$banks$scoring$ta scoring = _Translations$banks$scoring$ta._(_root);
	@override late final _Translations$banks$stats$ta stats = _Translations$banks$stats$ta._(_root);
	@override late final _Translations$banks$tags$ta tags = _Translations$banks$tags$ta._(_root);
	@override late final _Translations$banks$toasts$ta toasts = _Translations$banks$toasts$ta._(_root);
	@override late final _Translations$banks$types$ta types = _Translations$banks$types$ta._(_root);
	@override late final _Translations$banks$zuro$ta zuro = _Translations$banks$zuro$ta._(_root);
}

// Path: classes
class _Translations$classes$ta extends Translations$classes$en {
	_Translations$classes$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$ta assignment = _Translations$classes$assignment$ta._(_root);
	@override late final _Translations$classes$assignments$ta assignments = _Translations$classes$assignments$ta._(_root);
	@override late final _Translations$classes$attendance$ta attendance = _Translations$classes$attendance$ta._(_root);
	@override late final _Translations$classes$cards$ta cards = _Translations$classes$cards$ta._(_root);
	@override late final _Translations$classes$common$ta common = _Translations$classes$common$ta._(_root);
	@override late final _Translations$classes$counts$ta counts = _Translations$classes$counts$ta._(_root);
	@override late final _Translations$classes$csv$ta csv = _Translations$classes$csv$ta._(_root);
	@override late final _Translations$classes$errors$ta errors = _Translations$classes$errors$ta._(_root);
	@override late final _Translations$classes$form$ta form = _Translations$classes$form$ta._(_root);
	@override late final _Translations$classes$format$ta format = _Translations$classes$format$ta._(_root);
	@override late final _Translations$classes$header$ta header = _Translations$classes$header$ta._(_root);
	@override late final _Translations$classes$invite$ta invite = _Translations$classes$invite$ta._(_root);
	@override late final _Translations$classes$labels$ta labels = _Translations$classes$labels$ta._(_root);
	@override late final _Translations$classes$marking$ta marking = _Translations$classes$marking$ta._(_root);
	@override late final _Translations$classes$marks$ta marks = _Translations$classes$marks$ta._(_root);
	@override late final _Translations$classes$materials$ta materials = _Translations$classes$materials$ta._(_root);
	@override late final _Translations$classes$page$ta page = _Translations$classes$page$ta._(_root);
	@override late final _Translations$classes$post$ta post = _Translations$classes$post$ta._(_root);
	@override late final _Translations$classes$stream$ta stream = _Translations$classes$stream$ta._(_root);
	@override late final _Translations$classes$students$ta students = _Translations$classes$students$ta._(_root);
	@override late final _Translations$classes$typeMix$ta typeMix = _Translations$classes$typeMix$ta._(_root);
	@override late final _Translations$classes$zuro$ta zuro = _Translations$classes$zuro$ta._(_root);
}

// Path: doubts
class _Translations$doubts$ta extends Translations$doubts$en {
	_Translations$doubts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$common$ta common = _Translations$doubts$common$ta._(_root);
	@override late final _Translations$doubts$detail$ta detail = _Translations$doubts$detail$ta._(_root);
	@override late final _Translations$doubts$errors$ta errors = _Translations$doubts$errors$ta._(_root);
	@override late final _Translations$doubts$format$ta format = _Translations$doubts$format$ta._(_root);
	@override late final _Translations$doubts$groups$ta groups = _Translations$doubts$groups$ta._(_root);
	@override late final _Translations$doubts$inbox$ta inbox = _Translations$doubts$inbox$ta._(_root);
	@override late final _Translations$doubts$labels$ta labels = _Translations$doubts$labels$ta._(_root);
	@override late final _Translations$doubts$page$ta page = _Translations$doubts$page$ta._(_root);
	@override late final _Translations$doubts$replyAll$ta replyAll = _Translations$doubts$replyAll$ta._(_root);
	@override late final _Translations$doubts$stats$ta stats = _Translations$doubts$stats$ta._(_root);
	@override late final _Translations$doubts$summary$ta summary = _Translations$doubts$summary$ta._(_root);
	@override late final _Translations$doubts$toasts$ta toasts = _Translations$doubts$toasts$ta._(_root);
}

// Path: home
class _Translations$home$ta extends Translations$home$en {
	_Translations$home$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$doubts$ta doubts = _Translations$home$doubts$ta._(_root);
	@override late final _Translations$home$firstClass$ta firstClass = _Translations$home$firstClass$ta._(_root);
	@override late final _Translations$home$format$ta format = _Translations$home$format$ta._(_root);
	@override late final _Translations$home$givenBack$ta givenBack = _Translations$home$givenBack$ta._(_root);
	@override late final _Translations$home$greeting$ta greeting = _Translations$home$greeting$ta._(_root);
	@override late final _Translations$home$nextUp$ta nextUp = _Translations$home$nextUp$ta._(_root);
	@override late final _Translations$home$page$ta page = _Translations$home$page$ta._(_root);
	@override late final _Translations$home$progress$ta progress = _Translations$home$progress$ta._(_root);
	@override late final _Translations$home$tomorrow$ta tomorrow = _Translations$home$tomorrow$ta._(_root);
	@override late final _Translations$home$zuro$ta zuro = _Translations$home$zuro$ta._(_root);
}

// Path: landing
class _Translations$landing$ta extends Translations$landing$en {
	_Translations$landing$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$ais$ta ais = _Translations$landing$ais$ta._(_root);
	@override late final _Translations$landing$closing$ta closing = _Translations$landing$closing$ta._(_root);
	@override late final _Translations$landing$features$ta features = _Translations$landing$features$ta._(_root);
	@override late final _Translations$landing$footer$ta footer = _Translations$landing$footer$ta._(_root);
	@override late final _Translations$landing$hero$ta hero = _Translations$landing$hero$ta._(_root);
	@override late final _Translations$landing$how$ta how = _Translations$landing$how$ta._(_root);
	@override late final _Translations$landing$marquee$ta marquee = _Translations$landing$marquee$ta._(_root);
	@override late final _Translations$landing$nav$ta nav = _Translations$landing$nav$ta._(_root);
	@override late final _Translations$landing$students$ta students = _Translations$landing$students$ta._(_root);
}

// Path: papers
class _Translations$papers$ta extends Translations$papers$en {
	_Translations$papers$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$common$ta common = _Translations$papers$common$ta._(_root);
	@override late final _Translations$papers$counts$ta counts = _Translations$papers$counts$ta._(_root);
	@override late final _Translations$papers$detail$ta detail = _Translations$papers$detail$ta._(_root);
	@override late final _Translations$papers$drawer$ta drawer = _Translations$papers$drawer$ta._(_root);
	@override late final _Translations$papers$errors$ta errors = _Translations$papers$errors$ta._(_root);
	@override late final _Translations$papers$form$ta form = _Translations$papers$form$ta._(_root);
	@override late final _Translations$papers$labels$ta labels = _Translations$papers$labels$ta._(_root);
	@override late final _Translations$papers$list$ta list = _Translations$papers$list$ta._(_root);
	@override late final _Translations$papers$meter$ta meter = _Translations$papers$meter$ta._(_root);
	@override late final _Translations$papers$page$ta page = _Translations$papers$page$ta._(_root);
	@override late final _Translations$papers$preview$ta preview = _Translations$papers$preview$ta._(_root);
	@override late final _Translations$papers$sections$ta sections = _Translations$papers$sections$ta._(_root);
	@override late final _Translations$papers$time$ta time = _Translations$papers$time$ta._(_root);
	@override late final _Translations$papers$zuro$ta zuro = _Translations$papers$zuro$ta._(_root);
}

// Path: reports
class _Translations$reports$ta extends Translations$reports$en {
	_Translations$reports$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$assignments$ta assignments = _Translations$reports$assignments$ta._(_root);
	@override late final _Translations$reports$chapters$ta chapters = _Translations$reports$chapters$ta._(_root);
	@override late final _Translations$reports$csv$ta csv = _Translations$reports$csv$ta._(_root);
	@override late final _Translations$reports$empty$ta empty = _Translations$reports$empty$ta._(_root);
	@override late final _Translations$reports$errors$ta errors = _Translations$reports$errors$ta._(_root);
	@override late final _Translations$reports$export$ta export = _Translations$reports$export$ta._(_root);
	@override late final _Translations$reports$filters$ta filters = _Translations$reports$filters$ta._(_root);
	@override late final _Translations$reports$format$ta format = _Translations$reports$format$ta._(_root);
	@override late final _Translations$reports$header$ta header = _Translations$reports$header$ta._(_root);
	@override late final _Translations$reports$kpi$ta kpi = _Translations$reports$kpi$ta._(_root);
	@override late final _Translations$reports$labels$ta labels = _Translations$reports$labels$ta._(_root);
	@override late final _Translations$reports$lost$ta lost = _Translations$reports$lost$ta._(_root);
	@override late final _Translations$reports$page$ta page = _Translations$reports$page$ta._(_root);
	@override late final _Translations$reports$period$ta period = _Translations$reports$period$ta._(_root);
	@override late final _Translations$reports$picker$ta picker = _Translations$reports$picker$ta._(_root);
	@override late final _Translations$reports$spread$ta spread = _Translations$reports$spread$ta._(_root);
	@override late final _Translations$reports$student$ta student = _Translations$reports$student$ta._(_root);
	@override late final _Translations$reports$watchlist$ta watchlist = _Translations$reports$watchlist$ta._(_root);
	@override late final _Translations$reports$weekly$ta weekly = _Translations$reports$weekly$ta._(_root);
	@override late final _Translations$reports$work$ta work = _Translations$reports$work$ta._(_root);
	@override late final _Translations$reports$zuro$ta zuro = _Translations$reports$zuro$ta._(_root);
}

// Path: teacherProfile
class _Translations$teacherProfile$ta extends Translations$teacherProfile$en {
	_Translations$teacherProfile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$account$ta account = _Translations$teacherProfile$account$ta._(_root);
	@override late final _Translations$teacherProfile$billing$ta billing = _Translations$teacherProfile$billing$ta._(_root);
	@override late final _Translations$teacherProfile$data$ta data = _Translations$teacherProfile$data$ta._(_root);
	@override late final _Translations$teacherProfile$notify$ta notify = _Translations$teacherProfile$notify$ta._(_root);
	@override late final _Translations$teacherProfile$page$ta page = _Translations$teacherProfile$page$ta._(_root);
	@override late final _Translations$teacherProfile$profile$ta profile = _Translations$teacherProfile$profile$ta._(_root);
	@override late final _Translations$teacherProfile$school$ta school = _Translations$teacherProfile$school$ta._(_root);
	@override late final _Translations$teacherProfile$teaching$ta teaching = _Translations$teacherProfile$teaching$ta._(_root);
	@override late final _Translations$teacherProfile$zuro$ta zuro = _Translations$teacherProfile$zuro$ta._(_root);
}

// Path: assignments.assigned
class _Translations$assignments$assigned$ta extends Translations$assignments$assigned$en {
	_Translations$assignments$assigned$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} வகுப்புக்கு வழங்கப்பட்டது';
	@override String body({required Object students, required Object title}) => '${students} இப்போது ${title}-ஐப் பார்க்கலாம். சமர்ப்பிப்புகள் வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் தோன்றும்.';
	@override String bodyDue({required Object students, required Object title, required Object due}) => '${students} இப்போது ${title}-ஐப் பார்க்கலாம். கடைசி தேதி ${due}, சமர்ப்பிப்புகள் வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் தோன்றும்.';
	@override String get open => 'வகுப்புகளில் திற';
	@override String get alsoSave => 'வினாத்தாளாகவும் சேமி';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get savedToPapers => 'வினாத்தாள்களில் சேமிக்கப்பட்டது';
	@override String get savedToast => 'வினாத்தாள்களில் சேமிக்கப்பட்டது; அதை அச்சிடலாம் அல்லது மீண்டும் பயன்படுத்தலாம்';
	@override String get setAnother => 'இன்னொன்றை அமை';
	@override String openClass({required Object name}) => '${name}-ஐத் திற';
	@override String get done => 'முடிந்தது';
}

// Path: assignments.basket
class _Translations$assignments$basket$ta extends Translations$assignments$basket$en {
	_Translations$assignments$basket$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இந்த அசைன்மென்ட்டில்';
	@override String get empty => 'நீங்கள் தேர்ந்தெடுக்கும் வினாக்கள் இங்கே தோன்றும்.';
	@override String get drag => 'வரிசை மாற்ற இழுக்கவும்';
	@override String remove({required Object n}) => 'வினா ${n}-ஐ நீக்கு';
	@override String up({required Object n}) => 'வினா ${n}-ஐ மேலே நகர்த்து';
	@override String down({required Object n}) => 'வினா ${n}-ஐ கீழே நகர்த்து';
	@override String marksFor({required Object n}) => 'வினா ${n}-இன் மதிப்பெண்கள்';
	@override String less({required Object n}) => 'வினா ${n}-க்கு ஒரு மதிப்பெண் குறை';
	@override String more({required Object n}) => 'வினா ${n}-க்கு ஒரு மதிப்பெண் கூட்டு';
}

// Path: assignments.classStep
class _Translations$assignments$classStep$ta extends Translations$assignments$classStep$en {
	_Translations$assignments$classStep$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இது யாருக்காக?';
	@override String get lead => 'ஒன்று அல்லது பல வகுப்புகளைத் தேர்ந்தெடுங்கள். ஒவ்வொரு வகுப்புக்கும் தனி நகல் கிடைக்கும், அதனால் மதிப்பெண்கள் தனித்தனியாக இருக்கும்.';
	@override String get loading => 'உங்கள் வகுப்புகள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் வகுப்புகள் இல்லை.';
	@override String get emptyBody => 'முதலில் ஒரு வகுப்பை உருவாக்குங்கள், பிறகு அதற்கான பணியை அமையுங்கள்.';
	@override String get goToClasses => 'வகுப்புகளுக்குச் செல்';
	@override String get tip => 'வகுப்புப் பக்கத்திலிருந்து தொடங்கினீர்களா? அந்த வகுப்பு ஏற்கெனவே தேர்ந்தெடுக்கப்பட்டுள்ளது.';
	@override String get nothingDue => 'இன்னும் எதுவும் கடைசி தேதியில் இல்லை';
	@override String nextDue({required Object title}) => 'அடுத்த கடைசி தேதி: ${title}';
}

// Path: assignments.counts
class _Translations$assignments$counts$ta extends Translations$assignments$counts$en {
	_Translations$assignments$counts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} மாணவர்',
		other: '${value} மாணவர்கள்',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} வினா',
		other: '${value} வினாக்கள்',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} மதிப்பெண்',
		other: '${value} மதிப்பெண்கள்',
	);
	@override String parts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} பகுதி',
		other: '${value} பகுதிகள்',
	);
	@override String groups({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} குழு',
		other: '${value} குழுக்கள்',
	);
	@override String markUnit({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'மதிப்பெண்',
		other: 'மதிப்பெண்கள்',
	);
}

// Path: assignments.due
class _Translations$assignments$due$ta extends Translations$assignments$due$en {
	_Translations$assignments$due$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'கடைசி தேதி';
	@override String get pickDate => 'தேதியைத் தேர்ந்தெடுங்கள்';
	@override String get pickDateSemantic => 'கடைசி தேதியைத் தேர்ந்தெடுங்கள்';
	@override String semantic({required Object date, required Object time}) => 'கடைசி தேதி ${date}, ${time}. தேதியை மாற்று';
	@override late final _Translations$assignments$due$presets$ta presets = _Translations$assignments$due$presets$ta._(_root);
	@override late final _Translations$assignments$due$times$ta times = _Translations$assignments$due$times$ta._(_root);
	@override late final _Translations$assignments$due$picker$ta picker = _Translations$assignments$due$picker$ta._(_root);
	@override late final _Translations$assignments$due$latePicker$ta latePicker = _Translations$assignments$due$latePicker$ta._(_root);
}

// Path: assignments.errors
class _Translations$assignments$errors$ta extends Translations$assignments$errors$en {
	_Translations$assignments$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'குறைந்தது ஒரு வகுப்பையாவது தேர்ந்தெடுங்கள்.';
	@override String get questions => 'குறைந்தது ஒரு வினாவையாவது சேருங்கள்.';
	@override String get title => 'அசைன்மென்ட்டுக்கு ஒரு தலைப்பு கொடுங்கள்.';
	@override String get dueMissing => 'கடைசி தேதியைத் தேர்ந்தெடுங்கள்.';
	@override String get duePassed => 'கடந்து போகாத ஒரு கடைசி தேதியைத் தேர்ந்தெடுங்கள்.';
	@override String get lateBeforeDue => 'தாமதமான சமர்ப்பிப்பை கடைசி தேதிக்குப் பிறகு வரை ஏற்க வேண்டும்.';
	@override late final _Translations$assignments$errors$load$ta load = _Translations$assignments$errors$load$ta._(_root);
	@override String get assign => 'இதை வழங்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get draft => 'வரைவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get paperSave => 'இதை வினாத்தாள்களில் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
}

// Path: assignments.footer
class _Translations$assignments$footer$ta extends Translations$assignments$footer$en {
	_Translations$assignments$footer$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get next => 'தொடர்க';
	@override String get back => 'பின்செல்';
	@override String get assign => 'வழங்கு';
	@override String assignTo({required Object name}) => '${name} வகுப்புக்கு வழங்கு';
	@override String assignToMany({required Object count}) => '${count} வகுப்புகளுக்கு வழங்கு';
	@override String get assigning => 'வழங்குகிறது…';
	@override String get assigned => 'வழங்கப்பட்டது';
	@override String get saveDraft => 'வரைவாகச் சேமி';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get saved => 'சேமிக்கப்பட்டது';
	@override String get noClass => 'இன்னும் வகுப்பு இல்லை';
	@override String due({required Object date}) => 'கடைசி தேதி ${date}';
}

// Path: assignments.kinds
class _Translations$assignments$kinds$ta extends Translations$assignments$kinds$en {
	_Translations$assignments$kinds$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get practice => 'பயிற்சி';
	@override String get worksheet => 'பணித்தாள்';
	@override String get test => 'தேர்வு';
	@override String get quiz => 'வினாடி வினா';
	@override String get practiceSet => 'பயிற்சித் தொகுப்பு';
	@override late final _Translations$assignments$kinds$help$ta help = _Translations$assignments$kinds$help$ta._(_root);
}

// Path: assignments.labels
class _Translations$assignments$labels$ta extends Translations$assignments$labels$en {
	_Translations$assignments$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$labels$type$ta type = _Translations$assignments$labels$type$ta._(_root);
	@override late final _Translations$assignments$labels$difficulty$ta difficulty = _Translations$assignments$labels$difficulty$ta._(_root);
}

// Path: assignments.options
class _Translations$assignments$options$ta extends Translations$assignments$options$en {
	_Translations$assignments$options$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get lateTitle => 'தாமதமான சமர்ப்பிப்பை ஏற்றுக்கொள்';
	@override String get lateHelp => 'வகுப்புகளில் \'தாமதம்\' எனக் குறிக்கப்படும்; மாணவர்கள் இன்னும் சமர்ப்பிக்கலாம்.';
	@override String get lateUntil => 'தாமதமான சமர்ப்பிப்பை இந்த தேதி வரை ஏற்றுக்கொள்';
	@override String get anyTime => 'எப்போது வேண்டுமானாலும்';
	@override String get shuffleTitle => 'ஒவ்வொரு மாணவருக்கும் வினாக்களையும் விருப்பங்களையும் கலக்கு';
	@override String get shuffleHelp => 'அருகில் இருப்பவர்களுக்கு வேறு வரிசை கிடைக்கும்.';
	@override String get piloTitle => 'Pilo குறிப்புகள் தர அனுமதி';
	@override String get piloHelp => 'Pilo விடையைச் சொல்லாமல் வழிகாட்டும். பயன்படுத்தப்பட்ட குறிப்புகள் அறிக்கைகளில் தோன்றும்.';
	@override String get answersTitle => 'கடைசி தேதிக்குப் பிறகு விடைகளைக் காட்டு';
	@override String get answersHelp => 'முடிந்ததும் மாணவர்கள் சரியான விடைகளைப் பார்க்கலாம்.';
}

// Path: assignments.page
class _Translations$assignments$page$ta extends Translations$assignments$page$en {
	_Translations$assignments$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'புதிய அசைன்மென்ட்';
	@override String get titleSent => 'அசைன்மென்ட் அனுப்பப்பட்டது';
	@override String get classes => 'வகுப்புகள்';
	@override String get backToClasses => 'வகுப்புகளுக்குத் திரும்பு';
	@override String get gettingReady => 'எல்லாம் தயாராகிறது…';
	@override String get draftSaved => 'வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் வரைவாகச் சேமிக்கப்பட்டது';
	@override String get draftKept => 'வகுப்புகளுக்குத் திரும்பிவிட்டீர்கள். உங்கள் வரைவு வைக்கப்பட்டுள்ளது.';
	@override String get draftRestored => 'நீங்கள் நிறுத்திய இடத்திலிருந்தே உங்கள் வரைவு திறக்கப்பட்டது.';
}

// Path: assignments.pick
class _Translations$assignments$pick$ta extends Translations$assignments$pick$en {
	_Translations$assignments$pick$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get inGroup => 'நீங்கள் தேர்ந்தெடுத்த குழுவில்';
	@override String groupLine({required Object parts, required Object marks}) => 'குழு · ${parts} · ${marks}';
}

// Path: assignments.preview
class _Translations$assignments$preview$ta extends Translations$assignments$preview$en {
	_Translations$assignments$preview$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மாணவருக்கு என்ன தெரியும்';
	@override String get notStarted => 'தொடங்கவில்லை';
	@override String get hint => 'சிக்கிக்கொண்டீர்களா? Pilo ஒரு குறிப்பு தரும்.';
	@override String questionOf({required Object count}) => '${count}-இல் வினா 1';
	@override String get partA => 'பகுதி (a)';
	@override String get typeAnswer => 'உங்கள் விடையை உள்ளிடுங்கள்';
	@override String get writeAnswer => 'உங்கள் விடையை எழுதுங்கள்';
	@override String get choose => 'தேர்ந்தெடு';
}

// Path: assignments.questions
class _Translations$assignments$questions$ta extends Translations$assignments$questions$en {
	_Translations$assignments$questions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'எந்த வினாக்கள்?';
	@override String get lead => 'நீங்கள் உருவாக்கிய வினாத்தாளிலிருந்து தொடங்குங்கள், வினா வங்கிகளிலிருந்து தேர்ந்தெடுங்கள், அல்லது முந்தைய அசைன்மென்ட்களின் வினாக்களை மீண்டும் பயன்படுத்துங்கள்.';
	@override String get search => 'வினாக்களைத் தேடுங்கள்';
	@override late final _Translations$assignments$questions$tabs$ta tabs = _Translations$assignments$questions$tabs$ta._(_root);
}

// Path: assignments.review
class _Translations$assignments$review$ta extends Translations$assignments$review$en {
	_Translations$assignments$review$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சரிபார்த்து வழங்குங்கள்';
	@override String get lead => 'இதுதான் அனுப்பப்படும். எதையும் மாற்ற \'திருத்து\' என்பதை அழுத்துங்கள்.';
	@override String get edit => 'திருத்து';
	@override String get noDue => 'கடைசி தேதி இல்லை';
	@override late final _Translations$assignments$review$rows$ta rows = _Translations$assignments$review$rows$ta._(_root);
	@override late final _Translations$assignments$review$editRow$ta editRow = _Translations$assignments$review$editRow$ta._(_root);
}

// Path: assignments.settings
class _Translations$assignments$settings$ta extends Translations$assignments$settings$en {
	_Translations$assignments$settings$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'எப்போது, எப்படி?';
	@override String get lead => 'மாணவர்கள் தலைப்பு, அறிவுறுத்தல்கள், கடைசி தேதியைப் பார்ப்பார்கள்.';
	@override String get titleLabel => 'தலைப்பு';
	@override String get titleHint => 'லென்ஸ் சூத்திரப் பயிற்சி';
	@override String get instructionsLabel => 'அறிவுறுத்தல்கள்';
	@override String get instructionsHint => 'எண் வினாக்களில் முழு வழிமுறையையும் எழுதுங்கள்.';
	@override String get kind => 'வகை';
	@override String get marks => 'மதிப்பெண்கள்';
	@override String get marksHelp => 'நீங்கள் தேர்ந்தெடுத்த வினாக்களிலிருந்து தானாகக் கூடும்.';
	@override String get options => 'விருப்பங்கள்';
}

// Path: assignments.sources
class _Translations$assignments$sources$ta extends Translations$assignments$sources$en {
	_Translations$assignments$sources$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$sources$bank$ta bank = _Translations$assignments$sources$bank$ta._(_root);
	@override late final _Translations$assignments$sources$paper$ta paper = _Translations$assignments$sources$paper$ta._(_root);
	@override late final _Translations$assignments$sources$past$ta past = _Translations$assignments$sources$past$ta._(_root);
}

// Path: assignments.steps
class _Translations$assignments$steps$ta extends Translations$assignments$steps$en {
	_Translations$assignments$steps$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get group => 'படிகள்';
	@override String get classes => 'வகுப்பு';
	@override String get questions => 'வினாக்கள்';
	@override String get settings => 'அமைப்புகள்';
	@override String get review => 'சரிபார்ப்பு';
	@override String get assigned => 'வழங்கப்பட்டது';
	@override String plain({required Object n, required Object name}) => 'படி ${n}, ${name}';
	@override String done({required Object n, required Object name}) => 'படி ${n}, ${name}, முடிந்தது';
	@override String current({required Object n, required Object name}) => 'படி ${n}, ${name}, தற்போதைய படி';
}

// Path: assignments.summary
class _Translations$assignments$summary$ta extends Translations$assignments$summary$en {
	_Translations$assignments$summary$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get and => 'மற்றும்';
	@override late final _Translations$assignments$summary$mix$ta mix = _Translations$assignments$summary$mix$ta._(_root);
	@override late final _Translations$assignments$summary$options$ta options = _Translations$assignments$summary$options$ta._(_root);
	@override late final _Translations$assignments$summary$due$ta due = _Translations$assignments$summary$due$ta._(_root);
}

// Path: assignments.zuro
class _Translations$assignments$zuro$ta extends Translations$assignments$zuro$en {
	_Translations$assignments$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro-வின் சோதனை';
	@override String get body => 'அனுப்புவதற்கு முன் Zuro இதை முழுவதும் படித்துப் பார்க்கும்: எவ்வளவு நேரம் ஆகும், எதைக் கையால் மதிப்பிட வேண்டும், எளிது-கடினம் கலவை நியாயமாக இருக்கிறதா என்பதை.';
	@override String get ask => 'Zuro-விடம் சரிபார்க்கச் சொல்';
}

// Path: auth.a11y
class _Translations$auth$a11y$ta extends Translations$auth$a11y$en {
	_Translations$auth$a11y$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get language => 'மொழி';
	@override String get showPassword => 'கடவுச்சொல்லைக் காட்டு';
	@override String get hidePassword => 'கடவுச்சொல்லை மறை';
	@override String get countryCode => 'நாட்டுக் குறியீடு';
	@override String get codeLabel => '6 இலக்கக் குறியீடு';
}

// Path: auth.errors
class _Translations$auth$errors$ta extends Translations$auth$errors$en {
	_Translations$auth$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get email => 'சரியான மின்னஞ்சலை உள்ளிடவும்.';
	@override String get password => 'குறைந்தது 8 எழுத்துகள் தேவை.';
	@override String get passwordSignIn => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்.';
	@override String get name => 'உங்கள் பெயரை உள்ளிடவும்.';
	@override String get phone => '10 இலக்க எண்ணை உள்ளிடவும்.';
	@override String get code => '6 இலக்கங்களையும் உள்ளிடவும்.';
	@override String get credentials => 'மின்னஞ்சலும் கடவுச்சொல்லும் பொருந்தவில்லை. மீண்டும் முயலவும் அல்லது கடவுச்சொல்லை மீட்டமைக்கவும்.';
	@override String get googleAccount => 'இந்த மின்னஞ்சல் Google மூலம் உள்நுழைகிறது. Google மூலம் தொடரவும் என்பதைத் தேர்வுசெய்யவும்.';
	@override String get emailTaken => 'இந்த மின்னஞ்சலில் ஏற்கெனவே ஒரு கணக்கு உள்ளது. உள்நுழையவும்.';
	@override String get google => 'Google உள்நுழைவு முடியவில்லை. மீண்டும் முயலவும்.';
	@override String get offline => 'Tarklo-வை அடைய முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get generic => 'ஏதோ தவறு நடந்தது. சிறிது நேரத்தில் மீண்டும் முயலவும்.';
	@override String get tooSoon => 'இப்போதைக்கு நிறைய மின்னஞ்சல்கள் அனுப்பப்பட்டுவிட்டன. சிறிது நேரம் கழித்து முயலவும்.';
	@override String get phoneUnavailable => 'தொலைபேசி மூலம் உள்நுழைவு இன்னும் கிடைக்கவில்லை. இப்போதைக்கு மின்னஞ்சல் அல்லது Google-ஐப் பயன்படுத்தவும்.';
}

// Path: auth.forgot
class _Translations$auth$forgot$ta extends Translations$auth$forgot$en {
	_Translations$auth$forgot$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கடவுச்சொல்லை மீட்டமைக்கவும்';
	@override String get sub => 'புதிய கடவுச்சொல்லை அமைக்க ஒரு இணைப்பை மின்னஞ்சல் செய்வோம்.';
	@override String get sendLink => 'மீட்டமைப்பு இணைப்பை அனுப்பு';
	@override String get sentSub => 'புதிய கடவுச்சொல்லைத் தேர்வுசெய்ய இணைப்பைத் திறக்கவும்.';
	@override String sentBody({required Object email}) => '${email} க்கு மீட்டமைப்பு இணைப்பு அனுப்பப்பட்டது. இது 1 மணி நேரம் செல்லும்.';
}

// Path: auth.form
class _Translations$auth$form$ta extends Translations$auth$form$en {
	_Translations$auth$form$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'மீண்டும் வருக';
	@override String get welcomeUp => 'உங்கள் வகுப்பில் சேருங்கள்';
	@override String get sub => 'விட்ட இடத்திலிருந்து தொடர உள்நுழையுங்கள்.';
	@override String get subUp => 'ஒரு நிமிடத்தில் கணக்கை உருவாக்குங்கள்.';
	@override String get tabSignIn => 'உள்நுழை';
	@override String get tabCreate => 'கணக்கை உருவாக்கு';
	@override String get google => 'Google மூலம் தொடரவும்';
	@override String get or => 'அல்லது';
	@override String get name => 'முழுப் பெயர்';
	@override String get email => 'மின்னஞ்சல்';
	@override String get password => 'கடவுச்சொல்';
	@override String get forgot => 'கடவுச்சொல் மறந்துவிட்டதா?';
	@override String get signIn => 'உள்நுழை';
	@override String get create => 'கணக்கை உருவாக்கு';
	@override String get usePhone => 'தொலைபேசி எண் மூலம் உள்நுழை';
	@override String get useEmail => 'மின்னஞ்சல் மூலம் உள்நுழை';
	@override String get phone => 'தொலைபேசி எண்';
	@override String get sendCode => 'குறியீட்டை அனுப்பு';
	@override String codeSent({required Object number}) => '${number} க்கு அனுப்பிய 6 இலக்கக் குறியீட்டை உள்ளிடவும்.';
	@override String get verify => 'சரிபார்த்து உள்நுழை';
	@override String get resend => 'புதிய குறியீடு அனுப்பு';
	@override String get back => 'உள்நுழைவுக்குத் திரும்பு';
	@override String get changeNumber => 'எண்ணை மாற்று';
	@override late final _Translations$auth$form$busy$ta busy = _Translations$auth$form$busy$ta._(_root);
	@override String get done => 'உள்ளே வந்துவிட்டீர்கள்';
}

// Path: auth.hero
class _Translations$auth$hero$ta extends Translations$auth$hero$en {
	_Translations$auth$hero$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pre => 'கற்பித்தல் ';
	@override String get mark => 'காகித வேலையை';
	@override String get post => ' விட மேலானது.';
	@override String get sub => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் ஒரே வகுப்பறை. காகித வேலையை Tarklo பார்த்துக்கொள்ளும்.';
	@override String get zuroCap => 'ஆசிரியர்களுக்கு. திருத்தம், வரைவு, திட்டமிடலில் துணை.';
	@override String get piloCap => 'மாணவர்களுக்கு. பொறுமையான ஆசான், படிப்படியாக.';
}

// Path: auth.legal
class _Translations$auth$legal$ta extends Translations$auth$legal$en {
	_Translations$auth$legal$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pre => 'தொடர்வதன் மூலம் எங்கள் ';
	@override String get terms => 'விதிமுறைகள்';
	@override String get mid => ' மற்றும் ';
	@override String get privacy => 'தனியுரிமைக் கொள்கையை';
	@override String get post => ' ஏற்கிறீர்கள்.';
}

// Path: auth.toast
class _Translations$auth$toast$ta extends Translations$auth$toast$en {
	_Translations$auth$toast$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get emailResent => 'மின்னஞ்சல் மீண்டும் அனுப்பப்பட்டது';
	@override String get codeResent => 'புதிய குறியீடு அனுப்பப்பட்டது';
}

// Path: auth.verifyEmail
class _Translations$auth$verifyEmail$ta extends Translations$auth$verifyEmail$en {
	_Translations$auth$verifyEmail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் இன்பாக்ஸைப் பாருங்கள்';
	@override String get sub => 'இன்னும் ஒரே படி.';
	@override String body({required Object email}) => '${email} க்கு ஒரு இணைப்பை அனுப்பியுள்ளோம். கணக்கை உருவாக்கி முடிக்க அதைத் திறக்கவும்.';
	@override String get openGmail => 'Gmail-ஐத் திற';
	@override String get verified => 'சரிபார்த்துவிட்டேன், தொடர்';
	@override String get resend => 'மின்னஞ்சலை மீண்டும் அனுப்பு';
	@override String resendIn({required Object time}) => '${time} இல் மீண்டும் அனுப்பலாம்';
	@override String get otherEmail => 'வேறு மின்னஞ்சலைப் பயன்படுத்து';
	@override String get waiting => 'நீங்கள் இணைப்பைத் திறக்கக் காத்திருக்கிறோம்';
	@override String get spam => 'கிடைக்கவில்லையா? ஸ்பேம் அல்லது விளம்பரங்கள் கோப்புறையைப் பாருங்கள்.';
}

// Path: banks.bankForm
class _Translations$banks$bankForm$ta extends Translations$banks$bankForm$en {
	_Translations$banks$bankForm$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'புதிய வினா வங்கி';
	@override String get editTitle => 'வங்கியைத் திருத்து';
	@override String get newSub => 'ஒரு வங்கியில் ஒரு தலைப்பின் வினாக்கள் இருக்கும். வினாக்களை இப்போதோ பின்னரோ சேர்க்கலாம்.';
	@override String get editSub => 'இதன் பெயர், பாடம், வகுப்பு அல்லது குறிச்சொற்களை மாற்றவும்.';
	@override String get name => 'பெயர்';
	@override String get namePlaceholder => 'மின்னோட்டம்';
	@override String get nameRequired => 'வங்கிக்கு ஒரு பெயர் கொடுக்கவும்.';
	@override String get nameTooLong => 'பெயரை 120 எழுத்துகளுக்குள் வைக்கவும்.';
	@override String get subject => 'பாடம்';
	@override String get subjectPlaceholder => 'இயற்பியல்';
	@override String get grade => 'வகுப்பு';
	@override String get saveChanges => 'மாற்றங்களைச் சேமி';
	@override String get create => 'வங்கியை உருவாக்கு';
	@override String get creating => 'உருவாக்குகிறது…';
}

// Path: banks.bulk
class _Translations$banks$bulk$ta extends Translations$banks$bulk$en {
	_Translations$banks$bulk$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get selected => 'தேர்ந்தெடுக்கப்பட்டவை';
	@override String get ariaSelected => 'தேர்ந்தெடுத்த வினாக்கள்';
	@override String get move => 'நகர்த்து';
	@override String get clearSelection => 'தேர்வை நீக்கு';
	@override String moveTitle({required Object n}) => '${n}-ஐ இங்கே நகர்த்து';
	@override String get noOtherBanks => 'இன்னும் வேறு வங்கி இல்லை.';
	@override String get papersFailed => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை.';
	@override String get papersLoading => 'உங்கள் வரைவு வினாத்தாள்கள் ஏற்றப்படுகின்றன…';
	@override String get noPapers => 'இன்னும் வரைவு வினாத்தாள் இல்லை.';
	@override String get openPapers => 'வினாத்தாள்களைத் திற';
	@override String addTitle({required Object n}) => '${n}-ஐ இங்கே சேர்';
	@override String get back => 'பின்செல்';
}

// Path: banks.card
class _Translations$banks$card$ta extends Translations$banks$card$en {
	_Translations$banks$card$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get isNew => 'புதியது';
	@override String get open => 'வினாவைத் திற';
	@override String get close => 'வினாவை மூடு';
	@override String get select => 'வினாவைத் தேர்ந்தெடு';
	@override String answer({required Object value}) => 'விடை ${value}';
	@override String get markedIdeal => 'மாதிரி விடையின் அடிப்படையில் மதிப்பிடப்படும்';
	@override String markedPoints({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${count} மதிப்பீட்டுப் புள்ளியின் அடிப்படையில் மதிப்பிடப்படும்',
		other: '${count} மதிப்பீட்டுப் புள்ளிகளின் அடிப்படையில் மதிப்பிடப்படும்',
	);
	@override String words({required Object range}) => '${range} சொற்கள்';
	@override String get accepts => 'ஏற்கப்படுவது';
	@override String get matrixMatch => 'மேட்ரிக்ஸ் மேட்ச்';
	@override String get key => 'விடைக்குறிப்பு';
	@override String scored({required Object how}) => 'மதிப்பீடு: ${how}';
	@override String orderingNote({required Object how}) => 'மாணவர்களுக்குக் கலைத்துக் காட்டப்படும் · மதிப்பீடு: ${how}';
	@override String get noParts => 'இன்னும் பகுதிகள் இல்லை. திருத்து மூலம் சேர்க்கவும்.';
	@override String get working => 'செய்முறை';
	@override String get workingRequired => 'செய்முறை தேவை';
	@override String get workingOptional => 'செய்முறை விருப்பத்துக்குரியது';
	@override String workingMarks({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${what} · ${n} மதிப்பெண்',
		other: '${what} · ${n} மதிப்பெண்கள்',
	);
	@override String get rightAnswer => 'சரியான விடை';
}

// Path: banks.cardMenu
class _Translations$banks$cardMenu$ta extends Translations$banks$cardMenu$en {
	_Translations$banks$cardMenu$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get makeVariants => 'புதிய வடிவங்களை உருவாக்கு';
	@override String get split => 'பகுதிகளாகப் பிரி';
	@override String get duplicate => 'நகலெடு';
	@override String get convert => 'MCQ ஆக மாற்று';
	@override String get moveToBank => 'வேறு வங்கிக்கு நகர்த்து';
	@override String get more => 'மேலும்';
	@override String get noOtherTitle => 'வேறு வங்கி இல்லை';
	@override String get noOtherBody => 'வினாக்களை நகர்த்த இன்னொரு வங்கியை உருவாக்கவும்.';
	@override String get moveTo => 'இங்கே நகர்த்து';
	@override String get papersFailedTitle => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை';
	@override String get papersFailedBody => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get papersLoading => 'உங்கள் வரைவு வினாத்தாள்கள் ஏற்றப்படுகின்றன…';
	@override String get noPapersTitle => 'இன்னும் வரைவு வினாத்தாள் இல்லை';
	@override String get noPapersBody => 'வினாத்தாள் பகுதியில் ஒன்றைத் தொடங்கி, பிறகு இங்கிருந்து வினாக்களைச் சேர்க்கவும்.';
	@override String get openPapers => 'வினாத்தாள்களைத் திற';
	@override String get addToDraft => 'வரைவு வினாத்தாளில் சேர்';
}

// Path: banks.common
class _Translations$banks$common$ta extends Translations$banks$common$en {
	_Translations$banks$common$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} மதிப்பெண்',
		other: '${value} மதிப்பெண்கள்',
	);
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வினா',
		other: '${n} வினாக்கள்',
	);
	@override String get today => 'இன்று';
	@override String get tomorrow => 'நாளை';
	@override String get yesterday => 'நேற்று';
	@override String classGrade({required Object grade}) => 'வகுப்பு ${grade}';
	@override String get untitledPaper => 'தலைப்பில்லாத வினாத்தாள்';
	@override String get notSavedYet => 'இன்னும் சேமிக்கப்படவில்லை';
	@override String get cancel => 'ரத்துசெய்';
	@override String get tryAgain => 'மீண்டும் முயலவும்';
	@override String get dismiss => 'மூடு';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get edit => 'திருத்து';
	@override String get delete => 'நீக்கு';
	@override String get addToPaper => 'வினாத்தாளில் சேர்';
	@override String get listI => 'பட்டியல் I';
	@override String get listII => 'பட்டியல் II';
}

// Path: banks.detail
class _Translations$banks$detail$ta extends Translations$banks$detail$en {
	_Translations$banks$detail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String updated({required Object when}) => '${when} புதுப்பிக்கப்பட்டது';
	@override String get renameBank => 'வங்கியின் பெயரை மாற்று';
	@override String get editTags => 'குறிச்சொற்களைத் திருத்து';
	@override String get deleteBank => 'வங்கியை நீக்கு';
	@override String get bankOptions => 'வங்கி விருப்பங்கள்';
	@override String get addQuestion => 'வினாவைச் சேர்';
	@override String sort({required Object sort}) => 'வரிசை: ${sort}';
	@override String get loading => 'வினாக்கள் ஏற்றப்படுகின்றன…';
	@override String get readyMade => 'தயார் வடிவங்கள்';
	@override String get labelImage => 'படத்தில் பெயரிடுக';
	@override String get passageParts => 'பத்தி + பகுதிகள்';
	@override String get labelImageSoon => 'படத்தில் பெயரிடுக விரைவில் வருகிறது: மாணவர்கள் படத்தின் பகுதிகளுக்குப் பெயரிடுவார்கள் அல்லது வரைபடத்தில் பின் வைப்பார்கள்.';
	@override String get emptyTitle => 'இன்னும் வினா எதுவும் இல்லை';
	@override String get emptyBody => 'உங்கள் முதல் வினாவைச் சேர்க்கவும், அல்லது தலைப்பிலிருந்து சில வினாக்களை வரைய Zuro-விடம் கேளுங்கள்.';
	@override String get askZuro => 'Zuro-விடம் கேள்';
	@override String noMatchTitle({required Object query}) => '“${query}” உடன் எதுவும் பொருந்தவில்லை';
	@override String get noMatchBody => 'வேறு சொல்லை முயலவும், அல்லது தேடலை அழிக்கவும்.';
	@override String get clearSearch => 'தேடலை அழி';
	@override String get hereTitle => 'இங்கே இன்னும் வினா இல்லை';
	@override String get hereGroups => 'இங்கே இன்னும் வினாக் குழு இல்லை';
	@override String hereType({required Object type}) => 'இங்கே இன்னும் ${type} வினா இல்லை';
	@override String get hereBody => 'அனைத்தும் என்பதற்கு மாறவும், அல்லது இந்த வகையில் ஒன்றைச் சேர்க்கவும்.';
	@override String get showAll => 'அனைத்தையும் காட்டு';
	@override String addType({required Object type}) => '${type} சேர்';
}

// Path: banks.editor
class _Translations$banks$editor$ta extends Translations$banks$editor$en {
	_Translations$banks$editor$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$editor$assertion$ta assertion = _Translations$banks$editor$assertion$ta._(_root);
	@override late final _Translations$banks$editor$blanks$ta blanks = _Translations$banks$editor$blanks$ta._(_root);
	@override late final _Translations$banks$editor$choice$ta choice = _Translations$banks$editor$choice$ta._(_root);
	@override late final _Translations$banks$editor$fields$ta fields = _Translations$banks$editor$fields$ta._(_root);
	@override late final _Translations$banks$editor$group$ta group = _Translations$banks$editor$group$ta._(_root);
	@override late final _Translations$banks$editor$match$ta match = _Translations$banks$editor$match$ta._(_root);
	@override late final _Translations$banks$editor$nat$ta nat = _Translations$banks$editor$nat$ta._(_root);
	@override late final _Translations$banks$editor$ordering$ta ordering = _Translations$banks$editor$ordering$ta._(_root);
	@override late final _Translations$banks$editor$points$ta points = _Translations$banks$editor$points$ta._(_root);
	@override late final _Translations$banks$editor$shell$ta shell = _Translations$banks$editor$shell$ta._(_root);
	@override late final _Translations$banks$editor$trueFalse$ta trueFalse = _Translations$banks$editor$trueFalse$ta._(_root);
	@override late final _Translations$banks$editor$working$ta working = _Translations$banks$editor$working$ta._(_root);
	@override late final _Translations$banks$editor$written$ta written = _Translations$banks$editor$written$ta._(_root);
}

// Path: banks.errors
class _Translations$banks$errors$ta extends Translations$banks$errors$en {
	_Translations$banks$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loadBanks => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get loadQuestions => 'இந்த வங்கியின் வினாக்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get loadQuestion => 'வினாவை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get saveBank => 'வங்கியைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String deleteBank({required Object name}) => '${name}-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String deleteQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வினாவை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
		other: 'வினாக்களை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
	);
	@override String moveQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வினாவை நகர்த்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
		other: 'வினாக்களை நகர்த்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
	);
	@override String addToPaper({required Object paper}) => '${paper}-இல் சேர்க்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get duplicate => 'வினாவை நகலெடுக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String makeMcqReason({required Object reason}) => 'MCQ-ஐ உருவாக்க முடியவில்லை: ${reason}';
	@override String get makeMcq => 'MCQ-ஐ உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get removeMcq => 'MCQ-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get saveQuestion => 'வினாவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get saveGroup => 'குழுவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get reorderParts => 'பகுதிகளின் வரிசையை மாற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
	@override String get takePartOut => 'பகுதியை வெளியே எடுக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
}

// Path: banks.labels
class _Translations$banks$labels$ta extends Translations$banks$labels$en {
	_Translations$banks$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$labels$sort$ta sort = _Translations$banks$labels$sort$ta._(_root);
	@override late final _Translations$banks$labels$difficulty$ta difficulty = _Translations$banks$labels$difficulty$ta._(_root);
	@override String get essay => 'கட்டுரை';
}

// Path: banks.list
class _Translations$banks$list$ta extends Translations$banks$list$en {
	_Translations$banks$list$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get ariaBanks => 'வினா வங்கிகள்';
	@override String get noMatch => 'இந்தத் தேடலுக்குப் பொருந்தும் வங்கி இல்லை.';
	@override String count({required Object count}) => '${count} வினா';
	@override String countOf({required Object count, required Object hits}) => '${count}-இல் ${hits} வினா';
	@override String tileLabel({required Object name, required Object count}) => '${name}, ${count}';
}

// Path: banks.more
class _Translations$banks$more$ta extends Translations$banks$more$en {
	_Translations$banks$more$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get passage => 'பத்தி';
	@override String get passageEmpty => 'ஒருமுறை அச்சிடப்படும், பின்னர் பகுதிகள் ஒரே எண்ணின் கீழ்.';
	@override String passageParts({required Object parts}) => 'ஒருமுறை அச்சிடப்படும், பின்னர் பகுதிகள் ${parts} என ஒரே எண்ணின் கீழ்.';
	@override String get marks => 'மதிப்பெண்';
	@override String get marksEmpty => 'பகுதிகளின் மதிப்பெண்களின் கூட்டல்.';
	@override String marksSum({required Object sum, required Object total}) => '${sum} = ${total}, பகுதிகளின் மதிப்பெண்களின் கூட்டல்.';
	@override String get variables => 'மாறிகள்';
	@override String get howVariants => 'வடிவங்கள் எப்படி வேலை செய்கின்றன';
	@override String get howVariantsBody => 'Zuro நீல நிற மதிப்புகளை மட்டும் மாற்றி புதிய விடையைக் கணக்கிடுகிறது, எனவே முறை அப்படியே இருக்கும்.';
	@override String get markingPoints => 'மதிப்பீட்டுப் புள்ளிகள்';
	@override String get noMarkingPoints => 'இன்னும் மதிப்பீட்டுப் புள்ளிகள் இல்லை. திருத்து மூலம் சேர்க்கவும்.';
	@override String get idealAnswer => 'மாதிரி விடை';
	@override String get notWritten => 'இன்னும் எழுதப்படவில்லை.';
	@override String get answer => 'விடை';
	@override String get noAnswer => 'விடை அமைக்கப்படவில்லை.';
	@override String get variants => 'வடிவங்கள்';
	@override String get reshuffle => 'Zuro விருப்பங்களின் வரிசையை மாற்றுகிறது, அதனால் அருகில் அமர்ந்தவர்களின் விடைகள் ஒரே மாதிரி இருக்காது.';
	@override String get noTags => 'இன்னும் குறிச்சொற்கள் இல்லை.';
	@override String get blanks => 'கோடிட்ட இடங்கள்';
	@override String get kindNumber => 'எண்';
	@override String kindNumberTol({required Object tol}) => 'எண் · ± ${tol}';
	@override String get kindTextCase => 'உரை · பெரிய/சிறிய எழுத்து வேறுபாடு உண்டு';
	@override String get kindTextNoCase => 'உரை · பெரிய/சிறிய எழுத்து வேறுபாடு இல்லை';
	@override String get marking => 'மதிப்பீடு';
	@override String get blanksMarking => 'மதிப்பெண்கள் எல்லா இடங்களுக்கும் சமமாகப் பிரிக்கப்படும். விடைகளின் முன்பின் இடைவெளி நீக்கப்பட்டு, எழுத்து வேறுபாடு பார்க்காமல் பொருத்தப்படும்.';
	@override String get loadFailed => 'மாறிகளை ஏற்ற முடியவில்லை.';
	@override String get loadingVars => 'மாறிகள் ஏற்றப்படுகின்றன…';
	@override String get noVariables => 'மாறிகள் இல்லை.';
}

// Path: banks.moreHow
class _Translations$banks$moreHow$ta extends Translations$banks$moreHow$en {
	_Translations$banks$moreHow$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get howMarked => 'மதிப்பீடு எப்படி நடக்கிறது';
	@override String get matchMany => 'ஒவ்வொரு வரிசையும் பல உருப்படிகளுடன் பொருந்தலாம்.';
	@override String get matchOne => 'பட்டியல் II-இன் ஒவ்வொரு உருப்படியும் ஒருமுறை மட்டுமே பயன்படும்.';
	@override String get onPaper => 'வினாத்தாளில்';
	@override String get printedTable => 'பட்டியல் I / பட்டியல் II அட்டவணையாக அச்சிடப்படும்.';
	@override String get printedGrid => 'பட்டியல் I / பட்டியல் II அட்டவணையாக, குறியிட கட்டங்களுடன் அச்சிடப்படும்.';
	@override String get perPosition => 'இடத்துக்கு: ஒவ்வொரு உருப்படியும் சரியான இடத்தில் இருந்தால் அதற்கான மதிப்பெண் கிடைக்கும்.';
	@override String get allOrNothing => 'முழுமை அல்லது பூஜ்யம்: முழு வரிசையும் சரியாக இருந்தால்தான் மதிப்பெண் கிடைக்கும்.';
	@override String get adjacent => 'அடுத்தடுத்த ஜோடிகள்: சரியான வரிசையில் உள்ள ஒவ்வொரு ஜோடிக்கும் மதிப்பெண் கிடைக்கும், அதனால் தொடக்கத்தில் ஒரு தவறு நேர்ந்தாலும் எல்லாம் போகாது.';
	@override String get examStyle => 'தேர்வு பாணி';
	@override String get examStyleBody => 'MCQ ஆக மாற்று என்றால் தேர்ந்தெடுக்க நான்கு வரிசைகள் உருவாகும்.';
}

// Path: banks.page
class _Translations$banks$page$ta extends Translations$banks$page$en {
	_Translations$banks$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'வினா வங்கிகள்';
	@override String get title => 'நீங்கள் அமைத்த ஒவ்வொரு வினாவும்';
	@override String banks({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${count} வங்கி',
		other: '${count} வங்கிகள்',
	);
	@override String questions({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${count} வினா',
		other: '${count} வினாக்கள்',
	);
	@override String get searchHint => 'வங்கிகளையும் வினாக்களையும் தேடுங்கள்';
	@override String get newBank => 'புதிய வங்கி';
	@override String get loading => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் வினா வங்கி எதுவும் இல்லை';
	@override String get emptyBody => 'ஒரு வங்கியில் ஓம் விதி போன்ற ஒரு தலைப்பின் வினாக்கள் இருக்கும். ஒன்றை உருவாக்கி, பின்னர் வகைவாரியாக வினாக்களைச் சேர்க்கவும்.';
}

// Path: banks.scoring
class _Translations$banks$scoring$ta extends Translations$banks$scoring$en {
	_Translations$banks$scoring$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$scoring$name$ta name = _Translations$banks$scoring$name$ta._(_root);
	@override late final _Translations$banks$scoring$matchRule$ta matchRule = _Translations$banks$scoring$matchRule$ta._(_root);
}

// Path: banks.stats
class _Translations$banks$stats$ta extends Translations$banks$stats$en {
	_Translations$banks$stats$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get questions => 'வினாக்கள்';
	@override String get totalMarks => 'மொத்த மதிப்பெண்';
	@override String about({required Object value}) => 'ஒரு வினாவுக்கு சுமார் ${value} மதிப்பெண்';
	@override String get difficulty => 'கடினநிலை';
	@override String get tip => 'ஏதேனும் ஒரு வினாவைத் தேர்ந்தெடுங்கள். அதன் புதிய வடிவங்களை உருவாக்கலாம், அல்லது நீண்ட எழுத்து வினாவைப் பகுதிகளாகப் பிரிக்கலாம்.';
}

// Path: banks.tags
class _Translations$banks$tags$ta extends Translations$banks$tags$en {
	_Translations$banks$tags$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'குறிச்சொற்கள்';
	@override String tooMany({required Object max}) => 'அதிகபட்சம் ${max} குறிச்சொற்களைச் சேர்க்கலாம்.';
	@override String get typeOne => 'குறிச்சொல்லை எழுதி Enter அழுத்தவும்';
	@override String get another => 'இன்னொன்றைச் சேர்க்கவும்';
	@override String upTo({required Object max}) => 'அதிகபட்சம் ${max} குறிச்சொற்கள்.';
	@override String get bankHelp => 'அதிகபட்சம் 5 குறிச்சொற்கள். இவை பின்னர் வினாக்களைக் கண்டுபிடிக்க உங்களுக்கும் Zuro-வுக்கும் உதவும்.';
	@override String get editorHelp => 'குறிச்சொற்கள் பின்னர் வினாக்களைக் கண்டுபிடிக்க உங்களுக்கும் Zuro-வுக்கும் உதவும்.';
	@override String fewer({required Object what}) => '${what} குறை';
	@override String more({required Object what}) => '${what} கூட்டு';
	@override String get marksNoun => 'மதிப்பெண்';
	@override String get methodNoun => 'முறை மதிப்பெண்';
}

// Path: banks.toasts
class _Translations$banks$toasts$ta extends Translations$banks$toasts$en {
	_Translations$banks$toasts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String created({required Object name}) => '${name} உருவாக்கப்பட்டது';
	@override String get saved => 'வங்கி சேமிக்கப்பட்டது';
	@override String deleted({required Object name}) => '${name} நீக்கப்பட்டது';
	@override String get questionUpdated => 'வினா புதுப்பிக்கப்பட்டது';
	@override String kindSaved({required Object kind}) => '${kind} சேமிக்கப்பட்டது';
	@override String kindSavedTo({required Object kind, required Object bank}) => '${kind} ${bank}-இல் சேமிக்கப்பட்டது';
	@override String groupSaved({required Object bank}) => 'வினாக் குழு ${bank}-இல் சேமிக்கப்பட்டது';
	@override String get groupUpdated => 'வினாக் குழு புதுப்பிக்கப்பட்டது';
	@override String mcqMade({required Object bank}) => '${bank}-இல் MCQ உருவாக்கப்பட்டது';
	@override String get theBank => 'வங்கி';
	@override String then({required Object first, required Object second}) => '${first}. ${second}';
	@override String questionsDeleted({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வினா நீக்கப்பட்டது',
		other: '${n} வினாக்கள் நீக்கப்பட்டன',
	);
	@override String moved({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${bank}-க்கு நகர்த்தப்பட்டது',
		other: '${n} வினாக்கள் ${bank}-க்கு நகர்த்தப்பட்டன',
	);
	@override String get thePaper => 'வினாத்தாள்';
	@override String alreadyIn({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'ஏற்கெனவே ${paper}-இல் உள்ளது',
		other: 'இவை அனைத்தும் ஏற்கெனவே ${paper}-இல் உள்ளன',
	);
	@override String added({required Object paper}) => '${paper}-இல் சேர்க்கப்பட்டது';
	@override String addedSome({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${paper}-இல் ${added} சேர்க்கப்பட்டன. ${n} ஏற்கெனவே இருந்தது.',
		other: '${paper}-இல் ${added} சேர்க்கப்பட்டன. ${n} ஏற்கெனவே இருந்தன.',
	);
	@override String get duplicated => 'வினா நகலெடுக்கப்பட்டது';
}

// Path: banks.types
class _Translations$banks$types$ta extends Translations$banks$types$en {
	_Translations$banks$types$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$types$long$ta long = _Translations$banks$types$long$ta._(_root);
	@override late final _Translations$banks$types$short$ta short = _Translations$banks$types$short$ta._(_root);
	@override String get all => 'அனைத்தும்';
	@override String get groups => 'குழுக்கள்';
	@override late final _Translations$banks$types$kind$ta kind = _Translations$banks$types$kind$ta._(_root);
}

// Path: banks.zuro
class _Translations$banks$zuro$ta extends Translations$banks$zuro$en {
	_Translations$banks$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get original => 'மூலம்';
	@override String get makingVariants => 'Zuro புதிய வடிவங்களை உருவாக்குகிறது';
	@override String get splitting => 'Zuro வினாவைப் பகுதிகளாகப் பிரிக்கிறது';
	@override String get whenVariables => 'இணைக்கப்பட்டதும், Zuro நீல நிற மதிப்புகளை மட்டும் மாற்றி ஒவ்வொரு புதிய விடையையும் கணக்கிடும். எந்த வடிவங்களை வைத்துக்கொள்வது என்பதை நீங்கள் தேர்வு செய்வீர்கள்.';
	@override String get whenOptions => 'இணைக்கப்பட்டதும், Zuro விருப்பங்களின் வரிசையை மாற்றும், விடையும் அவற்றோடு நகரும். எந்த வடிவங்களை வைத்துக்கொள்வது என்பதை நீங்கள் தேர்வு செய்வீர்கள்.';
	@override String get whenSplit => 'இணைக்கப்பட்டதும், Zuro இதை ஒவ்வொன்றுக்கும் மதிப்பெண்களுடன் பகுதிகளாகப் பிரித்து, நீங்கள் வைத்துக்கொள்பவற்றை மூல வினாவின் கீழ் சேமிக்கும்.';
	@override String get saveVariants => 'வடிவங்களைச் சேமி';
	@override String get saveNew => 'புதிய வினாக்களாகச் சேமி';
}

// Path: classes.assignment
class _Translations$classes$assignment$ta extends Translations$classes$assignment$en {
	_Translations$classes$assignment$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$chip$ta chip = _Translations$classes$assignment$chip$ta._(_root);
	@override late final _Translations$classes$assignment$detail$ta detail = _Translations$classes$assignment$detail$ta._(_root);
	@override late final _Translations$classes$assignment$draft$ta draft = _Translations$classes$assignment$draft$ta._(_root);
}

// Path: classes.assignments
class _Translations$classes$assignments$ta extends Translations$classes$assignments$en {
	_Translations$classes$assignments$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…';
	@override String get noneTitle => 'இன்னும் அசைன்மென்ட்கள் இல்லை';
	@override String get noneBody => 'ஒரு தாளிலிருந்தோ உங்கள் வினா வங்கிகளிலிருந்தோ பணியை வழங்குங்கள். சமர்ப்பிப்புகளும் மதிப்பெண்களும் இங்கே தெரியும்.';
	@override String marksSaved({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${title}-இல் ${n} மதிப்பெண் சேமிக்கப்பட்டது',
		other: '${title}-இல் ${n} மதிப்பெண்கள் சேமிக்கப்பட்டன',
	);
	@override String rowLabel({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}';
	@override String get open => 'திற';
	@override String get close => 'மூடு';
	@override String get draft => 'வரைவு';
	@override String get nothingIn => 'எதுவும் சமர்ப்பிக்கப்படவில்லை';
	@override String get released => 'வெளியிடப்பட்டது';
	@override String get markWithZuro => 'Zuro-வுடன் மதிப்பிடு';
	@override String get notAssigned => 'இன்னும் வழங்கப்படவில்லை';
	@override String handedIn({required Object total, required Object count}) => '${total} பேரில் ${count} பேர் சமர்ப்பித்தனர்';
	@override String late({required Object n}) => '${n} தாமதம்';
	@override String missing({required Object n}) => '${n} தவறியவை';
}

// Path: classes.attendance
class _Translations$classes$attendance$ta extends Translations$classes$attendance$en {
	_Translations$classes$attendance$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get saved => 'வருகைப் பதிவு சேமிக்கப்பட்டது';
	@override String allMarked({required Object total}) => 'அனைத்து ${total} பேரும் வருகை எனக் குறிக்கப்பட்டனர்';
	@override String moreMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'இன்னும் ${n} மாணவர் வருகை எனக் குறிக்கப்பட்டார்',
		other: 'இன்னும் ${n} மாணவர்கள் வருகை எனக் குறிக்கப்பட்டனர்',
	);
	@override String get loading => 'வருகைப் பதிவு ஏற்றப்படுகிறது…';
	@override String get allPresent => 'அனைவரும் வருகை';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get byVoice => 'குரலில் வருகை பதிவு';
	@override String get noneTitle => 'இன்னும் மாணவர்கள் இல்லை';
	@override String noneBody({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர்ந்ததும் வருகைப் பதிவேடு நிரம்பும்.';
	@override String get voiceNote => 'குரலில் வருகை பதிவு செய்ய Zuro தேவை; அது இன்னும் இணைக்கப்படவில்லை. இப்போதைக்குக் கீழே ஒவ்வொரு மாணவரையும் குறியுங்கள்.';
	@override String get voiceLink => '‘Zuro-விடம் பேசுங்கள்’ என்பதைத் திறக்கவும்';
	@override late final _Translations$classes$attendance$cols$ta cols = _Translations$classes$attendance$cols$ta._(_root);
	@override String roll({required Object rollNo}) => 'ரோல் ${rollNo}';
	@override String lastDays({required Object n, required Object words}) => 'கடைசி ${n}: ${words}';
}

// Path: classes.cards
class _Translations$classes$cards$ta extends Translations$classes$cards$en {
	_Translations$classes$cards$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get noStudents => 'இன்னும் மாணவர்கள் இல்லை';
	@override String get allMarked => 'அனைத்தும் மதிப்பிடப்பட்டன';
	@override String toMark({required Object n}) => '${n} மதிப்பிட வேண்டும்';
	@override String nextDue({required Object next}) => 'அடுத்த கடைசி தேதி ${next}';
	@override String get newClass => 'புதிய வகுப்பு';
}

// Path: classes.common
class _Translations$classes$common$ta extends Translations$classes$common$en {
	_Translations$classes$common$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get dismiss => 'மூடு';
	@override String joinCodeLabel({required Object code}) => 'சேர்வதற்கான குறியீடு ${code}';
	@override String get joinCodeCopied => 'சேர்வதற்கான குறியீடு நகலெடுக்கப்பட்டது';
}

// Path: classes.counts
class _Translations$classes$counts$ta extends Translations$classes$counts$en {
	_Translations$classes$counts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String student({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர்',
		other: '${n} மாணவர்கள்',
	);
	@override String answer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} பதில்',
		other: '${n} பதில்கள்',
	);
	@override String mark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மதிப்பெண்',
		other: '${n} மதிப்பெண்கள்',
	);
	@override String comment({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} கருத்து',
		other: '${n} கருத்துகள்',
	);
	@override String methodMark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} முறை மதிப்பெண்',
		other: '${n} முறை மதிப்பெண்கள்',
	);
}

// Path: classes.csv
class _Translations$classes$csv$ta extends Translations$classes$csv$en {
	_Translations$classes$csv$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'மதிப்பிட வேண்டும்';
	@override String get missing => 'சமர்ப்பிக்கவில்லை';
	@override String get rollNo => 'ரோல் எண்';
	@override String get student => 'மாணவர்';
	@override String get average => 'சராசரி (%)';
	@override String classAverage({required Object unit}) => 'வகுப்பு சராசரி (${unit})';
	@override String get unitMarks => 'மதிப்பெண்';
	@override String columnMarks({required Object title, required Object points}) => '${title} (${points} மதிப்பெண்)';
}

// Path: classes.errors
class _Translations$classes$errors$ta extends Translations$classes$errors$en {
	_Translations$classes$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loadClasses => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String archive({required Object name}) => '${name} வகுப்பைக் காப்பகப்படுத்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String restore({required Object name}) => '${name} வகுப்பைத் திரும்பக் கொண்டுவர முடியவில்லை. காப்பகப்படுத்திய வகுப்புகளிலிருந்து மீண்டும் முயலுங்கள்.';
	@override String delete({required Object name}) => '${name} வகுப்பை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get deleteUnnamed => 'வகுப்பை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadAssignment => 'இந்த அசைன்மென்ட்டை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadAssignments => 'அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get remind => 'நினைவூட்டலை அனுப்ப முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get release => 'மதிப்பெண்களை வெளியிட முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get assign => 'இதை வழங்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get deleteAssignment => 'அசைன்மென்ட்டை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get saveNote => 'குறிப்பைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get saveAttendance => 'வருகைப் பதிவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadAttendance => 'வருகைப் பதிவை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadDay => 'இந்த நாளின் வருகைப் பதிவேட்டை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadAnswers => 'பதில்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get saveMark => 'மதிப்பெண்ணைச் சேமிக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String get loadMarks => 'மதிப்பெண்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get pasteLink => 'இணைப்பை ஒட்டுங்கள்.';
	@override String get fullLink => 'https:// உடன் தொடங்கும் முழு இணைப்பை ஒட்டுங்கள்';
	@override String get chooseFile => 'ஒரு படத்தை (PNG, JPEG, WebP அல்லது HEIC) அல்லது PDF-ஐத் தேர்ந்தெடுங்கள்.';
	@override String get tooBig => 'அந்தக் கோப்பு 8 MB-ஐ விடப் பெரியது. சிறியதைத் தேர்ந்தெடுங்கள்.';
	@override String get loadMaterials => 'பாடப் பொருட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get addMaterial => 'இதைச் சேர்க்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get uploadFile => 'கோப்பைப் பதிவேற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String deleteMaterial({required Object title}) => '${title}-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadStream => 'ஸ்ட்ரீமை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get unpin => 'பதிவின் பின்னை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get pin => 'பதிவைப் பின் செய்ய முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get deletePost => 'பதிவை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get sendComment => 'கருத்தை அனுப்ப முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String get deleteComment => 'கருத்தை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadStudents => 'மாணவர்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get removeStudent => 'மாணவரை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
}

// Path: classes.form
class _Translations$classes$form$ta extends Translations$classes$form$en {
	_Translations$classes$form$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'புதிய வகுப்பு';
	@override String get editTitle => 'வகுப்பைத் திருத்து';
	@override String readyBody({required Object name}) => '${name} தயார். மாணவர்கள் இந்தக் குறியீட்டால் சேர்வார்கள்.';
	@override String get editBody => 'பெயர், பாடம் அல்லது குறிச்சொற்களை மாற்றுங்கள்.';
	@override String get newBody => 'ஆசிரியர் அறையில் நீங்கள் சொல்வது போலவே பெயரிடுங்கள்.';
	@override String get done => 'முடிந்தது';
	@override String get cancel => 'ரத்து செய்';
	@override String get saveChanges => 'மாற்றங்களைச் சேமி';
	@override String get make => 'வகுப்பை உருவாக்கு';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get making => 'உருவாக்குகிறது…';
	@override String get nameRequired => 'வகுப்புக்கு ஒரு பெயர் கொடுங்கள், எ.கா. 10 B.';
	@override String get nameTooLong => 'பெயரை 120 எழுத்துகளுக்குள் வையுங்கள்.';
	@override String saved({required Object name}) => '${name} வகுப்பில் மாற்றங்கள் சேமிக்கப்பட்டன';
	@override String get saveFailed => 'வகுப்பைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get makeFailed => 'வகுப்பை உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get name => 'பெயர்';
	@override String get subject => 'பாடம்';
	@override String get subjectHint => 'Physics';
	@override String get tags => 'குறிச்சொற்கள்';
	@override String get tagHint => 'குறிச்சொல்லைச் சேர்த்து Enter அழுத்துங்கள்';
	@override String get tagHelp => 'குறிச்சொற்கள் வகுப்புகளைப் பிரித்தறிய உதவும்: பொதுத்தேர்வு, பிரிவு B.';
}

// Path: classes.format
class _Translations$classes$format$ta extends Translations$classes$format$en {
	_Translations$classes$format$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$format$relDay$ta relDay = _Translations$classes$format$relDay$ta._(_root);
	@override late final _Translations$classes$format$due$ta due = _Translations$classes$format$due$ta._(_root);
	@override late final _Translations$classes$format$ago$ta ago = _Translations$classes$format$ago$ta._(_root);
	@override late final _Translations$classes$format$preset$ta preset = _Translations$classes$format$preset$ta._(_root);
	@override String todayAt({required Object time}) => 'இன்று · ${time}';
	@override late final _Translations$classes$format$lateWork$ta lateWork = _Translations$classes$format$lateWork$ta._(_root);
}

// Path: classes.header
class _Translations$classes$header$ta extends Translations$classes$header$en {
	_Translations$classes$header$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get edit => 'வகுப்பைத் திருத்து';
	@override String get archive => 'வகுப்பைக் காப்பகப்படுத்து';
	@override String get delete => 'வகுப்பை நீக்கு';
	@override String get options => 'வகுப்பு விருப்பங்கள்';
	@override String get invite => 'மாணவர்களை அழையுங்கள்';
	@override String get newAssignment => 'புதிய அசைன்மென்ட்';
	@override String get owner => 'முதன்மை ஆசிரியர்';
	@override String get coTeacher => 'இணை ஆசிரியர்';
	@override String get joinCode => 'சேர்வதற்கான குறியீடு';
	@override String taughtBy({required Object names}) => 'கற்பிப்பவர்கள்: ${names}';
	@override late final _Translations$classes$header$tabs$ta tabs = _Translations$classes$header$tabs$ta._(_root);
}

// Path: classes.invite
class _Translations$classes$invite$ta extends Translations$classes$invite$en {
	_Translations$classes$invite$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மாணவர்களை அழையுங்கள்';
	@override String subtitle({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர ஆப்பில் இந்தக் குறியீட்டை உள்ளிடுவார்கள்.';
	@override String get done => 'முடிந்தது';
	@override String get copy => 'குறியீட்டை நகலெடு';
	@override String get copied => 'நகலெடுக்கப்பட்டது';
	@override String get newCode => 'புதிய குறியீடு';
	@override String get making => 'உருவாக்குகிறது…';
	@override String get newCodeMade => 'புதிய குறியீடு உருவாக்கப்பட்டது. பழையது இனி வேலை செய்யாது.';
	@override String get newCodeFailed => 'புதிய குறியீட்டை உருவாக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String noteNew({required Object name}) => 'புதிய குறியீடு வந்தால் பழையது வேலை செய்யாது. ${name} வகுப்பில் ஏற்கெனவே உள்ள மாணவர்கள் அப்படியே இருப்பார்கள்.';
	@override String get noteFound => 'இந்தக் குறியீட்டை "மாணவர்களை அழையுங்கள்" பகுதியில் மீண்டும் காணலாம்.';
}

// Path: classes.labels
class _Translations$classes$labels$ta extends Translations$classes$labels$en {
	_Translations$classes$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$labels$attendance$ta attendance = _Translations$classes$labels$attendance$ta._(_root);
	@override late final _Translations$classes$labels$kind$ta kind = _Translations$classes$labels$kind$ta._(_root);
	@override late final _Translations$classes$labels$group$ta group = _Translations$classes$labels$group$ta._(_root);
	@override late final _Translations$classes$labels$type$ta type = _Translations$classes$labels$type$ta._(_root);
	@override late final _Translations$classes$labels$preset$ta preset = _Translations$classes$labels$preset$ta._(_root);
}

// Path: classes.marking
class _Translations$classes$marking$ta extends Translations$classes$marking$en {
	_Translations$classes$marking$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$marking$answer$ta answer = _Translations$classes$marking$answer$ta._(_root);
	@override late final _Translations$classes$marking$card$ta card = _Translations$classes$marking$card$ta._(_root);
	@override late final _Translations$classes$marking$drawer$ta drawer = _Translations$classes$marking$drawer$ta._(_root);
	@override late final _Translations$classes$marking$handIn$ta handIn = _Translations$classes$marking$handIn$ta._(_root);
}

// Path: classes.marks
class _Translations$classes$marks$ta extends Translations$classes$marks$en {
	_Translations$classes$marks$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String exported({required Object name}) => '${name} வகுப்பின் மதிப்பெண்கள் விரிதாளாக ஏற்றுமதி செய்யப்பட்டன';
	@override String get exportFailed => 'மதிப்பெண்களை ஏற்றுமதி செய்ய முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String get loading => 'மதிப்பெண்கள் ஏற்றப்படுகின்றன…';
	@override String get noneTitle => 'இன்னும் மதிப்பெண்கள் இல்லை';
	@override String noStudentsBody({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர்ந்து பணியைச் சமர்ப்பித்ததும் மதிப்பெண்கள் இங்கே தெரியும்.';
	@override String get noAssignmentsBody => 'நீங்கள் அசைன்மென்ட் வழங்கி மாணவர்கள் சமர்ப்பித்ததும் மதிப்பெண்கள் இங்கே தெரியும்.';
	@override String get percent => 'சதவீதம்';
	@override String get marks => 'மதிப்பெண்';
	@override String get export => 'ஏற்றுமதி';
	@override String get exporting => 'ஏற்றுமதி செய்கிறது…';
	@override String get exportDone => 'ஏற்றுமதியானது';
	@override String get legend => 'நிற அளவு: வெளிர் என்றால் குறைவு, அடர் என்றால் அதிகம்';
	@override String get low => 'குறைவு';
	@override String get high => 'அதிகம்';
	@override String get average => 'சராசரி';
	@override String get classAverage => 'வகுப்பு சராசரி';
	@override late final _Translations$classes$marks$cell$ta cell = _Translations$classes$marks$cell$ta._(_root);
	@override late final _Translations$classes$marks$detail$ta detail = _Translations$classes$marks$detail$ta._(_root);
}

// Path: classes.materials
class _Translations$classes$materials$ta extends Translations$classes$materials$en {
	_Translations$classes$materials$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String deleteTitle({required Object title}) => '${title}-ஐ நீக்கவா?';
	@override String deleteBody({required Object name}) => '${name} வகுப்பின் மாணவர்கள் இதை இனி பாடப் பொருட்களில் பார்க்க மாட்டார்கள்.';
	@override String get delete => 'நீக்கு';
	@override String get loading => 'பாடப் பொருட்கள் ஏற்றப்படுகின்றன…';
	@override String get noneTitle => 'இன்னும் பாடப் பொருட்கள் இல்லை';
	@override String noneBody({required Object name}) => 'குறிப்புகள், பணித்தாள்கள், வீடியோக்கள் அல்லது இணைப்புகளைச் சேர்க்கவும். ${name} வகுப்பின் மாணவர்கள் அவற்றைத் தங்கள் பாடப் பொருட்கள் தாவலில் காண்பார்கள்.';
	@override String get add => 'பொருளைச் சேர்';
	@override String get seenIn => 'மாணவர்கள் இவற்றைத் தங்கள் பாடப் பொருட்கள் தாவலில் பார்ப்பார்கள்.';
	@override String downloaded({required Object file}) => '${file} பதிவிறக்கப்பட்டது';
	@override String get downloadFailed => 'பதிவிறக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String get openFailed => 'அந்த இணைப்பைத் திறக்க முடியவில்லை.';
	@override String download({required Object title}) => '${title}-ஐப் பதிவிறக்கு';
	@override String open({required Object title}) => '${title}-ஐத் திற';
	@override String options({required Object title}) => '${title}-க்கான விருப்பங்கள்';
	@override String get pickTitle => 'வகுப்புக்கான கோப்பைத் தேர்ந்தெடுங்கள்';
	@override String get openFileFailed => 'அந்தக் கோப்பைத் திறக்க முடியவில்லை. வேறொன்றை முயலுங்கள்.';
	@override String get readFileFailed => 'அந்தக் கோப்பைப் படிக்க முடியவில்லை. வேறொன்றை முயலுங்கள்.';
	@override String get titleRequired => 'ஒரு தலைப்பு கொடுங்கள்.';
	@override String get fileRequired => 'பதிவேற்ற ஒரு கோப்பைத் தேர்ந்தெடுங்கள்.';
	@override String added({required Object title}) => '${title} பாடப் பொருட்களில் சேர்க்கப்பட்டது';
	@override String get tabLink => 'இணைப்பு';
	@override String get tabVideo => 'வீடியோ';
	@override String get tabFile => 'கோப்பு';
	@override String get title => 'தலைப்பு';
	@override String get titleHint => 'எ.கா. Lens formula notes';
	@override String get videoLink => 'வீடியோ இணைப்பு';
	@override String get chooseFile => 'கோப்பைத் தேர்ந்தெடு';
	@override String get chooseAnother => 'வேறொன்றைத் தேர்ந்தெடு';
	@override String get fileHelp => 'ஒரு படம் அல்லது PDF, அதிகபட்சம் 8 MB.';
	@override String get cancel => 'ரத்து செய்';
	@override String get addBtn => 'சேர்';
	@override String get uploading => 'பதிவேற்றுகிறது…';
	@override String get adding => 'சேர்க்கிறது…';
}

// Path: classes.page
class _Translations$classes$page$ta extends Translations$classes$page$en {
	_Translations$classes$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'வகுப்புகள்';
	@override String get title => 'உங்கள் வகுப்புகள்';
	@override String get loading => 'உங்கள் வகுப்புகள் ஏற்றப்படுகின்றன…';
	@override String archived({required Object name}) => '${name} காப்பகப்படுத்தப்பட்டது';
	@override String deleteTitle({required Object name}) => '${name} வகுப்பை நீக்கவா?';
	@override String get deleteBody => 'இது வகுப்பின் ஸ்ட்ரீம், அசைன்மென்ட்கள், மதிப்பெண்கள் அனைத்தையும் அதில் உள்ள எல்லோருக்கும் நீக்கிவிடும். இதைத் திரும்பப் பெற முடியாது. பதிவுகளை வைத்திருக்க, இதற்குப் பதிலாகக் காப்பகப்படுத்துங்கள்.';
	@override String get deleteConfirm => 'வகுப்பை நீக்கு';
	@override String deleted({required Object name}) => '${name} நீக்கப்பட்டது';
	@override String classWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வகுப்பு',
		other: 'வகுப்புகள்',
	);
	@override String studentWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'மாணவர்',
		other: 'மாணவர்கள்',
	);
	@override String get toMarkWord => 'மதிப்பிட வேண்டும்';
	@override String get noneTitle => 'இன்னும் வகுப்புகள் இல்லை';
	@override String get noneBody => 'உங்கள் முதல் வகுப்பை உருவாக்குங்கள்; பிறகு அதன் சேர்வதற்கான குறியீட்டைப் பகிருங்கள், மாணவர்கள் சேர்ந்துகொள்ளலாம்.';
	@override String get newClass => 'புதிய வகுப்பு';
}

// Path: classes.post
class _Translations$classes$post$ta extends Translations$classes$post$en {
	_Translations$classes$post$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pinToTop => 'மேலே பின் செய்';
	@override String get unpin => 'பின்னை நீக்கு';
	@override String get delete => 'பதிவை நீக்கு';
	@override String get options => 'பதிவு விருப்பங்கள்';
	@override String get pinned => 'பின் செய்யப்பட்டது';
	@override String get deleted => 'பதிவு நீக்கப்பட்டது';
	@override String get commentDeleted => 'கருத்து நீக்கப்பட்டது';
	@override String get newAssignment => 'புதிய அசைன்மென்ட்:';
	@override String postedAgo({required Object ago}) => '${ago} பதிவிடப்பட்டது';
	@override String openIn({required Object title}) => '${title} அசைன்மென்ட்களில் திறக்கவும்';
	@override String get comment => 'கருத்து';
	@override String get hideComments => 'கருத்துகளை மறை';
	@override String get writeComment => 'கருத்தை எழுதுங்கள்';
	@override String get send => 'அனுப்பு';
	@override String get sending => 'அனுப்புகிறது…';
	@override String get deleteComment => 'கருத்தை நீக்கு';
}

// Path: classes.stream
class _Translations$classes$stream$ta extends Translations$classes$stream$en {
	_Translations$classes$stream$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'ஸ்ட்ரீம் ஏற்றப்படுகிறது…';
	@override String get empty => 'இன்னும் எதுவும் பதிவிடப்படவில்லை. வகுப்பைத் தொடங்க ஒரு குறிப்பைப் பகிருங்கள்.';
	@override String posted({required Object name}) => '${name} வகுப்பில் பதிவிடப்பட்டது';
	@override String get postFailed => 'பதிவிட முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get titleHint => 'தலைப்பு (விருப்பம்)';
	@override String get bodyHint => 'வகுப்புடன் ஏதாவது பகிருங்கள்';
	@override String get attachHint => 'இணைப்பின் பெயர், எ.கா. Unit test syllabus.pdf';
	@override String get removeAttach => 'இணைப்பின் பெயரை நீக்கு';
	@override String get addAttach => 'இணைப்பின் பெயரைச் சேர்';
	@override String get dontPin => 'பின் செய்யாதே';
	@override String get pinnedToTop => 'மேலே பின் செய்யப்பட்டது';
	@override String get cancel => 'ரத்து செய்';
	@override String get post => 'பதிவிடு';
	@override String get posting => 'பதிவிடுகிறது…';
	@override String get comingUp => 'வரவிருப்பவை';
	@override String get loadDueFailed => 'காத்திருக்கும் பணிகளை ஏற்ற முடியவில்லை.';
	@override String get nothingDue => 'எதுவும் நிலுவையில் இல்லை.';
	@override String get noDate => 'தேதி இல்லை';
	@override String get joinCode => 'சேர்வதற்கான குறியீடு';
	@override String get copyCode => 'குறியீட்டை நகலெடு';
	@override String get teachers => 'ஆசிரியர்கள்';
	@override String get owner => 'முதன்மை ஆசிரியர்';
	@override String get coTeacher => 'இணை ஆசிரியர்';
}

// Path: classes.students
class _Translations$classes$students$ta extends Translations$classes$students$en {
	_Translations$classes$students$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String removed({required Object student, required Object name}) => '${student} ${name} வகுப்பிலிருந்து நீக்கப்பட்டார்';
	@override String get loading => 'மாணவர்கள் ஏற்றப்படுகிறார்கள்…';
	@override String get noneTitle => 'இன்னும் மாணவர்கள் இல்லை';
	@override String noneBody({required Object name}) => 'மாணவர்கள் Tarklo ஆப்பில் இந்தக் குறியீட்டால் ${name} வகுப்பில் சேர்வார்கள்.';
	@override String get searchHint => 'மாணவர்களைத் தேடுங்கள்';
	@override String noMatch({required Object query}) => '“${query}” உடன் பொருந்தும் மாணவர்கள் இல்லை.';
	@override late final _Translations$classes$students$cols$ta cols = _Translations$classes$students$cols$ta._(_root);
	@override String get noMarks => 'இன்னும் மதிப்பெண்கள் இல்லை';
	@override String get notYet => 'இன்னும் இல்லை';
	@override String get report => 'அறிக்கை';
	@override String get removeFromClass => 'வகுப்பிலிருந்து நீக்கு';
	@override String options({required Object name}) => '${name}-க்கான விருப்பங்கள்';
	@override String get flagMissing => 'சமர்ப்பிக்காதவை';
	@override String get flagLate => 'தாமதம்';
	@override String get flagDropping => 'சரிவு';
	@override String trendLabel({required Object values}) => 'போக்கு ${values}';
}

// Path: classes.typeMix
class _Translations$classes$typeMix$ta extends Translations$classes$typeMix$en {
	_Translations$classes$typeMix$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get none => 'வினாக்கள் இல்லை';
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} எண் விடை';
	@override String subjective({required Object n}) => '${n} எழுத்து';
	@override String fillBlank({required Object n}) => '${n} கோடிட்ட இடம்';
	@override String match({required Object n}) => '${n} பொருத்துக';
	@override String ordering({required Object n}) => '${n} வரிசை';
	@override String group({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} குழு',
		other: '${n} குழுக்கள்',
	);
}

// Path: classes.zuro
class _Translations$classes$zuro$ta extends Translations$classes$zuro$en {
	_Translations$classes$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String ready({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர் ${title}-ஐச் சமர்ப்பிக்கவில்லை (${due}). அவருக்கு நினைவூட்டல் அனுப்பவா?',
		other: '${n} மாணவர்கள் ${title}-ஐச் சமர்ப்பிக்கவில்லை (${due}). அவர்களுக்கு நினைவூட்டல் அனுப்பவா?',
	);
	@override String working({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவருக்கான நினைவூட்டலைத் தயாரிக்கிறேன்…',
		other: '${n} மாணவர்களுக்கான நினைவூட்டலைத் தயாரிக்கிறேன்…',
	);
	@override String reminded({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவருக்கு நினைவூட்டப்பட்டது',
		other: '${n} மாணவர்களுக்கு நினைவூட்டப்பட்டது',
	);
	@override String get sendNudge => 'நினைவூட்டு';
	@override String get notNow => 'இப்போது வேண்டாம்';
	@override String get sendReminder => 'அதற்குப் பதிலாக நினைவூட்டல் அனுப்பு';
	@override String get sending => 'அனுப்புகிறது…';
}

// Path: doubts.common
class _Translations$doubts$common$ta extends Translations$doubts$common$en {
	_Translations$doubts$common$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get draft => 'Zuro-வைக் கொண்டு வரைவு செய்';
	@override String get draftNotConnected => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் இந்தப் பதிலை வரைய முடியாது. இப்போதைக்கு நீங்களே எழுதுங்கள்.';
	@override String get sending => 'அனுப்பப்படுகிறது…';
	@override String get marking => 'குறிக்கப்படுகிறது…';
	@override String get cancel => 'ரத்து செய்';
	@override String get dismiss => 'மூடு';
}

// Path: doubts.detail
class _Translations$doubts$detail$ta extends Translations$doubts$detail$en {
	_Translations$doubts$detail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get opening => 'உரையாடலைத் திறக்கிறது…';
	@override String replyHint({required Object name}) => '${name}-க்குப் பதில் எழுதுங்கள். அவர்கள் அதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்.';
	@override String get reply => 'பதில் அனுப்பு';
	@override String get inClass => 'வகுப்பில்';
	@override String inClassNote({required Object name}) => '‘வகுப்பில்’ என்பது, நீங்கள் இதை வகுப்பில் விளக்குவீர்கள் என்று ${name}-க்குத் தெரிவிக்கும்.';
	@override String piloChat({required Object name}) => 'Pilo உரையாடல் · ${name} பகிர்ந்தது';
	@override String notShared({required Object name}) => '${name} Pilo உரையாடலில் இருந்து கேட்டார், ஆனால் அதைப் பகிரவில்லை.';
	@override String get thread => 'உரையாடல்';
	@override String get noReplies => 'இன்னும் பதில்கள் இல்லை. முதல் பதில் உங்களுடையதாக இருக்கும்.';
	@override String get pilo => 'PILO';
	@override String piloHint({required Object hint}) => 'PILO · குறிப்பு ${hint}';
	@override String teacherTag({required Object name}) => '${name} · ஆசிரியர்';
}

// Path: doubts.errors
class _Translations$doubts$errors$ta extends Translations$doubts$errors$en {
	_Translations$doubts$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get load => 'உங்கள் சந்தேகங்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get detail => 'இந்தச் சந்தேகத்தைத் திறக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get send => 'உங்கள் பதிலை அனுப்ப முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get inClass => 'இதை வகுப்புக்காகக் குறிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
}

// Path: doubts.format
class _Translations$doubts$format$ta extends Translations$doubts$format$en {
	_Translations$doubts$format$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$format$about$ta about = _Translations$doubts$format$about$ta._(_root);
	@override late final _Translations$doubts$format$ago$ta ago = _Translations$doubts$format$ago$ta._(_root);
}

// Path: doubts.groups
class _Translations$doubts$groups$ta extends Translations$doubts$groups$en {
	_Translations$doubts$groups$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அவர்கள் எங்கே தடுமாறுகிறார்கள்';
	@override String get subtitle => 'திறந்த சந்தேகங்கள், வகுப்பு மற்றும் கேள்வி வாரியாக';
	@override String get none => 'இங்கே திறந்த சந்தேகங்கள் இல்லை. மாணவர்கள் கேட்கக் கேட்க, புதியவை வகுப்பு மற்றும் கேள்வி வாரியாக இங்கே சேரும்.';
	@override String get noQuestion => 'அசைன்மென்ட் கேள்வியுடன் தொடர்பில்லாத சந்தேகங்கள்';
	@override String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர்',
		other: '${n} மாணவர்கள்',
	);
	@override String moreDoubts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '· ${n} சந்தேகம்',
		other: '· ${n} சந்தேகங்கள்',
	);
	@override String practiceMany({required Object n}) => 'இந்த ${n} பேருக்கு ஒரு பயிற்சித் தொகுப்பை உருவாக்கு';
	@override String practiceOne({required Object name}) => '${name}-க்கு ஒரு பயிற்சித் தொகுப்பை உருவாக்கு';
	@override String replyMany({required Object n}) => 'எல்லா ${n} பேருக்கும் பதில் அனுப்பு';
	@override String replyOne({required Object name}) => '${name}-க்குப் பதில் அனுப்பு';
	@override String get teachInClass => 'வகுப்பில் கற்பிப்பேன்';
	@override String get showAll => 'எல்லாச் சந்தேகங்களையும் காட்டு';
	@override String get showTheirs => 'இவர்களின் சந்தேகங்களைக் காட்டு';
	@override String get inClassNote => '‘வகுப்பில்’ எனக் குறித்தால், இந்தச் சந்தேகங்கள் வகுப்புக்காக வைக்கப்படும்; நீங்கள் அதை விளக்குவீர்கள் என்ற குறிப்பு ஒவ்வொரு மாணவருக்கும் செல்லும்.';
	@override String get practiceNotConnected => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் பயிற்சித் தொகுப்பை உருவாக்க முடியாது. Zuro சேவை தொடங்கியதும் இது வேலை செய்யும்.';
}

// Path: doubts.inbox
class _Translations$doubts$inbox$ta extends Translations$doubts$inbox$en {
	_Translations$doubts$inbox$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இன்பாக்ஸ்';
	@override String get open => 'திறந்தவை';
	@override String get answered => 'பதிலளிக்கப்பட்டவை';
	@override String answeredCount({required Object n}) => 'பதிலளிக்கப்பட்டவை · ${n}';
	@override String get emptyOpen => 'இங்கே எதுவும் திறந்தில்லை.';
	@override String get emptyAnswered => 'இன்னும் பதிலளிக்கப்பட்ட சந்தேகங்கள் இல்லை. உங்கள் பதில்கள் இங்கே தெரியும்.';
	@override String get showAll => 'எல்லாச் சந்தேகங்களையும் காட்டு';
	@override String get piloPrefix => 'Pilo:';
	@override String openDoubt({required Object name}) => '${name}-இன் சந்தேகத்தைத் திற';
	@override String closeDoubt({required Object name}) => '${name}-இன் சந்தேகத்தை மூடு';
}

// Path: doubts.labels
class _Translations$doubts$labels$ta extends Translations$doubts$labels$en {
	_Translations$doubts$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get theStudent => 'மாணவர்';
	@override String get assignment => 'அசைன்மென்ட்';
	@override String get noAssignment => 'எந்த அசைன்மென்டிலும் இல்லை';
	@override String namesAnd({required Object names, required Object last}) => '${names} மற்றும் ${last}';
	@override String namesMore({required Object names, required Object n}) => '${names} மற்றும் மேலும் ${n} பேர்';
	@override late final _Translations$doubts$labels$kind$ta kind = _Translations$doubts$labels$kind$ta._(_root);
	@override late final _Translations$doubts$labels$status$ta status = _Translations$doubts$labels$status$ta._(_root);
}

// Path: doubts.page
class _Translations$doubts$page$ta extends Translations$doubts$page$en {
	_Translations$doubts$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சந்தேகங்கள்';
	@override String get subtitle => 'மாணவர்கள் கேட்டவை, எங்கே தடுமாறினார்கள் என்பதன்படி தொகுக்கப்பட்டு உங்களுக்கு வந்துள்ளன.';
	@override String get allClasses => 'எல்லா வகுப்புகளும்';
	@override String get loading => 'சந்தேகங்கள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் வகுப்புகள் இல்லை';
	@override String get emptyBody => 'உங்கள் வகுப்பு மாணவர்கள் கேட்டதும் சந்தேகங்கள் இங்கே வரும். முதலில் ஒரு வகுப்பை உருவாக்குங்கள்.';
	@override String get createClass => 'வகுப்பை உருவாக்கு';
}

// Path: doubts.replyAll
class _Translations$doubts$replyAll$ta extends Translations$doubts$replyAll$en {
	_Translations$doubts$replyAll$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} ஆகியோருக்கு ஒரே பதில்';
	@override String get hint => 'ஒரே பதிலை எழுதுங்கள். ஒவ்வொரு மாணவரும் அதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்.';
	@override String get sendOne => 'அனுப்பு';
	@override String sendMany({required Object n}) => '${n} பேருக்கு அனுப்பு';
}

// Path: doubts.stats
class _Translations$doubts$stats$ta extends Translations$doubts$stats$en {
	_Translations$doubts$stats$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get notTracked => 'இன்னும் கண்காணிக்கப்படவில்லை';
	@override String get settled => 'இந்த வாரம் Pilo தானே தீர்த்த சந்தேகங்கள்';
	@override String get passedOn => 'உங்களுக்கு வந்தவை, இன்னும் திறந்தவை';
	@override String get noReplies => 'இன்னும் பதில்கள் இல்லை';
	@override String get median => 'உங்கள் பதிலுக்கான நடுநிலை நேரம்';
}

// Path: doubts.summary
class _Translations$doubts$summary$ta extends Translations$doubts$summary$en {
	_Translations$doubts$summary$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get caughtUp => 'எல்லாம் பார்த்தாயிற்று. மாணவர்களின் புதிய சந்தேகங்கள் இங்கே வரும்.';
	@override String open({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} திறந்த சந்தேகம்',
		other: '${n} திறந்த சந்தேகங்கள்',
	);
	@override String places({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} இடம்',
		other: '${n} இடங்கள்',
	);
	@override String count({required Object doubts}) => '${doubts}.';
	@override String inPlaces({required Object doubts, required Object places}) => '${doubts}, ${places}-இல்.';
	@override String mostIn({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${doubts}, ${places}-இல். அதிகம்: ${className} வகுப்பில் ${n} மாணவர் ${where}-இல்.',
		other: '${doubts}, ${places}-இல். அதிகம்: ${className} வகுப்பில் ${n} மாணவர்கள் ${where}-இல்.',
	);
	@override String get explainer => 'வகுப்பு மற்றும் அசைன்மென்ட் கேள்வி வாரியாகத் தொகுக்கப்பட்டவை. மாணவர்கள் ஏன் நிற்கிறார்கள் என்பது பற்றிய Zuro-வின் பார்வை, Zuro இணைக்கப்பட்ட பிறகு வரும்.';
	@override String get hear => 'கேள்';
	@override String get hearNotConnected => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் இதை வாசித்துக் காட்ட முடியாது. Zuro சேவை தொடங்கியதும் கேள் வேலை செய்யும்.';
}

// Path: doubts.toasts
class _Translations$doubts$toasts$ta extends Translations$doubts$toasts$en {
	_Translations$doubts$toasts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String sent({required Object name}) => 'அனுப்பப்பட்டது. ${name} இதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்';
	@override String replied({required Object name}) => '${name} உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்';
	@override String markedOne({required Object name}) => 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${name}-க்குச் செல்லும்';
	@override String markedMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${n} மாணவருக்குச் செல்லும்',
		other: 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${n} மாணவர்களுக்குச் செல்லும்',
	);
	@override String groupSentOne({required Object name}) => 'அனுப்பப்பட்டது. ${name} உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்';
	@override String groupSentMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'அனுப்பப்பட்டது. ${n} மாணவர் உங்கள் பதிலைத் தன் சந்தேகங்களில் பார்ப்பார்',
		other: 'அனுப்பப்பட்டது. ${n} மாணவர்கள் உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்',
	);
}

// Path: home.doubts
class _Translations$home$doubts$ta extends Translations$home$doubts$en {
	_Translations$home$doubts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'Pilo-விடமிருந்து வந்த சந்தேகங்கள்';
	@override String get empty => 'ஒரு மாணவரின் கேள்வியை Pilo குறிப்புகளால் தீர்க்க முடியாதபோது, அந்தச் சந்தேகம் இங்கே உங்களிடம் வரும்.';
	@override String get open => 'சந்தேகங்களைத் திற';
	@override String faceLabel({required Object name}) => '${name}-இன் சந்தேகங்களைத் திற';
	@override late final _Translations$home$doubts$headline$ta headline = _Translations$home$doubts$headline$ta._(_root);
	@override late final _Translations$home$doubts$meter$ta meter = _Translations$home$doubts$meter$ta._(_root);
}

// Path: home.firstClass
class _Translations$home$firstClass$ta extends Translations$home$firstClass$en {
	_Translations$home$firstClass$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'தொடங்குவோம்';
	@override String get title => 'உங்கள் முதல் வகுப்பில் தொடங்குங்கள்.';
	@override String get body => 'ஒரு வகுப்பை உருவாக்கி, அதன் சேர்வதற்கான குறியீட்டைப் பகிருங்கள். மாணவர்கள் வேலையைச் சமர்ப்பிக்கத் தொடங்கியதும், இன்றைய மதிப்பீடு, நாளைய அட்டவணை, யாருக்கு உதவி தேவை என எல்லாம் இங்கே தெரியும்.';
	@override String get button => 'வகுப்பை உருவாக்கு';
}

// Path: home.format
class _Translations$home$format$ta extends Translations$home$format$en {
	_Translations$home$format$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$format$about$ta about = _Translations$home$format$about$ta._(_root);
	@override late final _Translations$home$format$duration$ta duration = _Translations$home$format$duration$ta._(_root);
}

// Path: home.givenBack
class _Translations$home$givenBack$ta extends Translations$home$givenBack$en {
	_Translations$home$givenBack$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'இந்த வாரம் மிச்சமான நேரம்';
	@override String get none => 'புறவயப் பதில்கள் வர வர உங்களுக்காக மதிப்பிடப்படுகின்றன. மிச்சமான நேரம் இங்கே சேர்ந்துகொண்டே போகும்.';
	@override String evening({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதிலிலிருந்து ஒரு முழு மாலை.',
		other: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதில்களிலிருந்து ஒரு முழு மாலை.',
	);
	@override String from({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதிலிலிருந்து.',
		other: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதில்களிலிருந்து.',
	);
	@override String chart({required Object summary}) => 'ஒவ்வொரு நாளும் உங்களுக்காக மதிப்பிடப்பட்ட பதில்கள்: ${summary}';
	@override String get today => 'இன்று';
	@override String get todayLower => 'இன்று';
	@override String tip({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${day} · உங்களுக்காக ${n} பதில் மதிப்பிடப்பட்டது',
		other: '${day} · உங்களுக்காக ${n} பதில்கள் மதிப்பிடப்பட்டன',
	);
	@override List<String> get letters => [
		'தி',
		'செ',
		'பு',
		'வி',
		'வெ',
		'ச',
		'ஞா',
	];
}

// Path: home.greeting
class _Translations$home$greeting$ta extends Translations$home$greeting$en {
	_Translations$home$greeting$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get morning => 'காலை வணக்கம்';
	@override String get afternoon => 'மதிய வணக்கம்';
	@override String get evening => 'மாலை வணக்கம்';
	@override String named({required Object part, required Object name}) => '${part}, ${name}.';
	@override String plain({required Object part}) => '${part}.';
	@override late final _Translations$home$greeting$deskSetup$ta deskSetup = _Translations$home$greeting$deskSetup$ta._(_root);
	@override late final _Translations$home$greeting$deskClear$ta deskClear = _Translations$home$greeting$deskClear$ta._(_root);
	@override late final _Translations$home$greeting$deskBusy$ta deskBusy = _Translations$home$greeting$deskBusy$ta._(_root);
}

// Path: home.nextUp
class _Translations$home$nextUp$ta extends Translations$home$nextUp$en {
	_Translations$home$nextUp$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'அடுத்து';
	@override String overlineAbout({required Object about}) => 'அடுத்து · ${about}';
	@override String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} எழுத்துப் பதிலை மதிப்பிடுங்கள்',
		other: '${n} எழுத்துப் பதில்களை மதிப்பிடுங்கள்',
	);
	@override String markHandIns({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'சமர்ப்பிக்கப்பட்ட ${n} வேலையை மதிப்பிடுங்கள்',
		other: 'சமர்ப்பிக்கப்பட்ட ${n} வேலைகளை மதிப்பிடுங்கள்',
	);
	@override String waiting({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'சமர்ப்பிக்கப்பட்ட ${n} வேலை உங்களுக்காகக் காத்திருக்கிறது.',
		other: 'சமர்ப்பிக்கப்பட்ட ${n} வேலைகள் உங்களுக்காகக் காத்திருக்கின்றன.',
	);
	@override String get start => 'மதிப்பிடத் தொடங்கு';
	@override String get later => 'பிறகு';
	@override String get nothingTitle => 'மதிப்பிட எதுவும் இல்லை.';
	@override String get nothingBody => 'கடைசி தேதி வந்த எல்லா வேலைகளும் மதிப்பிடப்பட்டுவிட்டன. புதியவை கடைசி தேதி வந்ததும் இங்கே வரும்.';
	@override String get setNew => 'புதிய வேலை கொடு';
}

// Path: home.page
class _Translations$home$page$ta extends Translations$home$page$en {
	_Translations$home$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'உங்கள் நாள் தயாராகிறது…';
	@override String get loadFailed => 'உங்கள் நாளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get later => 'பின்னர் பார்க்க வைக்கப்பட்டது. அடுத்த முறை இன்றைய பக்கத்தைத் திறக்கும்போது இது மீண்டும் தோன்றும்.';
}

// Path: home.progress
class _Translations$home$progress$ta extends Translations$home$progress$en {
	_Translations$home$progress$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get nothingTitle => 'இன்று எதுவும் இல்லை';
	@override String get nothingLine => 'மதிப்பிடவோ வகுப்புகளுக்கோ எதுவும் காத்திருக்கவில்லை. மாலை உங்களுடையது.';
	@override String doneToday({required Object total, required Object done}) => 'இன்று ${total}-இல் ${done} முடிந்தது';
	@override String get allDone => 'வேறு எதுவும் காத்திருக்கவில்லை. மாலை உங்களுடையது.';
	@override String thenEvening({required Object left}) => '${left} அதன் பிறகு மாலை உங்களுடையது.';
	@override late final _Translations$home$progress$left$ta left = _Translations$home$progress$left$ta._(_root);
}

// Path: home.tomorrow
class _Translations$home$tomorrow$ta extends Translations$home$tomorrow$en {
	_Translations$home$tomorrow$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String overline({required Object date}) => 'நாளை · ${date}';
	@override String get empty => 'அட்டவணையில் எதுவும் இல்லை. திட்டமிடும்போது வகுப்பிலிருந்து ஒரு அமர்வைச் சேருங்கள்.';
	@override String get openClasses => 'வகுப்புகளைத் திற';
	@override String more({required Object n}) => 'வகுப்புகளில் மேலும் ${n}';
	@override String rowLabel({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. வகுப்பைத் திற';
	@override String rowLabelReady({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} தயார். வகுப்பைத் திற';
	@override late final _Translations$home$tomorrow$headline$ta headline = _Translations$home$tomorrow$headline$ta._(_root);
}

// Path: home.zuro
class _Translations$home$zuro$ta extends Translations$home$zuro$en {
	_Translations$home$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get questionTonight => 'இன்றிரவு நாம் என்ன உருவாக்கலாம்?';
	@override String get questionToday => 'இன்று நாம் என்ன உருவாக்கலாம்?';
	@override String get open => 'Zuro-வைத் திற';
	@override String ask({required Object label}) => 'Zuro-விடம் கேள்: ${label}';
	@override String get hint => 'கேளுங்கள், அல்லது மாணவர், தாள் அல்லது கோப்பை இணையுங்கள்';
	@override String get send => 'Zuro-வுக்கு அனுப்பு';
	@override late final _Translations$home$zuro$suggest$ta suggest = _Translations$home$zuro$suggest$ta._(_root);
}

// Path: landing.ais
class _Translations$landing$ais$ta extends Translations$landing$ais$en {
	_Translations$landing$ais$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'இரண்டு AI, ஒரு வகுப்பறை';
	@override String get title => 'Zuro ஆசிரியருடன் வேலை செய்கிறது. Pilo மாணவருடன் அமர்கிறது.';
	@override String get lede => 'அவை ஒருபோதும் ஒன்றின் இடத்தை மற்றொன்று எடுப்பதில்லை. Zuro வரைவுகளைத் தயாரிக்கிறது, முடிவு ஆசிரியருடையது. Pilo குறிப்பு தருகிறது, மாணவர் தானே விடையைக் கண்டுபிடிக்கிறார்.';
	@override String get zuroTag => 'ஆசிரியர் அறையில் உங்கள் கூர்மையான சக ஊழியர்';
	@override List<String> get zuroPoints => [
		'உங்கள் வினா வங்கியிலிருந்து சில நிமிடங்களில் வினாத்தாளை உருவாக்குகிறது',
		'எந்த வினாவுக்கும் புதிய வடிவங்களை, மாற்றங்களைக் குறித்துக் காட்டி உருவாக்குகிறது',
		'மதிப்பெண், கருத்துகளின் வரைவை எழுதுகிறது. நீங்கள் சரிபார்த்து, திருத்தி வெளியிடுங்கள்',
		'பருவத்தின் உண்மையான வேலையிலிருந்து அறிக்கை அட்டைகளை எழுதுகிறது',
	];
	@override String get piloTag => 'பொறுமையான மூத்த வகுப்புத் தோழன், எப்போதும்';
	@override List<String> get piloPoints => [
		'விடை தருவதற்கு முன் குறிப்பு தருகிறது',
		'நீங்கள் என்ன முயன்றீர்கள் என்று கேட்டு, சரியாகச் செய்ததிலிருந்து தொடங்குகிறது',
		'ஒவ்வொரு படியாக, உங்கள் வேகத்தில் செல்கிறது',
		'நீங்கள் சிந்திக்கும் மொழியிலேயே விளக்குகிறது',
	];
}

// Path: landing.closing
class _Translations$landing$closing$ta extends Translations$landing$closing$en {
	_Translations$landing$closing$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் மாலை நேரங்களைத் திரும்பப் பெறுங்கள்.';
	@override String get lede => 'சில நிமிடங்களில் உங்கள் முதல் வகுப்பை அமையுங்கள். உங்கள் சொந்த வினாக்களைக் கொண்டு வாருங்கள், அல்லது Zuro-வுடன் தொடங்குங்கள்.';
	@override String get getStarted => 'தொடங்குங்கள்';
	@override String get signIn => 'உள்நுழை';
}

// Path: landing.features
class _Translations$landing$features$ta extends Translations$landing$features$en {
	_Translations$landing$features$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'இது என்ன செய்கிறது';
	@override String get title => 'பாடத்திற்கும் அறிக்கை அட்டைக்கும் இடைப்பட்ட அனைத்தும்.';
}

// Path: landing.footer
class _Translations$landing$footer$ta extends Translations$landing$footer$en {
	_Translations$landing$footer$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get line => 'கற்பித்தல் என்பது காகித வேலை மட்டுமல்ல. Tarklo என்றால் “तर्क लो”: சிந்தித்து விடை காணுங்கள்.';
	@override String get madeFor => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் உருவாக்கப்பட்டது';
	@override String get productTitle => 'தயாரிப்பு';
	@override String get zuro => 'ஆசிரியர்களுக்கான Zuro';
	@override String get pilo => 'மாணவர்களுக்கான Pilo';
	@override String get features => 'இது என்ன செய்கிறது';
	@override String get how => 'இது எப்படி வேலை செய்கிறது';
	@override String get comingSoon => 'விரைவில்';
	@override late final _Translations$landing$footer$company$ta company = _Translations$landing$footer$company$ta._(_root);
	@override late final _Translations$landing$footer$help$ta help = _Translations$landing$footer$help$ta._(_root);
}

// Path: landing.hero
class _Translations$landing$hero$ta extends Translations$landing$hero$en {
	_Translations$landing$hero$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get badge => 'Zuro மற்றும் Pilo-வைச் சந்தியுங்கள்';
	@override String get eyebrow => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் ஒரே வகுப்பறை';
	@override String get headlineLead => 'கற்பித்தல் என்பது ';
	@override String get headlineMark => 'காகித வேலை';
	@override String get headlineTail => ' மட்டுமல்ல.';
	@override String get lede => 'Tarklo வினாத்தாள்களைத் தயாரிக்கிறது, மதிப்பீட்டின் வரைவுகளை எழுதுகிறது, அறிக்கைகளை உருவாக்குகிறது; ஆசிரியர்களுக்கு மாலை நேரங்கள் திரும்பக் கிடைக்கின்றன. மாணவர்களுக்கு, ஒவ்வொரு படியாகச் சிந்திக்க உதவும் பொறுமையான ஆசிரியர் கிடைக்கிறார்.';
	@override String get getStarted => 'தொடங்குங்கள்';
	@override String get seeHow => 'இது எப்படி வேலை செய்கிறது என்று பாருங்கள்';
	@override List<String> get claims => [
		'தொடங்க இலவசம்',
		'English, हिन्दी, मराठी, தமிழ்',
		'இணையம், Android மற்றும் iOS',
	];
}

// Path: landing.how
class _Translations$landing$how$ta extends Translations$landing$how$en {
	_Translations$landing$how$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'இது எப்படி வேலை செய்கிறது';
	@override String get title => 'உருவாக்குங்கள். மதிப்பிடுங்கள். அவர்கள் வளர்வதைப் பாருங்கள்.';
	@override List<dynamic> get steps => [
		_Translations$landing$how$steps$0$ta._(_root),
		_Translations$landing$how$steps$1$ta._(_root),
		_Translations$landing$how$steps$2$ta._(_root),
	];
}

// Path: landing.marquee
class _Translations$landing$marquee$ta extends Translations$landing$marquee$en {
	_Translations$landing$marquee$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override List<String> get jobs => [
		'வினாத்தாள்கள்',
		'புதிய வடிவங்கள்',
		'மதிப்பீடும் கருத்தும்',
		'அறிக்கை அட்டைகள்',
		'வருகைப் பதிவு',
		'பாடத் திட்டங்கள்',
		'வினா வங்கிகள்',
		'தனிப்பட்ட பயிற்சி',
	];
}

// Path: landing.nav
class _Translations$landing$nav$ta extends Translations$landing$nav$en {
	_Translations$landing$nav$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$nav$sections$ta sections = _Translations$landing$nav$sections$ta._(_root);
	@override String get getStarted => 'தொடங்குங்கள்';
	@override String get signIn => 'உள்நுழை';
	@override String get openMenu => 'மெனுவைத் திற';
	@override String get closeMenu => 'மெனுவை மூடு';
	@override String get home => 'Tarklo முகப்பு';
	@override String get language => 'மொழி';
}

// Path: landing.students
class _Translations$landing$students$ta extends Translations$landing$students$en {
	_Translations$landing$students$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'மாணவர்களுக்கு';
	@override String get title => 'ஒரு நேரத்தில் ஒரு கேள்வி. சிவப்புக் குறிகள் இல்லை.';
	@override String get lede => 'மாணவர் திரைகள் வேண்டுமென்றே அமைதியாக வைக்கப்பட்டுள்ளன. ஒரு விடையைத் தொட்டு Pilo எப்படி பதிலளிக்கிறது என்று பாருங்கள்.';
	@override List<String> get points => [
		'ஒரு திரைக்கு ஒரு வேலை, அதற்கு எவ்வளவு நேரம் ஆகும் என்பதுடன்',
		'கருத்துகள் எது சரியாக இருந்தது என்பதிலிருந்து தொடங்குகின்றன',
		'“வியாழன் வரை”, ஒருபோதும் “தாமதம்” அல்ல',
	];
}

// Path: papers.common
class _Translations$papers$common$ta extends Translations$papers$common$en {
	_Translations$papers$common$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'மீண்டும் முயலவும்';
	@override String get dismiss => 'மூடு';
	@override String get cancel => 'ரத்து செய்';
}

// Path: papers.counts
class _Translations$papers$counts$ta extends Translations$papers$counts$en {
	_Translations$papers$counts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String papers({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} வினாத்தாள்',
		other: '${value} வினாத்தாள்கள்',
	);
	@override String drafts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} வரைவு',
		other: '${value} வரைவுகள்',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} வினா',
		other: '${value} வினாக்கள்',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${value} மதிப்பெண்',
		other: '${value} மதிப்பெண்கள்',
	);
	@override String parts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} பகுதி',
		other: '${n} பகுதிகள்',
	);
}

// Path: papers.detail
class _Translations$papers$detail$ta extends Translations$papers$detail$en {
	_Translations$papers$detail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pick => 'இங்கே பார்க்க ஒரு வினாத்தாளைத் தேர்ந்தெடுங்கள்.';
	@override String get opening => 'வினாத்தாள் திறக்கிறது…';
	@override String get give => 'ஒரு வகுப்புக்குக் கொடு';
	@override String get delete => 'வினாத்தாளை நீக்கு';
	@override String get options => 'வினாத்தாள் விருப்பங்கள்';
	@override String get download => 'PDF பதிவிறக்கு';
	@override String get preparing => 'PDF தயாராகிறது…';
	@override String get downloaded => 'பதிவிறக்கப்பட்டது';
}

// Path: papers.drawer
class _Translations$papers$drawer$ta extends Translations$papers$drawer$en {
	_Translations$papers$drawer$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வினாக்களைச் சேர்';
	@override String get banks => 'வினா வங்கிகள்';
	@override String get past => 'முந்தைய அசைன்மென்ட்கள்';
	@override String get search => 'வினாக்களைத் தேடுங்கள்';
	@override String get anyDifficulty => 'எந்தக் கடினமும்';
	@override String addN({required Object questions, required Object marks}) => '${questions} சேர் · ${marks}';
	@override String get loadingBanks => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…';
	@override String get bankEmptyTitle => 'இன்னும் வினா வங்கிகள் இல்லை.';
	@override String get bankEmptyBody => 'ஒரு வங்கியை உருவாக்கி அதில் வினாக்களைச் சேர்த்து, பிறகு இங்கே தேர்ந்தெடுங்கள்.';
	@override String get openBanks => 'வினா வங்கிகளைத் திற';
	@override String get allBanks => 'எல்லா வங்கிகளும்';
	@override String get allAssignments => 'எல்லா அசைன்மென்ட்களும்';
	@override String get allTypes => 'எல்லா வகைகளும்';
	@override String get loadingPast => 'முந்தைய அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…';
	@override String get pastEmptyTitle => 'இன்னும் முந்தைய அசைன்மென்ட்கள் இல்லை.';
	@override String get pastEmptyBody => 'அசைன்மென்ட்களின் கடைசி தேதி கடந்ததும் அவை இங்கே தோன்றும், ஒவ்வொரு வினாவையும் எத்தனை பேர் சரியாகச் செய்தனர் என்பதுடன்.';
	@override String get noMatch => 'பொருந்தும் வினாக்கள் இல்லை.';
	@override String get noAnswers => 'இன்னும் பதில்கள் இல்லை';
	@override String gotRight({required Object pct}) => '${pct} பேர் சரியாகச் செய்தனர்';
	@override String get gone => 'இப்போது உங்கள் வினா வங்கிகளில் இல்லை';
	@override String get used => 'ஏற்கெனவே இந்த வினாத்தாளில் உள்ளது';
}

// Path: papers.errors
class _Translations$papers$errors$ta extends Translations$papers$errors$en {
	_Translations$papers$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get checkConnection => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadPapers => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை.';
	@override String get openPaper => 'இந்த வினாத்தாளைத் திறக்க முடியவில்லை.';
	@override String get createPaper => 'வினாத்தாளை உருவாக்க முடியவில்லை.';
	@override String get deletePaper => 'வினாத்தாளை நீக்க முடியவில்லை.';
	@override String get saveChange => 'அந்த மாற்றத்தைச் சேமிக்க முடியவில்லை.';
	@override String get makeSetB => 'Set B-ஐ உருவாக்க முடியவில்லை.';
	@override String get gone => 'இந்த வினாத்தாள் இப்போது இங்கு இல்லை. இது நீக்கப்பட்டிருக்கலாம்.';
	@override String get pdf => 'PDF-ஐ உருவாக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String get markReady => 'PDF சேமிக்கப்பட்டது, ஆனால் வினாத்தாளை \'தயார்\' எனக் குறிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadBanks => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get loadPast => 'முந்தைய அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
}

// Path: papers.form
class _Translations$papers$form$ta extends Translations$papers$form$en {
	_Translations$papers$form$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'புதிய வினாத்தாள்';
	@override String get lead => 'அடிப்படைகளை அமையுங்கள். பிறகு எதை வேண்டுமானாலும் மாற்றலாம்.';
	@override String get titleLabel => 'தலைப்பு';
	@override String get titleHint => 'மாதத் தேர்வு · நவம்பர்';
	@override String get classLabel => 'வகுப்பு';
	@override String get time => 'நேரம் (நிமிடம்)';
	@override String get marks => 'மொத்த மதிப்பெண்கள்';
	@override String get zuroTitle => 'Zuro வரையட்டும்';
	@override String get zuroBody => 'Zuro மதிப்பெண்களுக்கு ஏற்ப உங்கள் வினா வங்கிகளிலிருந்து எளிது, நடுத்தரம், கடினம் கலந்த வினாக்களைத் தேர்ந்தெடுக்கும்.';
	@override String get create => 'வினாத்தாளை உருவாக்கு';
	@override String get creating => 'உருவாக்குகிறது…';
	@override String get titleMissing => 'வினாத்தாளுக்கு ஒரு தலைப்பு கொடுங்கள்.';
	@override String get minutesInvalid => 'நேரத்தை நிமிடங்களில் உள்ளிடுங்கள், அதிகபட்சம் 600.';
	@override String get marksInvalid => 'மொத்த மதிப்பெண்களை உள்ளிடுங்கள், அதிகபட்சம் 1000.';
}

// Path: papers.labels
class _Translations$papers$labels$ta extends Translations$papers$labels$en {
	_Translations$papers$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$labels$type$ta type = _Translations$papers$labels$type$ta._(_root);
	@override late final _Translations$papers$labels$difficulty$ta difficulty = _Translations$papers$labels$difficulty$ta._(_root);
}

// Path: papers.list
class _Translations$papers$list$ta extends Translations$papers$list$en {
	_Translations$papers$list$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get all => 'அனைத்தும்';
	@override String get drafts => 'வரைவுகள்';
	@override String get ready => 'தயார்';
	@override String get empty => 'இங்கே இன்னும் வினாத்தாள்கள் இல்லை.';
	@override String get group => 'வினாத்தாள்கள்';
	@override String get statusReady => 'தயார்';
	@override String get statusDraft => 'வரைவு';
}

// Path: papers.meter
class _Translations$papers$meter$ta extends Translations$papers$meter$en {
	_Translations$papers$meter$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get adds => 'மதிப்பெண்கள் சரியாகக் கூடுகின்றன';
	@override String over({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மதிப்பெண் அதிகம்',
		other: '${n} மதிப்பெண்கள் அதிகம்',
	);
	@override String toGo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'இன்னும் ${n} மதிப்பெண்',
		other: 'இன்னும் ${n} மதிப்பெண்கள்',
	);
	@override String ofTotal({required Object target, required Object total}) => '${target}-இல் ${total} மதிப்பெண்கள்';
	@override String semantic({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target}-இல் ${total} மதிப்பெண்கள். ${easy} எளிது, ${medium} நடுத்தரம், ${hard} கடினம்.';
	@override String easy({required Object value}) => '${value} எளிது';
	@override String medium({required Object value}) => '${value} நடுத்தரம்';
	@override String hard({required Object value}) => '${value} கடினம்';
	@override String get none => 'இன்னும் வினாக்கள் இல்லை';
	@override String toAnswer({required Object about}) => 'பதிலளிக்க ${about}';
}

// Path: papers.page
class _Translations$papers$page$ta extends Translations$papers$page$en {
	_Translations$papers$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'தாள்கள்';
	@override String get title => 'வினாத்தாள்கள்';
	@override String get newPaper => 'புதிய வினாத்தாள்';
	@override String get loading => 'உங்கள் வினாத்தாள்கள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் வினாத்தாள்கள் இல்லை.';
	@override String get emptyBody => 'தலைப்பு, வகுப்பு, மதிப்பெண்களை அமையுங்கள்; பிறகு உங்கள் வினா வங்கிகள் அல்லது முந்தைய அசைன்மென்ட்களிலிருந்து வினாக்களைச் சேருங்கள்.';
	@override String created({required Object title}) => '${title} உருவாக்கப்பட்டது';
	@override String get deleted => 'வினாத்தாள் நீக்கப்பட்டது';
	@override String get removed => 'வினா நீக்கப்பட்டது';
	@override String saved({required Object file}) => '${file} சேமிக்கப்பட்டது';
	@override String savedWithKey({required Object file}) => '${file} விடைக்குறிப்புடன் சேமிக்கப்பட்டது';
	@override String added({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${section}-இல் ${n} வினா சேர்க்கப்பட்டது',
		other: '${section}-இல் ${n} வினாக்கள் சேர்க்கப்பட்டன',
	);
	@override String get deleteTitle => 'இந்த வினாத்தாளை நீக்கவா?';
	@override String deleteBody({required Object title}) => '${title}-உம் அதன் பிரிவுகளும் நீக்கப்படும். வினாக்கள் உங்கள் வினா வங்கிகளில் இருக்கும்.';
	@override String get deleteConfirm => 'வினாத்தாளை நீக்கு';
}

// Path: papers.preview
class _Translations$papers$preview$ta extends Translations$papers$preview$en {
	_Translations$papers$preview$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get setA => 'Set A';
	@override String get setB => 'Set B';
	@override String get label => 'முன்னோட்டம்';
	@override String get answerKey => 'விடைக்குறிப்பு';
	@override String get empty => 'நீங்கள் சேர்க்கும் வினாக்கள் இங்கே தோன்றும்.';
}

// Path: papers.sections
class _Translations$papers$sections$ta extends Translations$papers$sections$en {
	_Translations$papers$sections$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get empty => 'இந்தப் பிரிவில் இன்னும் வினாக்கள் இல்லை.';
	@override String get add => 'வினா வங்கிகள் அல்லது முந்தைய அசைன்மென்ட்களிலிருந்து சேர்';
	@override String rename({required Object name}) => '${name}-இன் பெயரை மாற்று';
	@override String get nameMissing => 'பிரிவுக்கு ஒரு பெயர் கொடுங்கள்.';
	@override String get nameHint => 'பிரிவு A';
	@override String get noteHint => 'புறவய வினாக்கள்';
	@override String get save => 'பிரிவைச் சேமி';
	@override String get up => 'மேலே நகர்த்து';
	@override String get down => 'கீழே நகர்த்து';
	@override String get remove => 'நீக்கு';
}

// Path: papers.time
class _Translations$papers$time$ta extends Translations$papers$time$en {
	_Translations$papers$time$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String min({required Object n}) => '${n} நிமிடம்';
	@override String hours({required Object h}) => '${h} மணி';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} மணி ${m} நிமிடம்';
	@override String aboutMin({required Object n}) => 'சுமார் ${n} நிமிடம்';
	@override String aboutHours({required Object h}) => 'சுமார் ${h} மணி';
	@override String aboutHoursMinutes({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்';
	@override late final _Translations$papers$time$ago$ta ago = _Translations$papers$time$ago$ta._(_root);
	@override late final _Translations$papers$time$edited$ta edited = _Translations$papers$time$edited$ta._(_root);
}

// Path: papers.zuro
class _Translations$papers$zuro$ta extends Translations$papers$zuro$en {
	_Translations$papers$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String draftLine({required Object marks}) => 'இந்த வினாத்தாளை நான் வரைந்து தரட்டுமா? உங்கள் வினா வங்கிகளிலிருந்து ${marks} மதிப்பெண்களுக்குப் பொருந்தும் வினாக்களை, எளிது, நடுத்தரம், கடினம் கலந்து தேர்ந்தெடுப்பேன்.';
	@override String get draftNotConnected => 'Zuro இன்னும் இணைக்கப்படவில்லை. Zuro சேவை தொடங்கியதும் இது செயல்படும்.';
	@override String get setBReady => 'Set B தயார்: அதே வினாக்களும் மதிப்பெண்களும், ஒவ்வொரு விருப்பப் பட்டியலும் புதிய வரிசையில். விடைக்குறிப்பும் அதற்கேற்ப மாறும்.';
	@override String get setBNotConnected => 'Set B-இல் எண்களை மாற்ற Zuro தேவை; அது இன்னும் இணைக்கப்படவில்லை. Zuro சேவை தொடங்கியதும் இது செயல்படும்.';
	@override String get setBOffer => 'அருகில் இருப்பவர்களுக்கு வேறு வினாத்தாள் கிடைக்க இரண்டாவது செட் வேண்டுமா? விருப்பங்களைக் கலந்து, எண்களை மாற்றித் தருகிறேன்.';
	@override String get draftButton => 'Zuro-வை வைத்து வரை';
	@override String get setBButton => 'Set B உருவாக்கு';
	@override String get makingSetB => 'Set B உருவாகிறது…';
}

// Path: reports.assignments
class _Translations$reports$assignments$ta extends Translations$reports$assignments$en {
	_Translations$reports$assignments$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அசைன்மென்ட்கள்';
	@override String get sub => 'புதியவை முதலில்';
	@override String get empty => 'இன்னும் அசைன்மென்ட்கள் இல்லை';
	@override String get colAssignment => 'அசைன்மென்ட்';
	@override String get colScore => 'மதிப்பெண்';
	@override String get colAgainst => 'வகுப்புடன் ஒப்பீடு';
	@override String get colHandedIn => 'சமர்ப்பித்தது';
	@override String get notMarked => 'மதிப்பிடப்படவில்லை';
	@override String get noScore => 'மதிப்பெண் இல்லை';
	@override String classPct({required Object pct}) => 'வகுப்பு ${pct}';
}

// Path: reports.chapters
class _Translations$reports$chapters$ta extends Translations$reports$chapters$en {
	_Translations$reports$chapters$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அத்தியாயம் வாரியாக';
	@override String get sub => 'சராசரி மதிப்பெண். ஒன்றைக் கிளிக் செய்து Zuro-விடம் அதைப் பற்றிக் கேளுங்கள்.';
	@override String get emptyTitle => 'இன்னும் அத்தியாயங்கள் இல்லை';
	@override String get emptyBody => 'பதில்கள் மதிப்பிடப்படும்போது அத்தியாயங்கள் நிரம்பும்.';
	@override String ask({required Object name}) => '${name} பற்றி Zuro-விடம் கேள்';
	@override String get paler => 'வெளிர் பட்டைகள் 60%-க்குக் கீழ் உள்ளவை.';
	@override String tip({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${name}: ${n} பதிலில் ${pct}',
		other: '${name}: ${n} பதில்களில் ${pct}',
	);
	@override String rowLabel({required Object name, required Object pct}) => '${name}, ${pct}. இதைப் பற்றி Zuro-விடம் கேளுங்கள்';
	@override String studentSub({required Object name}) => 'பட்டை: ${name}. கோடு: வகுப்பு.';
	@override String studentTip({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (வகுப்பு ${classPct})';
}

// Path: reports.csv
class _Translations$reports$csv$ta extends Translations$reports$csv$en {
	_Translations$reports$csv$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarklo அறிக்கை';
	@override String get period => 'காலம்';
	@override String range({required Object from, required Object to}) => '${from} முதல் ${to} வரை';
	@override String get summary => 'சுருக்கம்';
	@override String get measure => 'அளவீடு';
	@override String get value => 'மதிப்பு';
	@override String get change => 'கடந்த மாதத்துடன் மாற்றம் (புள்ளிகள்)';
	@override String get average => 'சராசரி (%)';
	@override String get onTimeRate => 'நேரத்தில் சமர்ப்பித்தவை (%)';
	@override String get answersMarked => 'மதிப்பிடப்பட்ட பதில்கள்';
	@override String get autoMarked => 'தானாக மதிப்பிடப்பட்டவை';
	@override String get toWatch => 'கவனிக்க வேண்டிய மாணவர்கள்';
	@override String get weekly => 'வாராந்திர சராசரி (%)';
	@override String get weekStarting => 'வாரத் தொடக்கம்';
	@override String get chapters => 'அத்தியாயங்கள்';
	@override String get chapter => 'அத்தியாயம்';
	@override String get answers => 'பதில்கள்';
	@override String get byType => 'கேள்வி வகை வாரியாக சராசரி';
	@override String get type => 'வகை';
	@override String get latestTest => 'சமீபத்திய தேர்வு';
	@override String get score => 'மதிப்பெண் (%)';
	@override String get needLook => 'கவனிக்க வேண்டிய மாணவர்கள்';
	@override String get student => 'மாணவர்';
	@override String get className => 'வகுப்பு';
	@override String get pointsDown => 'குறைந்த புள்ளிகள்';
	@override String get trend => 'போக்கு (%)';
	@override String get weakestChapter => 'பலவீனமான அத்தியாயம்';
	@override String get rollNo => 'ரோல் எண்';
	@override String get classAverage => 'வகுப்பு சராசரி (%)';
	@override String get handedIn => 'சமர்ப்பித்தவை';
	@override String get onTime => 'நேரத்தில்';
	@override String get late => 'தாமதம்';
	@override String get missing => 'சமர்ப்பிக்கவில்லை';
	@override String get standing => 'இடம்';
	@override String standingOf({required Object total, required Object rank}) => '${total}-இல் ${rank}';
	@override String get work => 'வேலை';
	@override String get assignment => 'அசைன்மென்ட்';
	@override String get due => 'கடைசி தேதி';
	@override String get status => 'நிலை';
	@override String get lostByType => 'கேள்வி வகை வாரியாக இழந்த மதிப்பெண்கள்';
	@override String get lost => 'இழப்பு';
	@override String get possible => 'மொத்தம்';
}

// Path: reports.empty
class _Translations$reports$empty$ta extends Translations$reports$empty$en {
	_Translations$reports$empty$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பெண்கள் வெளியிடப்பட்டதும் அறிக்கைகள் நிரம்பும்';
	@override String body({required Object period}) => '${period} எதுவும் மதிப்பிடப்படவில்லை. ஒரு அசைன்மென்டிலிருந்து மதிப்பெண்களை வெளியிடுங்கள், அல்லது இன்னும் பின்னோக்கிப் பாருங்கள்.';
	@override String bodyIn({required Object className, required Object period}) => '${className} வகுப்பில் ${period} எதுவும் மதிப்பிடப்படவில்லை. ஒரு அசைன்மென்டிலிருந்து மதிப்பெண்களை வெளியிடுங்கள், அல்லது இன்னும் பின்னோக்கிப் பாருங்கள்.';
	@override String get showSixMonths => 'கடந்த 6 மாதங்களைக் காட்டு';
}

// Path: reports.errors
class _Translations$reports$errors$ta extends Translations$reports$errors$en {
	_Translations$reports$errors$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get overview => 'அறிக்கையை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get student => 'இந்த மாணவரின் அறிக்கையை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get rosters => 'உங்கள் மாணவர்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get studentNotFound => 'உங்கள் வகுப்புகளில் அந்த மாணவரைக் காணவில்லை.';
	@override String get reportCards => 'அறிக்கை அட்டைகளை உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get file => 'கோப்பைச் சேமிக்க முடியவில்லை. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';
	@override String noStudents({required Object className}) => '${className} வகுப்பில் இன்னும் மாணவர்கள் இல்லை.';
}

// Path: reports.export
class _Translations$reports$export$ta extends Translations$reports$export$en {
	_Translations$reports$export$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get export => 'ஏற்றுமதி';
	@override String get exporting => 'ஏற்றுமதி செய்கிறது…';
	@override String get reportAsPdf => 'அறிக்கை PDF-ஆக';
	@override String get marksSheet => 'மதிப்பெண்கள் விரிதாளாக';
	@override String get cardAsPdf => 'அறிக்கை அட்டை PDF-ஆக';
	@override String get cardForEach => 'ஒவ்வொரு மாணவருக்கும் அறிக்கை அட்டை';
	@override String get pickClass => 'வகுப்பைத் தேர்ந்தெடுங்கள்';
	@override String get tryAgain => 'மீண்டும் முயல்';
	@override String get close => 'மூடு';
	@override String get cancel => 'ரத்து செய்';
	@override String get whichClass => 'எந்த வகுப்புக்கான அறிக்கை அட்டைகள்?';
	@override String get oneClassAtATime => 'அறிக்கை அட்டைகள் ஒரு நேரத்தில் ஒரு வகுப்புக்கு உருவாக்கப்படும், ஒவ்வொரு மாணவருக்கும் ஒரு பக்கம்.';
	@override String making({required Object className}) => '${className} வகுப்புக்கான அறிக்கை அட்டைகள் உருவாகின்றன';
	@override String finding({required Object className}) => '${className} வகுப்பின் மாணவர்களைத் தேடுகிறது…';
	@override String progress({required Object total, required Object done}) => '${total}-இல் ${done}';
	@override String savedCards({required Object className, required Object file}) => '${className} வகுப்புக்கான அறிக்கை அட்டைகள் ${file} எனச் சேமிக்கப்பட்டன';
	@override String saved({required Object file}) => '${file} சேமிக்கப்பட்டது';
}

// Path: reports.filters
class _Translations$reports$filters$ta extends Translations$reports$filters$en {
	_Translations$reports$filters$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'வகுப்புகள்';
	@override String get oneStudent => 'ஒரு மாணவர்';
	@override String get allClasses => 'எல்லா வகுப்புகளும்';
}

// Path: reports.format
class _Translations$reports$format$ta extends Translations$reports$format$en {
	_Translations$reports$format$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$format$due$ta due = _Translations$reports$format$due$ta._(_root);
}

// Path: reports.header
class _Translations$reports$header$ta extends Translations$reports$header$en {
	_Translations$reports$header$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get overline => 'அறிக்கைகள்';
	@override String get titleClasses => 'உங்கள் வகுப்புகளின் முன்னேற்றம்';
	@override String titleStudent({required Object name}) => '${name}-இன் முன்னேற்றம்';
	@override String get thisStudent => 'இந்த மாணவர்';
	@override String roll({required Object no}) => 'ரோல் எண் ${no}';
	@override String summaryAll({required Object classes, required Object students}) => '${classes}, ${students}';
	@override String summaryOne({required Object className, required Object students}) => '${className} · ${students}';
	@override String classCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வகுப்பு',
		other: '${n} வகுப்புகள்',
	);
	@override String studentCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர்',
		other: '${n} மாணவர்கள்',
	);
}

// Path: reports.kpi
class _Translations$reports$kpi$ta extends Translations$reports$kpi$en {
	_Translations$reports$kpi$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get average => 'சராசரி';
	@override String get classAverage => 'வகுப்பு சராசரி';
	@override String get onTime => 'நேரத்தில் சமர்ப்பித்தவை';
	@override String get answersMarked => 'மதிப்பிடப்பட்ட பதில்கள்';
	@override String get toWatch => 'கவனிக்க வேண்டிய மாணவர்கள்';
	@override String autoMarked({required Object count}) => '${count} உங்களுக்காகத் தானாக மதிப்பிடப்பட்டன';
	@override String get keepingUp => 'எல்லோரும் ஈடுகொடுக்கிறார்கள்';
	@override String get watchRule => 'வகுப்பைவிட 10+ புள்ளிகள் குறைவு, அல்லது சரிவு';
	@override String get noEarlier => 'ஒப்பிட முந்தைய மதிப்பெண்கள் இல்லை';
	@override String get noChange => 'மாற்றம் இல்லை';
	@override String noChangeNote({required Object note}) => '${note} மாற்றம் இல்லை';
	@override String get vsLastMonth => 'கடந்த மாதத்துடன் ஒப்பிடும்போது';
	@override String points({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${sign}${n} புள்ளி',
		other: '${sign}${n} புள்ளிகள்',
	);
}

// Path: reports.labels
class _Translations$reports$labels$ta extends Translations$reports$labels$en {
	_Translations$reports$labels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$labels$status$ta status = _Translations$reports$labels$status$ta._(_root);
	@override late final _Translations$reports$labels$type$ta type = _Translations$reports$labels$type$ta._(_root);
	@override String standingTop({required Object pct}) => 'முதல் ${pct}%';
	@override String standingLower({required Object pct}) => 'கடைசி ${pct}%';
	@override String ordinal({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('ta'))(n,
		one: '${n}',
		two: '${n}',
		few: '${n}',
		other: '${n}',
	);
}

// Path: reports.lost
class _Translations$reports$lost$ta extends Translations$reports$lost$en {
	_Translations$reports$lost$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பெண்கள் எங்கே போகின்றன';
	@override String sub({required Object period, required Object name}) => '${period} ${name} இழந்த மதிப்பெண்கள், கேள்வி வகை வாரியாக';
	@override String get noAnswers => 'இன்னும் மதிப்பிடப்பட்ட பதில்கள் இல்லை.';
	@override String get noneLost => 'இதுவரை மதிப்பெண்கள் இழக்கப்படவில்லை.';
	@override String get lost => 'இழப்பு';
	@override String ofMarks({required Object possible, required Object lost}) => '${possible}-இல் ${lost}';
	@override String label({required Object type, required Object possible, required Object lost}) => '${type}: ${possible}-இல் ${lost} மதிப்பெண்கள் இழப்பு';
}

// Path: reports.page
class _Translations$reports$page$ta extends Translations$reports$page$en {
	_Translations$reports$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'உங்கள் அறிக்கைகள் ஏற்றப்படுகின்றன…';
	@override String get loadingReport => 'அறிக்கை ஏற்றப்படுகிறது…';
	@override String get emptyTitle => 'இன்னும் வகுப்புகள் இல்லை';
	@override String get emptyBody => 'ஒரு வகுப்பும் அதன் மதிப்பிடப்பட்ட வேலையும் இருந்தால் அறிக்கைகள் நிரம்பும். முதலில் ஒரு வகுப்பை உருவாக்குங்கள்.';
	@override String get createClass => 'வகுப்பை உருவாக்கு';
}

// Path: reports.period
class _Translations$reports$period$ta extends Translations$reports$period$en {
	_Translations$reports$period$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$period$label$ta label = _Translations$reports$period$label$ta._(_root);
	@override late final _Translations$reports$period$phrase$ta phrase = _Translations$reports$period$phrase$ta._(_root);
	@override String lastWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'கடந்த ${n} வாரம்',
		other: 'கடந்த ${n} வாரங்கள்',
	);
	@override String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வாரம்',
		other: '${n} வாரங்கள்',
	);
	@override String semantic({required Object label}) => 'காலம்: ${label}';
}

// Path: reports.picker
class _Translations$reports$picker$ta extends Translations$reports$picker$en {
	_Translations$reports$picker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pick => 'மாணவரைத் தேர்ந்தெடுங்கள்';
	@override String label({required Object name}) => 'மாணவரைத் தேர்ந்தெடுங்கள். இப்போது ${name} காட்டப்படுகிறது';
	@override String get find => 'மாணவரைத் தேடுங்கள்';
	@override String get toWatch => 'கவனிக்க';
	@override String get none => 'இன்னும் எந்த மாணவரும் உங்கள் வகுப்புகளில் சேரவில்லை.';
	@override String noMatch({required Object query}) => '"${query}" உடன் பொருந்துபவர் யாருமில்லை.';
	@override String item({required Object name, required Object className}) => '${name}, ${className}';
}

// Path: reports.spread
class _Translations$reports$spread$ta extends Translations$reports$spread$en {
	_Translations$reports$spread$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பெண் பரவல்';
	@override String get subNone => 'சமீபத்தில் மதிப்பிடப்பட்ட தேர்வு இங்கே தெரியும்.';
	@override String sub({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${title} · ${className} · ${n} மாணவர் · சராசரி ${pct} (அடர் பட்டை)',
		other: '${title} · ${className} · ${n} மாணவர்கள் · சராசரி ${pct} (அடர் பட்டை)',
	);
	@override String get emptyTitle => 'இன்னும் மதிப்பிடப்பட்ட தேர்வு இல்லை';
	@override String get emptyBody => 'ஒரு தேர்வு மதிப்பிடப்பட்டதும், அதன் மதிப்பெண்கள் இங்கே பரவலாகத் தெரியும்.';
	@override String get byType => 'கேள்வி வகை வாரியாக';
	@override String get noType => 'இன்னும் வகை வாரியாக எந்தப் பதிலும் மதிப்பிடப்படவில்லை.';
	@override String band({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர் ${range} பெற்றார்',
		other: '${n} மாணவர்கள் ${range} பெற்றனர்',
	);
	@override String typeValue({required Object type, required Object pct}) => '${type}: ${pct}';
}

// Path: reports.student
class _Translations$reports$student$ta extends Translations$reports$student$en {
	_Translations$reports$student$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get noStudentsTitle => 'இன்னும் மாணவர்கள் இல்லை';
	@override String get noStudentsBody => 'மாணவர்கள் உங்கள் வகுப்பில் குறியீட்டுடன் சேர்ந்ததும் இங்கே தெரிவார்கள்.';
	@override String get goClasses => 'வகுப்புகளுக்குச் செல்';
	@override String noWorkTitle({required Object name}) => '${name}-இடமிருந்து இன்னும் வேலை இல்லை';
	@override String noWorkBody({required Object className}) => '${className} வகுப்பின் ஒரு அசைன்மென்ட் மதிப்பிடப்பட்டு வெளியிடப்பட்டதும் மதிப்பெண்கள் இங்கே தெரியும்.';
	@override String get draftNote => 'பெற்றோருக்கான குறிப்பை வரை';
	@override String get card => 'அறிக்கை அட்டை';
	@override String get making => 'உருவாக்குகிறது…';
	@override String drafting({required Object name}) => 'Zuro ${name} பற்றிய குறிப்பை வரைகிறது';
	@override String get noteTitle => 'பெற்றோருக்கான குறிப்பு';
	@override String noteBody({required Object name}) => 'Zuro ${name}-இன் அறிக்கையிலிருந்து குறிப்பை வரையும்; அது ${name}-இன் சுயவிவரத்தில் உள்ள பெற்றோர் தொடர்புக்குச் செல்லும் முன் நீங்கள் அதைத் திருத்தலாம்.';
	@override String onTimeOf({required Object total, required Object done}) => '${total}-இல் ${done}';
	@override String get nothingDue => 'இன்னும் சமர்ப்பிக்க எதுவும் இல்லை';
	@override String get neverLate => 'ஒருபோதும் தாமதமில்லை';
	@override String late({required Object n}) => '${n} தாமதம்';
	@override String missing({required Object n}) => '${n} சமர்ப்பிக்கவில்லை';
	@override String classAverage({required Object pct}) => 'வகுப்பு சராசரி ${pct}';
	@override String get pilo => 'Pilo உடன் பயிற்சி';
	@override String get notTracked => 'இன்னும் கண்காணிக்கப்படவில்லை';
	@override String get piloNote => 'பயிற்சி கண்காணிக்கப்படும்போது Pilo உடனான நிமிடங்கள் இங்கே தெரியும்';
	@override String get standing => 'வகுப்பில் இடம்';
	@override String get standingNone => 'இன்னும் போதிய மதிப்பெண்கள் இல்லை';
	@override String standingLine({required Object className, required Object total, required Object rank}) => '${className} வகுப்பில் சராசரி அடிப்படையில் ${total}-இல் இடம் ${rank}';
}

// Path: reports.watchlist
class _Translations$reports$watchlist$ta extends Translations$reports$watchlist$en {
	_Translations$reports$watchlist$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கவனிக்க வேண்டிய மாணவர்கள்';
	@override String get sub => 'தங்கள் வகுப்பைவிட 10 அல்லது அதற்கு மேற்பட்ட புள்ளிகள் குறைவு, அல்லது சமீபத்திய வேலையில் சரிவு';
	@override String get none => 'இப்போது யாரையும் கவனிக்கத் தேவையில்லை. யாரும் தங்கள் வகுப்பைவிட 10 புள்ளிகள் குறைவாகவோ சரிந்தோ இல்லை.';
	@override String get student => 'மாணவர்';
	@override String get average => 'சராசரி';
	@override String get trend => 'போக்கு';
	@override String get weakest => 'பலவீனம்';
	@override String openReport({required Object name}) => '${name}-இன் அறிக்கையைத் திற';
	@override String avgLabel({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'சராசரி ${pct}, ${n} புள்ளி குறைவு',
		other: 'சராசரி ${pct}, ${n} புள்ளிகள் குறைவு',
	);
	@override String trendLabel({required Object values}) => 'போக்கு ${values}';
	@override String get practice => 'பயிற்சித் தொகுப்பு';
	@override String get working => 'Zuro செய்கிறது';
	@override String get makePractice => 'பயிற்சித் தொகுப்பை உருவாக்கு';
}

// Path: reports.weekly
class _Translations$reports$weekly$ta extends Translations$reports$weekly$en {
	_Translations$reports$weekly$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'காலப்போக்கில் சராசரி';
	@override String get sub => 'மதிப்பிடப்பட்ட வேலையின் வாராந்திர சராசரி';
	@override String get all => 'அனைத்தும்';
	@override String get noMarks => 'மதிப்பெண்கள் இல்லை';
	@override String weekOf({required Object date}) => '${date} வாரம்';
	@override String chart({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'வாராந்திர சராசரி வரைபடம், ${n} வாரம். சமீபத்திய வாரம் ${pct}. ஒவ்வொரு வாரத்தையும் படிக்க இடது, வலது அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.',
		other: 'வாராந்திர சராசரி வரைபடம், ${n} வாரங்கள். சமீபத்திய வாரம் ${pct}. ஒவ்வொரு வாரத்தையும் படிக்க இடது, வலது அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.',
	);
	@override String get showNumbers => 'எண்களைக் காட்டு';
	@override String get hideNumbers => 'எண்களை மறை';
	@override String get emptyTitle => 'காட்ட வாரங்கள் இல்லை';
	@override String get emptyBody => 'மதிப்பிடப்பட்ட வேலை இங்கே வாரம் வாரமாகத் தெரியும்.';
	@override String get colWeek => 'வாரம்';
	@override String get colAll => 'அனைத்தும்';
	@override String get showAll => 'எல்லா வகுப்புகளையும் காட்டு';
	@override String show({required Object className}) => '${className} வகுப்பைக் காட்டு';
}

// Path: reports.work
class _Translations$reports$work$ta extends Translations$reports$work$en {
	_Translations$reports$work$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ஒவ்வொரு வேலையும்';
	@override String get sub => 'ஒவ்வொரு அசைன்மென்டிலும் வகுப்பு சராசரியுடன் ஒப்பிட்ட மதிப்பெண்';
	@override String get classAverage => 'வகுப்பு சராசரி';
	@override String get missing => 'சமர்ப்பிக்கவில்லை';
	@override String get emptyTitle => 'இன்னும் வரைய எதுவும் இல்லை';
	@override String get emptyBody => 'வேலைக்கான கடைசி தேதி வந்ததும் அது இங்கே தெரியும்.';
	@override String get notMarkedYet => 'இன்னும் மதிப்பிடப்படவில்லை';
	@override String get classShort => 'வகுப்பு';
	@override String get handedLate => 'தாமதமாகச் சமர்ப்பித்தது';
	@override String chart({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வேலையில் ${name}-இன் மதிப்பெண்கள், வகுப்பு சராசரியுடன் ஒப்பிடப்பட்டவை. ஒவ்வொன்றையும் படிக்க அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.',
		other: '${n} வேலைகளில் ${name}-இன் மதிப்பெண்கள், வகுப்பு சராசரியுடன் ஒப்பிடப்பட்டவை. ஒவ்வொன்றையும் படிக்க அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.',
	);
}

// Path: reports.zuro
class _Translations$reports$zuro$ta extends Translations$reports$zuro$en {
	_Translations$reports$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get action => 'பயிற்சித் தொகுப்பை உருவாக்கு';
	@override String get asking => 'Zuro-விடம் கேட்கிறது…';
	@override String get weakest => 'பலவீனமான அத்தியாயம்';
	@override String focusOverline({required Object name}) => 'Zuro · ${name}';
	@override String focusAll({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${name}-இன் சராசரி ${n} பதிலில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.',
		other: '${name}-இன் சராசரி ${n} பதில்களில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.',
	);
	@override String focusIn({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${className} வகுப்பில் ${name}-இன் சராசரி ${n} பதிலில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.',
		other: '${className} வகுப்பில் ${name}-இன் சராசரி ${n} பதில்களில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.',
	);
	@override String weakAll({required Object name, required Object pct}) => 'உங்கள் எல்லா வகுப்புகளிலும் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct}. அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.';
	@override String weakAllIn({required Object name, required Object pct, required Object className}) => 'உங்கள் எல்லா வகுப்புகளிலும் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct} (${className}). அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.';
	@override String weakIn({required Object className, required Object name, required Object pct}) => '${className} வகுப்பில் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct}. அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.';
	@override String get none => 'இன்னும் எந்த அத்தியாயமும் தனித்துத் தெரியவில்லை. மேலும் பதில்கள் மதிப்பிடப்பட்டதும், மீண்டும் பார்க்க வேண்டிய அத்தியாயம் இங்கே தெரியும்.';
	@override String studentRead({required Object name}) => '${name} பற்றிய Zuro-வின் பார்வை';
	@override String studentBody({required Object name}) => '${name} பற்றிய Zuro-வின் பார்வை இங்கே வரும்: எது நன்றாக நடக்கிறது, எந்த அத்தியாயத்தில் உழைக்க வேண்டும், அதற்கேற்ற ஒரு பயிற்சித் தொகுப்பு.';
}

// Path: teacherProfile.account
class _Translations$teacherProfile$account$ta extends Translations$teacherProfile$account$en {
	_Translations$teacherProfile$account$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உள்நுழைவும் சாதனங்களும்';
	@override String get signedIn => 'உள்நுழைந்த கணக்கு';
	@override String get password => 'கடவுச்சொல்';
	@override String passwordHelp({required Object email}) => 'மின்னஞ்சல் மூலம் அமையுங்கள் அல்லது மாற்றுங்கள். ${email} முகவரிக்கு ஒரு இணைப்பை அனுப்புவோம்.';
	@override String get passwordButton => 'எனக்கு இணைப்பை மின்னஞ்சல் செய்';
	@override String get passwordSending => 'அனுப்புகிறது…';
	@override String get passwordSent => 'கடவுச்சொல்லை அமைப்பதற்கான இணைப்பை உங்களுக்கு மின்னஞ்சல் செய்துள்ளோம்';
	@override String get passwordError => 'மின்னஞ்சலை அனுப்ப முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get email => 'மின்னஞ்சல் முகவரி';
	@override String get emailHelp => 'இதை மாற்றினால் புதிய முகவரிக்கு உறுதிப்படுத்தல் அனுப்பப்படும். அதுவரை பழையது செயல்படும்.';
	@override String get devices => 'இவற்றில் உள்நுழைந்துள்ளீர்கள்';
	@override String get thisDevice => 'இந்த உலாவி';
	@override String get thisDevicePill => 'இந்தச் சாதனம்';
	@override String get otherDevices => 'மற்ற சாதனங்கள் இன்னும் பட்டியலிடப்படவில்லை.';
	@override String get signOut => 'வெளியேறு';
	@override String get changeEmail => 'மின்னஞ்சலை மாற்று';
}

// Path: teacherProfile.billing
class _Translations$teacherProfile$billing$ta extends Translations$teacherProfile$billing$en {
	_Translations$teacherProfile$billing$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'திட்டமும் கட்டணமும்';
	@override String get sub => 'மாணவர்களிடம் ஒருபோதும் கட்டணம் வசூலிக்கப்படுவதில்லை; அவர்கள் மதிப்பிடப்பட்ட தங்கள் வேலையைப் பார்க்கும் உரிமையையும் இழப்பதில்லை.';
	@override String get soonTitle => 'கட்டணம் இன்னும் தொடங்கவில்லை';
	@override String get soonBody => 'இப்போது எந்தக் கட்டணமும் வசூலிக்கப்படவில்லை. திட்டங்கள் தொடங்கும்போது உங்கள் திட்டம், புதுப்பிப்பு, விலைப்பட்டியல்கள், கட்டண முறை ஆகியவை இங்கே தெரியும்.';
	@override List<String> get points => [
		'உங்கள் திட்டமும் அது எப்போது புதுப்பிக்கப்படும் என்பதும்',
		'இந்த மாதம் Zuro செய்த செயல்கள்',
		'GST பதிவிறக்கங்களுடன் விலைப்பட்டியல்கள்',
		'கட்டண முறை',
	];
}

// Path: teacherProfile.data
class _Translations$teacherProfile$data$ta extends Translations$teacherProfile$data$en {
	_Translations$teacherProfile$data$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் தரவு';
	@override String get download => 'என் தரவைப் பதிவிறக்கு';
	@override String get downloadHelp => 'உங்கள் சுயவிவரம், அமைப்புகள், வகுப்புகள், பணிகள், சந்தேகங்கள் ஒரே கோப்பாக.';
	@override String get downloadButton => 'பதிவிறக்கு';
	@override String get downloading => 'தயாராகிறது…';
	@override String get downloaded => 'பதிவிறக்கப்பட்டது';
	@override String get downloadError => 'உங்கள் தரவைப் பதிவிறக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get delete => 'என் கணக்கை நீக்கு';
	@override String get deleteHelp => 'கணக்கை நீக்குவது இன்னும் செயலியில் இல்லை.';
}

// Path: teacherProfile.notify
class _Translations$teacherProfile$notify$ta extends Translations$teacherProfile$notify$en {
	_Translations$teacherProfile$notify$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அறிவிப்புகள்';
	@override String get sub => 'ஒவ்வொன்றும் உங்களை எங்கே சென்றடைய வேண்டும் என்பதைத் தேர்ந்தெடுங்கள். கணக்கு, பாதுகாப்பு மின்னஞ்சல்கள் எப்போதும் வரும்; உள்நுழைவு எச்சரிக்கையோ ரசீதோ தவறாது.';
	@override String get colWhat => 'என்ன';
	@override String get colApp => 'Tarklo-வில்';
	@override String get colEmail => 'மின்னஞ்சல்';
	@override String get required => 'கட்டாயம்';
	@override String inApp({required Object what}) => '${what}, Tarklo-வில்';
	@override String byEmail({required Object what}) => '${what}, மின்னஞ்சலில்';
	@override late final _Translations$teacherProfile$notify$groups$ta groups = _Translations$teacherProfile$notify$groups$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$ta events = _Translations$teacherProfile$notify$events$ta._(_root);
	@override String get digestBefore => 'சந்தேகங்களின் சுருக்கத்தை அனுப்பு';
	@override String get digestLabel => 'சுருக்கத்தின் நேரம்';
	@override String get weeklyBefore => 'வாராந்திரச் சுருக்கம்';
	@override String get weeklyLabel => 'வாராந்திரச் சுருக்கத்தின் நாள்';
	@override late final _Translations$teacherProfile$notify$weekly$ta weekly = _Translations$teacherProfile$notify$weekly$ta._(_root);
	@override String get quiet => 'அமைதி நேரம்';
	@override String quietHelp({required Object from, required Object to}) => '${from} முதல் ${to} வரை அறிவிப்புகளோ மின்னஞ்சல்களோ இல்லை.';
}

// Path: teacherProfile.page
class _Translations$teacherProfile$page$ta extends Translations$teacherProfile$page$en {
	_Translations$teacherProfile$page$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சுயவிவரமும் அமைப்புகளும்';
	@override String get sub => 'உங்கள் விவரங்கள், Zuro உங்களுக்காக எப்படி வேலை செய்கிறது, நாங்கள் உங்களுக்கு என்ன மின்னஞ்சல் அனுப்புகிறோம், உங்கள் திட்டம்.';
	@override String get loading => 'உங்கள் அமைப்புகள் ஏற்றப்படுகின்றன…';
	@override String get loadError => 'அமைப்புகளை ஏற்ற முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get saveError => 'இதைச் சேமிக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get navLabel => 'அமைப்புகளின் பிரிவுகள்';
	@override String get soon => 'விரைவில்';
	@override late final _Translations$teacherProfile$page$sections$ta sections = _Translations$teacherProfile$page$sections$ta._(_root);
}

// Path: teacherProfile.profile
class _Translations$teacherProfile$profile$ta extends Translations$teacherProfile$profile$en {
	_Translations$teacherProfile$profile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get teacher => 'ஆசிரியர்';
	@override String signedInAs({required Object email}) => '${email} ஆக உள்நுழைந்துள்ளீர்கள்';
	@override String get changePhoto => 'படத்தை மாற்று';
	@override String get photoSoon => 'படங்கள் இன்னும் ஆதரிக்கப்படவில்லை';
	@override String get displayName => 'மாணவர்கள் பார்க்கும் பெயர்';
	@override String get displayNameHelp => 'வகுப்புப் பதிவுகளிலும் பதில்களிலும் காட்டப்படும். கீழே இருந்து தேர்ந்தெடுக்கலாம் அல்லது உங்கள் சொந்தப் பெயரை எழுதலாம்.';
	@override String get firstName => 'முதல் பெயர்';
	@override String get lastName => 'குடும்பப் பெயர்';
	@override String get phone => 'தொலைபேசி';
	@override String get email => 'மின்னஞ்சல்';
	@override String get emailHelp => 'இதை மாற்ற, உள்நுழைவும் சாதனங்களும் பகுதியைப் பாருங்கள்.';
	@override String get language => 'Tarklo மொழி';
	@override String get languageHelp => 'பொத்தான்கள், மெனுக்கள், Pilo சொல்வது. Hinglish தேர்ந்தால் செயலி ஆங்கிலத்திலேயே இருக்கும்.';
	@override String get languageHinglish => 'Hinglish';
	@override String get bio => 'மாணவர்களுக்கும் பெற்றோருக்கும் ஒரு வரி';
	@override String get bioHint => 'இயற்பியல், வகுப்பு 9 மற்றும் 10. உங்கள் சந்தேகங்களை Pilo வழியாகக் கேளுங்கள்; அடுத்த நாள் காலைக்குள் பதில் சொல்வேன்.';
	@override String get firstNameRequired => 'உங்கள் முதல் பெயரைச் சேருங்கள்.';
	@override String tooLong({required Object max}) => '${max} எழுத்துகளுக்குள் வைத்துக்கொள்ளுங்கள்.';
	@override String get phoneChars => 'எண்களை மட்டும் பயன்படுத்துங்கள்; விரும்பினால் + மற்றும் நாட்டுக் குறியீடும்.';
	@override String get phoneLength => 'இந்த எண் சரியாகத் தெரியவில்லை. சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override late final _Translations$teacherProfile$profile$suggest$ta suggest = _Translations$teacherProfile$profile$suggest$ta._(_root);
}

// Path: teacherProfile.school
class _Translations$teacherProfile$school$ta extends Translations$teacherProfile$school$en {
	_Translations$teacherProfile$school$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'பள்ளி';
	@override String get sub => 'பகிரப்பட்ட வங்கிகளும் நேரசூசியும் உங்கள் பள்ளியிடமிருந்து வரும். உங்கள் சொந்த வகுப்புகளும் வங்கிகளும் உங்களுடையவையாகவே இருக்கும்.';
	@override String get soonTitle => 'பள்ளிகள் இன்னும் இணைக்கப்படவில்லை';
	@override String get soonBody => 'உங்கள் பள்ளி Tarklo-வில் இணைந்ததும் இங்கே தெரியும்; அது உங்களுடன் பகிரும் வங்கிகளும் நேரசூசியும் உட்பட. உங்கள் சொந்த வகுப்புகளும் வங்கிகளும் எப்போதும் உங்களுடையவையே.';
}

// Path: teacherProfile.teaching
class _Translations$teacherProfile$teaching$ta extends Translations$teacherProfile$teaching$en {
	_Translations$teacherProfile$teaching$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கற்பித்தல்';
	@override String get sub => 'வினாக்களைத் தேர்ந்தெடுக்கவும், வினாத்தாள்களை அமைக்கவும், உங்கள் மதிப்பீட்டுடன் பொருந்தவும் Zuro இதைப் பயன்படுத்துகிறது.';
	@override String get subjects => 'பாடங்கள்';
	@override String get noSubjects => 'இன்னும் பாடங்கள் இல்லை';
	@override String get addSubject => 'பாடம் சேர்';
	@override String removeSubject({required Object subject}) => '${subject} நீக்கு';
	@override String get addTitle => 'ஒரு பாடத்தைச் சேருங்கள்';
	@override String get addBody => 'வங்கிகளையும் வினாத்தாள்களையும் பரிந்துரைக்க Zuro இதைப் பயன்படுத்துகிறது.';
	@override String get addHint => 'எடுத்துக்காட்டு: வேதியியல் (வகுப்பு 10)';
	@override String get add => 'சேர்';
	@override String get cancel => 'ரத்துசெய்';
	@override String get board => 'வாரியம்';
	@override String get boardOther => 'மாநில வாரியம், பிற';
	@override String get paperFormat => 'வழக்கமான வினாத்தாள் வடிவம்';
	@override String get formatSections => 'பிரிவுகள் A, B, C (வாரிய முறை)';
	@override String get formatList => 'வினாக்களின் ஒரே பட்டியல்';
	@override String get roundMarks => 'மதிப்பெண்களை முழுமையாக்கு';
	@override String get roundWhole => 'முழு மதிப்பெண்கள்';
	@override String get roundHalf => 'அரை மதிப்பெண்கள்';
	@override String get lateWork => 'தாமதமாகச் சமர்ப்பிக்கும் வேலை';
	@override String get lateSeven => '7 நாட்கள் வரை ஏற்று, தாமதம் எனக் குறி';
	@override String get lateUntil => 'நான் மூடும் வரை ஏற்றுக்கொள்';
	@override String get lateNone => 'ஏற்காதே';
}

// Path: teacherProfile.zuro
class _Translations$teacherProfile$zuro$ta extends Translations$teacherProfile$zuro$en {
	_Translations$teacherProfile$zuro$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro';
	@override String get introTitle => 'Zuro வரைவு தயாரிக்கிறது; முடிவு உங்களுடையது.';
	@override String get introBody => 'நீங்கள் அனுப்பும் வரை எதுவும் மாணவர்களுக்குச் செல்லாது. Zuro எப்படிப் பேசுகிறது, உங்களுக்காக என்ன தயார் செய்கிறது என்பதை இந்த அமைப்புகள் மாற்றுகின்றன.';
	@override String get language => 'Zuro மொழி';
	@override String get languageHelp => 'பதில்களுக்கும் குரலுக்கும். நீங்கள் எந்த மொழியிலும் பேசலாம்.';
	@override String get langEn => 'ஆங்கிலம்';
	@override String get langHinglish => 'Hinglish';
	@override String get langHi => 'இந்தி';
	@override String get readBack => 'ஒவ்வொரு மாற்றத்துக்கும் முன் திரும்பச் சொல்வது';
	@override String get readBackHelp => 'Zuro எதை உருவாக்கும், அனுப்பும் அல்லது மதிப்பிடும் என்று சொல்லி, உங்கள் சம்மதத்துக்காகக் காத்திருக்கும். எப்போதும் இயக்கத்தில்.';
	@override String get draftMarks => 'எழுத்துப் பதில்கள் வந்ததும் மதிப்பெண் வரைவு தயாரி';
	@override String get draftMarksHelp => 'வகுப்புகளில் உங்கள் பார்வைக்குத் தயாராக இருக்கும். நீங்கள் வெளியிடும் வரை மாணவர்களுக்கு எதுவும் தெரியாது.';
	@override String get groupDoubts => 'மாணவர் சந்தேகங்களைத் தலைப்புகளாகத் தொகு';
	@override String get groupDoubtsHelp => 'சந்தேகங்கள் பகுதி மாணவர்கள் எங்கே தடுமாறுகிறார்கள் என்பதையும், மீண்டும் கற்பிக்கும் பரிந்துரையையும் காட்டும்.';
	@override String get readDocs => 'நான் பதிவேற்றிய ஆவணங்களை Zuro படிக்கட்டும்';
	@override String get readDocsHelp => 'உங்கள் பாடத்திட்டம், குறிப்புகள், NCERT பாடங்கள்; இதனால் பதில்கள் பக்கத்தைக் குறிப்பிடும்.';
	@override String get voiceSpeed => 'Zuro குரலின் வேகம்';
	@override String get voiceSpeedHelp => 'Zuro உடன் பேச';
	@override String get slower => 'மெதுவாக';
	@override String get normal => 'வழக்கம்';
	@override String get faster => 'வேகமாக';
}

// Path: assignments.due.presets
class _Translations$assignments$due$presets$ta extends Translations$assignments$due$presets$en {
	_Translations$assignments$due$presets$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'நாளை';
	@override String get monday => 'திங்கள்';
	@override String get week => 'ஒரு வாரத்தில்';
	@override String get custom => 'தேதியைத் தேர்ந்தெடுங்கள்';
}

// Path: assignments.due.times
class _Translations$assignments$due$times$ta extends Translations$assignments$due$times$en {
	_Translations$assignments$due$times$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get morning => 'காலை 9:00';
	@override String get afternoon => 'மாலை 5:00';
	@override String get night => 'இரவு 11:59';
}

// Path: assignments.due.picker
class _Translations$assignments$due$picker$ta extends Translations$assignments$due$picker$en {
	_Translations$assignments$due$picker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get help => 'கடைசி தேதி';
	@override String get confirm => 'தேதியை அமை';
}

// Path: assignments.due.latePicker
class _Translations$assignments$due$latePicker$ta extends Translations$assignments$due$latePicker$en {
	_Translations$assignments$due$latePicker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get help => 'தாமதமான சமர்ப்பிப்பை எதுவரை ஏற்பது';
	@override String get confirm => 'தேதியை அமை';
}

// Path: assignments.errors.load
class _Translations$assignments$errors$load$ta extends Translations$assignments$errors$load$en {
	_Translations$assignments$errors$load$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get papers => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get paper => 'அந்த வினாத்தாளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get banks => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get questions => 'வினாக்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
	@override String get past => 'முந்தைய அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
}

// Path: assignments.kinds.help
class _Translations$assignments$kinds$help$ta extends Translations$assignments$kinds$help$en {
	_Translations$assignments$kinds$help$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get practice => 'குறைந்த அழுத்தம், வீட்டில் பயிற்சி செய்ய.';
	@override String get worksheet => 'வகுப்புப் பணி அல்லது வீட்டுப்பாடம்.';
	@override String get test => 'தேர்வில் Pilo-வின் குறிப்புகள் தொடக்கத்தில் அணைந்திருக்கும்.';
	@override String get quiz => 'ஒரு தலைப்பில் சிறிய சோதனை.';
	@override String get practiceSet => 'மாணவர் கேட்ட ஒரு தலைப்பில் கூடுதல் பயிற்சி.';
}

// Path: assignments.labels.type
class _Translations$assignments$labels$type$ta extends Translations$assignments$labels$type$en {
	_Translations$assignments$labels$type$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'எண்';
	@override String get subjective => 'எழுத்து';
	@override String get fillBlank => 'கோடிட்ட இடம்';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசை';
	@override String get group => 'குழு';
}

// Path: assignments.labels.difficulty
class _Translations$assignments$labels$difficulty$ta extends Translations$assignments$labels$difficulty$en {
	_Translations$assignments$labels$difficulty$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get easy => 'எளிது';
	@override String get medium => 'நடுத்தரம்';
	@override String get hard => 'கடினம்';
}

// Path: assignments.questions.tabs
class _Translations$assignments$questions$tabs$ta extends Translations$assignments$questions$tabs$en {
	_Translations$assignments$questions$tabs$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get paper => 'வினாத்தாள்';
	@override String get bank => 'வினா வங்கிகள்';
	@override String get past => 'முந்தைய அசைன்மென்ட்கள்';
	@override String get paperShort => 'வினாத்தாள்';
	@override String get bankShort => 'வங்கிகள்';
	@override String get pastShort => 'பழைய பணி';
}

// Path: assignments.review.rows
class _Translations$assignments$review$rows$ta extends Translations$assignments$review$rows$en {
	_Translations$assignments$review$rows$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'வகுப்புகள்';
	@override String get questions => 'வினாக்கள்';
	@override String get marks => 'மதிப்பெண்கள்';
	@override String get title => 'தலைப்பு';
	@override String get kind => 'வகை';
	@override String get instructions => 'அறிவுறுத்தல்கள்';
	@override String get due => 'கடைசி தேதி';
	@override String get options => 'விருப்பங்கள்';
}

// Path: assignments.review.editRow
class _Translations$assignments$review$editRow$ta extends Translations$assignments$review$editRow$en {
	_Translations$assignments$review$editRow$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'வகுப்புகளைத் திருத்து';
	@override String get questions => 'வினாக்களைத் திருத்து';
	@override String get marks => 'மதிப்பெண்களைத் திருத்து';
	@override String get title => 'தலைப்பைத் திருத்து';
	@override String get kind => 'வகையைத் திருத்து';
	@override String get instructions => 'அறிவுறுத்தல்களைத் திருத்து';
	@override String get due => 'கடைசி தேதியைத் திருத்து';
	@override String get options => 'விருப்பங்களைத் திருத்து';
}

// Path: assignments.sources.bank
class _Translations$assignments$sources$bank$ta extends Translations$assignments$sources$bank$en {
	_Translations$assignments$sources$bank$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் வினா வங்கிகள் இல்லை.';
	@override String get emptyBody => 'ஒரு வங்கியில் வினாக்களைச் சேர்த்து, பிறகு இங்கே தேர்ந்தெடுங்கள்.';
	@override String get openBanks => 'வினா வங்கிகளைத் திற';
	@override String get allBanks => 'எல்லா வங்கிகளும்';
	@override String get allTypes => 'எல்லா வகைகளும்';
	@override String get noMatch => 'பொருந்தும் வினாக்கள் இல்லை.';
	@override String get noneInBank => 'இந்த வங்கியில் இன்னும் வினாக்கள் இல்லை.';
}

// Path: assignments.sources.paper
class _Translations$assignments$sources$paper$ta extends Translations$assignments$sources$paper$en {
	_Translations$assignments$sources$paper$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'உங்கள் வினாத்தாள்கள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இங்கே இன்னும் வினாத்தாள்கள் இல்லை.';
	@override String get emptyBody => 'வினாத்தாள்கள் பகுதியில் ஒன்றை உருவாக்குங்கள், அல்லது உங்கள் வினா வங்கிகளிலிருந்து தேர்ந்தெடுங்கள்.';
	@override String get openPapers => 'வினாத்தாள்களைத் திற';
	@override String get tip => 'வினாத்தாளைப் பயன்படுத்தினால் அதன் எல்லா வினாக்களும் சேரும். அப்போதும் தனித்தனி வினாக்களை நீக்கவோ சேர்க்கவோ முடியும்.';
	@override String allIn({required Object title}) => '${title}-இன் எல்லா வினாக்களும் ஏற்கெனவே சேர்க்கப்பட்டுள்ளன.';
	@override String added({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${title}-இலிருந்து ${n} வினா சேர்க்கப்பட்டது',
		other: '${title}-இலிருந்து ${n} வினாக்கள் சேர்க்கப்பட்டன',
	);
	@override String get draft => 'வரைவு';
	@override String get addedButton => 'சேர்க்கப்பட்டது';
	@override String get use => 'இந்த வினாத்தாளைப் பயன்படுத்து';
	@override String get adding => 'சேர்க்கிறது…';
	@override String open({required Object title, required Object meta}) => '${title}-ஐத் திற, ${meta}';
	@override String get loadingOne => 'வினாத்தாள் ஏற்றப்படுகிறது…';
	@override String get allAdded => 'எல்லாம் சேர்க்கப்பட்டன';
	@override String addAll({required Object count}) => 'எல்லா ${count}-ஐயும் சேர்';
	@override String get noQuestions => 'இந்த வினாத்தாளில் இன்னும் வினாக்கள் இல்லை.';
	@override String get allPapers => 'எல்லா வினாத்தாள்களும்';
}

// Path: assignments.sources.past
class _Translations$assignments$sources$past$ta extends Translations$assignments$sources$past$en {
	_Translations$assignments$sources$past$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get loading => 'முந்தைய அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…';
	@override String get emptyTitle => 'இன்னும் முந்தைய அசைன்மென்ட்கள் இல்லை.';
	@override String get emptyBody => 'ஒரு அசைன்மென்ட் முடிந்ததும் அதன் வினாக்கள் இங்கே தோன்றும், ஒவ்வொன்றையும் எத்தனை பேர் சரியாகச் செய்தனர் என்பதுடன்.';
	@override String get noQuestions => 'இந்த அசைன்மென்ட்டில் வினாக்கள் இல்லை.';
	@override String get noMatch => 'பொருந்தும் வினாக்கள் இல்லை.';
	@override String noAnswers({required Object name}) => '${name} வகுப்பிலிருந்து இன்னும் பதில்கள் இல்லை';
	@override String right({required Object name, required Object rate}) => '${name} வகுப்பில் ${rate} பேர் சரியாகச் செய்தனர்';
	@override String rightOn({required Object name, required Object rate, required Object date}) => '${name} வகுப்பில் ${rate} பேர் ${date} அன்று சரியாகச் செய்தனர்';
}

// Path: assignments.summary.mix
class _Translations$assignments$summary$mix$ta extends Translations$assignments$summary$mix$en {
	_Translations$assignments$summary$mix$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} எண்';
	@override String subjective({required Object n}) => '${n} எழுத்து';
	@override String fillBlank({required Object n}) => '${n} கோடிட்ட இடங்களை நிரப்புக';
	@override String match({required Object n}) => '${n} பொருத்துக';
	@override String ordering({required Object n}) => '${n} வரிசைப்படுத்துக';
	@override String groups({required Object groups, required Object parts}) => '${groups}, மொத்தம் ${parts}';
}

// Path: assignments.summary.options
class _Translations$assignments$summary$options$ta extends Translations$assignments$summary$options$en {
	_Translations$assignments$summary$options$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get late => 'தாமதமான சமர்ப்பிப்பு ஏற்கப்படும்';
	@override String lateUntil({required Object date}) => '${date} வரை தாமதமான சமர்ப்பிப்பு ஏற்கப்படும்';
	@override String get shuffle => 'ஒவ்வொரு மாணவருக்கும் கலக்கப்படும்';
	@override String get pilo => 'Pilo குறிப்புகள் இயக்கத்தில்';
	@override String get answers => 'முடிந்த பிறகு விடைகள் காட்டப்படும்';
	@override String get none => 'எதுவும் இல்லை';
}

// Path: assignments.summary.due
class _Translations$assignments$summary$due$ta extends Translations$assignments$summary$due$en {
	_Translations$assignments$summary$due$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get today => 'இன்று சமர்ப்பிக்க வேண்டும்';
	@override String get tomorrow => 'நாளை சமர்ப்பிக்க வேண்டும்';
	@override String day({required Object day}) => '${day} வரை சமர்ப்பிக்கலாம்';
	@override String on({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்';
}

// Path: auth.form.busy
class _Translations$auth$form$busy$ta extends Translations$auth$form$busy$en {
	_Translations$auth$form$busy$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get signIn => 'உள்நுழைகிறது…';
	@override String get create => 'கணக்கு உருவாகிறது…';
	@override String get send => 'அனுப்புகிறது…';
	@override String get verify => 'சரிபார்க்கிறது…';
}

// Path: banks.editor.assertion
class _Translations$banks$editor$assertion$ta extends Translations$banks$editor$assertion$en {
	_Translations$banks$editor$assertion$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get assertion => 'கூற்று (A)';
	@override String get assertionHint => 'வீட்டு மின் இணைப்புகளுக்கு செம்பு பயன்படுகிறது.';
	@override String get reason => 'காரணம் (R)';
	@override String get reasonHint => 'செம்பின் மின்தடைத்திறன் குறைவு.';
	@override String get correct => 'சரியான விருப்பம்';
	@override String get help => 'நான்கு நிலையான விருப்பங்களும் உங்களுக்காக நிரப்பப்பட்டுள்ளன. இந்தப் படிவத்தில் இவற்றை மாற்றலாம்.';
	@override String get writeAssertion => 'கூற்றை எழுதவும்.';
	@override String get writeReason => 'காரணத்தை எழுதவும்.';
	@override List<String> get options => [
		'A, R இரண்டும் சரி, R என்பது A-க்கு விளக்கம்',
		'A, R இரண்டும் சரி, ஆனால் R என்பது A-க்கு விளக்கமல்ல',
		'A சரி, R தவறு',
		'A தவறு, R சரி',
	];
}

// Path: banks.editor.blanks
class _Translations$banks$editor$blanks$ta extends Translations$banks$editor$blanks$en {
	_Translations$banks$editor$blanks$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get sentence => 'வாக்கியம்';
	@override String hint({required Object blank}) => 'மின்னூட்டத்தின் SI அலகு ${blank}.';
	@override String get insert => 'கர்சர் இடத்தில் கோடிட்ட இடத்தைச் செருகு';
	@override String insertHelp({required Object a, required Object b}) => 'கோடிட்ட இடங்கள் ${a}, ${b} என்று தோன்றும். ஒரு கோடிட்ட இடம் ஒரு சொல் விடைக்கும் பொருந்தும்.';
	@override String get accepted => 'ஏற்கப்படும் விடைகள்';
	@override String get addFirst => 'விடைகளை அமைக்க வாக்கியத்தில் ஒரு கோடிட்ட இடத்தைச் சேர்க்கவும்.';
	@override String get matchHelp => 'உரை எழுத்து வேறுபாடும் கூடுதல் இடைவெளியும் பார்க்காமல் பொருத்தப்படும். எண்களுக்கு நீங்கள் பிழை வரம்பு அமைக்கலாம்.';
	@override String get preview => 'உங்கள் வாக்கியம் இங்கே தெரியும்.';
	@override String get text => 'உரை';
	@override String get number => 'எண்';
	@override String get separate => 'விடைகளைக் காற்புள்ளியால் பிரிக்கவும்';
	@override String get tolerance => 'பிழை வரம்பு ±';
	@override String get writeSentence => 'வாக்கியத்தை எழுதவும்.';
	@override String addBlank({required Object button}) => '${button} மூலம் குறைந்தது ஒரு கோடிட்ட இடத்தைச் சேர்க்கவும்.';
	@override String gaps({required Object first, required Object last}) => 'கோடிட்ட இடங்களுக்கு இடைவெளி இல்லாமல் ${first} முதல் ${last} வரை எண்ணிடவும்.';
	@override String get needAnswer => 'குறைந்தது ஒரு ஏற்கப்படும் விடையைக் கொடுக்கவும்.';
	@override String get numbersOnly => 'எண் வகை இடம் எண்களை மட்டுமே ஏற்கும்.';
	@override String get tolZero => '0 அல்லது அதற்கு மேற்பட்ட பிழை வரம்பைப் பயன்படுத்தவும்.';
}

// Path: banks.editor.choice
class _Translations$banks$editor$choice$ta extends Translations$banks$editor$choice$en {
	_Translations$banks$editor$choice$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcqHint => 'மின்சுற்றில் மின்னோட்டத்தை அளக்கும் கருவி எது?';
	@override String get msqHint => 'இவற்றுள் மின்தடை எவற்றைச் சார்ந்தது? பொருந்துவன அனைத்தையும் தேர்க.';
	@override String get options => 'விருப்பங்கள்';
	@override String get tickMany => 'ஒவ்வொரு சரியான விடையையும் குறிக்கவும்.';
	@override String get tickOne => 'சரியான விடையைக் குறிக்கவும்.';
	@override String option({required Object letter}) => 'விருப்பம் ${letter}';
	@override String optionRight({required Object letter}) => 'விருப்பம் ${letter} சரி';
	@override String removeOption({required Object letter}) => 'விருப்பம் ${letter}-ஐ நீக்கு';
	@override String get addOption => 'விருப்பத்தைச் சேர்';
	@override String get rightAnswer => 'சரியான விடை';
	@override String get markRight => 'சரி எனக் குறி';
	@override String get needTwo => 'குறைந்தது 2 விருப்பங்களைச் சேர்க்கவும்.';
	@override String get pickRight => 'சரியான விடையைத் தேர்ந்தெடுக்கவும்.';
	@override String get tickOneRight => 'குறைந்தது ஒரு சரியான விடையைக் குறிக்கவும்.';
}

// Path: banks.editor.fields
class _Translations$banks$editor$fields$ta extends Translations$banks$editor$fields$en {
	_Translations$banks$editor$fields$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get question => 'வினா';
	@override String get writeQuestion => 'வினாவை எழுதவும்.';
	@override String get answer => 'விடை';
	@override String get marking => 'மதிப்பீடு';
	@override String get studentsSee => 'மாணவர்கள் இதைப் பார்ப்பார்கள்';
	@override String get fillEvery => 'ஒவ்வொரு உருப்படியையும் நிரப்பவும், அல்லது காலியானவற்றை நீக்கவும்.';
}

// Path: banks.editor.group
class _Translations$banks$editor$group$ta extends Translations$banks$editor$group$en {
	_Translations$banks$editor$group$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get needTitle => 'குழுவுக்கு ஒரு தலைப்பு அல்லது பத்தி கொடுக்கவும்.';
	@override String get title => 'தலைப்பு';
	@override String get titleHint => 'மின்சுற்றைப் படித்தல்';
	@override String get passage => 'பத்தி, தரவு அல்லது படம்';
	@override String get passageHint => 'ஒரு மாணவர் 6 V மின்கலத்தையும் இரண்டு மின்தடையங்களையும் அம்மீட்டருடன் தொடரிணைப்பில் இணைக்கிறார்…';
	@override String get passageHelp => 'பகுதிகளுக்கு மேலே, ஒருமுறை அச்சிடப்படும்.';
	@override String get parts => 'பகுதிகள்';
	@override String get noParts => 'இன்னும் பகுதிகள் இல்லை. முதல் பகுதியை அதன் வகையின்படி சேர்க்கவும்.';
	@override String get addPart => 'பகுதியைச் சேர்';
	@override String get partsHelp => 'பகுதிகள் ஒரே எண்ணின் கீழ் (a), (b), (c) என அச்சிடப்படும். மதிப்பெண்கள் பகுதிகளிலிருந்து கூட்டப்படும். நீங்கள் வெளியே எடுக்கும் பகுதி வங்கியில் தனி வினாவாக இருக்கும்.';
	@override String get save => 'குழுவைச் சேமி';
	@override String get untitledPart => 'தலைப்பில்லாத பகுதி';
	@override String editPart({required Object part}) => 'பகுதி ${part}-ஐத் திருத்து';
	@override String moveUp({required Object part}) => 'பகுதி ${part}-ஐ மேலே நகர்த்து';
	@override String moveDown({required Object part}) => 'பகுதி ${part}-ஐ கீழே நகர்த்து';
	@override String takeOut({required Object part}) => 'பகுதி ${part}-ஐ குழுவிலிருந்து வெளியே எடு';
}

// Path: banks.editor.match
class _Translations$banks$editor$match$ta extends Translations$banks$editor$match$en {
	_Translations$banks$editor$match$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'பட்டியல் I-இல் உள்ள ஒவ்வொரு அளவையும் பட்டியல் II-இல் உள்ள அதன் SI அலகுடன் பொருத்துக.';
	@override String get kind => 'வகை';
	@override String get oneToOne => 'ஒன்றுக்கு ஒன்று';
	@override String get matrix => 'மேட்ரிக்ஸ் மேட்ச்';
	@override String get oneHelp => 'பட்டியல் II-இன் ஒவ்வொரு உருப்படியும் ஒருமுறை மட்டுமே பயன்படும், பெரும்பாலான வாரியத் தேர்வுத்தாள்களைப் போல.';
	@override String get manyHelp => 'ஒரு வரிசை பல உருப்படிகளுடன் பொருந்தலாம், JEE மேட்ரிக்ஸ் மேட்ச் போல.';
	@override String get lengths => 'பட்டியல்கள் வெவ்வேறு நீளத்தில் இருக்கலாம்.';
	@override String get key => 'விடைக்குறிப்பு';
	@override String get keyHelp => 'பட்டியல் I-இன் வரிசை பட்டியல் II-இன் உருப்படியுடன் பொருந்தும் இடத்தில் குறிக்கவும்.';
	@override String get wrongTick => 'ஒரு தவறான கூடுதல் குறி ஒரு சரியான குறியை ரத்து செய்யும்.';
	@override String item({required Object label}) => 'உருப்படி ${label}';
	@override String remove({required Object label}) => '${label}-ஐ நீக்கு';
	@override String get addToI => 'பட்டியல் I-இல் சேர்';
	@override String get addToII => 'பட்டியல் II-இல் சேர்';
	@override String matches({required Object a, required Object b}) => '${a} — ${b} உடன் பொருந்தும்';
	@override String get tickOne => 'விடைக்குறிப்பில் குறைந்தது ஒரு பொருத்தத்தைக் குறிக்கவும்.';
}

// Path: banks.editor.nat
class _Translations$banks$editor$nat$ta extends Translations$banks$editor$nat$en {
	_Translations$banks$editor$nat$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => '12 Ω மின்தடை கொண்ட கம்பியில் 0.5 A மின்னோட்டம் பாய்கிறது. அதன் முனைகளுக்கிடையிலான மின்னழுத்த வேறுபாட்டைக் காண்க.';
	@override String get tolerance => 'பிழை வரம்பு';
	@override String get toleranceHelp => '± இருபுறமும் அனுமதிக்கப்படும்';
	@override String get note => 'பிழை வரம்புக்குள் வரும் எந்த விடைக்கும் மாணவர்களுக்கு மதிப்பெண் கிடைக்கும். தேவைப்பட்டால் அலகையும் எழுதவும்.';
	@override String get giveAnswer => 'விடையைக் கொடுக்கவும்.';
	@override String get numberZero => '0 அல்லது அதற்கு மேற்பட்ட எண்ணைப் பயன்படுத்தவும்.';
}

// Path: banks.editor.ordering
class _Translations$banks$editor$ordering$ta extends Translations$banks$editor$ordering$en {
	_Translations$banks$editor$ordering$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'நீர் சுழற்சியின் நிலைகளை வரிசைப்படுத்துக.';
	@override String get items => 'உருப்படிகள், சரியான வரிசையில்';
	@override String get addItem => 'உருப்படியைச் சேர்';
	@override String get help => 'நீங்கள் எழுதும் வரிசையே விடை. மாணவர்களுக்கு இவை கலைத்துக் காட்டப்படும். வரிசையை மாற்ற பிடியை இழுக்கவும், அல்லது அம்புகளைப் பயன்படுத்தவும்.';
	@override String get adjacent => 'சரியான வரிசையில் உள்ள ஒவ்வொரு அடுத்தடுத்த ஜோடிக்கும் மதிப்பெண் கிடைக்கும், அதனால் தொடக்கத்தில் ஒரு தவறு நேர்ந்தாலும் இழப்பு குறைவு.';
	@override String get perPosition => 'சரியான இடத்தில் உள்ள ஒவ்வொரு உருப்படிக்கும் மதிப்பெண் கிடைக்கும்.';
	@override String get allOrNothing => 'முழு வரிசையும் சரியாக இருந்தால் மட்டுமே மதிப்பெண்.';
	@override String get dontConvert => 'மாற்ற வேண்டாம்';
	@override String get convert => 'MCQ ஆக மாற்று';
	@override String get drag => 'வரிசையை மாற்ற இழுக்கவும்';
	@override String item({required Object n}) => 'உருப்படி ${n}';
	@override String moveUp({required Object n}) => 'உருப்படி ${n}-ஐ மேலே நகர்த்து';
	@override String moveDown({required Object n}) => 'உருப்படி ${n}-ஐ கீழே நகர்த்து';
	@override String remove({required Object n}) => 'உருப்படி ${n}-ஐ நீக்கு';
	@override String get needThree => 'நான்கு வெவ்வேறு வரிசைகளை உருவாக்க MCQ-க்கு குறைந்தது 3 உருப்படிகள் தேவை.';
	@override String get fillAll => 'நான்கு வரிசைகளையும் காண ஒவ்வொரு உருப்படியையும் நிரப்பவும்.';
	@override String get savedNote => 'சேமிக்கும்போது இந்த வங்கியில் தனி MCQ ஆகச் சேமிக்கப்படும். சரியான வரிசை பச்சை நிறத்தில் உள்ளது.';
	@override String get needTwo => 'குறைந்தது 2 உருப்படிகளைச் சேர்க்கவும்.';
	@override String get convertNeed => 'MCQ-க்கு குறைந்தது 3 உருப்படிகள் தேவை.';
}

// Path: banks.editor.points
class _Translations$banks$editor$points$ta extends Translations$banks$editor$points$en {
	_Translations$banks$editor$points$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பீட்டுப் புள்ளிகள்';
	@override String get help => 'முழுமையான விடையில் கூற வேண்டியவை, ஒவ்வொன்றுக்கும் மதிப்பெண்.';
	@override String get placeholder => 'அம்மீட்டர் தொடரிணைப்பில்';
	@override String remove({required Object n}) => 'மதிப்பீட்டுப் புள்ளி ${n}-ஐ நீக்கு';
	@override String get add => 'மதிப்பீட்டுப் புள்ளியைச் சேர்';
	@override String sum({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'புள்ளிகளின் கூட்டல் ${total} மதிப்பெண்ணில் ${sum}.',
		other: 'புள்ளிகளின் கூட்டல் ${total} மதிப்பெண்ணில் ${sum}.',
	);
}

// Path: banks.editor.shell
class _Translations$banks$editor$shell$ta extends Translations$banks$editor$shell$en {
	_Translations$banks$editor$shell$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String edit({required Object kind}) => 'திருத்து · ${kind}';
	@override String create({required Object kind}) => 'புதியது · ${kind}';
	@override String partOf({required Object bank, required Object group}) => '${bank}-இல் ${group}';
	@override String get loading => 'வினா ஏற்றப்படுகிறது…';
	@override String get save => 'வினாவைச் சேமி';
	@override String get variables => 'மாறிகள்';
	@override String get variablesNote => 'இவற்றை Zuro வடிவங்களுக்கு இடையே மாற்றும். இவற்றின் பெயர்களை சுருள் அடைப்புக்குறிக்குள் உள்ளபடியே வைக்கவும்.';
	@override String get marks => 'மதிப்பெண்';
	@override String get difficulty => 'கடினநிலை';
}

// Path: banks.editor.trueFalse
class _Translations$banks$editor$trueFalse$ta extends Translations$banks$editor$trueFalse$en {
	_Translations$banks$editor$trueFalse$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get statement => 'கூற்று';
	@override String get hint => 'ஒளி காற்றைவிட கண்ணாடியில் வேகமாகப் பயணிக்கிறது.';
	@override String get isLabel => 'கூற்று';
	@override String get trueLabel => 'சரி';
	@override String get falseLabel => 'தவறு';
	@override String get help => 'இரண்டு விருப்பங்கள் கொண்ட MCQ ஆகச் சேமிக்கப்படும், எனவே MCQ போலவே அச்சிடப்பட்டு மதிப்பிடப்படும்.';
	@override String get write => 'கூற்றை எழுதவும்.';
}

// Path: banks.editor.working
class _Translations$banks$editor$working$ta extends Translations$banks$editor$working$en {
	_Translations$banks$editor$working$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மாணவரின் செய்முறை';
	@override String get help => 'மாணவர்கள் தங்கள் முறையின் புகைப்படம் அல்லது PDF-ஐப் பதிவேற்றச் சொல்லுங்கள். தானாக மதிப்பிடப்படும் விடைக்கு இது பாதிப்பில்லை.';
	@override String get notNeeded => 'தேவையில்லை';
	@override String get optionalLabel => 'விருப்பம்';
	@override String get requiredLabel => 'கட்டாயம்';
	@override String get marksFor => 'செய்முறைக்கான மதிப்பெண்';
	@override String ofPoints({required Object points}) => '${points}-இல்';
	@override String get files => 'படங்கள் அல்லது PDF · அதிகபட்சம் 3 கோப்புகள் · செய்முறையை நீங்கள் மதிப்பிடுவீர்கள்';
}

// Path: banks.editor.written
class _Translations$banks$editor$written$ta extends Translations$banks$editor$written$en {
	_Translations$banks$editor$written$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'ஓம் விதியைக் கூறி, அதைச் சரிபார்க்கும் ஒரு சோதனையை விவரிக்கவும்.';
	@override String get essayHint => 'வீட்டு மின்சுற்றை ஃப்யூஸ் எவ்வாறு பாதுகாக்கிறது என்பதை விளக்கவும்.';
	@override String get fewest => 'குறைந்தபட்ச சொற்கள்';
	@override String get most => 'அதிகபட்ச சொற்கள்';
	@override String get linesHelp => 'வினாத்தாளில் ஒவ்வொரு 12 சொற்களுக்கும் ஒரு வரி விடப்படும்.';
	@override String get strong => 'ஒரு சிறந்த விடையில் என்ன இருக்க வேண்டும்';
	@override String get ideal => 'மாதிரி விடை';
	@override String get essayIdealHint => 'மின்னோட்டம் மிக அதிகமானால் ஃப்யூஸ் உருகி, கம்பிகள் சூடாவதற்கு முன் சுற்றைத் துண்டிக்கிறது…';
	@override String get idealHint => 'ஒரு கடத்தியின் வழியே செல்லும் மின்னோட்டம் அதன் முனைகளுக்கிடையிலான மின்னழுத்த வேறுபாட்டுக்கு நேர்விகிதத்தில் இருக்கும்…';
	@override String get sayStrong => 'ஒரு சிறந்த விடையில் என்ன இருக்க வேண்டும் என்று கூறவும்.';
	@override String get writeIdeal => 'மாதிரி விடையை எழுதவும்.';
	@override String get wholeNumber => 'முழு எண்ணைப் பயன்படுத்தவும்.';
	@override String get atLeastFewest => 'குறைந்தபட்சத்துக்குக் குறையாமல்.';
}

// Path: banks.labels.sort
class _Translations$banks$labels$sort$ta extends Translations$banks$labels$sort$en {
	_Translations$banks$labels$sort$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get newest => 'புதியவை முதலில்';
	@override String get hardest => 'கடினமானவை முதலில்';
	@override String get mostMarks => 'அதிக மதிப்பெண் முதலில்';
	@override String get byType => 'வகைவாரியாக';
}

// Path: banks.labels.difficulty
class _Translations$banks$labels$difficulty$ta extends Translations$banks$labels$difficulty$en {
	_Translations$banks$labels$difficulty$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get easy => 'எளிது';
	@override String get medium => 'நடுத்தரம்';
	@override String get hard => 'கடினம்';
}

// Path: banks.scoring.name
class _Translations$banks$scoring$name$ta extends Translations$banks$scoring$name$en {
	_Translations$banks$scoring$name$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'ஜோடிக்கு';
	@override String get perRow => 'வரிசைக்கு';
	@override String get adjacentPairs => 'அடுத்தடுத்த ஜோடிகள்';
	@override String get perPosition => 'இடத்துக்கு';
	@override String get allOrNothing => 'முழுமை அல்லது பூஜ்யம்';
}

// Path: banks.scoring.matchRule
class _Translations$banks$scoring$matchRule$ta extends Translations$banks$scoring$matchRule$en {
	_Translations$banks$scoring$matchRule$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'ஒவ்வொரு சரியான ஜோடிக்கும் அதற்குரிய மதிப்பெண் கிடைக்கும்.';
	@override String get perRow => 'ஒரு வரிசையின் ஒவ்வொரு பொருத்தமும் சரியாக இருந்தால்தான் அதற்கான மதிப்பெண் கிடைக்கும்.';
	@override String get allOrNothing => 'எல்லாப் பொருத்தங்களும் சரியாக இருந்தால்தான் மதிப்பெண் கிடைக்கும்.';
}

// Path: banks.types.long
class _Translations$banks$types$long$ta extends Translations$banks$types$long$en {
	_Translations$banks$types$long$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'பலவுள் தெரிக';
	@override String get msq => 'பொருந்துவன அனைத்தையும் தேர்க';
	@override String get nat => 'எண் விடை';
	@override String get subjective => 'எழுத்து விடை';
	@override String get fillBlank => 'கோடிட்ட இடங்களை நிரப்புக';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசைப்படுத்துக';
	@override String get group => 'வினாக் குழு';
}

// Path: banks.types.short
class _Translations$banks$types$short$ta extends Translations$banks$types$short$en {
	_Translations$banks$types$short$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'எண்';
	@override String get subjective => 'எழுத்து';
	@override String get fillBlank => 'கோடிட்ட இடம்';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசை';
	@override String get group => 'குழு';
}

// Path: banks.types.kind
class _Translations$banks$types$kind$ta extends Translations$banks$types$kind$en {
	_Translations$banks$types$kind$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'சரியா தவறா';
	@override String get assertionReason => 'கூற்றும் காரணமும்';
	@override String get essay => 'கட்டுரை அல்லது நீண்ட விடை';
}

// Path: classes.assignment.chip
class _Translations$classes$assignment$chip$ta extends Translations$classes$assignment$chip$en {
	_Translations$classes$assignment$chip$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get missing => 'தவறியது';
	@override String get notIn => 'இல்லை';
	@override String get toMark => 'மதிப்பிட வேண்டும்';
	@override String get handedIn => 'சமர்ப்பித்தார்';
	@override String get handedInLate => 'தாமதமாகச் சமர்ப்பித்தார்';
	@override String get notHandedIn => 'இன்னும் சமர்ப்பிக்கவில்லை';
	@override String scoreOf({required Object points, required Object score}) => '${points}-இல் ${score}';
	@override String get released => 'வெளியிடப்பட்டது';
	@override String get reminded => 'நினைவூட்டப்பட்டது';
	@override String openAnswers({required Object tip}) => '${tip}. அவர்களின் பதில்களைத் திறக்கவும்';
}

// Path: classes.assignment.detail
class _Translations$classes$assignment$detail$ta extends Translations$classes$assignment$detail$en {
	_Translations$classes$assignment$detail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'மீண்டும் முயல்';
	@override String get openName => 'அவர்களின் பதில்களைப் பார்க்கவும் குறிப்பு எழுதவும் ஒரு பெயரைத் திறக்கவும்.';
	@override String noStudents({required Object name}) => '${name} வகுப்பில் இன்னும் மாணவர்கள் இல்லை.';
	@override String remind({required Object n}) => 'சமர்ப்பிக்காத ${n} பேருக்கு நினைவூட்டு';
	@override String get reminding => 'நினைவூட்டுகிறது…';
	@override String release({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மதிப்பெண்ணை வெளியிடு',
		other: '${n} மதிப்பெண்களை வெளியிடு',
	);
	@override String get releasing => 'வெளியிடுகிறது…';
	@override String get noNewMarks => 'வெளியிட புதிய மதிப்பெண்கள் இல்லை';
	@override String releasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவருக்கு மதிப்பெண்கள் வெளியிடப்பட்டன',
		other: '${n} மாணவர்களுக்கு மதிப்பெண்கள் வெளியிடப்பட்டன',
	);
	@override String marksReleasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவருக்கு மதிப்பெண்கள் வெளியிடப்பட்டுள்ளன',
		other: '${n} மாணவர்களுக்கு மதிப்பெண்கள் வெளியிடப்பட்டுள்ளன',
	);
	@override String get review => 'மதிப்பெண்களை மதிப்பாய்வு செய்';
	@override String get delete => 'அசைன்மென்ட்டை நீக்கு';
	@override String get options => 'அசைன்மென்ட் விருப்பங்கள்';
	@override String deleted({required Object title}) => '${title} நீக்கப்பட்டது';
}

// Path: classes.assignment.draft
class _Translations$classes$assignment$draft$ta extends Translations$classes$assignment$draft$en {
	_Translations$classes$assignment$draft$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get asSet => 'அமைத்தபடி';
	@override String assigned({required Object name, required Object date}) => '${name} வகுப்புக்கு வழங்கப்பட்டது, கடைசி தேதி ${date}';
	@override String get deleted => 'வரைவு நீக்கப்பட்டது';
	@override String hint({required Object name}) => 'இன்னும் வழங்கப்படவில்லை. ${name} வகுப்புக்கு அனுப்ப கடைசி தேதியைத் தேர்ந்தெடுங்கள்.';
	@override String assign({required Object name}) => '${name} வகுப்புக்கு வழங்கு';
	@override String get assigning => 'வழங்குகிறது…';
	@override String get delete => 'வரைவை நீக்கு';
	@override String get options => 'வரைவு விருப்பங்கள்';
}

// Path: classes.attendance.cols
class _Translations$classes$attendance$cols$ta extends Translations$classes$attendance$cols$en {
	_Translations$classes$attendance$cols$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get student => 'மாணவர்';
	@override String get session => 'இந்த அமர்வு';
	@override String get month => 'இந்த மாதம்';
	@override String get last5 => 'கடைசி 5';
}

// Path: classes.format.relDay
class _Translations$classes$format$relDay$ta extends Translations$classes$format$relDay$en {
	_Translations$classes$format$relDay$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get today => 'இன்று';
	@override String get tomorrow => 'நாளை';
	@override String get yesterday => 'நேற்று';
}

// Path: classes.format.due
class _Translations$classes$format$due$ta extends Translations$classes$format$due$en {
	_Translations$classes$format$due$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get none => 'கடைசி தேதி இல்லை';
	@override String get today => 'இன்று சமர்ப்பிக்க வேண்டும்';
	@override String get tomorrow => 'நாளை சமர்ப்பிக்க வேண்டும்';
	@override String inDays({required Object days}) => '${days} நாட்களில் சமர்ப்பிக்க வேண்டும்';
	@override String todayAt({required Object time}) => 'இன்று ${time}-க்குள் சமர்ப்பிக்க வேண்டும்';
	@override String tomorrowAt({required Object time}) => 'நாளை ${time}-க்குள் சமர்ப்பிக்க வேண்டும்';
	@override String on({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்';
	@override String get closedYesterday => 'நேற்று முடிந்தது';
	@override String closed({required Object date}) => '${date} அன்று முடிந்தது';
}

// Path: classes.format.ago
class _Translations$classes$format$ago$ta extends Translations$classes$format$ago$en {
	_Translations$classes$format$ago$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get now => 'இப்போதுதான்';
	@override String minutes({required Object n}) => '${n} நிமிடங்களுக்கு முன்';
	@override String hours({required Object n}) => '${n} மணி நேரத்துக்கு முன்';
}

// Path: classes.format.preset
class _Translations$classes$format$preset$ta extends Translations$classes$format$preset$en {
	_Translations$classes$format$preset$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'நாளை';
	@override String get in3Days => '3 நாட்களில்';
	@override String get inAWeek => 'ஒரு வாரத்தில்';
}

// Path: classes.format.lateWork
class _Translations$classes$format$lateWork$ta extends Translations$classes$format$lateWork$en {
	_Translations$classes$format$lateWork$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get accepted => 'தாமதமாகச் சமர்ப்பிப்பதும் ஏற்கப்படும்';
	@override String until({required Object date, required Object time}) => 'தாமதமான சமர்ப்பிப்பு ${date}, ${time} வரை ஏற்கப்படும்';
}

// Path: classes.header.tabs
class _Translations$classes$header$tabs$ta extends Translations$classes$header$tabs$en {
	_Translations$classes$header$tabs$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get stream => 'ஸ்ட்ரீம்';
	@override String get assignments => 'அசைன்மென்ட்கள்';
	@override String get students => 'மாணவர்கள்';
	@override String get attendance => 'வருகை';
	@override String get marks => 'மதிப்பெண்கள்';
	@override String get materials => 'பாடப் பொருட்கள்';
}

// Path: classes.labels.attendance
class _Translations$classes$labels$attendance$ta extends Translations$classes$labels$attendance$en {
	_Translations$classes$labels$attendance$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get present => 'வருகை';
	@override String get late => 'தாமதம்';
	@override String get absent => 'வரவில்லை';
	@override String get notMarked => 'குறிக்கப்படவில்லை';
}

// Path: classes.labels.kind
class _Translations$classes$labels$kind$ta extends Translations$classes$labels$kind$en {
	_Translations$classes$labels$kind$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get practice => 'பயிற்சி';
	@override String get worksheet => 'பணித்தாள்';
	@override String get test => 'தேர்வு';
	@override String get quiz => 'வினாடி வினா';
	@override String get practiceSet => 'பயிற்சித் தொகுப்பு';
}

// Path: classes.labels.group
class _Translations$classes$labels$group$ta extends Translations$classes$labels$group$en {
	_Translations$classes$labels$group$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'மதிப்பிட வேண்டியவை';
	@override String get comingUp => 'வரவிருப்பவை';
	@override String get done => 'முடிந்தவை';
	@override String get drafts => 'வரைவுகள்';
}

// Path: classes.labels.type
class _Translations$classes$labels$type$ta extends Translations$classes$labels$type$en {
	_Translations$classes$labels$type$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'எண் விடை';
	@override String get subjective => 'எழுத்து';
	@override String get fillBlank => 'கோடிட்ட இடங்களை நிரப்புக';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசைப்படுத்துக';
	@override String get group => 'வினாக் குழு';
}

// Path: classes.labels.preset
class _Translations$classes$labels$preset$ta extends Translations$classes$labels$preset$en {
	_Translations$classes$labels$preset$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'சரியா தவறா';
	@override String get assertionReason => 'கூற்று மற்றும் காரணம்';
	@override String get essay => 'கட்டுரை';
}

// Path: classes.marking.answer
class _Translations$classes$marking$answer$ta extends Translations$classes$marking$answer$en {
	_Translations$classes$marking$answer$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get noAnswerWritten => 'பதில் எழுதப்படவில்லை.';
	@override String get noAnswer => 'பதில் இல்லை';
	@override String get tickRight => 'சரி';
	@override String get tickWrong => 'தவறு';
	@override String get key => 'விடைக்குறிப்பு';
	@override String keyLine({required Object items}) => 'விடைக்குறிப்பு: ${items}';
	@override String get rightOrder => 'சரியான வரிசை';
	@override String rightOrderLine({required Object items}) => 'சரியான வரிசை: ${items}';
	@override String blank({required Object id, required Object answer, required Object verdict}) => 'கோடிட்ட இடம் ${id}: ${answer}, ${verdict}';
	@override String get leftEmpty => 'காலியாக விட்டது';
	@override String get empty => 'காலி';
	@override String get notMatched => 'பொருத்தவில்லை';
	@override String get shared => 'ஒவ்வொரு பகுதிக்கும் பொதுவானது';
	@override String get working => 'செய்முறை';
	@override String get workingMissing => 'செய்முறை இல்லை';
	@override String workingPhoto({required Object name}) => 'செய்முறைப் புகைப்படம் ${name}';
	@override String get close => 'மூடு';
	@override String downloaded({required Object name}) => '${name} பதிவிறக்கப்பட்டது';
	@override String downloadFailed({required Object name}) => '${name} பதிவிறக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
	@override String download({required Object name}) => '${name}-ஐப் பதிவிறக்கு';
}

// Path: classes.marking.card
class _Translations$classes$marking$card$ta extends Translations$classes$marking$card$en {
	_Translations$classes$marking$card$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get marked => 'மதிப்பிடப்பட்டது';
	@override String get toMark => 'மதிப்பிட வேண்டும்';
	@override String get setMark => 'சேமிக்க மதிப்பெண் அமையுங்கள்';
	@override String get feedbackHint => 'மாணவருக்கான கருத்து (விருப்பம்)';
	@override String get saveChanges => 'மாற்றங்களைச் சேமி';
	@override String get saveMark => 'மதிப்பெண்ணைச் சேமி';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get saved => 'சேமிக்கப்பட்டது';
	@override String get correct => 'சரி';
	@override String get partlyRight => 'பகுதி சரி';
	@override String get notCorrect => 'சரியல்ல';
	@override String get autoMarked => 'தானாக மதிப்பிடப்பட்டது';
	@override String autoScore({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${total}-இல் ${auto} தானாக மதிப்பிடப்பட்டது — முறை மதிப்பெண் உங்களுடையது',
		other: '${total}-இல் ${auto} தானாக மதிப்பிடப்பட்டது — ${n} முறை மதிப்பெண்கள் உங்களுடையவை',
	);
}

// Path: classes.marking.drawer
class _Translations$classes$marking$drawer$ta extends Translations$classes$marking$drawer$en {
	_Translations$classes$marking$drawer$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro-வுடன் மதிப்பிடு';
	@override String get loading => 'பதில்கள் ஏற்றப்படுகின்றன…';
	@override String get noneTitle => 'இன்னும் எதுவும் சமர்ப்பிக்கப்படவில்லை';
	@override String get noneBody => 'மாணவர்கள் சமர்ப்பிக்கும்போது பதில்கள் இங்கே தெரியும்.';
	@override String toMarkSubtitle({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${title} · ${n} பதிலை மதிப்பிட வேண்டும்',
		other: '${title} · ${n} பதில்களை மதிப்பிட வேண்டும்',
	);
	@override String markedOf({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} பதிலில் ${done} மதிப்பிடப்பட்டது',
		other: '${n} பதில்களில் ${done} மதிப்பிடப்பட்டன',
	);
	@override String get done => 'முடிந்தது';
	@override String get reviewLater => 'பிறகு மதிப்பாய்வு செய்';
	@override String autoMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'பதில் தானாக மதிப்பிடப்படும். ஒவ்வொரு மாணவரின் செய்முறையையும் பார்த்து, முறை மதிப்பெண்ணைச் சேர்த்து, பிறகு சேமியுங்கள்.',
		other: 'பதில் தானாக மதிப்பிடப்படும். ஒவ்வொரு மாணவரின் செய்முறையையும் பார்த்து, ${n} முறை மதிப்பெண்களைச் சேர்த்து, பிறகு சேமியுங்கள்.',
	);
	@override String get subjectiveNoPoints => 'ஸ்டெப்பரால் ஒவ்வொரு மதிப்பெண்ணையும் அமைத்து, ஒரு வரி கருத்தைச் சேர்த்து, பிறகு சேமியுங்கள்.';
	@override String get subjectivePoints => 'ஒவ்வொரு பதிலும் பூர்த்தி செய்யும் மதிப்பீட்டுப் புள்ளிகளில் டிக் செய்யுங்கள். ஸ்டெப்பரால் மாற்றும் வரை மதிப்பெண் டிக்குகளைப் பின்பற்றும்.';
	@override String autoOnly({required Object type}) => '${type} பதில்கள் மாணவர்கள் சமர்ப்பிக்கும்போதே தானாக மதிப்பிடப்படும்.';
	@override String get noAnswers => 'இந்தக் கேள்விக்கு இன்னும் பதில்கள் இல்லை.';
	@override String chipPending({required Object type, required Object total, required Object pending}) => '${type} · ${total}-இல் ${pending} மதிப்பிட வேண்டும்';
	@override String chipDone({required Object type}) => '${type} · அனைத்தும் மதிப்பிடப்பட்டன';
	@override String get workingRequired => 'செய்முறை தேவை';
	@override String get workingOptional => 'செய்முறை விருப்பம்';
	@override String get markingPoints => 'மதிப்பீட்டுப் புள்ளிகள்';
	@override String get modelAnswer => 'மாதிரி விடை';
}

// Path: classes.marking.handIn
class _Translations$classes$marking$handIn$ta extends Translations$classes$marking$handIn$en {
	_Translations$classes$marking$handIn$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String handedInAt({required Object date, required Object time}) => '${date}, ${time} அன்று சமர்ப்பித்தார்';
	@override String get late => 'தாமதம்';
	@override String noAnswers({required Object name}) => '${name} இன்னும் பதில் அளிக்கவில்லை.';
	@override String get theirAnswer => 'அவர்களின் பதில்';
	@override String score({required Object points, required Object score}) => '${points}-இல் ${score}';
	@override String scoreReleased({required Object points, required Object score}) => '${points}-இல் ${score} · வெளியிடப்பட்டது';
	@override String get close => 'மூடு';
	@override String get noteTitle => 'மாணவருக்கான குறிப்பு';
	@override String noteReleased({required Object name}) => 'மதிப்பெண்கள் வெளியிடப்பட்டுவிட்டன, எனவே ${name} இந்தக் குறிப்பை உடனே பார்ப்பார்.';
	@override String noteHeld({required Object name}) => 'நீங்கள் மதிப்பெண்களை வெளியிடும்போது ${name} இந்தக் குறிப்பைப் பார்ப்பார்.';
	@override String get noteHint => 'எது நன்றாக இருந்தது, அடுத்து எதில் உழைக்க வேண்டும்';
	@override String get saveNote => 'குறிப்பைச் சேமி';
	@override String get saving => 'சேமிக்கிறது…';
	@override String get saved => 'சேமிக்கப்பட்டது';
}

// Path: classes.marks.cell
class _Translations$classes$marks$cell$ta extends Translations$classes$marks$cell$en {
	_Translations$classes$marks$cell$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'மதிப்பிட வேண்டும்';
	@override String get missing => 'தவறவிட்டது';
	@override String get notIn => 'இன்னும் இல்லை';
}

// Path: classes.marks.detail
class _Translations$classes$marks$detail$ta extends Translations$classes$marks$detail$en {
	_Translations$classes$marks$detail$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String score({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)';
	@override String scoreLate({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), தாமதம்';
	@override String get toMark => 'சமர்ப்பித்தது, மதிப்பிட வேண்டும்';
	@override String get missing => 'தவறவிட்டது';
	@override String get notIn => 'இன்னும் சமர்ப்பிக்கவில்லை';
}

// Path: classes.students.cols
class _Translations$classes$students$cols$ta extends Translations$classes$students$cols$en {
	_Translations$classes$students$cols$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get roll => 'ரோல்';
	@override String get student => 'மாணவர்';
	@override String get average => 'சராசரி';
	@override String get onTime => 'நேரத்தில்';
	@override String get trend => 'போக்கு';
	@override String get flags => 'எச்சரிக்கைகள்';
	@override String get lastSeen => 'கடைசியாகப் பார்த்தது';
}

// Path: doubts.format.about
class _Translations$doubts$format$about$ta extends Translations$doubts$format$about$en {
	_Translations$doubts$format$about$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'சுமார் ${n} நிமிடம்';
	@override String hours({required Object h}) => 'சுமார் ${h} மணி';
	@override String hoursMinutes({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்';
}

// Path: doubts.format.ago
class _Translations$doubts$format$ago$ta extends Translations$doubts$format$ago$en {
	_Translations$doubts$format$ago$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get now => 'இப்போதுதான்';
	@override String minutes({required Object n}) => '${n} நிமிடங்களுக்கு முன்';
	@override String hours({required Object n}) => '${n} மணி நேரத்துக்கு முன்';
	@override String get today => 'இன்று';
	@override String get tomorrow => 'நாளை';
	@override String get yesterday => 'நேற்று';
}

// Path: doubts.labels.kind
class _Translations$doubts$labels$kind$ta extends Translations$doubts$labels$kind$en {
	_Translations$doubts$labels$kind$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get extension => 'கூடுதல் நேரம் கேட்கிறார்';
	@override String get markQuery => 'மதிப்பெண் பற்றிக் கேட்கிறார்';
}

// Path: doubts.labels.status
class _Translations$doubts$labels$status$ta extends Translations$doubts$labels$status$en {
	_Translations$doubts$labels$status$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get answered => 'பதிலளிக்கப்பட்டது';
	@override String get inClass => 'வகுப்பில்';
	@override String get solved => 'தீர்ந்தது';
	@override String get withdrawn => 'திரும்பப் பெறப்பட்டது';
	@override String get open => 'திறந்தது';
}

// Path: home.doubts.headline
class _Translations$home$doubts$headline$ta extends Translations$home$doubts$headline$en {
	_Translations$home$doubts$headline$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get none => 'திறந்த சந்தேகங்கள் இல்லை';
	@override String fromStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'உங்கள் மாணவர்களிடமிருந்து ${n} திறந்த சந்தேகம்',
		other: 'உங்கள் மாணவர்களிடமிருந்து ${n} திறந்த சந்தேகங்கள்',
	);
	@override String whoName({required Object name}) => '${name}';
	@override String whoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} மாணவர்',
		other: '${n} மாணவர்கள்',
	);
	@override String inClass({required Object className, required Object who}) => '${className} வகுப்பில் ${who}';
	@override String hasOne({required Object who}) => '${who} ஒரு சந்தேகம் கேட்டுள்ளார்';
	@override String hasMany({required Object who}) => '${who} சந்தேகங்கள் கேட்டுள்ளனர்';
	@override String askedQ({required Object who, required Object q}) => '${who} Q${q} பற்றிக் கேட்டுள்ளனர்';
	@override String askedTitle({required Object who, required Object title}) => '${who} ${title} பற்றிக் கேட்டுள்ளனர்';
	@override String get sameQuestion => 'அதே கேள்வி';
}

// Path: home.doubts.meter
class _Translations$home$doubts$meter$ta extends Translations$home$doubts$meter$en {
	_Translations$home$doubts$meter$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String total({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} திறந்த சந்தேகம்',
		other: '${n} திறந்த சந்தேகங்கள்',
	);
	@override String onTitle({required Object total, required Object title}) => '${total}, ${title} பற்றியவை';
	@override String fromClass({required Object total, required Object n, required Object className}) => '${total}-இல் ${n} ${className} வகுப்பிலிருந்து';
	@override String onPlace({required Object total, required Object n, required Object place}) => '${total}-இல் ${n} ${place} பற்றியவை';
}

// Path: home.format.about
class _Translations$home$format$about$ta extends Translations$home$format$about$en {
	_Translations$home$format$about$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'சுமார் ${n} நிமிடம்';
	@override String hours({required Object h}) => 'சுமார் ${h} மணி';
	@override String hoursMinutes({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்';
}

// Path: home.format.duration
class _Translations$home$format$duration$ta extends Translations$home$format$duration$en {
	_Translations$home$format$duration$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object m}) => '${m} நி';
	@override String hours({required Object h}) => '${h} ம';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} ம ${m} நி';
}

// Path: home.greeting.deskSetup
class _Translations$home$greeting$deskSetup$ta extends Translations$home$greeting$deskSetup$en {
	_Translations$home$greeting$deskSetup$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get lead => 'வாருங்கள்,';
	@override String get marked => 'உங்களைத் தயார்படுத்துவோம்.';
}

// Path: home.greeting.deskClear
class _Translations$home$greeting$deskClear$ta extends Translations$home$greeting$deskClear$en {
	_Translations$home$greeting$deskClear$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get lead => 'உங்கள் மேசை';
	@override String get marked => 'காலியாக உள்ளது.';
}

// Path: home.greeting.deskBusy
class _Translations$home$greeting$deskBusy$ta extends Translations$home$greeting$deskBusy$en {
	_Translations$home$greeting$deskBusy$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get lead => 'வாருங்கள்,';
	@override String get marked => 'மேசையைக் காலி செய்வோம்.';
}

// Path: home.progress.left
class _Translations$home$progress$left$ta extends Translations$home$progress$left$en {
	_Translations$home$progress$left$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get fewMinutes => 'இன்னும் சில நிமிடங்களே உள்ளன.';
	@override String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'இன்னும் சுமார் ${n} நிமிடம் உள்ளது.',
		other: 'இன்னும் சுமார் ${n} நிமிடங்கள் உள்ளன.',
	);
	@override String hours({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: 'இன்னும் சுமார் ${n} மணி நேரம் உள்ளது.',
		other: 'இன்னும் சுமார் ${n} மணி நேரம் உள்ளது.',
	);
	@override String hoursMinutes({required Object h, required Object m}) => 'இன்னும் சுமார் ${h} மணி ${m} நிமிடங்கள் உள்ளன.';
}

// Path: home.tomorrow.headline
class _Translations$home$tomorrow$headline$ta extends Translations$home$tomorrow$headline$en {
	_Translations$home$tomorrow$headline$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get none => 'நாளை வகுப்புகள் இல்லை';
	@override String allReady({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வகுப்பு, தயார்',
		other: '${n} வகுப்புகள், அனைத்தும் தயார்',
	);
	@override String toPrepare({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வகுப்புக்குத் தயாராக வேண்டும்',
		other: '${n} வகுப்புகளுக்குத் தயாராக வேண்டும்',
	);
	@override String someReady({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n,
		one: '${n} வகுப்பு, ${ready} தயார்',
		other: '${n} வகுப்புகள், ${ready} தயார்',
	);
}

// Path: home.zuro.suggest
class _Translations$home$zuro$suggest$ta extends Translations$home$zuro$suggest$en {
	_Translations$home$zuro$suggest$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String recap({required Object chapter}) => '${chapter} பற்றிய 10 நிமிட மீள்பார்வை';
	@override String recapFor({required Object className, required Object chapter}) => '${className} வகுப்புக்கு ${chapter} பற்றிய 10 நிமிட மீள்பார்வை';
	@override String feedback({required Object title}) => '${title}-க்கான கருத்து வரைவுகள்';
	@override String warmUp({required Object title}) => '${title}-க்கான வார்ம்-அப் வினாடி வினா';
	@override String reportCard({required Object name}) => '${name}-இன் அறிக்கை அட்டை';
	@override List<String> get defaults => [
		'10 கேள்விகள் கொண்ட பயிற்சித் தொகுப்பு',
		'என் வங்கிகளிலிருந்து ஒரு யூனிட் தேர்வு',
		'ஒரு வகுப்புக்கான அறிக்கை அட்டைகள்',
	];
}

// Path: landing.footer.company
class _Translations$landing$footer$company$ta extends Translations$landing$footer$company$en {
	_Translations$landing$footer$company$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'நிறுவனம்';
	@override String get about => 'எங்களைப் பற்றி';
	@override String get contact => 'தொடர்புக்கு';
	@override String get careers => 'வேலைவாய்ப்பு';
}

// Path: landing.footer.help
class _Translations$landing$footer$help$ta extends Translations$landing$footer$help$en {
	_Translations$landing$footer$help$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உதவி';
	@override String get helpCentre => 'உதவி மையம்';
	@override String get privacy => 'தனியுரிமைக் கொள்கை';
	@override String get terms => 'விதிமுறைகள்';
}

// Path: landing.how.steps.0
class _Translations$landing$how$steps$0$ta extends Translations$landing$how$steps$0$en {
	_Translations$landing$how$steps$0$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உருவாக்கு';
	@override String get body => 'உங்கள் வங்கியிலிருந்து வினாக்களைத் தேர்ந்தெடுங்கள் அல்லது Zuro-விடம் கேளுங்கள். கூடுதல் வேலை இல்லாமல், வடிவங்கள் ஒவ்வொரு மாணவரையும் நேர்மையாக வைத்திருக்கும்.';
}

// Path: landing.how.steps.1
class _Translations$landing$how$steps$1$ta extends Translations$landing$how$steps$1$en {
	_Translations$landing$how$steps$1$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பிடு';
	@override String get body => 'மாணவர்கள் காகிதத்திலோ திரையிலோ சமர்ப்பிக்கிறார்கள். Zuro மதிப்பெண், கருத்துகளின் வரைவைத் தயாரிக்கிறது; நீங்கள் சரிபார்த்து வெளியிடுகிறீர்கள்.';
}

// Path: landing.how.steps.2
class _Translations$landing$how$steps$2$ta extends Translations$landing$how$steps$2$en {
	_Translations$landing$how$steps$2$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வளர்';
	@override String get body => 'ஒவ்வொரு மாணவரும் எங்கே தடுமாறினார்களோ அங்கிருந்து Pilo தொடர்கிறது; அடுத்த வகுப்புக்கு முன் யாருக்கு உங்கள் உதவி தேவை என்று நீங்கள் பார்க்கலாம்.';
}

// Path: landing.nav.sections
class _Translations$landing$nav$sections$ta extends Translations$landing$nav$sections$en {
	_Translations$landing$nav$sections$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get ais => 'Zuro மற்றும் Pilo';
	@override String get how => 'இது எப்படி வேலை செய்கிறது';
	@override String get features => 'இது என்ன செய்கிறது';
	@override String get students => 'மாணவர்களுக்கு';
}

// Path: papers.labels.type
class _Translations$papers$labels$type$ta extends Translations$papers$labels$type$en {
	_Translations$papers$labels$type$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'எண்';
	@override String get subjective => 'எழுத்து';
	@override String get fillBlank => 'கோடிட்ட இடம்';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசை';
	@override String get group => 'குழு';
}

// Path: papers.labels.difficulty
class _Translations$papers$labels$difficulty$ta extends Translations$papers$labels$difficulty$en {
	_Translations$papers$labels$difficulty$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get easy => 'எளிது';
	@override String get medium => 'நடுத்தரம்';
	@override String get hard => 'கடினம்';
}

// Path: papers.time.ago
class _Translations$papers$time$ago$ta extends Translations$papers$time$ago$en {
	_Translations$papers$time$ago$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get now => 'இப்போதுதான்';
	@override String minutes({required Object n}) => '${n} நிமிடங்களுக்கு முன்';
	@override String hours({required Object n}) => '${n} மணி நேரத்துக்கு முன்';
	@override String get today => 'இன்று';
	@override String get tomorrow => 'நாளை';
	@override String get yesterday => 'நேற்று';
}

// Path: papers.time.edited
class _Translations$papers$time$edited$ta extends Translations$papers$time$edited$en {
	_Translations$papers$time$edited$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get now => 'இப்போதுதான் திருத்தப்பட்டது';
	@override String get yesterday => 'நேற்று திருத்தப்பட்டது';
	@override String when({required Object when}) => '${when} திருத்தப்பட்டது';
}

// Path: reports.format.due
class _Translations$reports$format$due$ta extends Translations$reports$format$due$en {
	_Translations$reports$format$due$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String todayAt({required Object time}) => 'இன்று ${time}-க்குள் சமர்ப்பிக்க வேண்டும்';
	@override String tomorrowAt({required Object time}) => 'நாளை ${time}-க்குள் சமர்ப்பிக்க வேண்டும்';
	@override String get closedYesterday => 'நேற்று முடிந்தது';
	@override String closed({required Object date}) => '${date} அன்று முடிந்தது';
	@override String on({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்';
}

// Path: reports.labels.status
class _Translations$reports$labels$status$ta extends Translations$reports$labels$status$en {
	_Translations$reports$labels$status$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get onTime => 'நேரத்தில்';
	@override String get late => 'தாமதம்';
	@override String get missing => 'சமர்ப்பிக்கவில்லை';
	@override String get none => 'இன்னும் கடைசி தேதி வரவில்லை';
}

// Path: reports.labels.type
class _Translations$reports$labels$type$ta extends Translations$reports$labels$type$en {
	_Translations$reports$labels$type$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'எண் விடை';
	@override String get subjective => 'எழுத்து';
	@override String get fillBlank => 'கோடிட்ட இடங்களை நிரப்புக';
	@override String get match => 'பொருத்துக';
	@override String get ordering => 'வரிசைப்படுத்துக';
}

// Path: reports.period.label
class _Translations$reports$period$label$ta extends Translations$reports$period$label$en {
	_Translations$reports$period$label$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'கடந்த மாதம்';
	@override String get w8 => 'கடந்த 2 மாதங்கள்';
	@override String get w12 => 'இந்தப் பருவம்';
	@override String get w26 => 'கடந்த 6 மாதங்கள்';
}

// Path: reports.period.phrase
class _Translations$reports$period$phrase$ta extends Translations$reports$period$phrase$en {
	_Translations$reports$period$phrase$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'கடந்த மாதம்';
	@override String get w8 => 'கடந்த 2 மாதங்கள்';
	@override String get w12 => 'இந்தப் பருவம்';
	@override String get w26 => 'கடந்த 6 மாதங்கள்';
}

// Path: teacherProfile.notify.groups
class _Translations$teacherProfile$notify$groups$ta extends Translations$teacherProfile$notify$groups$en {
	_Translations$teacherProfile$notify$groups$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get classes => 'வகுப்புகள்';
	@override String get marking => 'மதிப்பீடு';
	@override String get doubts => 'சந்தேகங்கள்';
	@override String get summaries => 'சுருக்கங்கள்';
	@override String get alwaysOn => 'எப்போதும் இயக்கத்தில்';
}

// Path: teacherProfile.notify.events
class _Translations$teacherProfile$notify$events$ta extends Translations$teacherProfile$notify$events$en {
	_Translations$teacherProfile$notify$events$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$notify$events$homeworkHandedIn$ta homeworkHandedIn = _Translations$teacherProfile$notify$events$homeworkHandedIn$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$studentsJoined$ta studentsJoined = _Translations$teacherProfile$notify$events$studentsJoined$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$classComments$ta classComments = _Translations$teacherProfile$notify$events$classComments$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$zuroDraftedMarks$ta zuroDraftedMarks = _Translations$teacherProfile$notify$events$zuroDraftedMarks$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$extensionRequests$ta extensionRequests = _Translations$teacherProfile$notify$events$extensionRequests$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$markQuestions$ta markQuestions = _Translations$teacherProfile$notify$events$markQuestions$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$doubtsDigest$ta doubtsDigest = _Translations$teacherProfile$notify$events$doubtsDigest$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$urgentDoubts$ta urgentDoubts = _Translations$teacherProfile$notify$events$urgentDoubts$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$weeklySummary$ta weeklySummary = _Translations$teacherProfile$notify$events$weeklySummary$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$productNews$ta productNews = _Translations$teacherProfile$notify$events$productNews$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$account$ta account = _Translations$teacherProfile$notify$events$account$ta._(_root);
	@override late final _Translations$teacherProfile$notify$events$billing$ta billing = _Translations$teacherProfile$notify$events$billing$ta._(_root);
}

// Path: teacherProfile.notify.weekly
class _Translations$teacherProfile$notify$weekly$ta extends Translations$teacherProfile$notify$weekly$en {
	_Translations$teacherProfile$notify$weekly$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'ஞாயிறு, மாலை 6 மணி';
	@override String get saturday => 'சனி, மாலை 6 மணி';
	@override String get monday => 'திங்கள், காலை 7 மணி';
}

// Path: teacherProfile.page.sections
class _Translations$teacherProfile$page$sections$ta extends Translations$teacherProfile$page$sections$en {
	_Translations$teacherProfile$page$sections$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get profile => 'சுயவிவரம்';
	@override String get teaching => 'கற்பித்தல்';
	@override String get zuro => 'Zuro';
	@override String get notify => 'அறிவிப்புகள்';
	@override String get billing => 'திட்டமும் கட்டணமும்';
	@override String get school => 'பள்ளி';
	@override String get account => 'உள்நுழைவும் சாதனங்களும்';
	@override String get data => 'உங்கள் தரவு';
}

// Path: teacherProfile.profile.suggest
class _Translations$teacherProfile$profile$suggest$ta extends Translations$teacherProfile$profile$suggest$en {
	_Translations$teacherProfile$profile$suggest$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String full({required Object first, required Object last}) => '${first} ${last}';
	@override String first({required Object first}) => '${first}';
	@override String ms({required Object last}) => '${last} மேடம்';
	@override String mr({required Object last}) => '${last} சார்';
	@override String maam({required Object first}) => '${first} மேடம்';
	@override String sir({required Object first}) => '${first} சார்';
}

// Path: teacherProfile.notify.events.homeworkHandedIn
class _Translations$teacherProfile$notify$events$homeworkHandedIn$ta extends Translations$teacherProfile$notify$events$homeworkHandedIn$en {
	_Translations$teacherProfile$notify$events$homeworkHandedIn$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வீட்டுப்பாடம் சமர்ப்பிக்கப்பட்டது';
	@override String get detail => 'மாணவர்கள் சமர்ப்பிக்கும்போது, ஒவ்வொரு பணிக்கும் தொகுத்து';
}

// Path: teacherProfile.notify.events.studentsJoined
class _Translations$teacherProfile$notify$events$studentsJoined$ta extends Translations$teacherProfile$notify$events$studentsJoined$en {
	_Translations$teacherProfile$notify$events$studentsJoined$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மாணவர்கள் வகுப்பில் சேர்ந்தனர்';
	@override String get detail => 'குறியீட்டுடன் யாராவது சேர்ந்திருந்தால், நாளுக்கு ஒரு முறை';
}

// Path: teacherProfile.notify.events.classComments
class _Translations$teacherProfile$notify$events$classComments$ta extends Translations$teacherProfile$notify$events$classComments$en {
	_Translations$teacherProfile$notify$events$classComments$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வகுப்புப் பதிவுகளில் கருத்துகள்';
	@override String get detail => '';
}

// Path: teacherProfile.notify.events.zuroDraftedMarks
class _Translations$teacherProfile$notify$events$zuroDraftedMarks$ta extends Translations$teacherProfile$notify$events$zuroDraftedMarks$en {
	_Translations$teacherProfile$notify$events$zuroDraftedMarks$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro மதிப்பெண் வரைவு தயாரித்தது';
	@override String get detail => 'எழுத்துப் பதில்கள் உங்கள் பார்வைக்குத் தயார்';
}

// Path: teacherProfile.notify.events.extensionRequests
class _Translations$teacherProfile$notify$events$extensionRequests$ta extends Translations$teacherProfile$notify$events$extensionRequests$en {
	_Translations$teacherProfile$notify$events$extensionRequests$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கூடுதல் நேரம் கேட்டனர்';
	@override String get detail => 'ஒரு மாணவர் நீட்டிப்பு கேட்டார்';
}

// Path: teacherProfile.notify.events.markQuestions
class _Translations$teacherProfile$notify$events$markQuestions$ta extends Translations$teacherProfile$notify$events$markQuestions$en {
	_Translations$teacherProfile$notify$events$markQuestions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மதிப்பெண் பற்றிக் கேட்டனர்';
	@override String get detail => 'ஒரு மாணவர் ஒரு மதிப்பெண்ணைப் பற்றிக் கேள்வி எழுப்பினார்';
}

// Path: teacherProfile.notify.events.doubtsDigest
class _Translations$teacherProfile$notify$events$doubtsDigest$ta extends Translations$teacherProfile$notify$events$doubtsDigest$en {
	_Translations$teacherProfile$notify$events$doubtsDigest$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சந்தேகங்களின் சுருக்கம்';
	@override String get detail => 'Zuro தொகுத்த திறந்த சந்தேகங்கள், நாளுக்கு ஒரு முறை';
}

// Path: teacherProfile.notify.events.urgentDoubts
class _Translations$teacherProfile$notify$events$urgentDoubts$ta extends Translations$teacherProfile$notify$events$urgentDoubts$en {
	_Translations$teacherProfile$notify$events$urgentDoubts$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அவசரச் சந்தேகங்கள்';
	@override String get detail => 'தேர்வுக்கு முன் பல மாணவர்கள் தடுமாறுகிறார்கள்';
}

// Path: teacherProfile.notify.events.weeklySummary
class _Translations$teacherProfile$notify$events$weeklySummary$ta extends Translations$teacherProfile$notify$events$weeklySummary$en {
	_Translations$teacherProfile$notify$events$weeklySummary$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வாராந்திரச் சுருக்கம்';
	@override String get detail => 'மிச்சமான நேரம், வகுப்புகள் எங்கே தடுமாறுகின்றன';
}

// Path: teacherProfile.notify.events.productNews
class _Translations$teacherProfile$notify$events$productNews$ta extends Translations$teacherProfile$notify$events$productNews$en {
	_Translations$teacherProfile$notify$events$productNews$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'தயாரிப்புச் செய்திகள்';
	@override String get detail => 'புதிய வசதிகள். மாதத்துக்கு இரண்டு முறைக்கு மேல் இல்லை';
}

// Path: teacherProfile.notify.events.account
class _Translations$teacherProfile$notify$events$account$ta extends Translations$teacherProfile$notify$events$account$en {
	_Translations$teacherProfile$notify$events$account$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கணக்கும் பாதுகாப்பும்';
	@override String get detail => 'உள்நுழைவு எச்சரிக்கைகள், கடவுச்சொல், மின்னஞ்சல் மாற்றங்கள்';
}

// Path: teacherProfile.notify.events.billing
class _Translations$teacherProfile$notify$events$billing$ta extends Translations$teacherProfile$notify$events$billing$en {
	_Translations$teacherProfile$notify$events$billing$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கட்டணம்';
	@override String get detail => 'ரசீதுகள், தோல்வியடைந்த கட்டணங்கள், சோதனைக் காலத்தின் முடிவு';
}

/// The flat map containing all translations for locale <ta>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'assignments.assigned.title' => ({required Object names}) => '${names} வகுப்புக்கு வழங்கப்பட்டது',
			'assignments.assigned.body' => ({required Object students, required Object title}) => '${students} இப்போது ${title}-ஐப் பார்க்கலாம். சமர்ப்பிப்புகள் வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் தோன்றும்.',
			'assignments.assigned.bodyDue' => ({required Object students, required Object title, required Object due}) => '${students} இப்போது ${title}-ஐப் பார்க்கலாம். கடைசி தேதி ${due}, சமர்ப்பிப்புகள் வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் தோன்றும்.',
			'assignments.assigned.open' => 'வகுப்புகளில் திற',
			'assignments.assigned.alsoSave' => 'வினாத்தாளாகவும் சேமி',
			'assignments.assigned.saving' => 'சேமிக்கிறது…',
			'assignments.assigned.savedToPapers' => 'வினாத்தாள்களில் சேமிக்கப்பட்டது',
			'assignments.assigned.savedToast' => 'வினாத்தாள்களில் சேமிக்கப்பட்டது; அதை அச்சிடலாம் அல்லது மீண்டும் பயன்படுத்தலாம்',
			'assignments.assigned.setAnother' => 'இன்னொன்றை அமை',
			'assignments.assigned.openClass' => ({required Object name}) => '${name}-ஐத் திற',
			'assignments.assigned.done' => 'முடிந்தது',
			'assignments.basket.title' => 'இந்த அசைன்மென்ட்டில்',
			'assignments.basket.empty' => 'நீங்கள் தேர்ந்தெடுக்கும் வினாக்கள் இங்கே தோன்றும்.',
			'assignments.basket.drag' => 'வரிசை மாற்ற இழுக்கவும்',
			'assignments.basket.remove' => ({required Object n}) => 'வினா ${n}-ஐ நீக்கு',
			'assignments.basket.up' => ({required Object n}) => 'வினா ${n}-ஐ மேலே நகர்த்து',
			'assignments.basket.down' => ({required Object n}) => 'வினா ${n}-ஐ கீழே நகர்த்து',
			'assignments.basket.marksFor' => ({required Object n}) => 'வினா ${n}-இன் மதிப்பெண்கள்',
			'assignments.basket.less' => ({required Object n}) => 'வினா ${n}-க்கு ஒரு மதிப்பெண் குறை',
			'assignments.basket.more' => ({required Object n}) => 'வினா ${n}-க்கு ஒரு மதிப்பெண் கூட்டு',
			'assignments.classStep.title' => 'இது யாருக்காக?',
			'assignments.classStep.lead' => 'ஒன்று அல்லது பல வகுப்புகளைத் தேர்ந்தெடுங்கள். ஒவ்வொரு வகுப்புக்கும் தனி நகல் கிடைக்கும், அதனால் மதிப்பெண்கள் தனித்தனியாக இருக்கும்.',
			'assignments.classStep.loading' => 'உங்கள் வகுப்புகள் ஏற்றப்படுகின்றன…',
			'assignments.classStep.emptyTitle' => 'இன்னும் வகுப்புகள் இல்லை.',
			'assignments.classStep.emptyBody' => 'முதலில் ஒரு வகுப்பை உருவாக்குங்கள், பிறகு அதற்கான பணியை அமையுங்கள்.',
			'assignments.classStep.goToClasses' => 'வகுப்புகளுக்குச் செல்',
			'assignments.classStep.tip' => 'வகுப்புப் பக்கத்திலிருந்து தொடங்கினீர்களா? அந்த வகுப்பு ஏற்கெனவே தேர்ந்தெடுக்கப்பட்டுள்ளது.',
			'assignments.classStep.nothingDue' => 'இன்னும் எதுவும் கடைசி தேதியில் இல்லை',
			'assignments.classStep.nextDue' => ({required Object title}) => 'அடுத்த கடைசி தேதி: ${title}',
			'assignments.counts.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} மாணவர்', other: '${value} மாணவர்கள்', ), 
			'assignments.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} வினா', other: '${value} வினாக்கள்', ), 
			'assignments.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} மதிப்பெண்', other: '${value} மதிப்பெண்கள்', ), 
			'assignments.counts.parts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} பகுதி', other: '${value} பகுதிகள்', ), 
			'assignments.counts.groups' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} குழு', other: '${value} குழுக்கள்', ), 
			'assignments.counts.markUnit' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'மதிப்பெண்', other: 'மதிப்பெண்கள்', ), 
			'assignments.due.label' => 'கடைசி தேதி',
			'assignments.due.pickDate' => 'தேதியைத் தேர்ந்தெடுங்கள்',
			'assignments.due.pickDateSemantic' => 'கடைசி தேதியைத் தேர்ந்தெடுங்கள்',
			'assignments.due.semantic' => ({required Object date, required Object time}) => 'கடைசி தேதி ${date}, ${time}. தேதியை மாற்று',
			'assignments.due.presets.tomorrow' => 'நாளை',
			'assignments.due.presets.monday' => 'திங்கள்',
			'assignments.due.presets.week' => 'ஒரு வாரத்தில்',
			'assignments.due.presets.custom' => 'தேதியைத் தேர்ந்தெடுங்கள்',
			'assignments.due.times.morning' => 'காலை 9:00',
			'assignments.due.times.afternoon' => 'மாலை 5:00',
			'assignments.due.times.night' => 'இரவு 11:59',
			'assignments.due.picker.help' => 'கடைசி தேதி',
			'assignments.due.picker.confirm' => 'தேதியை அமை',
			'assignments.due.latePicker.help' => 'தாமதமான சமர்ப்பிப்பை எதுவரை ஏற்பது',
			'assignments.due.latePicker.confirm' => 'தேதியை அமை',
			'assignments.errors.classes' => 'குறைந்தது ஒரு வகுப்பையாவது தேர்ந்தெடுங்கள்.',
			'assignments.errors.questions' => 'குறைந்தது ஒரு வினாவையாவது சேருங்கள்.',
			'assignments.errors.title' => 'அசைன்மென்ட்டுக்கு ஒரு தலைப்பு கொடுங்கள்.',
			'assignments.errors.dueMissing' => 'கடைசி தேதியைத் தேர்ந்தெடுங்கள்.',
			'assignments.errors.duePassed' => 'கடந்து போகாத ஒரு கடைசி தேதியைத் தேர்ந்தெடுங்கள்.',
			'assignments.errors.lateBeforeDue' => 'தாமதமான சமர்ப்பிப்பை கடைசி தேதிக்குப் பிறகு வரை ஏற்க வேண்டும்.',
			'assignments.errors.load.classes' => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.load.papers' => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.load.paper' => 'அந்த வினாத்தாளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.load.banks' => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.load.questions' => 'வினாக்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.load.past' => 'முந்தைய அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.assign' => 'இதை வழங்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.draft' => 'வரைவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.errors.paperSave' => 'இதை வினாத்தாள்களில் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'assignments.footer.next' => 'தொடர்க',
			'assignments.footer.back' => 'பின்செல்',
			'assignments.footer.assign' => 'வழங்கு',
			'assignments.footer.assignTo' => ({required Object name}) => '${name} வகுப்புக்கு வழங்கு',
			'assignments.footer.assignToMany' => ({required Object count}) => '${count} வகுப்புகளுக்கு வழங்கு',
			'assignments.footer.assigning' => 'வழங்குகிறது…',
			'assignments.footer.assigned' => 'வழங்கப்பட்டது',
			'assignments.footer.saveDraft' => 'வரைவாகச் சேமி',
			'assignments.footer.saving' => 'சேமிக்கிறது…',
			'assignments.footer.saved' => 'சேமிக்கப்பட்டது',
			'assignments.footer.noClass' => 'இன்னும் வகுப்பு இல்லை',
			'assignments.footer.due' => ({required Object date}) => 'கடைசி தேதி ${date}',
			'assignments.kinds.practice' => 'பயிற்சி',
			'assignments.kinds.worksheet' => 'பணித்தாள்',
			'assignments.kinds.test' => 'தேர்வு',
			'assignments.kinds.quiz' => 'வினாடி வினா',
			'assignments.kinds.practiceSet' => 'பயிற்சித் தொகுப்பு',
			'assignments.kinds.help.practice' => 'குறைந்த அழுத்தம், வீட்டில் பயிற்சி செய்ய.',
			'assignments.kinds.help.worksheet' => 'வகுப்புப் பணி அல்லது வீட்டுப்பாடம்.',
			'assignments.kinds.help.test' => 'தேர்வில் Pilo-வின் குறிப்புகள் தொடக்கத்தில் அணைந்திருக்கும்.',
			'assignments.kinds.help.quiz' => 'ஒரு தலைப்பில் சிறிய சோதனை.',
			'assignments.kinds.help.practiceSet' => 'மாணவர் கேட்ட ஒரு தலைப்பில் கூடுதல் பயிற்சி.',
			'assignments.labels.type.mcq' => 'MCQ',
			'assignments.labels.type.msq' => 'MSQ',
			'assignments.labels.type.nat' => 'எண்',
			'assignments.labels.type.subjective' => 'எழுத்து',
			'assignments.labels.type.fillBlank' => 'கோடிட்ட இடம்',
			'assignments.labels.type.match' => 'பொருத்துக',
			'assignments.labels.type.ordering' => 'வரிசை',
			'assignments.labels.type.group' => 'குழு',
			'assignments.labels.difficulty.easy' => 'எளிது',
			'assignments.labels.difficulty.medium' => 'நடுத்தரம்',
			'assignments.labels.difficulty.hard' => 'கடினம்',
			'assignments.options.lateTitle' => 'தாமதமான சமர்ப்பிப்பை ஏற்றுக்கொள்',
			'assignments.options.lateHelp' => 'வகுப்புகளில் \'தாமதம்\' எனக் குறிக்கப்படும்; மாணவர்கள் இன்னும் சமர்ப்பிக்கலாம்.',
			'assignments.options.lateUntil' => 'தாமதமான சமர்ப்பிப்பை இந்த தேதி வரை ஏற்றுக்கொள்',
			'assignments.options.anyTime' => 'எப்போது வேண்டுமானாலும்',
			'assignments.options.shuffleTitle' => 'ஒவ்வொரு மாணவருக்கும் வினாக்களையும் விருப்பங்களையும் கலக்கு',
			'assignments.options.shuffleHelp' => 'அருகில் இருப்பவர்களுக்கு வேறு வரிசை கிடைக்கும்.',
			'assignments.options.piloTitle' => 'Pilo குறிப்புகள் தர அனுமதி',
			'assignments.options.piloHelp' => 'Pilo விடையைச் சொல்லாமல் வழிகாட்டும். பயன்படுத்தப்பட்ட குறிப்புகள் அறிக்கைகளில் தோன்றும்.',
			'assignments.options.answersTitle' => 'கடைசி தேதிக்குப் பிறகு விடைகளைக் காட்டு',
			'assignments.options.answersHelp' => 'முடிந்ததும் மாணவர்கள் சரியான விடைகளைப் பார்க்கலாம்.',
			'assignments.page.title' => 'புதிய அசைன்மென்ட்',
			'assignments.page.titleSent' => 'அசைன்மென்ட் அனுப்பப்பட்டது',
			'assignments.page.classes' => 'வகுப்புகள்',
			'assignments.page.backToClasses' => 'வகுப்புகளுக்குத் திரும்பு',
			'assignments.page.gettingReady' => 'எல்லாம் தயாராகிறது…',
			'assignments.page.draftSaved' => 'வகுப்புகள் → அசைன்மென்ட்கள் பகுதியில் வரைவாகச் சேமிக்கப்பட்டது',
			'assignments.page.draftKept' => 'வகுப்புகளுக்குத் திரும்பிவிட்டீர்கள். உங்கள் வரைவு வைக்கப்பட்டுள்ளது.',
			'assignments.page.draftRestored' => 'நீங்கள் நிறுத்திய இடத்திலிருந்தே உங்கள் வரைவு திறக்கப்பட்டது.',
			'assignments.pick.inGroup' => 'நீங்கள் தேர்ந்தெடுத்த குழுவில்',
			'assignments.pick.groupLine' => ({required Object parts, required Object marks}) => 'குழு · ${parts} · ${marks}',
			'assignments.preview.title' => 'மாணவருக்கு என்ன தெரியும்',
			'assignments.preview.notStarted' => 'தொடங்கவில்லை',
			'assignments.preview.hint' => 'சிக்கிக்கொண்டீர்களா? Pilo ஒரு குறிப்பு தரும்.',
			'assignments.preview.questionOf' => ({required Object count}) => '${count}-இல் வினா 1',
			'assignments.preview.partA' => 'பகுதி (a)',
			'assignments.preview.typeAnswer' => 'உங்கள் விடையை உள்ளிடுங்கள்',
			'assignments.preview.writeAnswer' => 'உங்கள் விடையை எழுதுங்கள்',
			'assignments.preview.choose' => 'தேர்ந்தெடு',
			'assignments.questions.title' => 'எந்த வினாக்கள்?',
			'assignments.questions.lead' => 'நீங்கள் உருவாக்கிய வினாத்தாளிலிருந்து தொடங்குங்கள், வினா வங்கிகளிலிருந்து தேர்ந்தெடுங்கள், அல்லது முந்தைய அசைன்மென்ட்களின் வினாக்களை மீண்டும் பயன்படுத்துங்கள்.',
			'assignments.questions.search' => 'வினாக்களைத் தேடுங்கள்',
			'assignments.questions.tabs.paper' => 'வினாத்தாள்',
			'assignments.questions.tabs.bank' => 'வினா வங்கிகள்',
			'assignments.questions.tabs.past' => 'முந்தைய அசைன்மென்ட்கள்',
			'assignments.questions.tabs.paperShort' => 'வினாத்தாள்',
			'assignments.questions.tabs.bankShort' => 'வங்கிகள்',
			'assignments.questions.tabs.pastShort' => 'பழைய பணி',
			'assignments.review.title' => 'சரிபார்த்து வழங்குங்கள்',
			'assignments.review.lead' => 'இதுதான் அனுப்பப்படும். எதையும் மாற்ற \'திருத்து\' என்பதை அழுத்துங்கள்.',
			'assignments.review.edit' => 'திருத்து',
			'assignments.review.noDue' => 'கடைசி தேதி இல்லை',
			'assignments.review.rows.classes' => 'வகுப்புகள்',
			'assignments.review.rows.questions' => 'வினாக்கள்',
			'assignments.review.rows.marks' => 'மதிப்பெண்கள்',
			'assignments.review.rows.title' => 'தலைப்பு',
			'assignments.review.rows.kind' => 'வகை',
			'assignments.review.rows.instructions' => 'அறிவுறுத்தல்கள்',
			'assignments.review.rows.due' => 'கடைசி தேதி',
			'assignments.review.rows.options' => 'விருப்பங்கள்',
			'assignments.review.editRow.classes' => 'வகுப்புகளைத் திருத்து',
			'assignments.review.editRow.questions' => 'வினாக்களைத் திருத்து',
			'assignments.review.editRow.marks' => 'மதிப்பெண்களைத் திருத்து',
			'assignments.review.editRow.title' => 'தலைப்பைத் திருத்து',
			'assignments.review.editRow.kind' => 'வகையைத் திருத்து',
			'assignments.review.editRow.instructions' => 'அறிவுறுத்தல்களைத் திருத்து',
			'assignments.review.editRow.due' => 'கடைசி தேதியைத் திருத்து',
			'assignments.review.editRow.options' => 'விருப்பங்களைத் திருத்து',
			'assignments.settings.title' => 'எப்போது, எப்படி?',
			'assignments.settings.lead' => 'மாணவர்கள் தலைப்பு, அறிவுறுத்தல்கள், கடைசி தேதியைப் பார்ப்பார்கள்.',
			'assignments.settings.titleLabel' => 'தலைப்பு',
			'assignments.settings.titleHint' => 'லென்ஸ் சூத்திரப் பயிற்சி',
			'assignments.settings.instructionsLabel' => 'அறிவுறுத்தல்கள்',
			'assignments.settings.instructionsHint' => 'எண் வினாக்களில் முழு வழிமுறையையும் எழுதுங்கள்.',
			'assignments.settings.kind' => 'வகை',
			'assignments.settings.marks' => 'மதிப்பெண்கள்',
			'assignments.settings.marksHelp' => 'நீங்கள் தேர்ந்தெடுத்த வினாக்களிலிருந்து தானாகக் கூடும்.',
			'assignments.settings.options' => 'விருப்பங்கள்',
			'assignments.sources.bank.loading' => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…',
			'assignments.sources.bank.emptyTitle' => 'இன்னும் வினா வங்கிகள் இல்லை.',
			'assignments.sources.bank.emptyBody' => 'ஒரு வங்கியில் வினாக்களைச் சேர்த்து, பிறகு இங்கே தேர்ந்தெடுங்கள்.',
			'assignments.sources.bank.openBanks' => 'வினா வங்கிகளைத் திற',
			'assignments.sources.bank.allBanks' => 'எல்லா வங்கிகளும்',
			'assignments.sources.bank.allTypes' => 'எல்லா வகைகளும்',
			'assignments.sources.bank.noMatch' => 'பொருந்தும் வினாக்கள் இல்லை.',
			'assignments.sources.bank.noneInBank' => 'இந்த வங்கியில் இன்னும் வினாக்கள் இல்லை.',
			'assignments.sources.paper.loading' => 'உங்கள் வினாத்தாள்கள் ஏற்றப்படுகின்றன…',
			'assignments.sources.paper.emptyTitle' => 'இங்கே இன்னும் வினாத்தாள்கள் இல்லை.',
			'assignments.sources.paper.emptyBody' => 'வினாத்தாள்கள் பகுதியில் ஒன்றை உருவாக்குங்கள், அல்லது உங்கள் வினா வங்கிகளிலிருந்து தேர்ந்தெடுங்கள்.',
			'assignments.sources.paper.openPapers' => 'வினாத்தாள்களைத் திற',
			'assignments.sources.paper.tip' => 'வினாத்தாளைப் பயன்படுத்தினால் அதன் எல்லா வினாக்களும் சேரும். அப்போதும் தனித்தனி வினாக்களை நீக்கவோ சேர்க்கவோ முடியும்.',
			'assignments.sources.paper.allIn' => ({required Object title}) => '${title}-இன் எல்லா வினாக்களும் ஏற்கெனவே சேர்க்கப்பட்டுள்ளன.',
			'assignments.sources.paper.added' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${title}-இலிருந்து ${n} வினா சேர்க்கப்பட்டது', other: '${title}-இலிருந்து ${n} வினாக்கள் சேர்க்கப்பட்டன', ), 
			'assignments.sources.paper.draft' => 'வரைவு',
			'assignments.sources.paper.addedButton' => 'சேர்க்கப்பட்டது',
			'assignments.sources.paper.use' => 'இந்த வினாத்தாளைப் பயன்படுத்து',
			'assignments.sources.paper.adding' => 'சேர்க்கிறது…',
			'assignments.sources.paper.open' => ({required Object title, required Object meta}) => '${title}-ஐத் திற, ${meta}',
			'assignments.sources.paper.loadingOne' => 'வினாத்தாள் ஏற்றப்படுகிறது…',
			'assignments.sources.paper.allAdded' => 'எல்லாம் சேர்க்கப்பட்டன',
			'assignments.sources.paper.addAll' => ({required Object count}) => 'எல்லா ${count}-ஐயும் சேர்',
			'assignments.sources.paper.noQuestions' => 'இந்த வினாத்தாளில் இன்னும் வினாக்கள் இல்லை.',
			'assignments.sources.paper.allPapers' => 'எல்லா வினாத்தாள்களும்',
			'assignments.sources.past.loading' => 'முந்தைய அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…',
			'assignments.sources.past.emptyTitle' => 'இன்னும் முந்தைய அசைன்மென்ட்கள் இல்லை.',
			'assignments.sources.past.emptyBody' => 'ஒரு அசைன்மென்ட் முடிந்ததும் அதன் வினாக்கள் இங்கே தோன்றும், ஒவ்வொன்றையும் எத்தனை பேர் சரியாகச் செய்தனர் என்பதுடன்.',
			'assignments.sources.past.noQuestions' => 'இந்த அசைன்மென்ட்டில் வினாக்கள் இல்லை.',
			'assignments.sources.past.noMatch' => 'பொருந்தும் வினாக்கள் இல்லை.',
			'assignments.sources.past.noAnswers' => ({required Object name}) => '${name} வகுப்பிலிருந்து இன்னும் பதில்கள் இல்லை',
			'assignments.sources.past.right' => ({required Object name, required Object rate}) => '${name} வகுப்பில் ${rate} பேர் சரியாகச் செய்தனர்',
			'assignments.sources.past.rightOn' => ({required Object name, required Object rate, required Object date}) => '${name} வகுப்பில் ${rate} பேர் ${date} அன்று சரியாகச் செய்தனர்',
			'assignments.steps.group' => 'படிகள்',
			'assignments.steps.classes' => 'வகுப்பு',
			'assignments.steps.questions' => 'வினாக்கள்',
			'assignments.steps.settings' => 'அமைப்புகள்',
			'assignments.steps.review' => 'சரிபார்ப்பு',
			'assignments.steps.assigned' => 'வழங்கப்பட்டது',
			'assignments.steps.plain' => ({required Object n, required Object name}) => 'படி ${n}, ${name}',
			'assignments.steps.done' => ({required Object n, required Object name}) => 'படி ${n}, ${name}, முடிந்தது',
			'assignments.steps.current' => ({required Object n, required Object name}) => 'படி ${n}, ${name}, தற்போதைய படி',
			'assignments.summary.and' => 'மற்றும்',
			'assignments.summary.mix.mcq' => ({required Object n}) => '${n} MCQ',
			'assignments.summary.mix.msq' => ({required Object n}) => '${n} MSQ',
			'assignments.summary.mix.nat' => ({required Object n}) => '${n} எண்',
			'assignments.summary.mix.subjective' => ({required Object n}) => '${n} எழுத்து',
			'assignments.summary.mix.fillBlank' => ({required Object n}) => '${n} கோடிட்ட இடங்களை நிரப்புக',
			'assignments.summary.mix.match' => ({required Object n}) => '${n} பொருத்துக',
			'assignments.summary.mix.ordering' => ({required Object n}) => '${n} வரிசைப்படுத்துக',
			'assignments.summary.mix.groups' => ({required Object groups, required Object parts}) => '${groups}, மொத்தம் ${parts}',
			'assignments.summary.options.late' => 'தாமதமான சமர்ப்பிப்பு ஏற்கப்படும்',
			'assignments.summary.options.lateUntil' => ({required Object date}) => '${date} வரை தாமதமான சமர்ப்பிப்பு ஏற்கப்படும்',
			'assignments.summary.options.shuffle' => 'ஒவ்வொரு மாணவருக்கும் கலக்கப்படும்',
			'assignments.summary.options.pilo' => 'Pilo குறிப்புகள் இயக்கத்தில்',
			'assignments.summary.options.answers' => 'முடிந்த பிறகு விடைகள் காட்டப்படும்',
			'assignments.summary.options.none' => 'எதுவும் இல்லை',
			'assignments.summary.due.today' => 'இன்று சமர்ப்பிக்க வேண்டும்',
			'assignments.summary.due.tomorrow' => 'நாளை சமர்ப்பிக்க வேண்டும்',
			'assignments.summary.due.day' => ({required Object day}) => '${day} வரை சமர்ப்பிக்கலாம்',
			'assignments.summary.due.on' => ({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்',
			'assignments.zuro.title' => 'Zuro-வின் சோதனை',
			'assignments.zuro.body' => 'அனுப்புவதற்கு முன் Zuro இதை முழுவதும் படித்துப் பார்க்கும்: எவ்வளவு நேரம் ஆகும், எதைக் கையால் மதிப்பிட வேண்டும், எளிது-கடினம் கலவை நியாயமாக இருக்கிறதா என்பதை.',
			'assignments.zuro.ask' => 'Zuro-விடம் சரிபார்க்கச் சொல்',
			'auth.a11y.language' => 'மொழி',
			'auth.a11y.showPassword' => 'கடவுச்சொல்லைக் காட்டு',
			'auth.a11y.hidePassword' => 'கடவுச்சொல்லை மறை',
			'auth.a11y.countryCode' => 'நாட்டுக் குறியீடு',
			'auth.a11y.codeLabel' => '6 இலக்கக் குறியீடு',
			'auth.errors.email' => 'சரியான மின்னஞ்சலை உள்ளிடவும்.',
			'auth.errors.password' => 'குறைந்தது 8 எழுத்துகள் தேவை.',
			'auth.errors.passwordSignIn' => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்.',
			'auth.errors.name' => 'உங்கள் பெயரை உள்ளிடவும்.',
			'auth.errors.phone' => '10 இலக்க எண்ணை உள்ளிடவும்.',
			'auth.errors.code' => '6 இலக்கங்களையும் உள்ளிடவும்.',
			'auth.errors.credentials' => 'மின்னஞ்சலும் கடவுச்சொல்லும் பொருந்தவில்லை. மீண்டும் முயலவும் அல்லது கடவுச்சொல்லை மீட்டமைக்கவும்.',
			'auth.errors.googleAccount' => 'இந்த மின்னஞ்சல் Google மூலம் உள்நுழைகிறது. Google மூலம் தொடரவும் என்பதைத் தேர்வுசெய்யவும்.',
			'auth.errors.emailTaken' => 'இந்த மின்னஞ்சலில் ஏற்கெனவே ஒரு கணக்கு உள்ளது. உள்நுழையவும்.',
			'auth.errors.google' => 'Google உள்நுழைவு முடியவில்லை. மீண்டும் முயலவும்.',
			'auth.errors.offline' => 'Tarklo-வை அடைய முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'auth.errors.generic' => 'ஏதோ தவறு நடந்தது. சிறிது நேரத்தில் மீண்டும் முயலவும்.',
			'auth.errors.tooSoon' => 'இப்போதைக்கு நிறைய மின்னஞ்சல்கள் அனுப்பப்பட்டுவிட்டன. சிறிது நேரம் கழித்து முயலவும்.',
			'auth.errors.phoneUnavailable' => 'தொலைபேசி மூலம் உள்நுழைவு இன்னும் கிடைக்கவில்லை. இப்போதைக்கு மின்னஞ்சல் அல்லது Google-ஐப் பயன்படுத்தவும்.',
			'auth.forgot.title' => 'கடவுச்சொல்லை மீட்டமைக்கவும்',
			'auth.forgot.sub' => 'புதிய கடவுச்சொல்லை அமைக்க ஒரு இணைப்பை மின்னஞ்சல் செய்வோம்.',
			'auth.forgot.sendLink' => 'மீட்டமைப்பு இணைப்பை அனுப்பு',
			'auth.forgot.sentSub' => 'புதிய கடவுச்சொல்லைத் தேர்வுசெய்ய இணைப்பைத் திறக்கவும்.',
			'auth.forgot.sentBody' => ({required Object email}) => '${email} க்கு மீட்டமைப்பு இணைப்பு அனுப்பப்பட்டது. இது 1 மணி நேரம் செல்லும்.',
			'auth.form.welcome' => 'மீண்டும் வருக',
			'auth.form.welcomeUp' => 'உங்கள் வகுப்பில் சேருங்கள்',
			'auth.form.sub' => 'விட்ட இடத்திலிருந்து தொடர உள்நுழையுங்கள்.',
			'auth.form.subUp' => 'ஒரு நிமிடத்தில் கணக்கை உருவாக்குங்கள்.',
			'auth.form.tabSignIn' => 'உள்நுழை',
			'auth.form.tabCreate' => 'கணக்கை உருவாக்கு',
			'auth.form.google' => 'Google மூலம் தொடரவும்',
			'auth.form.or' => 'அல்லது',
			'auth.form.name' => 'முழுப் பெயர்',
			'auth.form.email' => 'மின்னஞ்சல்',
			'auth.form.password' => 'கடவுச்சொல்',
			'auth.form.forgot' => 'கடவுச்சொல் மறந்துவிட்டதா?',
			'auth.form.signIn' => 'உள்நுழை',
			'auth.form.create' => 'கணக்கை உருவாக்கு',
			'auth.form.usePhone' => 'தொலைபேசி எண் மூலம் உள்நுழை',
			'auth.form.useEmail' => 'மின்னஞ்சல் மூலம் உள்நுழை',
			'auth.form.phone' => 'தொலைபேசி எண்',
			'auth.form.sendCode' => 'குறியீட்டை அனுப்பு',
			'auth.form.codeSent' => ({required Object number}) => '${number} க்கு அனுப்பிய 6 இலக்கக் குறியீட்டை உள்ளிடவும்.',
			'auth.form.verify' => 'சரிபார்த்து உள்நுழை',
			'auth.form.resend' => 'புதிய குறியீடு அனுப்பு',
			'auth.form.back' => 'உள்நுழைவுக்குத் திரும்பு',
			'auth.form.changeNumber' => 'எண்ணை மாற்று',
			'auth.form.busy.signIn' => 'உள்நுழைகிறது…',
			'auth.form.busy.create' => 'கணக்கு உருவாகிறது…',
			'auth.form.busy.send' => 'அனுப்புகிறது…',
			'auth.form.busy.verify' => 'சரிபார்க்கிறது…',
			'auth.form.done' => 'உள்ளே வந்துவிட்டீர்கள்',
			'auth.hero.pre' => 'கற்பித்தல் ',
			'auth.hero.mark' => 'காகித வேலையை',
			'auth.hero.post' => ' விட மேலானது.',
			'auth.hero.sub' => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் ஒரே வகுப்பறை. காகித வேலையை Tarklo பார்த்துக்கொள்ளும்.',
			'auth.hero.zuroCap' => 'ஆசிரியர்களுக்கு. திருத்தம், வரைவு, திட்டமிடலில் துணை.',
			'auth.hero.piloCap' => 'மாணவர்களுக்கு. பொறுமையான ஆசான், படிப்படியாக.',
			'auth.legal.pre' => 'தொடர்வதன் மூலம் எங்கள் ',
			'auth.legal.terms' => 'விதிமுறைகள்',
			'auth.legal.mid' => ' மற்றும் ',
			'auth.legal.privacy' => 'தனியுரிமைக் கொள்கையை',
			'auth.legal.post' => ' ஏற்கிறீர்கள்.',
			'auth.toast.emailResent' => 'மின்னஞ்சல் மீண்டும் அனுப்பப்பட்டது',
			'auth.toast.codeResent' => 'புதிய குறியீடு அனுப்பப்பட்டது',
			'auth.verifyEmail.title' => 'உங்கள் இன்பாக்ஸைப் பாருங்கள்',
			'auth.verifyEmail.sub' => 'இன்னும் ஒரே படி.',
			'auth.verifyEmail.body' => ({required Object email}) => '${email} க்கு ஒரு இணைப்பை அனுப்பியுள்ளோம். கணக்கை உருவாக்கி முடிக்க அதைத் திறக்கவும்.',
			'auth.verifyEmail.openGmail' => 'Gmail-ஐத் திற',
			'auth.verifyEmail.verified' => 'சரிபார்த்துவிட்டேன், தொடர்',
			'auth.verifyEmail.resend' => 'மின்னஞ்சலை மீண்டும் அனுப்பு',
			'auth.verifyEmail.resendIn' => ({required Object time}) => '${time} இல் மீண்டும் அனுப்பலாம்',
			'auth.verifyEmail.otherEmail' => 'வேறு மின்னஞ்சலைப் பயன்படுத்து',
			'auth.verifyEmail.waiting' => 'நீங்கள் இணைப்பைத் திறக்கக் காத்திருக்கிறோம்',
			'auth.verifyEmail.spam' => 'கிடைக்கவில்லையா? ஸ்பேம் அல்லது விளம்பரங்கள் கோப்புறையைப் பாருங்கள்.',
			'banks.bankForm.newTitle' => 'புதிய வினா வங்கி',
			'banks.bankForm.editTitle' => 'வங்கியைத் திருத்து',
			'banks.bankForm.newSub' => 'ஒரு வங்கியில் ஒரு தலைப்பின் வினாக்கள் இருக்கும். வினாக்களை இப்போதோ பின்னரோ சேர்க்கலாம்.',
			'banks.bankForm.editSub' => 'இதன் பெயர், பாடம், வகுப்பு அல்லது குறிச்சொற்களை மாற்றவும்.',
			'banks.bankForm.name' => 'பெயர்',
			'banks.bankForm.namePlaceholder' => 'மின்னோட்டம்',
			'banks.bankForm.nameRequired' => 'வங்கிக்கு ஒரு பெயர் கொடுக்கவும்.',
			'banks.bankForm.nameTooLong' => 'பெயரை 120 எழுத்துகளுக்குள் வைக்கவும்.',
			'banks.bankForm.subject' => 'பாடம்',
			'banks.bankForm.subjectPlaceholder' => 'இயற்பியல்',
			'banks.bankForm.grade' => 'வகுப்பு',
			'banks.bankForm.saveChanges' => 'மாற்றங்களைச் சேமி',
			'banks.bankForm.create' => 'வங்கியை உருவாக்கு',
			'banks.bankForm.creating' => 'உருவாக்குகிறது…',
			'banks.bulk.selected' => 'தேர்ந்தெடுக்கப்பட்டவை',
			'banks.bulk.ariaSelected' => 'தேர்ந்தெடுத்த வினாக்கள்',
			'banks.bulk.move' => 'நகர்த்து',
			'banks.bulk.clearSelection' => 'தேர்வை நீக்கு',
			'banks.bulk.moveTitle' => ({required Object n}) => '${n}-ஐ இங்கே நகர்த்து',
			'banks.bulk.noOtherBanks' => 'இன்னும் வேறு வங்கி இல்லை.',
			'banks.bulk.papersFailed' => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை.',
			'banks.bulk.papersLoading' => 'உங்கள் வரைவு வினாத்தாள்கள் ஏற்றப்படுகின்றன…',
			'banks.bulk.noPapers' => 'இன்னும் வரைவு வினாத்தாள் இல்லை.',
			'banks.bulk.openPapers' => 'வினாத்தாள்களைத் திற',
			'banks.bulk.addTitle' => ({required Object n}) => '${n}-ஐ இங்கே சேர்',
			'banks.bulk.back' => 'பின்செல்',
			'banks.card.isNew' => 'புதியது',
			'banks.card.open' => 'வினாவைத் திற',
			'banks.card.close' => 'வினாவை மூடு',
			'banks.card.select' => 'வினாவைத் தேர்ந்தெடு',
			'banks.card.answer' => ({required Object value}) => 'விடை ${value}',
			'banks.card.markedIdeal' => 'மாதிரி விடையின் அடிப்படையில் மதிப்பிடப்படும்',
			'banks.card.markedPoints' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${count} மதிப்பீட்டுப் புள்ளியின் அடிப்படையில் மதிப்பிடப்படும்', other: '${count} மதிப்பீட்டுப் புள்ளிகளின் அடிப்படையில் மதிப்பிடப்படும்', ), 
			'banks.card.words' => ({required Object range}) => '${range} சொற்கள்',
			'banks.card.accepts' => 'ஏற்கப்படுவது',
			'banks.card.matrixMatch' => 'மேட்ரிக்ஸ் மேட்ச்',
			'banks.card.key' => 'விடைக்குறிப்பு',
			'banks.card.scored' => ({required Object how}) => 'மதிப்பீடு: ${how}',
			'banks.card.orderingNote' => ({required Object how}) => 'மாணவர்களுக்குக் கலைத்துக் காட்டப்படும் · மதிப்பீடு: ${how}',
			'banks.card.noParts' => 'இன்னும் பகுதிகள் இல்லை. திருத்து மூலம் சேர்க்கவும்.',
			'banks.card.working' => 'செய்முறை',
			'banks.card.workingRequired' => 'செய்முறை தேவை',
			'banks.card.workingOptional' => 'செய்முறை விருப்பத்துக்குரியது',
			'banks.card.workingMarks' => ({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${what} · ${n} மதிப்பெண்', other: '${what} · ${n} மதிப்பெண்கள்', ), 
			'banks.card.rightAnswer' => 'சரியான விடை',
			'banks.cardMenu.makeVariants' => 'புதிய வடிவங்களை உருவாக்கு',
			'banks.cardMenu.split' => 'பகுதிகளாகப் பிரி',
			'banks.cardMenu.duplicate' => 'நகலெடு',
			'banks.cardMenu.convert' => 'MCQ ஆக மாற்று',
			'banks.cardMenu.moveToBank' => 'வேறு வங்கிக்கு நகர்த்து',
			'banks.cardMenu.more' => 'மேலும்',
			'banks.cardMenu.noOtherTitle' => 'வேறு வங்கி இல்லை',
			'banks.cardMenu.noOtherBody' => 'வினாக்களை நகர்த்த இன்னொரு வங்கியை உருவாக்கவும்.',
			'banks.cardMenu.moveTo' => 'இங்கே நகர்த்து',
			'banks.cardMenu.papersFailedTitle' => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை',
			'banks.cardMenu.papersFailedBody' => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.cardMenu.papersLoading' => 'உங்கள் வரைவு வினாத்தாள்கள் ஏற்றப்படுகின்றன…',
			'banks.cardMenu.noPapersTitle' => 'இன்னும் வரைவு வினாத்தாள் இல்லை',
			'banks.cardMenu.noPapersBody' => 'வினாத்தாள் பகுதியில் ஒன்றைத் தொடங்கி, பிறகு இங்கிருந்து வினாக்களைச் சேர்க்கவும்.',
			'banks.cardMenu.openPapers' => 'வினாத்தாள்களைத் திற',
			'banks.cardMenu.addToDraft' => 'வரைவு வினாத்தாளில் சேர்',
			'banks.common.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} மதிப்பெண்', other: '${value} மதிப்பெண்கள்', ), 
			'banks.common.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வினா', other: '${n} வினாக்கள்', ), 
			'banks.common.today' => 'இன்று',
			'banks.common.tomorrow' => 'நாளை',
			'banks.common.yesterday' => 'நேற்று',
			'banks.common.classGrade' => ({required Object grade}) => 'வகுப்பு ${grade}',
			'banks.common.untitledPaper' => 'தலைப்பில்லாத வினாத்தாள்',
			'banks.common.notSavedYet' => 'இன்னும் சேமிக்கப்படவில்லை',
			'banks.common.cancel' => 'ரத்துசெய்',
			'banks.common.tryAgain' => 'மீண்டும் முயலவும்',
			'banks.common.dismiss' => 'மூடு',
			'banks.common.saving' => 'சேமிக்கிறது…',
			'banks.common.edit' => 'திருத்து',
			'banks.common.delete' => 'நீக்கு',
			'banks.common.addToPaper' => 'வினாத்தாளில் சேர்',
			'banks.common.listI' => 'பட்டியல் I',
			'banks.common.listII' => 'பட்டியல் II',
			'banks.detail.updated' => ({required Object when}) => '${when} புதுப்பிக்கப்பட்டது',
			'banks.detail.renameBank' => 'வங்கியின் பெயரை மாற்று',
			'banks.detail.editTags' => 'குறிச்சொற்களைத் திருத்து',
			'banks.detail.deleteBank' => 'வங்கியை நீக்கு',
			'banks.detail.bankOptions' => 'வங்கி விருப்பங்கள்',
			'banks.detail.addQuestion' => 'வினாவைச் சேர்',
			'banks.detail.sort' => ({required Object sort}) => 'வரிசை: ${sort}',
			'banks.detail.loading' => 'வினாக்கள் ஏற்றப்படுகின்றன…',
			'banks.detail.readyMade' => 'தயார் வடிவங்கள்',
			'banks.detail.labelImage' => 'படத்தில் பெயரிடுக',
			'banks.detail.passageParts' => 'பத்தி + பகுதிகள்',
			'banks.detail.labelImageSoon' => 'படத்தில் பெயரிடுக விரைவில் வருகிறது: மாணவர்கள் படத்தின் பகுதிகளுக்குப் பெயரிடுவார்கள் அல்லது வரைபடத்தில் பின் வைப்பார்கள்.',
			'banks.detail.emptyTitle' => 'இன்னும் வினா எதுவும் இல்லை',
			'banks.detail.emptyBody' => 'உங்கள் முதல் வினாவைச் சேர்க்கவும், அல்லது தலைப்பிலிருந்து சில வினாக்களை வரைய Zuro-விடம் கேளுங்கள்.',
			'banks.detail.askZuro' => 'Zuro-விடம் கேள்',
			'banks.detail.noMatchTitle' => ({required Object query}) => '“${query}” உடன் எதுவும் பொருந்தவில்லை',
			'banks.detail.noMatchBody' => 'வேறு சொல்லை முயலவும், அல்லது தேடலை அழிக்கவும்.',
			'banks.detail.clearSearch' => 'தேடலை அழி',
			'banks.detail.hereTitle' => 'இங்கே இன்னும் வினா இல்லை',
			'banks.detail.hereGroups' => 'இங்கே இன்னும் வினாக் குழு இல்லை',
			'banks.detail.hereType' => ({required Object type}) => 'இங்கே இன்னும் ${type} வினா இல்லை',
			'banks.detail.hereBody' => 'அனைத்தும் என்பதற்கு மாறவும், அல்லது இந்த வகையில் ஒன்றைச் சேர்க்கவும்.',
			'banks.detail.showAll' => 'அனைத்தையும் காட்டு',
			'banks.detail.addType' => ({required Object type}) => '${type} சேர்',
			'banks.editor.assertion.assertion' => 'கூற்று (A)',
			'banks.editor.assertion.assertionHint' => 'வீட்டு மின் இணைப்புகளுக்கு செம்பு பயன்படுகிறது.',
			'banks.editor.assertion.reason' => 'காரணம் (R)',
			'banks.editor.assertion.reasonHint' => 'செம்பின் மின்தடைத்திறன் குறைவு.',
			'banks.editor.assertion.correct' => 'சரியான விருப்பம்',
			'banks.editor.assertion.help' => 'நான்கு நிலையான விருப்பங்களும் உங்களுக்காக நிரப்பப்பட்டுள்ளன. இந்தப் படிவத்தில் இவற்றை மாற்றலாம்.',
			'banks.editor.assertion.writeAssertion' => 'கூற்றை எழுதவும்.',
			'banks.editor.assertion.writeReason' => 'காரணத்தை எழுதவும்.',
			'banks.editor.assertion.options.0' => 'A, R இரண்டும் சரி, R என்பது A-க்கு விளக்கம்',
			'banks.editor.assertion.options.1' => 'A, R இரண்டும் சரி, ஆனால் R என்பது A-க்கு விளக்கமல்ல',
			'banks.editor.assertion.options.2' => 'A சரி, R தவறு',
			'banks.editor.assertion.options.3' => 'A தவறு, R சரி',
			'banks.editor.blanks.sentence' => 'வாக்கியம்',
			'banks.editor.blanks.hint' => ({required Object blank}) => 'மின்னூட்டத்தின் SI அலகு ${blank}.',
			'banks.editor.blanks.insert' => 'கர்சர் இடத்தில் கோடிட்ட இடத்தைச் செருகு',
			'banks.editor.blanks.insertHelp' => ({required Object a, required Object b}) => 'கோடிட்ட இடங்கள் ${a}, ${b} என்று தோன்றும். ஒரு கோடிட்ட இடம் ஒரு சொல் விடைக்கும் பொருந்தும்.',
			'banks.editor.blanks.accepted' => 'ஏற்கப்படும் விடைகள்',
			'banks.editor.blanks.addFirst' => 'விடைகளை அமைக்க வாக்கியத்தில் ஒரு கோடிட்ட இடத்தைச் சேர்க்கவும்.',
			'banks.editor.blanks.matchHelp' => 'உரை எழுத்து வேறுபாடும் கூடுதல் இடைவெளியும் பார்க்காமல் பொருத்தப்படும். எண்களுக்கு நீங்கள் பிழை வரம்பு அமைக்கலாம்.',
			'banks.editor.blanks.preview' => 'உங்கள் வாக்கியம் இங்கே தெரியும்.',
			'banks.editor.blanks.text' => 'உரை',
			'banks.editor.blanks.number' => 'எண்',
			'banks.editor.blanks.separate' => 'விடைகளைக் காற்புள்ளியால் பிரிக்கவும்',
			'banks.editor.blanks.tolerance' => 'பிழை வரம்பு ±',
			'banks.editor.blanks.writeSentence' => 'வாக்கியத்தை எழுதவும்.',
			'banks.editor.blanks.addBlank' => ({required Object button}) => '${button} மூலம் குறைந்தது ஒரு கோடிட்ட இடத்தைச் சேர்க்கவும்.',
			'banks.editor.blanks.gaps' => ({required Object first, required Object last}) => 'கோடிட்ட இடங்களுக்கு இடைவெளி இல்லாமல் ${first} முதல் ${last} வரை எண்ணிடவும்.',
			'banks.editor.blanks.needAnswer' => 'குறைந்தது ஒரு ஏற்கப்படும் விடையைக் கொடுக்கவும்.',
			'banks.editor.blanks.numbersOnly' => 'எண் வகை இடம் எண்களை மட்டுமே ஏற்கும்.',
			'banks.editor.blanks.tolZero' => '0 அல்லது அதற்கு மேற்பட்ட பிழை வரம்பைப் பயன்படுத்தவும்.',
			'banks.editor.choice.mcqHint' => 'மின்சுற்றில் மின்னோட்டத்தை அளக்கும் கருவி எது?',
			'banks.editor.choice.msqHint' => 'இவற்றுள் மின்தடை எவற்றைச் சார்ந்தது? பொருந்துவன அனைத்தையும் தேர்க.',
			'banks.editor.choice.options' => 'விருப்பங்கள்',
			'banks.editor.choice.tickMany' => 'ஒவ்வொரு சரியான விடையையும் குறிக்கவும்.',
			'banks.editor.choice.tickOne' => 'சரியான விடையைக் குறிக்கவும்.',
			'banks.editor.choice.option' => ({required Object letter}) => 'விருப்பம் ${letter}',
			'banks.editor.choice.optionRight' => ({required Object letter}) => 'விருப்பம் ${letter} சரி',
			'banks.editor.choice.removeOption' => ({required Object letter}) => 'விருப்பம் ${letter}-ஐ நீக்கு',
			'banks.editor.choice.addOption' => 'விருப்பத்தைச் சேர்',
			'banks.editor.choice.rightAnswer' => 'சரியான விடை',
			'banks.editor.choice.markRight' => 'சரி எனக் குறி',
			'banks.editor.choice.needTwo' => 'குறைந்தது 2 விருப்பங்களைச் சேர்க்கவும்.',
			'banks.editor.choice.pickRight' => 'சரியான விடையைத் தேர்ந்தெடுக்கவும்.',
			'banks.editor.choice.tickOneRight' => 'குறைந்தது ஒரு சரியான விடையைக் குறிக்கவும்.',
			'banks.editor.fields.question' => 'வினா',
			'banks.editor.fields.writeQuestion' => 'வினாவை எழுதவும்.',
			'banks.editor.fields.answer' => 'விடை',
			'banks.editor.fields.marking' => 'மதிப்பீடு',
			'banks.editor.fields.studentsSee' => 'மாணவர்கள் இதைப் பார்ப்பார்கள்',
			'banks.editor.fields.fillEvery' => 'ஒவ்வொரு உருப்படியையும் நிரப்பவும், அல்லது காலியானவற்றை நீக்கவும்.',
			'banks.editor.group.needTitle' => 'குழுவுக்கு ஒரு தலைப்பு அல்லது பத்தி கொடுக்கவும்.',
			'banks.editor.group.title' => 'தலைப்பு',
			'banks.editor.group.titleHint' => 'மின்சுற்றைப் படித்தல்',
			'banks.editor.group.passage' => 'பத்தி, தரவு அல்லது படம்',
			'banks.editor.group.passageHint' => 'ஒரு மாணவர் 6 V மின்கலத்தையும் இரண்டு மின்தடையங்களையும் அம்மீட்டருடன் தொடரிணைப்பில் இணைக்கிறார்…',
			'banks.editor.group.passageHelp' => 'பகுதிகளுக்கு மேலே, ஒருமுறை அச்சிடப்படும்.',
			'banks.editor.group.parts' => 'பகுதிகள்',
			'banks.editor.group.noParts' => 'இன்னும் பகுதிகள் இல்லை. முதல் பகுதியை அதன் வகையின்படி சேர்க்கவும்.',
			'banks.editor.group.addPart' => 'பகுதியைச் சேர்',
			'banks.editor.group.partsHelp' => 'பகுதிகள் ஒரே எண்ணின் கீழ் (a), (b), (c) என அச்சிடப்படும். மதிப்பெண்கள் பகுதிகளிலிருந்து கூட்டப்படும். நீங்கள் வெளியே எடுக்கும் பகுதி வங்கியில் தனி வினாவாக இருக்கும்.',
			'banks.editor.group.save' => 'குழுவைச் சேமி',
			'banks.editor.group.untitledPart' => 'தலைப்பில்லாத பகுதி',
			'banks.editor.group.editPart' => ({required Object part}) => 'பகுதி ${part}-ஐத் திருத்து',
			'banks.editor.group.moveUp' => ({required Object part}) => 'பகுதி ${part}-ஐ மேலே நகர்த்து',
			'banks.editor.group.moveDown' => ({required Object part}) => 'பகுதி ${part}-ஐ கீழே நகர்த்து',
			'banks.editor.group.takeOut' => ({required Object part}) => 'பகுதி ${part}-ஐ குழுவிலிருந்து வெளியே எடு',
			'banks.editor.match.hint' => 'பட்டியல் I-இல் உள்ள ஒவ்வொரு அளவையும் பட்டியல் II-இல் உள்ள அதன் SI அலகுடன் பொருத்துக.',
			'banks.editor.match.kind' => 'வகை',
			'banks.editor.match.oneToOne' => 'ஒன்றுக்கு ஒன்று',
			'banks.editor.match.matrix' => 'மேட்ரிக்ஸ் மேட்ச்',
			'banks.editor.match.oneHelp' => 'பட்டியல் II-இன் ஒவ்வொரு உருப்படியும் ஒருமுறை மட்டுமே பயன்படும், பெரும்பாலான வாரியத் தேர்வுத்தாள்களைப் போல.',
			'banks.editor.match.manyHelp' => 'ஒரு வரிசை பல உருப்படிகளுடன் பொருந்தலாம், JEE மேட்ரிக்ஸ் மேட்ச் போல.',
			'banks.editor.match.lengths' => 'பட்டியல்கள் வெவ்வேறு நீளத்தில் இருக்கலாம்.',
			'banks.editor.match.key' => 'விடைக்குறிப்பு',
			'banks.editor.match.keyHelp' => 'பட்டியல் I-இன் வரிசை பட்டியல் II-இன் உருப்படியுடன் பொருந்தும் இடத்தில் குறிக்கவும்.',
			'banks.editor.match.wrongTick' => 'ஒரு தவறான கூடுதல் குறி ஒரு சரியான குறியை ரத்து செய்யும்.',
			'banks.editor.match.item' => ({required Object label}) => 'உருப்படி ${label}',
			'banks.editor.match.remove' => ({required Object label}) => '${label}-ஐ நீக்கு',
			'banks.editor.match.addToI' => 'பட்டியல் I-இல் சேர்',
			'banks.editor.match.addToII' => 'பட்டியல் II-இல் சேர்',
			'banks.editor.match.matches' => ({required Object a, required Object b}) => '${a} — ${b} உடன் பொருந்தும்',
			'banks.editor.match.tickOne' => 'விடைக்குறிப்பில் குறைந்தது ஒரு பொருத்தத்தைக் குறிக்கவும்.',
			'banks.editor.nat.hint' => '12 Ω மின்தடை கொண்ட கம்பியில் 0.5 A மின்னோட்டம் பாய்கிறது. அதன் முனைகளுக்கிடையிலான மின்னழுத்த வேறுபாட்டைக் காண்க.',
			'banks.editor.nat.tolerance' => 'பிழை வரம்பு',
			'banks.editor.nat.toleranceHelp' => '± இருபுறமும் அனுமதிக்கப்படும்',
			'banks.editor.nat.note' => 'பிழை வரம்புக்குள் வரும் எந்த விடைக்கும் மாணவர்களுக்கு மதிப்பெண் கிடைக்கும். தேவைப்பட்டால் அலகையும் எழுதவும்.',
			'banks.editor.nat.giveAnswer' => 'விடையைக் கொடுக்கவும்.',
			'banks.editor.nat.numberZero' => '0 அல்லது அதற்கு மேற்பட்ட எண்ணைப் பயன்படுத்தவும்.',
			'banks.editor.ordering.hint' => 'நீர் சுழற்சியின் நிலைகளை வரிசைப்படுத்துக.',
			'banks.editor.ordering.items' => 'உருப்படிகள், சரியான வரிசையில்',
			'banks.editor.ordering.addItem' => 'உருப்படியைச் சேர்',
			'banks.editor.ordering.help' => 'நீங்கள் எழுதும் வரிசையே விடை. மாணவர்களுக்கு இவை கலைத்துக் காட்டப்படும். வரிசையை மாற்ற பிடியை இழுக்கவும், அல்லது அம்புகளைப் பயன்படுத்தவும்.',
			'banks.editor.ordering.adjacent' => 'சரியான வரிசையில் உள்ள ஒவ்வொரு அடுத்தடுத்த ஜோடிக்கும் மதிப்பெண் கிடைக்கும், அதனால் தொடக்கத்தில் ஒரு தவறு நேர்ந்தாலும் இழப்பு குறைவு.',
			'banks.editor.ordering.perPosition' => 'சரியான இடத்தில் உள்ள ஒவ்வொரு உருப்படிக்கும் மதிப்பெண் கிடைக்கும்.',
			'banks.editor.ordering.allOrNothing' => 'முழு வரிசையும் சரியாக இருந்தால் மட்டுமே மதிப்பெண்.',
			'banks.editor.ordering.dontConvert' => 'மாற்ற வேண்டாம்',
			'banks.editor.ordering.convert' => 'MCQ ஆக மாற்று',
			'banks.editor.ordering.drag' => 'வரிசையை மாற்ற இழுக்கவும்',
			'banks.editor.ordering.item' => ({required Object n}) => 'உருப்படி ${n}',
			'banks.editor.ordering.moveUp' => ({required Object n}) => 'உருப்படி ${n}-ஐ மேலே நகர்த்து',
			'banks.editor.ordering.moveDown' => ({required Object n}) => 'உருப்படி ${n}-ஐ கீழே நகர்த்து',
			'banks.editor.ordering.remove' => ({required Object n}) => 'உருப்படி ${n}-ஐ நீக்கு',
			'banks.editor.ordering.needThree' => 'நான்கு வெவ்வேறு வரிசைகளை உருவாக்க MCQ-க்கு குறைந்தது 3 உருப்படிகள் தேவை.',
			'banks.editor.ordering.fillAll' => 'நான்கு வரிசைகளையும் காண ஒவ்வொரு உருப்படியையும் நிரப்பவும்.',
			'banks.editor.ordering.savedNote' => 'சேமிக்கும்போது இந்த வங்கியில் தனி MCQ ஆகச் சேமிக்கப்படும். சரியான வரிசை பச்சை நிறத்தில் உள்ளது.',
			'banks.editor.ordering.needTwo' => 'குறைந்தது 2 உருப்படிகளைச் சேர்க்கவும்.',
			_ => null,
		} ?? switch (path) {
			'banks.editor.ordering.convertNeed' => 'MCQ-க்கு குறைந்தது 3 உருப்படிகள் தேவை.',
			'banks.editor.points.title' => 'மதிப்பீட்டுப் புள்ளிகள்',
			'banks.editor.points.help' => 'முழுமையான விடையில் கூற வேண்டியவை, ஒவ்வொன்றுக்கும் மதிப்பெண்.',
			'banks.editor.points.placeholder' => 'அம்மீட்டர் தொடரிணைப்பில்',
			'banks.editor.points.remove' => ({required Object n}) => 'மதிப்பீட்டுப் புள்ளி ${n}-ஐ நீக்கு',
			'banks.editor.points.add' => 'மதிப்பீட்டுப் புள்ளியைச் சேர்',
			'banks.editor.points.sum' => ({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'புள்ளிகளின் கூட்டல் ${total} மதிப்பெண்ணில் ${sum}.', other: 'புள்ளிகளின் கூட்டல் ${total} மதிப்பெண்ணில் ${sum}.', ), 
			'banks.editor.shell.edit' => ({required Object kind}) => 'திருத்து · ${kind}',
			'banks.editor.shell.create' => ({required Object kind}) => 'புதியது · ${kind}',
			'banks.editor.shell.partOf' => ({required Object bank, required Object group}) => '${bank}-இல் ${group}',
			'banks.editor.shell.loading' => 'வினா ஏற்றப்படுகிறது…',
			'banks.editor.shell.save' => 'வினாவைச் சேமி',
			'banks.editor.shell.variables' => 'மாறிகள்',
			'banks.editor.shell.variablesNote' => 'இவற்றை Zuro வடிவங்களுக்கு இடையே மாற்றும். இவற்றின் பெயர்களை சுருள் அடைப்புக்குறிக்குள் உள்ளபடியே வைக்கவும்.',
			'banks.editor.shell.marks' => 'மதிப்பெண்',
			'banks.editor.shell.difficulty' => 'கடினநிலை',
			'banks.editor.trueFalse.statement' => 'கூற்று',
			'banks.editor.trueFalse.hint' => 'ஒளி காற்றைவிட கண்ணாடியில் வேகமாகப் பயணிக்கிறது.',
			'banks.editor.trueFalse.isLabel' => 'கூற்று',
			'banks.editor.trueFalse.trueLabel' => 'சரி',
			'banks.editor.trueFalse.falseLabel' => 'தவறு',
			'banks.editor.trueFalse.help' => 'இரண்டு விருப்பங்கள் கொண்ட MCQ ஆகச் சேமிக்கப்படும், எனவே MCQ போலவே அச்சிடப்பட்டு மதிப்பிடப்படும்.',
			'banks.editor.trueFalse.write' => 'கூற்றை எழுதவும்.',
			'banks.editor.working.title' => 'மாணவரின் செய்முறை',
			'banks.editor.working.help' => 'மாணவர்கள் தங்கள் முறையின் புகைப்படம் அல்லது PDF-ஐப் பதிவேற்றச் சொல்லுங்கள். தானாக மதிப்பிடப்படும் விடைக்கு இது பாதிப்பில்லை.',
			'banks.editor.working.notNeeded' => 'தேவையில்லை',
			'banks.editor.working.optionalLabel' => 'விருப்பம்',
			'banks.editor.working.requiredLabel' => 'கட்டாயம்',
			'banks.editor.working.marksFor' => 'செய்முறைக்கான மதிப்பெண்',
			'banks.editor.working.ofPoints' => ({required Object points}) => '${points}-இல்',
			'banks.editor.working.files' => 'படங்கள் அல்லது PDF · அதிகபட்சம் 3 கோப்புகள் · செய்முறையை நீங்கள் மதிப்பிடுவீர்கள்',
			'banks.editor.written.hint' => 'ஓம் விதியைக் கூறி, அதைச் சரிபார்க்கும் ஒரு சோதனையை விவரிக்கவும்.',
			'banks.editor.written.essayHint' => 'வீட்டு மின்சுற்றை ஃப்யூஸ் எவ்வாறு பாதுகாக்கிறது என்பதை விளக்கவும்.',
			'banks.editor.written.fewest' => 'குறைந்தபட்ச சொற்கள்',
			'banks.editor.written.most' => 'அதிகபட்ச சொற்கள்',
			'banks.editor.written.linesHelp' => 'வினாத்தாளில் ஒவ்வொரு 12 சொற்களுக்கும் ஒரு வரி விடப்படும்.',
			'banks.editor.written.strong' => 'ஒரு சிறந்த விடையில் என்ன இருக்க வேண்டும்',
			'banks.editor.written.ideal' => 'மாதிரி விடை',
			'banks.editor.written.essayIdealHint' => 'மின்னோட்டம் மிக அதிகமானால் ஃப்யூஸ் உருகி, கம்பிகள் சூடாவதற்கு முன் சுற்றைத் துண்டிக்கிறது…',
			'banks.editor.written.idealHint' => 'ஒரு கடத்தியின் வழியே செல்லும் மின்னோட்டம் அதன் முனைகளுக்கிடையிலான மின்னழுத்த வேறுபாட்டுக்கு நேர்விகிதத்தில் இருக்கும்…',
			'banks.editor.written.sayStrong' => 'ஒரு சிறந்த விடையில் என்ன இருக்க வேண்டும் என்று கூறவும்.',
			'banks.editor.written.writeIdeal' => 'மாதிரி விடையை எழுதவும்.',
			'banks.editor.written.wholeNumber' => 'முழு எண்ணைப் பயன்படுத்தவும்.',
			'banks.editor.written.atLeastFewest' => 'குறைந்தபட்சத்துக்குக் குறையாமல்.',
			'banks.errors.loadBanks' => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.loadQuestions' => 'இந்த வங்கியின் வினாக்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.loadQuestion' => 'வினாவை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.saveBank' => 'வங்கியைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.deleteBank' => ({required Object name}) => '${name}-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.deleteQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வினாவை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.', other: 'வினாக்களை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.', ), 
			'banks.errors.moveQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வினாவை நகர்த்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.', other: 'வினாக்களை நகர்த்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.', ), 
			'banks.errors.addToPaper' => ({required Object paper}) => '${paper}-இல் சேர்க்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.duplicate' => 'வினாவை நகலெடுக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.makeMcqReason' => ({required Object reason}) => 'MCQ-ஐ உருவாக்க முடியவில்லை: ${reason}',
			'banks.errors.makeMcq' => 'MCQ-ஐ உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.removeMcq' => 'MCQ-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.saveQuestion' => 'வினாவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.saveGroup' => 'குழுவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.reorderParts' => 'பகுதிகளின் வரிசையை மாற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.errors.takePartOut' => 'பகுதியை வெளியே எடுக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.',
			'banks.labels.sort.newest' => 'புதியவை முதலில்',
			'banks.labels.sort.hardest' => 'கடினமானவை முதலில்',
			'banks.labels.sort.mostMarks' => 'அதிக மதிப்பெண் முதலில்',
			'banks.labels.sort.byType' => 'வகைவாரியாக',
			'banks.labels.difficulty.easy' => 'எளிது',
			'banks.labels.difficulty.medium' => 'நடுத்தரம்',
			'banks.labels.difficulty.hard' => 'கடினம்',
			'banks.labels.essay' => 'கட்டுரை',
			'banks.list.ariaBanks' => 'வினா வங்கிகள்',
			'banks.list.noMatch' => 'இந்தத் தேடலுக்குப் பொருந்தும் வங்கி இல்லை.',
			'banks.list.count' => ({required Object count}) => '${count} வினா',
			'banks.list.countOf' => ({required Object count, required Object hits}) => '${count}-இல் ${hits} வினா',
			'banks.list.tileLabel' => ({required Object name, required Object count}) => '${name}, ${count}',
			'banks.more.passage' => 'பத்தி',
			'banks.more.passageEmpty' => 'ஒருமுறை அச்சிடப்படும், பின்னர் பகுதிகள் ஒரே எண்ணின் கீழ்.',
			'banks.more.passageParts' => ({required Object parts}) => 'ஒருமுறை அச்சிடப்படும், பின்னர் பகுதிகள் ${parts} என ஒரே எண்ணின் கீழ்.',
			'banks.more.marks' => 'மதிப்பெண்',
			'banks.more.marksEmpty' => 'பகுதிகளின் மதிப்பெண்களின் கூட்டல்.',
			'banks.more.marksSum' => ({required Object sum, required Object total}) => '${sum} = ${total}, பகுதிகளின் மதிப்பெண்களின் கூட்டல்.',
			'banks.more.variables' => 'மாறிகள்',
			'banks.more.howVariants' => 'வடிவங்கள் எப்படி வேலை செய்கின்றன',
			'banks.more.howVariantsBody' => 'Zuro நீல நிற மதிப்புகளை மட்டும் மாற்றி புதிய விடையைக் கணக்கிடுகிறது, எனவே முறை அப்படியே இருக்கும்.',
			'banks.more.markingPoints' => 'மதிப்பீட்டுப் புள்ளிகள்',
			'banks.more.noMarkingPoints' => 'இன்னும் மதிப்பீட்டுப் புள்ளிகள் இல்லை. திருத்து மூலம் சேர்க்கவும்.',
			'banks.more.idealAnswer' => 'மாதிரி விடை',
			'banks.more.notWritten' => 'இன்னும் எழுதப்படவில்லை.',
			'banks.more.answer' => 'விடை',
			'banks.more.noAnswer' => 'விடை அமைக்கப்படவில்லை.',
			'banks.more.variants' => 'வடிவங்கள்',
			'banks.more.reshuffle' => 'Zuro விருப்பங்களின் வரிசையை மாற்றுகிறது, அதனால் அருகில் அமர்ந்தவர்களின் விடைகள் ஒரே மாதிரி இருக்காது.',
			'banks.more.noTags' => 'இன்னும் குறிச்சொற்கள் இல்லை.',
			'banks.more.blanks' => 'கோடிட்ட இடங்கள்',
			'banks.more.kindNumber' => 'எண்',
			'banks.more.kindNumberTol' => ({required Object tol}) => 'எண் · ± ${tol}',
			'banks.more.kindTextCase' => 'உரை · பெரிய/சிறிய எழுத்து வேறுபாடு உண்டு',
			'banks.more.kindTextNoCase' => 'உரை · பெரிய/சிறிய எழுத்து வேறுபாடு இல்லை',
			'banks.more.marking' => 'மதிப்பீடு',
			'banks.more.blanksMarking' => 'மதிப்பெண்கள் எல்லா இடங்களுக்கும் சமமாகப் பிரிக்கப்படும். விடைகளின் முன்பின் இடைவெளி நீக்கப்பட்டு, எழுத்து வேறுபாடு பார்க்காமல் பொருத்தப்படும்.',
			'banks.more.loadFailed' => 'மாறிகளை ஏற்ற முடியவில்லை.',
			'banks.more.loadingVars' => 'மாறிகள் ஏற்றப்படுகின்றன…',
			'banks.more.noVariables' => 'மாறிகள் இல்லை.',
			'banks.moreHow.howMarked' => 'மதிப்பீடு எப்படி நடக்கிறது',
			'banks.moreHow.matchMany' => 'ஒவ்வொரு வரிசையும் பல உருப்படிகளுடன் பொருந்தலாம்.',
			'banks.moreHow.matchOne' => 'பட்டியல் II-இன் ஒவ்வொரு உருப்படியும் ஒருமுறை மட்டுமே பயன்படும்.',
			'banks.moreHow.onPaper' => 'வினாத்தாளில்',
			'banks.moreHow.printedTable' => 'பட்டியல் I / பட்டியல் II அட்டவணையாக அச்சிடப்படும்.',
			'banks.moreHow.printedGrid' => 'பட்டியல் I / பட்டியல் II அட்டவணையாக, குறியிட கட்டங்களுடன் அச்சிடப்படும்.',
			'banks.moreHow.perPosition' => 'இடத்துக்கு: ஒவ்வொரு உருப்படியும் சரியான இடத்தில் இருந்தால் அதற்கான மதிப்பெண் கிடைக்கும்.',
			'banks.moreHow.allOrNothing' => 'முழுமை அல்லது பூஜ்யம்: முழு வரிசையும் சரியாக இருந்தால்தான் மதிப்பெண் கிடைக்கும்.',
			'banks.moreHow.adjacent' => 'அடுத்தடுத்த ஜோடிகள்: சரியான வரிசையில் உள்ள ஒவ்வொரு ஜோடிக்கும் மதிப்பெண் கிடைக்கும், அதனால் தொடக்கத்தில் ஒரு தவறு நேர்ந்தாலும் எல்லாம் போகாது.',
			'banks.moreHow.examStyle' => 'தேர்வு பாணி',
			'banks.moreHow.examStyleBody' => 'MCQ ஆக மாற்று என்றால் தேர்ந்தெடுக்க நான்கு வரிசைகள் உருவாகும்.',
			'banks.page.overline' => 'வினா வங்கிகள்',
			'banks.page.title' => 'நீங்கள் அமைத்த ஒவ்வொரு வினாவும்',
			'banks.page.banks' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${count} வங்கி', other: '${count} வங்கிகள்', ), 
			'banks.page.questions' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${count} வினா', other: '${count} வினாக்கள்', ), 
			'banks.page.searchHint' => 'வங்கிகளையும் வினாக்களையும் தேடுங்கள்',
			'banks.page.newBank' => 'புதிய வங்கி',
			'banks.page.loading' => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…',
			'banks.page.emptyTitle' => 'இன்னும் வினா வங்கி எதுவும் இல்லை',
			'banks.page.emptyBody' => 'ஒரு வங்கியில் ஓம் விதி போன்ற ஒரு தலைப்பின் வினாக்கள் இருக்கும். ஒன்றை உருவாக்கி, பின்னர் வகைவாரியாக வினாக்களைச் சேர்க்கவும்.',
			'banks.scoring.name.perPair' => 'ஜோடிக்கு',
			'banks.scoring.name.perRow' => 'வரிசைக்கு',
			'banks.scoring.name.adjacentPairs' => 'அடுத்தடுத்த ஜோடிகள்',
			'banks.scoring.name.perPosition' => 'இடத்துக்கு',
			'banks.scoring.name.allOrNothing' => 'முழுமை அல்லது பூஜ்யம்',
			'banks.scoring.matchRule.perPair' => 'ஒவ்வொரு சரியான ஜோடிக்கும் அதற்குரிய மதிப்பெண் கிடைக்கும்.',
			'banks.scoring.matchRule.perRow' => 'ஒரு வரிசையின் ஒவ்வொரு பொருத்தமும் சரியாக இருந்தால்தான் அதற்கான மதிப்பெண் கிடைக்கும்.',
			'banks.scoring.matchRule.allOrNothing' => 'எல்லாப் பொருத்தங்களும் சரியாக இருந்தால்தான் மதிப்பெண் கிடைக்கும்.',
			'banks.stats.questions' => 'வினாக்கள்',
			'banks.stats.totalMarks' => 'மொத்த மதிப்பெண்',
			'banks.stats.about' => ({required Object value}) => 'ஒரு வினாவுக்கு சுமார் ${value} மதிப்பெண்',
			'banks.stats.difficulty' => 'கடினநிலை',
			'banks.stats.tip' => 'ஏதேனும் ஒரு வினாவைத் தேர்ந்தெடுங்கள். அதன் புதிய வடிவங்களை உருவாக்கலாம், அல்லது நீண்ட எழுத்து வினாவைப் பகுதிகளாகப் பிரிக்கலாம்.',
			'banks.tags.label' => 'குறிச்சொற்கள்',
			'banks.tags.tooMany' => ({required Object max}) => 'அதிகபட்சம் ${max} குறிச்சொற்களைச் சேர்க்கலாம்.',
			'banks.tags.typeOne' => 'குறிச்சொல்லை எழுதி Enter அழுத்தவும்',
			'banks.tags.another' => 'இன்னொன்றைச் சேர்க்கவும்',
			'banks.tags.upTo' => ({required Object max}) => 'அதிகபட்சம் ${max} குறிச்சொற்கள்.',
			'banks.tags.bankHelp' => 'அதிகபட்சம் 5 குறிச்சொற்கள். இவை பின்னர் வினாக்களைக் கண்டுபிடிக்க உங்களுக்கும் Zuro-வுக்கும் உதவும்.',
			'banks.tags.editorHelp' => 'குறிச்சொற்கள் பின்னர் வினாக்களைக் கண்டுபிடிக்க உங்களுக்கும் Zuro-வுக்கும் உதவும்.',
			'banks.tags.fewer' => ({required Object what}) => '${what} குறை',
			'banks.tags.more' => ({required Object what}) => '${what} கூட்டு',
			'banks.tags.marksNoun' => 'மதிப்பெண்',
			'banks.tags.methodNoun' => 'முறை மதிப்பெண்',
			'banks.toasts.created' => ({required Object name}) => '${name} உருவாக்கப்பட்டது',
			'banks.toasts.saved' => 'வங்கி சேமிக்கப்பட்டது',
			'banks.toasts.deleted' => ({required Object name}) => '${name} நீக்கப்பட்டது',
			'banks.toasts.questionUpdated' => 'வினா புதுப்பிக்கப்பட்டது',
			'banks.toasts.kindSaved' => ({required Object kind}) => '${kind} சேமிக்கப்பட்டது',
			'banks.toasts.kindSavedTo' => ({required Object kind, required Object bank}) => '${kind} ${bank}-இல் சேமிக்கப்பட்டது',
			'banks.toasts.groupSaved' => ({required Object bank}) => 'வினாக் குழு ${bank}-இல் சேமிக்கப்பட்டது',
			'banks.toasts.groupUpdated' => 'வினாக் குழு புதுப்பிக்கப்பட்டது',
			'banks.toasts.mcqMade' => ({required Object bank}) => '${bank}-இல் MCQ உருவாக்கப்பட்டது',
			'banks.toasts.theBank' => 'வங்கி',
			'banks.toasts.then' => ({required Object first, required Object second}) => '${first}. ${second}',
			'banks.toasts.questionsDeleted' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வினா நீக்கப்பட்டது', other: '${n} வினாக்கள் நீக்கப்பட்டன', ), 
			'banks.toasts.moved' => ({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${bank}-க்கு நகர்த்தப்பட்டது', other: '${n} வினாக்கள் ${bank}-க்கு நகர்த்தப்பட்டன', ), 
			'banks.toasts.thePaper' => 'வினாத்தாள்',
			'banks.toasts.alreadyIn' => ({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'ஏற்கெனவே ${paper}-இல் உள்ளது', other: 'இவை அனைத்தும் ஏற்கெனவே ${paper}-இல் உள்ளன', ), 
			'banks.toasts.added' => ({required Object paper}) => '${paper}-இல் சேர்க்கப்பட்டது',
			'banks.toasts.addedSome' => ({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${paper}-இல் ${added} சேர்க்கப்பட்டன. ${n} ஏற்கெனவே இருந்தது.', other: '${paper}-இல் ${added} சேர்க்கப்பட்டன. ${n} ஏற்கெனவே இருந்தன.', ), 
			'banks.toasts.duplicated' => 'வினா நகலெடுக்கப்பட்டது',
			'banks.types.long.mcq' => 'பலவுள் தெரிக',
			'banks.types.long.msq' => 'பொருந்துவன அனைத்தையும் தேர்க',
			'banks.types.long.nat' => 'எண் விடை',
			'banks.types.long.subjective' => 'எழுத்து விடை',
			'banks.types.long.fillBlank' => 'கோடிட்ட இடங்களை நிரப்புக',
			'banks.types.long.match' => 'பொருத்துக',
			'banks.types.long.ordering' => 'வரிசைப்படுத்துக',
			'banks.types.long.group' => 'வினாக் குழு',
			'banks.types.short.mcq' => 'MCQ',
			'banks.types.short.msq' => 'MSQ',
			'banks.types.short.nat' => 'எண்',
			'banks.types.short.subjective' => 'எழுத்து',
			'banks.types.short.fillBlank' => 'கோடிட்ட இடம்',
			'banks.types.short.match' => 'பொருத்துக',
			'banks.types.short.ordering' => 'வரிசை',
			'banks.types.short.group' => 'குழு',
			'banks.types.all' => 'அனைத்தும்',
			'banks.types.groups' => 'குழுக்கள்',
			'banks.types.kind.trueFalse' => 'சரியா தவறா',
			'banks.types.kind.assertionReason' => 'கூற்றும் காரணமும்',
			'banks.types.kind.essay' => 'கட்டுரை அல்லது நீண்ட விடை',
			'banks.zuro.original' => 'மூலம்',
			'banks.zuro.makingVariants' => 'Zuro புதிய வடிவங்களை உருவாக்குகிறது',
			'banks.zuro.splitting' => 'Zuro வினாவைப் பகுதிகளாகப் பிரிக்கிறது',
			'banks.zuro.whenVariables' => 'இணைக்கப்பட்டதும், Zuro நீல நிற மதிப்புகளை மட்டும் மாற்றி ஒவ்வொரு புதிய விடையையும் கணக்கிடும். எந்த வடிவங்களை வைத்துக்கொள்வது என்பதை நீங்கள் தேர்வு செய்வீர்கள்.',
			'banks.zuro.whenOptions' => 'இணைக்கப்பட்டதும், Zuro விருப்பங்களின் வரிசையை மாற்றும், விடையும் அவற்றோடு நகரும். எந்த வடிவங்களை வைத்துக்கொள்வது என்பதை நீங்கள் தேர்வு செய்வீர்கள்.',
			'banks.zuro.whenSplit' => 'இணைக்கப்பட்டதும், Zuro இதை ஒவ்வொன்றுக்கும் மதிப்பெண்களுடன் பகுதிகளாகப் பிரித்து, நீங்கள் வைத்துக்கொள்பவற்றை மூல வினாவின் கீழ் சேமிக்கும்.',
			'banks.zuro.saveVariants' => 'வடிவங்களைச் சேமி',
			'banks.zuro.saveNew' => 'புதிய வினாக்களாகச் சேமி',
			'classes.assignment.chip.missing' => 'தவறியது',
			'classes.assignment.chip.notIn' => 'இல்லை',
			'classes.assignment.chip.toMark' => 'மதிப்பிட வேண்டும்',
			'classes.assignment.chip.handedIn' => 'சமர்ப்பித்தார்',
			'classes.assignment.chip.handedInLate' => 'தாமதமாகச் சமர்ப்பித்தார்',
			'classes.assignment.chip.notHandedIn' => 'இன்னும் சமர்ப்பிக்கவில்லை',
			'classes.assignment.chip.scoreOf' => ({required Object points, required Object score}) => '${points}-இல் ${score}',
			'classes.assignment.chip.released' => 'வெளியிடப்பட்டது',
			'classes.assignment.chip.reminded' => 'நினைவூட்டப்பட்டது',
			'classes.assignment.chip.openAnswers' => ({required Object tip}) => '${tip}. அவர்களின் பதில்களைத் திறக்கவும்',
			'classes.assignment.detail.tryAgain' => 'மீண்டும் முயல்',
			'classes.assignment.detail.openName' => 'அவர்களின் பதில்களைப் பார்க்கவும் குறிப்பு எழுதவும் ஒரு பெயரைத் திறக்கவும்.',
			'classes.assignment.detail.noStudents' => ({required Object name}) => '${name} வகுப்பில் இன்னும் மாணவர்கள் இல்லை.',
			'classes.assignment.detail.remind' => ({required Object n}) => 'சமர்ப்பிக்காத ${n} பேருக்கு நினைவூட்டு',
			'classes.assignment.detail.reminding' => 'நினைவூட்டுகிறது…',
			'classes.assignment.detail.release' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மதிப்பெண்ணை வெளியிடு', other: '${n} மதிப்பெண்களை வெளியிடு', ), 
			'classes.assignment.detail.releasing' => 'வெளியிடுகிறது…',
			'classes.assignment.detail.noNewMarks' => 'வெளியிட புதிய மதிப்பெண்கள் இல்லை',
			'classes.assignment.detail.releasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவருக்கு மதிப்பெண்கள் வெளியிடப்பட்டன', other: '${n} மாணவர்களுக்கு மதிப்பெண்கள் வெளியிடப்பட்டன', ), 
			'classes.assignment.detail.marksReleasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவருக்கு மதிப்பெண்கள் வெளியிடப்பட்டுள்ளன', other: '${n} மாணவர்களுக்கு மதிப்பெண்கள் வெளியிடப்பட்டுள்ளன', ), 
			'classes.assignment.detail.review' => 'மதிப்பெண்களை மதிப்பாய்வு செய்',
			'classes.assignment.detail.delete' => 'அசைன்மென்ட்டை நீக்கு',
			'classes.assignment.detail.options' => 'அசைன்மென்ட் விருப்பங்கள்',
			'classes.assignment.detail.deleted' => ({required Object title}) => '${title} நீக்கப்பட்டது',
			'classes.assignment.draft.asSet' => 'அமைத்தபடி',
			'classes.assignment.draft.assigned' => ({required Object name, required Object date}) => '${name} வகுப்புக்கு வழங்கப்பட்டது, கடைசி தேதி ${date}',
			'classes.assignment.draft.deleted' => 'வரைவு நீக்கப்பட்டது',
			'classes.assignment.draft.hint' => ({required Object name}) => 'இன்னும் வழங்கப்படவில்லை. ${name} வகுப்புக்கு அனுப்ப கடைசி தேதியைத் தேர்ந்தெடுங்கள்.',
			'classes.assignment.draft.assign' => ({required Object name}) => '${name} வகுப்புக்கு வழங்கு',
			'classes.assignment.draft.assigning' => 'வழங்குகிறது…',
			'classes.assignment.draft.delete' => 'வரைவை நீக்கு',
			'classes.assignment.draft.options' => 'வரைவு விருப்பங்கள்',
			'classes.assignments.loading' => 'அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…',
			'classes.assignments.noneTitle' => 'இன்னும் அசைன்மென்ட்கள் இல்லை',
			'classes.assignments.noneBody' => 'ஒரு தாளிலிருந்தோ உங்கள் வினா வங்கிகளிலிருந்தோ பணியை வழங்குங்கள். சமர்ப்பிப்புகளும் மதிப்பெண்களும் இங்கே தெரியும்.',
			'classes.assignments.marksSaved' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${title}-இல் ${n} மதிப்பெண் சேமிக்கப்பட்டது', other: '${title}-இல் ${n} மதிப்பெண்கள் சேமிக்கப்பட்டன', ), 
			'classes.assignments.rowLabel' => ({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}',
			'classes.assignments.open' => 'திற',
			'classes.assignments.close' => 'மூடு',
			'classes.assignments.draft' => 'வரைவு',
			'classes.assignments.nothingIn' => 'எதுவும் சமர்ப்பிக்கப்படவில்லை',
			'classes.assignments.released' => 'வெளியிடப்பட்டது',
			'classes.assignments.markWithZuro' => 'Zuro-வுடன் மதிப்பிடு',
			'classes.assignments.notAssigned' => 'இன்னும் வழங்கப்படவில்லை',
			'classes.assignments.handedIn' => ({required Object total, required Object count}) => '${total} பேரில் ${count} பேர் சமர்ப்பித்தனர்',
			'classes.assignments.late' => ({required Object n}) => '${n} தாமதம்',
			'classes.assignments.missing' => ({required Object n}) => '${n} தவறியவை',
			'classes.attendance.saved' => 'வருகைப் பதிவு சேமிக்கப்பட்டது',
			'classes.attendance.allMarked' => ({required Object total}) => 'அனைத்து ${total} பேரும் வருகை எனக் குறிக்கப்பட்டனர்',
			'classes.attendance.moreMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'இன்னும் ${n} மாணவர் வருகை எனக் குறிக்கப்பட்டார்', other: 'இன்னும் ${n} மாணவர்கள் வருகை எனக் குறிக்கப்பட்டனர்', ), 
			'classes.attendance.loading' => 'வருகைப் பதிவு ஏற்றப்படுகிறது…',
			'classes.attendance.allPresent' => 'அனைவரும் வருகை',
			'classes.attendance.saving' => 'சேமிக்கிறது…',
			'classes.attendance.byVoice' => 'குரலில் வருகை பதிவு',
			'classes.attendance.noneTitle' => 'இன்னும் மாணவர்கள் இல்லை',
			'classes.attendance.noneBody' => ({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர்ந்ததும் வருகைப் பதிவேடு நிரம்பும்.',
			'classes.attendance.voiceNote' => 'குரலில் வருகை பதிவு செய்ய Zuro தேவை; அது இன்னும் இணைக்கப்படவில்லை. இப்போதைக்குக் கீழே ஒவ்வொரு மாணவரையும் குறியுங்கள்.',
			'classes.attendance.voiceLink' => '‘Zuro-விடம் பேசுங்கள்’ என்பதைத் திறக்கவும்',
			'classes.attendance.cols.student' => 'மாணவர்',
			'classes.attendance.cols.session' => 'இந்த அமர்வு',
			'classes.attendance.cols.month' => 'இந்த மாதம்',
			'classes.attendance.cols.last5' => 'கடைசி 5',
			'classes.attendance.roll' => ({required Object rollNo}) => 'ரோல் ${rollNo}',
			'classes.attendance.lastDays' => ({required Object n, required Object words}) => 'கடைசி ${n}: ${words}',
			'classes.cards.noStudents' => 'இன்னும் மாணவர்கள் இல்லை',
			'classes.cards.allMarked' => 'அனைத்தும் மதிப்பிடப்பட்டன',
			'classes.cards.toMark' => ({required Object n}) => '${n} மதிப்பிட வேண்டும்',
			'classes.cards.nextDue' => ({required Object next}) => 'அடுத்த கடைசி தேதி ${next}',
			'classes.cards.newClass' => 'புதிய வகுப்பு',
			'classes.common.dismiss' => 'மூடு',
			'classes.common.joinCodeLabel' => ({required Object code}) => 'சேர்வதற்கான குறியீடு ${code}',
			'classes.common.joinCodeCopied' => 'சேர்வதற்கான குறியீடு நகலெடுக்கப்பட்டது',
			'classes.counts.student' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர்', other: '${n} மாணவர்கள்', ), 
			'classes.counts.answer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} பதில்', other: '${n} பதில்கள்', ), 
			'classes.counts.mark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மதிப்பெண்', other: '${n} மதிப்பெண்கள்', ), 
			'classes.counts.comment' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} கருத்து', other: '${n} கருத்துகள்', ), 
			'classes.counts.methodMark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} முறை மதிப்பெண்', other: '${n} முறை மதிப்பெண்கள்', ), 
			'classes.csv.toMark' => 'மதிப்பிட வேண்டும்',
			'classes.csv.missing' => 'சமர்ப்பிக்கவில்லை',
			'classes.csv.rollNo' => 'ரோல் எண்',
			'classes.csv.student' => 'மாணவர்',
			'classes.csv.average' => 'சராசரி (%)',
			'classes.csv.classAverage' => ({required Object unit}) => 'வகுப்பு சராசரி (${unit})',
			'classes.csv.unitMarks' => 'மதிப்பெண்',
			'classes.csv.columnMarks' => ({required Object title, required Object points}) => '${title} (${points} மதிப்பெண்)',
			'classes.errors.loadClasses' => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.archive' => ({required Object name}) => '${name} வகுப்பைக் காப்பகப்படுத்த முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.restore' => ({required Object name}) => '${name} வகுப்பைத் திரும்பக் கொண்டுவர முடியவில்லை. காப்பகப்படுத்திய வகுப்புகளிலிருந்து மீண்டும் முயலுங்கள்.',
			'classes.errors.delete' => ({required Object name}) => '${name} வகுப்பை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.deleteUnnamed' => 'வகுப்பை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadAssignment' => 'இந்த அசைன்மென்ட்டை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadAssignments' => 'அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.remind' => 'நினைவூட்டலை அனுப்ப முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.release' => 'மதிப்பெண்களை வெளியிட முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.assign' => 'இதை வழங்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.deleteAssignment' => 'அசைன்மென்ட்டை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.saveNote' => 'குறிப்பைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.saveAttendance' => 'வருகைப் பதிவைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadAttendance' => 'வருகைப் பதிவை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadDay' => 'இந்த நாளின் வருகைப் பதிவேட்டை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadAnswers' => 'பதில்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.saveMark' => 'மதிப்பெண்ணைச் சேமிக்க முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.errors.loadMarks' => 'மதிப்பெண்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.pasteLink' => 'இணைப்பை ஒட்டுங்கள்.',
			'classes.errors.fullLink' => 'https:// உடன் தொடங்கும் முழு இணைப்பை ஒட்டுங்கள்',
			'classes.errors.chooseFile' => 'ஒரு படத்தை (PNG, JPEG, WebP அல்லது HEIC) அல்லது PDF-ஐத் தேர்ந்தெடுங்கள்.',
			'classes.errors.tooBig' => 'அந்தக் கோப்பு 8 MB-ஐ விடப் பெரியது. சிறியதைத் தேர்ந்தெடுங்கள்.',
			'classes.errors.loadMaterials' => 'பாடப் பொருட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.addMaterial' => 'இதைச் சேர்க்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.uploadFile' => 'கோப்பைப் பதிவேற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.deleteMaterial' => ({required Object title}) => '${title}-ஐ நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadStream' => 'ஸ்ட்ரீமை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.unpin' => 'பதிவின் பின்னை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.pin' => 'பதிவைப் பின் செய்ய முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.deletePost' => 'பதிவை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.sendComment' => 'கருத்தை அனுப்ப முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.errors.deleteComment' => 'கருத்தை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.loadStudents' => 'மாணவர்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.errors.removeStudent' => 'மாணவரை நீக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.form.newTitle' => 'புதிய வகுப்பு',
			'classes.form.editTitle' => 'வகுப்பைத் திருத்து',
			'classes.form.readyBody' => ({required Object name}) => '${name} தயார். மாணவர்கள் இந்தக் குறியீட்டால் சேர்வார்கள்.',
			'classes.form.editBody' => 'பெயர், பாடம் அல்லது குறிச்சொற்களை மாற்றுங்கள்.',
			'classes.form.newBody' => 'ஆசிரியர் அறையில் நீங்கள் சொல்வது போலவே பெயரிடுங்கள்.',
			'classes.form.done' => 'முடிந்தது',
			'classes.form.cancel' => 'ரத்து செய்',
			'classes.form.saveChanges' => 'மாற்றங்களைச் சேமி',
			'classes.form.make' => 'வகுப்பை உருவாக்கு',
			'classes.form.saving' => 'சேமிக்கிறது…',
			'classes.form.making' => 'உருவாக்குகிறது…',
			'classes.form.nameRequired' => 'வகுப்புக்கு ஒரு பெயர் கொடுங்கள், எ.கா. 10 B.',
			'classes.form.nameTooLong' => 'பெயரை 120 எழுத்துகளுக்குள் வையுங்கள்.',
			'classes.form.saved' => ({required Object name}) => '${name} வகுப்பில் மாற்றங்கள் சேமிக்கப்பட்டன',
			'classes.form.saveFailed' => 'வகுப்பைச் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.form.makeFailed' => 'வகுப்பை உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.form.name' => 'பெயர்',
			'classes.form.subject' => 'பாடம்',
			'classes.form.subjectHint' => 'Physics',
			'classes.form.tags' => 'குறிச்சொற்கள்',
			'classes.form.tagHint' => 'குறிச்சொல்லைச் சேர்த்து Enter அழுத்துங்கள்',
			'classes.form.tagHelp' => 'குறிச்சொற்கள் வகுப்புகளைப் பிரித்தறிய உதவும்: பொதுத்தேர்வு, பிரிவு B.',
			'classes.format.relDay.today' => 'இன்று',
			'classes.format.relDay.tomorrow' => 'நாளை',
			'classes.format.relDay.yesterday' => 'நேற்று',
			'classes.format.due.none' => 'கடைசி தேதி இல்லை',
			'classes.format.due.today' => 'இன்று சமர்ப்பிக்க வேண்டும்',
			'classes.format.due.tomorrow' => 'நாளை சமர்ப்பிக்க வேண்டும்',
			'classes.format.due.inDays' => ({required Object days}) => '${days} நாட்களில் சமர்ப்பிக்க வேண்டும்',
			'classes.format.due.todayAt' => ({required Object time}) => 'இன்று ${time}-க்குள் சமர்ப்பிக்க வேண்டும்',
			'classes.format.due.tomorrowAt' => ({required Object time}) => 'நாளை ${time}-க்குள் சமர்ப்பிக்க வேண்டும்',
			'classes.format.due.on' => ({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்',
			'classes.format.due.closedYesterday' => 'நேற்று முடிந்தது',
			'classes.format.due.closed' => ({required Object date}) => '${date} அன்று முடிந்தது',
			'classes.format.ago.now' => 'இப்போதுதான்',
			'classes.format.ago.minutes' => ({required Object n}) => '${n} நிமிடங்களுக்கு முன்',
			'classes.format.ago.hours' => ({required Object n}) => '${n} மணி நேரத்துக்கு முன்',
			'classes.format.preset.tomorrow' => 'நாளை',
			'classes.format.preset.in3Days' => '3 நாட்களில்',
			'classes.format.preset.inAWeek' => 'ஒரு வாரத்தில்',
			'classes.format.todayAt' => ({required Object time}) => 'இன்று · ${time}',
			'classes.format.lateWork.accepted' => 'தாமதமாகச் சமர்ப்பிப்பதும் ஏற்கப்படும்',
			'classes.format.lateWork.until' => ({required Object date, required Object time}) => 'தாமதமான சமர்ப்பிப்பு ${date}, ${time} வரை ஏற்கப்படும்',
			'classes.header.edit' => 'வகுப்பைத் திருத்து',
			'classes.header.archive' => 'வகுப்பைக் காப்பகப்படுத்து',
			'classes.header.delete' => 'வகுப்பை நீக்கு',
			'classes.header.options' => 'வகுப்பு விருப்பங்கள்',
			'classes.header.invite' => 'மாணவர்களை அழையுங்கள்',
			'classes.header.newAssignment' => 'புதிய அசைன்மென்ட்',
			'classes.header.owner' => 'முதன்மை ஆசிரியர்',
			'classes.header.coTeacher' => 'இணை ஆசிரியர்',
			'classes.header.joinCode' => 'சேர்வதற்கான குறியீடு',
			'classes.header.taughtBy' => ({required Object names}) => 'கற்பிப்பவர்கள்: ${names}',
			'classes.header.tabs.stream' => 'ஸ்ட்ரீம்',
			'classes.header.tabs.assignments' => 'அசைன்மென்ட்கள்',
			'classes.header.tabs.students' => 'மாணவர்கள்',
			'classes.header.tabs.attendance' => 'வருகை',
			'classes.header.tabs.marks' => 'மதிப்பெண்கள்',
			'classes.header.tabs.materials' => 'பாடப் பொருட்கள்',
			'classes.invite.title' => 'மாணவர்களை அழையுங்கள்',
			'classes.invite.subtitle' => ({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர ஆப்பில் இந்தக் குறியீட்டை உள்ளிடுவார்கள்.',
			'classes.invite.done' => 'முடிந்தது',
			'classes.invite.copy' => 'குறியீட்டை நகலெடு',
			'classes.invite.copied' => 'நகலெடுக்கப்பட்டது',
			'classes.invite.newCode' => 'புதிய குறியீடு',
			'classes.invite.making' => 'உருவாக்குகிறது…',
			'classes.invite.newCodeMade' => 'புதிய குறியீடு உருவாக்கப்பட்டது. பழையது இனி வேலை செய்யாது.',
			'classes.invite.newCodeFailed' => 'புதிய குறியீட்டை உருவாக்க முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.invite.noteNew' => ({required Object name}) => 'புதிய குறியீடு வந்தால் பழையது வேலை செய்யாது. ${name} வகுப்பில் ஏற்கெனவே உள்ள மாணவர்கள் அப்படியே இருப்பார்கள்.',
			'classes.invite.noteFound' => 'இந்தக் குறியீட்டை "மாணவர்களை அழையுங்கள்" பகுதியில் மீண்டும் காணலாம்.',
			'classes.labels.attendance.present' => 'வருகை',
			'classes.labels.attendance.late' => 'தாமதம்',
			'classes.labels.attendance.absent' => 'வரவில்லை',
			'classes.labels.attendance.notMarked' => 'குறிக்கப்படவில்லை',
			'classes.labels.kind.practice' => 'பயிற்சி',
			'classes.labels.kind.worksheet' => 'பணித்தாள்',
			'classes.labels.kind.test' => 'தேர்வு',
			'classes.labels.kind.quiz' => 'வினாடி வினா',
			'classes.labels.kind.practiceSet' => 'பயிற்சித் தொகுப்பு',
			'classes.labels.group.toMark' => 'மதிப்பிட வேண்டியவை',
			'classes.labels.group.comingUp' => 'வரவிருப்பவை',
			'classes.labels.group.done' => 'முடிந்தவை',
			'classes.labels.group.drafts' => 'வரைவுகள்',
			'classes.labels.type.mcq' => 'MCQ',
			'classes.labels.type.msq' => 'MSQ',
			'classes.labels.type.nat' => 'எண் விடை',
			'classes.labels.type.subjective' => 'எழுத்து',
			'classes.labels.type.fillBlank' => 'கோடிட்ட இடங்களை நிரப்புக',
			'classes.labels.type.match' => 'பொருத்துக',
			'classes.labels.type.ordering' => 'வரிசைப்படுத்துக',
			'classes.labels.type.group' => 'வினாக் குழு',
			'classes.labels.preset.trueFalse' => 'சரியா தவறா',
			'classes.labels.preset.assertionReason' => 'கூற்று மற்றும் காரணம்',
			'classes.labels.preset.essay' => 'கட்டுரை',
			'classes.marking.answer.noAnswerWritten' => 'பதில் எழுதப்படவில்லை.',
			'classes.marking.answer.noAnswer' => 'பதில் இல்லை',
			'classes.marking.answer.tickRight' => 'சரி',
			'classes.marking.answer.tickWrong' => 'தவறு',
			'classes.marking.answer.key' => 'விடைக்குறிப்பு',
			'classes.marking.answer.keyLine' => ({required Object items}) => 'விடைக்குறிப்பு: ${items}',
			'classes.marking.answer.rightOrder' => 'சரியான வரிசை',
			'classes.marking.answer.rightOrderLine' => ({required Object items}) => 'சரியான வரிசை: ${items}',
			'classes.marking.answer.blank' => ({required Object id, required Object answer, required Object verdict}) => 'கோடிட்ட இடம் ${id}: ${answer}, ${verdict}',
			'classes.marking.answer.leftEmpty' => 'காலியாக விட்டது',
			'classes.marking.answer.empty' => 'காலி',
			'classes.marking.answer.notMatched' => 'பொருத்தவில்லை',
			'classes.marking.answer.shared' => 'ஒவ்வொரு பகுதிக்கும் பொதுவானது',
			'classes.marking.answer.working' => 'செய்முறை',
			'classes.marking.answer.workingMissing' => 'செய்முறை இல்லை',
			'classes.marking.answer.workingPhoto' => ({required Object name}) => 'செய்முறைப் புகைப்படம் ${name}',
			'classes.marking.answer.close' => 'மூடு',
			'classes.marking.answer.downloaded' => ({required Object name}) => '${name} பதிவிறக்கப்பட்டது',
			'classes.marking.answer.downloadFailed' => ({required Object name}) => '${name} பதிவிறக்க முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.marking.answer.download' => ({required Object name}) => '${name}-ஐப் பதிவிறக்கு',
			'classes.marking.card.marked' => 'மதிப்பிடப்பட்டது',
			'classes.marking.card.toMark' => 'மதிப்பிட வேண்டும்',
			'classes.marking.card.setMark' => 'சேமிக்க மதிப்பெண் அமையுங்கள்',
			'classes.marking.card.feedbackHint' => 'மாணவருக்கான கருத்து (விருப்பம்)',
			'classes.marking.card.saveChanges' => 'மாற்றங்களைச் சேமி',
			'classes.marking.card.saveMark' => 'மதிப்பெண்ணைச் சேமி',
			'classes.marking.card.saving' => 'சேமிக்கிறது…',
			'classes.marking.card.saved' => 'சேமிக்கப்பட்டது',
			'classes.marking.card.correct' => 'சரி',
			'classes.marking.card.partlyRight' => 'பகுதி சரி',
			'classes.marking.card.notCorrect' => 'சரியல்ல',
			'classes.marking.card.autoMarked' => 'தானாக மதிப்பிடப்பட்டது',
			'classes.marking.card.autoScore' => ({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${total}-இல் ${auto} தானாக மதிப்பிடப்பட்டது — முறை மதிப்பெண் உங்களுடையது', other: '${total}-இல் ${auto} தானாக மதிப்பிடப்பட்டது — ${n} முறை மதிப்பெண்கள் உங்களுடையவை', ), 
			'classes.marking.drawer.title' => 'Zuro-வுடன் மதிப்பிடு',
			'classes.marking.drawer.loading' => 'பதில்கள் ஏற்றப்படுகின்றன…',
			'classes.marking.drawer.noneTitle' => 'இன்னும் எதுவும் சமர்ப்பிக்கப்படவில்லை',
			'classes.marking.drawer.noneBody' => 'மாணவர்கள் சமர்ப்பிக்கும்போது பதில்கள் இங்கே தெரியும்.',
			'classes.marking.drawer.toMarkSubtitle' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${title} · ${n} பதிலை மதிப்பிட வேண்டும்', other: '${title} · ${n} பதில்களை மதிப்பிட வேண்டும்', ), 
			'classes.marking.drawer.markedOf' => ({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} பதிலில் ${done} மதிப்பிடப்பட்டது', other: '${n} பதில்களில் ${done} மதிப்பிடப்பட்டன', ), 
			'classes.marking.drawer.done' => 'முடிந்தது',
			'classes.marking.drawer.reviewLater' => 'பிறகு மதிப்பாய்வு செய்',
			'classes.marking.drawer.autoMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'பதில் தானாக மதிப்பிடப்படும். ஒவ்வொரு மாணவரின் செய்முறையையும் பார்த்து, முறை மதிப்பெண்ணைச் சேர்த்து, பிறகு சேமியுங்கள்.', other: 'பதில் தானாக மதிப்பிடப்படும். ஒவ்வொரு மாணவரின் செய்முறையையும் பார்த்து, ${n} முறை மதிப்பெண்களைச் சேர்த்து, பிறகு சேமியுங்கள்.', ), 
			'classes.marking.drawer.subjectiveNoPoints' => 'ஸ்டெப்பரால் ஒவ்வொரு மதிப்பெண்ணையும் அமைத்து, ஒரு வரி கருத்தைச் சேர்த்து, பிறகு சேமியுங்கள்.',
			'classes.marking.drawer.subjectivePoints' => 'ஒவ்வொரு பதிலும் பூர்த்தி செய்யும் மதிப்பீட்டுப் புள்ளிகளில் டிக் செய்யுங்கள். ஸ்டெப்பரால் மாற்றும் வரை மதிப்பெண் டிக்குகளைப் பின்பற்றும்.',
			'classes.marking.drawer.autoOnly' => ({required Object type}) => '${type} பதில்கள் மாணவர்கள் சமர்ப்பிக்கும்போதே தானாக மதிப்பிடப்படும்.',
			'classes.marking.drawer.noAnswers' => 'இந்தக் கேள்விக்கு இன்னும் பதில்கள் இல்லை.',
			'classes.marking.drawer.chipPending' => ({required Object type, required Object total, required Object pending}) => '${type} · ${total}-இல் ${pending} மதிப்பிட வேண்டும்',
			'classes.marking.drawer.chipDone' => ({required Object type}) => '${type} · அனைத்தும் மதிப்பிடப்பட்டன',
			'classes.marking.drawer.workingRequired' => 'செய்முறை தேவை',
			'classes.marking.drawer.workingOptional' => 'செய்முறை விருப்பம்',
			'classes.marking.drawer.markingPoints' => 'மதிப்பீட்டுப் புள்ளிகள்',
			'classes.marking.drawer.modelAnswer' => 'மாதிரி விடை',
			'classes.marking.handIn.handedInAt' => ({required Object date, required Object time}) => '${date}, ${time} அன்று சமர்ப்பித்தார்',
			'classes.marking.handIn.late' => 'தாமதம்',
			'classes.marking.handIn.noAnswers' => ({required Object name}) => '${name} இன்னும் பதில் அளிக்கவில்லை.',
			'classes.marking.handIn.theirAnswer' => 'அவர்களின் பதில்',
			'classes.marking.handIn.score' => ({required Object points, required Object score}) => '${points}-இல் ${score}',
			'classes.marking.handIn.scoreReleased' => ({required Object points, required Object score}) => '${points}-இல் ${score} · வெளியிடப்பட்டது',
			'classes.marking.handIn.close' => 'மூடு',
			'classes.marking.handIn.noteTitle' => 'மாணவருக்கான குறிப்பு',
			'classes.marking.handIn.noteReleased' => ({required Object name}) => 'மதிப்பெண்கள் வெளியிடப்பட்டுவிட்டன, எனவே ${name} இந்தக் குறிப்பை உடனே பார்ப்பார்.',
			'classes.marking.handIn.noteHeld' => ({required Object name}) => 'நீங்கள் மதிப்பெண்களை வெளியிடும்போது ${name} இந்தக் குறிப்பைப் பார்ப்பார்.',
			'classes.marking.handIn.noteHint' => 'எது நன்றாக இருந்தது, அடுத்து எதில் உழைக்க வேண்டும்',
			'classes.marking.handIn.saveNote' => 'குறிப்பைச் சேமி',
			'classes.marking.handIn.saving' => 'சேமிக்கிறது…',
			'classes.marking.handIn.saved' => 'சேமிக்கப்பட்டது',
			'classes.marks.exported' => ({required Object name}) => '${name} வகுப்பின் மதிப்பெண்கள் விரிதாளாக ஏற்றுமதி செய்யப்பட்டன',
			'classes.marks.exportFailed' => 'மதிப்பெண்களை ஏற்றுமதி செய்ய முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.marks.loading' => 'மதிப்பெண்கள் ஏற்றப்படுகின்றன…',
			'classes.marks.noneTitle' => 'இன்னும் மதிப்பெண்கள் இல்லை',
			'classes.marks.noStudentsBody' => ({required Object name}) => 'மாணவர்கள் ${name} வகுப்பில் சேர்ந்து பணியைச் சமர்ப்பித்ததும் மதிப்பெண்கள் இங்கே தெரியும்.',
			'classes.marks.noAssignmentsBody' => 'நீங்கள் அசைன்மென்ட் வழங்கி மாணவர்கள் சமர்ப்பித்ததும் மதிப்பெண்கள் இங்கே தெரியும்.',
			'classes.marks.percent' => 'சதவீதம்',
			'classes.marks.marks' => 'மதிப்பெண்',
			'classes.marks.export' => 'ஏற்றுமதி',
			'classes.marks.exporting' => 'ஏற்றுமதி செய்கிறது…',
			'classes.marks.exportDone' => 'ஏற்றுமதியானது',
			'classes.marks.legend' => 'நிற அளவு: வெளிர் என்றால் குறைவு, அடர் என்றால் அதிகம்',
			'classes.marks.low' => 'குறைவு',
			'classes.marks.high' => 'அதிகம்',
			'classes.marks.average' => 'சராசரி',
			'classes.marks.classAverage' => 'வகுப்பு சராசரி',
			'classes.marks.cell.toMark' => 'மதிப்பிட வேண்டும்',
			'classes.marks.cell.missing' => 'தவறவிட்டது',
			'classes.marks.cell.notIn' => 'இன்னும் இல்லை',
			'classes.marks.detail.score' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)',
			'classes.marks.detail.scoreLate' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), தாமதம்',
			'classes.marks.detail.toMark' => 'சமர்ப்பித்தது, மதிப்பிட வேண்டும்',
			'classes.marks.detail.missing' => 'தவறவிட்டது',
			'classes.marks.detail.notIn' => 'இன்னும் சமர்ப்பிக்கவில்லை',
			'classes.materials.deleteTitle' => ({required Object title}) => '${title}-ஐ நீக்கவா?',
			'classes.materials.deleteBody' => ({required Object name}) => '${name} வகுப்பின் மாணவர்கள் இதை இனி பாடப் பொருட்களில் பார்க்க மாட்டார்கள்.',
			'classes.materials.delete' => 'நீக்கு',
			'classes.materials.loading' => 'பாடப் பொருட்கள் ஏற்றப்படுகின்றன…',
			'classes.materials.noneTitle' => 'இன்னும் பாடப் பொருட்கள் இல்லை',
			'classes.materials.noneBody' => ({required Object name}) => 'குறிப்புகள், பணித்தாள்கள், வீடியோக்கள் அல்லது இணைப்புகளைச் சேர்க்கவும். ${name} வகுப்பின் மாணவர்கள் அவற்றைத் தங்கள் பாடப் பொருட்கள் தாவலில் காண்பார்கள்.',
			'classes.materials.add' => 'பொருளைச் சேர்',
			'classes.materials.seenIn' => 'மாணவர்கள் இவற்றைத் தங்கள் பாடப் பொருட்கள் தாவலில் பார்ப்பார்கள்.',
			'classes.materials.downloaded' => ({required Object file}) => '${file} பதிவிறக்கப்பட்டது',
			'classes.materials.downloadFailed' => 'பதிவிறக்க முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'classes.materials.openFailed' => 'அந்த இணைப்பைத் திறக்க முடியவில்லை.',
			'classes.materials.download' => ({required Object title}) => '${title}-ஐப் பதிவிறக்கு',
			'classes.materials.open' => ({required Object title}) => '${title}-ஐத் திற',
			'classes.materials.options' => ({required Object title}) => '${title}-க்கான விருப்பங்கள்',
			'classes.materials.pickTitle' => 'வகுப்புக்கான கோப்பைத் தேர்ந்தெடுங்கள்',
			'classes.materials.openFileFailed' => 'அந்தக் கோப்பைத் திறக்க முடியவில்லை. வேறொன்றை முயலுங்கள்.',
			'classes.materials.readFileFailed' => 'அந்தக் கோப்பைப் படிக்க முடியவில்லை. வேறொன்றை முயலுங்கள்.',
			_ => null,
		} ?? switch (path) {
			'classes.materials.titleRequired' => 'ஒரு தலைப்பு கொடுங்கள்.',
			'classes.materials.fileRequired' => 'பதிவேற்ற ஒரு கோப்பைத் தேர்ந்தெடுங்கள்.',
			'classes.materials.added' => ({required Object title}) => '${title} பாடப் பொருட்களில் சேர்க்கப்பட்டது',
			'classes.materials.tabLink' => 'இணைப்பு',
			'classes.materials.tabVideo' => 'வீடியோ',
			'classes.materials.tabFile' => 'கோப்பு',
			'classes.materials.title' => 'தலைப்பு',
			'classes.materials.titleHint' => 'எ.கா. Lens formula notes',
			'classes.materials.videoLink' => 'வீடியோ இணைப்பு',
			'classes.materials.chooseFile' => 'கோப்பைத் தேர்ந்தெடு',
			'classes.materials.chooseAnother' => 'வேறொன்றைத் தேர்ந்தெடு',
			'classes.materials.fileHelp' => 'ஒரு படம் அல்லது PDF, அதிகபட்சம் 8 MB.',
			'classes.materials.cancel' => 'ரத்து செய்',
			'classes.materials.addBtn' => 'சேர்',
			'classes.materials.uploading' => 'பதிவேற்றுகிறது…',
			'classes.materials.adding' => 'சேர்க்கிறது…',
			'classes.page.overline' => 'வகுப்புகள்',
			'classes.page.title' => 'உங்கள் வகுப்புகள்',
			'classes.page.loading' => 'உங்கள் வகுப்புகள் ஏற்றப்படுகின்றன…',
			'classes.page.archived' => ({required Object name}) => '${name} காப்பகப்படுத்தப்பட்டது',
			'classes.page.deleteTitle' => ({required Object name}) => '${name} வகுப்பை நீக்கவா?',
			'classes.page.deleteBody' => 'இது வகுப்பின் ஸ்ட்ரீம், அசைன்மென்ட்கள், மதிப்பெண்கள் அனைத்தையும் அதில் உள்ள எல்லோருக்கும் நீக்கிவிடும். இதைத் திரும்பப் பெற முடியாது. பதிவுகளை வைத்திருக்க, இதற்குப் பதிலாகக் காப்பகப்படுத்துங்கள்.',
			'classes.page.deleteConfirm' => 'வகுப்பை நீக்கு',
			'classes.page.deleted' => ({required Object name}) => '${name} நீக்கப்பட்டது',
			'classes.page.classWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வகுப்பு', other: 'வகுப்புகள்', ), 
			'classes.page.studentWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'மாணவர்', other: 'மாணவர்கள்', ), 
			'classes.page.toMarkWord' => 'மதிப்பிட வேண்டும்',
			'classes.page.noneTitle' => 'இன்னும் வகுப்புகள் இல்லை',
			'classes.page.noneBody' => 'உங்கள் முதல் வகுப்பை உருவாக்குங்கள்; பிறகு அதன் சேர்வதற்கான குறியீட்டைப் பகிருங்கள், மாணவர்கள் சேர்ந்துகொள்ளலாம்.',
			'classes.page.newClass' => 'புதிய வகுப்பு',
			'classes.post.pinToTop' => 'மேலே பின் செய்',
			'classes.post.unpin' => 'பின்னை நீக்கு',
			'classes.post.delete' => 'பதிவை நீக்கு',
			'classes.post.options' => 'பதிவு விருப்பங்கள்',
			'classes.post.pinned' => 'பின் செய்யப்பட்டது',
			'classes.post.deleted' => 'பதிவு நீக்கப்பட்டது',
			'classes.post.commentDeleted' => 'கருத்து நீக்கப்பட்டது',
			'classes.post.newAssignment' => 'புதிய அசைன்மென்ட்:',
			'classes.post.postedAgo' => ({required Object ago}) => '${ago} பதிவிடப்பட்டது',
			'classes.post.openIn' => ({required Object title}) => '${title} அசைன்மென்ட்களில் திறக்கவும்',
			'classes.post.comment' => 'கருத்து',
			'classes.post.hideComments' => 'கருத்துகளை மறை',
			'classes.post.writeComment' => 'கருத்தை எழுதுங்கள்',
			'classes.post.send' => 'அனுப்பு',
			'classes.post.sending' => 'அனுப்புகிறது…',
			'classes.post.deleteComment' => 'கருத்தை நீக்கு',
			'classes.stream.loading' => 'ஸ்ட்ரீம் ஏற்றப்படுகிறது…',
			'classes.stream.empty' => 'இன்னும் எதுவும் பதிவிடப்படவில்லை. வகுப்பைத் தொடங்க ஒரு குறிப்பைப் பகிருங்கள்.',
			'classes.stream.posted' => ({required Object name}) => '${name} வகுப்பில் பதிவிடப்பட்டது',
			'classes.stream.postFailed' => 'பதிவிட முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'classes.stream.titleHint' => 'தலைப்பு (விருப்பம்)',
			'classes.stream.bodyHint' => 'வகுப்புடன் ஏதாவது பகிருங்கள்',
			'classes.stream.attachHint' => 'இணைப்பின் பெயர், எ.கா. Unit test syllabus.pdf',
			'classes.stream.removeAttach' => 'இணைப்பின் பெயரை நீக்கு',
			'classes.stream.addAttach' => 'இணைப்பின் பெயரைச் சேர்',
			'classes.stream.dontPin' => 'பின் செய்யாதே',
			'classes.stream.pinnedToTop' => 'மேலே பின் செய்யப்பட்டது',
			'classes.stream.cancel' => 'ரத்து செய்',
			'classes.stream.post' => 'பதிவிடு',
			'classes.stream.posting' => 'பதிவிடுகிறது…',
			'classes.stream.comingUp' => 'வரவிருப்பவை',
			'classes.stream.loadDueFailed' => 'காத்திருக்கும் பணிகளை ஏற்ற முடியவில்லை.',
			'classes.stream.nothingDue' => 'எதுவும் நிலுவையில் இல்லை.',
			'classes.stream.noDate' => 'தேதி இல்லை',
			'classes.stream.joinCode' => 'சேர்வதற்கான குறியீடு',
			'classes.stream.copyCode' => 'குறியீட்டை நகலெடு',
			'classes.stream.teachers' => 'ஆசிரியர்கள்',
			'classes.stream.owner' => 'முதன்மை ஆசிரியர்',
			'classes.stream.coTeacher' => 'இணை ஆசிரியர்',
			'classes.students.removed' => ({required Object student, required Object name}) => '${student} ${name} வகுப்பிலிருந்து நீக்கப்பட்டார்',
			'classes.students.loading' => 'மாணவர்கள் ஏற்றப்படுகிறார்கள்…',
			'classes.students.noneTitle' => 'இன்னும் மாணவர்கள் இல்லை',
			'classes.students.noneBody' => ({required Object name}) => 'மாணவர்கள் Tarklo ஆப்பில் இந்தக் குறியீட்டால் ${name} வகுப்பில் சேர்வார்கள்.',
			'classes.students.searchHint' => 'மாணவர்களைத் தேடுங்கள்',
			'classes.students.noMatch' => ({required Object query}) => '“${query}” உடன் பொருந்தும் மாணவர்கள் இல்லை.',
			'classes.students.cols.roll' => 'ரோல்',
			'classes.students.cols.student' => 'மாணவர்',
			'classes.students.cols.average' => 'சராசரி',
			'classes.students.cols.onTime' => 'நேரத்தில்',
			'classes.students.cols.trend' => 'போக்கு',
			'classes.students.cols.flags' => 'எச்சரிக்கைகள்',
			'classes.students.cols.lastSeen' => 'கடைசியாகப் பார்த்தது',
			'classes.students.noMarks' => 'இன்னும் மதிப்பெண்கள் இல்லை',
			'classes.students.notYet' => 'இன்னும் இல்லை',
			'classes.students.report' => 'அறிக்கை',
			'classes.students.removeFromClass' => 'வகுப்பிலிருந்து நீக்கு',
			'classes.students.options' => ({required Object name}) => '${name}-க்கான விருப்பங்கள்',
			'classes.students.flagMissing' => 'சமர்ப்பிக்காதவை',
			'classes.students.flagLate' => 'தாமதம்',
			'classes.students.flagDropping' => 'சரிவு',
			'classes.students.trendLabel' => ({required Object values}) => 'போக்கு ${values}',
			'classes.typeMix.none' => 'வினாக்கள் இல்லை',
			'classes.typeMix.mcq' => ({required Object n}) => '${n} MCQ',
			'classes.typeMix.msq' => ({required Object n}) => '${n} MSQ',
			'classes.typeMix.nat' => ({required Object n}) => '${n} எண் விடை',
			'classes.typeMix.subjective' => ({required Object n}) => '${n} எழுத்து',
			'classes.typeMix.fillBlank' => ({required Object n}) => '${n} கோடிட்ட இடம்',
			'classes.typeMix.match' => ({required Object n}) => '${n} பொருத்துக',
			'classes.typeMix.ordering' => ({required Object n}) => '${n} வரிசை',
			'classes.typeMix.group' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} குழு', other: '${n} குழுக்கள்', ), 
			'classes.zuro.ready' => ({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர் ${title}-ஐச் சமர்ப்பிக்கவில்லை (${due}). அவருக்கு நினைவூட்டல் அனுப்பவா?', other: '${n} மாணவர்கள் ${title}-ஐச் சமர்ப்பிக்கவில்லை (${due}). அவர்களுக்கு நினைவூட்டல் அனுப்பவா?', ), 
			'classes.zuro.working' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவருக்கான நினைவூட்டலைத் தயாரிக்கிறேன்…', other: '${n} மாணவர்களுக்கான நினைவூட்டலைத் தயாரிக்கிறேன்…', ), 
			'classes.zuro.reminded' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவருக்கு நினைவூட்டப்பட்டது', other: '${n} மாணவர்களுக்கு நினைவூட்டப்பட்டது', ), 
			'classes.zuro.sendNudge' => 'நினைவூட்டு',
			'classes.zuro.notNow' => 'இப்போது வேண்டாம்',
			'classes.zuro.sendReminder' => 'அதற்குப் பதிலாக நினைவூட்டல் அனுப்பு',
			'classes.zuro.sending' => 'அனுப்புகிறது…',
			'doubts.common.draft' => 'Zuro-வைக் கொண்டு வரைவு செய்',
			'doubts.common.draftNotConnected' => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் இந்தப் பதிலை வரைய முடியாது. இப்போதைக்கு நீங்களே எழுதுங்கள்.',
			'doubts.common.sending' => 'அனுப்பப்படுகிறது…',
			'doubts.common.marking' => 'குறிக்கப்படுகிறது…',
			'doubts.common.cancel' => 'ரத்து செய்',
			'doubts.common.dismiss' => 'மூடு',
			'doubts.detail.opening' => 'உரையாடலைத் திறக்கிறது…',
			'doubts.detail.replyHint' => ({required Object name}) => '${name}-க்குப் பதில் எழுதுங்கள். அவர்கள் அதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்.',
			'doubts.detail.reply' => 'பதில் அனுப்பு',
			'doubts.detail.inClass' => 'வகுப்பில்',
			'doubts.detail.inClassNote' => ({required Object name}) => '‘வகுப்பில்’ என்பது, நீங்கள் இதை வகுப்பில் விளக்குவீர்கள் என்று ${name}-க்குத் தெரிவிக்கும்.',
			'doubts.detail.piloChat' => ({required Object name}) => 'Pilo உரையாடல் · ${name} பகிர்ந்தது',
			'doubts.detail.notShared' => ({required Object name}) => '${name} Pilo உரையாடலில் இருந்து கேட்டார், ஆனால் அதைப் பகிரவில்லை.',
			'doubts.detail.thread' => 'உரையாடல்',
			'doubts.detail.noReplies' => 'இன்னும் பதில்கள் இல்லை. முதல் பதில் உங்களுடையதாக இருக்கும்.',
			'doubts.detail.pilo' => 'PILO',
			'doubts.detail.piloHint' => ({required Object hint}) => 'PILO · குறிப்பு ${hint}',
			'doubts.detail.teacherTag' => ({required Object name}) => '${name} · ஆசிரியர்',
			'doubts.errors.load' => 'உங்கள் சந்தேகங்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'doubts.errors.detail' => 'இந்தச் சந்தேகத்தைத் திறக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'doubts.errors.send' => 'உங்கள் பதிலை அனுப்ப முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'doubts.errors.inClass' => 'இதை வகுப்புக்காகக் குறிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'doubts.format.about.minutes' => ({required Object n}) => 'சுமார் ${n} நிமிடம்',
			'doubts.format.about.hours' => ({required Object h}) => 'சுமார் ${h} மணி',
			'doubts.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்',
			'doubts.format.ago.now' => 'இப்போதுதான்',
			'doubts.format.ago.minutes' => ({required Object n}) => '${n} நிமிடங்களுக்கு முன்',
			'doubts.format.ago.hours' => ({required Object n}) => '${n} மணி நேரத்துக்கு முன்',
			'doubts.format.ago.today' => 'இன்று',
			'doubts.format.ago.tomorrow' => 'நாளை',
			'doubts.format.ago.yesterday' => 'நேற்று',
			'doubts.groups.title' => 'அவர்கள் எங்கே தடுமாறுகிறார்கள்',
			'doubts.groups.subtitle' => 'திறந்த சந்தேகங்கள், வகுப்பு மற்றும் கேள்வி வாரியாக',
			'doubts.groups.none' => 'இங்கே திறந்த சந்தேகங்கள் இல்லை. மாணவர்கள் கேட்கக் கேட்க, புதியவை வகுப்பு மற்றும் கேள்வி வாரியாக இங்கே சேரும்.',
			'doubts.groups.noQuestion' => 'அசைன்மென்ட் கேள்வியுடன் தொடர்பில்லாத சந்தேகங்கள்',
			'doubts.groups.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர்', other: '${n} மாணவர்கள்', ), 
			'doubts.groups.moreDoubts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '· ${n} சந்தேகம்', other: '· ${n} சந்தேகங்கள்', ), 
			'doubts.groups.practiceMany' => ({required Object n}) => 'இந்த ${n} பேருக்கு ஒரு பயிற்சித் தொகுப்பை உருவாக்கு',
			'doubts.groups.practiceOne' => ({required Object name}) => '${name}-க்கு ஒரு பயிற்சித் தொகுப்பை உருவாக்கு',
			'doubts.groups.replyMany' => ({required Object n}) => 'எல்லா ${n} பேருக்கும் பதில் அனுப்பு',
			'doubts.groups.replyOne' => ({required Object name}) => '${name}-க்குப் பதில் அனுப்பு',
			'doubts.groups.teachInClass' => 'வகுப்பில் கற்பிப்பேன்',
			'doubts.groups.showAll' => 'எல்லாச் சந்தேகங்களையும் காட்டு',
			'doubts.groups.showTheirs' => 'இவர்களின் சந்தேகங்களைக் காட்டு',
			'doubts.groups.inClassNote' => '‘வகுப்பில்’ எனக் குறித்தால், இந்தச் சந்தேகங்கள் வகுப்புக்காக வைக்கப்படும்; நீங்கள் அதை விளக்குவீர்கள் என்ற குறிப்பு ஒவ்வொரு மாணவருக்கும் செல்லும்.',
			'doubts.groups.practiceNotConnected' => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் பயிற்சித் தொகுப்பை உருவாக்க முடியாது. Zuro சேவை தொடங்கியதும் இது வேலை செய்யும்.',
			'doubts.inbox.title' => 'இன்பாக்ஸ்',
			'doubts.inbox.open' => 'திறந்தவை',
			'doubts.inbox.answered' => 'பதிலளிக்கப்பட்டவை',
			'doubts.inbox.answeredCount' => ({required Object n}) => 'பதிலளிக்கப்பட்டவை · ${n}',
			'doubts.inbox.emptyOpen' => 'இங்கே எதுவும் திறந்தில்லை.',
			'doubts.inbox.emptyAnswered' => 'இன்னும் பதிலளிக்கப்பட்ட சந்தேகங்கள் இல்லை. உங்கள் பதில்கள் இங்கே தெரியும்.',
			'doubts.inbox.showAll' => 'எல்லாச் சந்தேகங்களையும் காட்டு',
			'doubts.inbox.piloPrefix' => 'Pilo:',
			'doubts.inbox.openDoubt' => ({required Object name}) => '${name}-இன் சந்தேகத்தைத் திற',
			'doubts.inbox.closeDoubt' => ({required Object name}) => '${name}-இன் சந்தேகத்தை மூடு',
			'doubts.labels.theStudent' => 'மாணவர்',
			'doubts.labels.assignment' => 'அசைன்மென்ட்',
			'doubts.labels.noAssignment' => 'எந்த அசைன்மென்டிலும் இல்லை',
			'doubts.labels.namesAnd' => ({required Object names, required Object last}) => '${names} மற்றும் ${last}',
			'doubts.labels.namesMore' => ({required Object names, required Object n}) => '${names} மற்றும் மேலும் ${n} பேர்',
			'doubts.labels.kind.extension' => 'கூடுதல் நேரம் கேட்கிறார்',
			'doubts.labels.kind.markQuery' => 'மதிப்பெண் பற்றிக் கேட்கிறார்',
			'doubts.labels.status.answered' => 'பதிலளிக்கப்பட்டது',
			'doubts.labels.status.inClass' => 'வகுப்பில்',
			'doubts.labels.status.solved' => 'தீர்ந்தது',
			'doubts.labels.status.withdrawn' => 'திரும்பப் பெறப்பட்டது',
			'doubts.labels.status.open' => 'திறந்தது',
			'doubts.page.title' => 'சந்தேகங்கள்',
			'doubts.page.subtitle' => 'மாணவர்கள் கேட்டவை, எங்கே தடுமாறினார்கள் என்பதன்படி தொகுக்கப்பட்டு உங்களுக்கு வந்துள்ளன.',
			'doubts.page.allClasses' => 'எல்லா வகுப்புகளும்',
			'doubts.page.loading' => 'சந்தேகங்கள் ஏற்றப்படுகின்றன…',
			'doubts.page.emptyTitle' => 'இன்னும் வகுப்புகள் இல்லை',
			'doubts.page.emptyBody' => 'உங்கள் வகுப்பு மாணவர்கள் கேட்டதும் சந்தேகங்கள் இங்கே வரும். முதலில் ஒரு வகுப்பை உருவாக்குங்கள்.',
			'doubts.page.createClass' => 'வகுப்பை உருவாக்கு',
			'doubts.replyAll.title' => ({required Object names}) => '${names} ஆகியோருக்கு ஒரே பதில்',
			'doubts.replyAll.hint' => 'ஒரே பதிலை எழுதுங்கள். ஒவ்வொரு மாணவரும் அதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்.',
			'doubts.replyAll.sendOne' => 'அனுப்பு',
			'doubts.replyAll.sendMany' => ({required Object n}) => '${n} பேருக்கு அனுப்பு',
			'doubts.stats.notTracked' => 'இன்னும் கண்காணிக்கப்படவில்லை',
			'doubts.stats.settled' => 'இந்த வாரம் Pilo தானே தீர்த்த சந்தேகங்கள்',
			'doubts.stats.passedOn' => 'உங்களுக்கு வந்தவை, இன்னும் திறந்தவை',
			'doubts.stats.noReplies' => 'இன்னும் பதில்கள் இல்லை',
			'doubts.stats.median' => 'உங்கள் பதிலுக்கான நடுநிலை நேரம்',
			'doubts.summary.caughtUp' => 'எல்லாம் பார்த்தாயிற்று. மாணவர்களின் புதிய சந்தேகங்கள் இங்கே வரும்.',
			'doubts.summary.open' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} திறந்த சந்தேகம்', other: '${n} திறந்த சந்தேகங்கள்', ), 
			'doubts.summary.places' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} இடம்', other: '${n} இடங்கள்', ), 
			'doubts.summary.count' => ({required Object doubts}) => '${doubts}.',
			'doubts.summary.inPlaces' => ({required Object doubts, required Object places}) => '${doubts}, ${places}-இல்.',
			'doubts.summary.mostIn' => ({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${doubts}, ${places}-இல். அதிகம்: ${className} வகுப்பில் ${n} மாணவர் ${where}-இல்.', other: '${doubts}, ${places}-இல். அதிகம்: ${className} வகுப்பில் ${n} மாணவர்கள் ${where}-இல்.', ), 
			'doubts.summary.explainer' => 'வகுப்பு மற்றும் அசைன்மென்ட் கேள்வி வாரியாகத் தொகுக்கப்பட்டவை. மாணவர்கள் ஏன் நிற்கிறார்கள் என்பது பற்றிய Zuro-வின் பார்வை, Zuro இணைக்கப்பட்ட பிறகு வரும்.',
			'doubts.summary.hear' => 'கேள்',
			'doubts.summary.hearNotConnected' => 'Zuro இன்னும் இணைக்கப்படவில்லை, அதனால் இதை வாசித்துக் காட்ட முடியாது. Zuro சேவை தொடங்கியதும் கேள் வேலை செய்யும்.',
			'doubts.toasts.sent' => ({required Object name}) => 'அனுப்பப்பட்டது. ${name} இதைத் தங்கள் சந்தேகங்களில் பார்ப்பார்',
			'doubts.toasts.replied' => ({required Object name}) => '${name} உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்',
			'doubts.toasts.markedOne' => ({required Object name}) => 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${name}-க்குச் செல்லும்',
			'doubts.toasts.markedMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${n} மாணவருக்குச் செல்லும்', other: 'வகுப்புக்காகக் குறிக்கப்பட்டது. நீங்கள் இதை விளக்குவீர்கள் என்ற குறிப்பு ${n} மாணவர்களுக்குச் செல்லும்', ), 
			'doubts.toasts.groupSentOne' => ({required Object name}) => 'அனுப்பப்பட்டது. ${name} உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்',
			'doubts.toasts.groupSentMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'அனுப்பப்பட்டது. ${n} மாணவர் உங்கள் பதிலைத் தன் சந்தேகங்களில் பார்ப்பார்', other: 'அனுப்பப்பட்டது. ${n} மாணவர்கள் உங்கள் பதிலைத் தங்கள் சந்தேகங்களில் பார்ப்பார்கள்', ), 
			'home.doubts.overline' => 'Pilo-விடமிருந்து வந்த சந்தேகங்கள்',
			'home.doubts.empty' => 'ஒரு மாணவரின் கேள்வியை Pilo குறிப்புகளால் தீர்க்க முடியாதபோது, அந்தச் சந்தேகம் இங்கே உங்களிடம் வரும்.',
			'home.doubts.open' => 'சந்தேகங்களைத் திற',
			'home.doubts.faceLabel' => ({required Object name}) => '${name}-இன் சந்தேகங்களைத் திற',
			'home.doubts.headline.none' => 'திறந்த சந்தேகங்கள் இல்லை',
			'home.doubts.headline.fromStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'உங்கள் மாணவர்களிடமிருந்து ${n} திறந்த சந்தேகம்', other: 'உங்கள் மாணவர்களிடமிருந்து ${n} திறந்த சந்தேகங்கள்', ), 
			'home.doubts.headline.whoName' => ({required Object name}) => '${name}',
			'home.doubts.headline.whoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர்', other: '${n} மாணவர்கள்', ), 
			'home.doubts.headline.inClass' => ({required Object className, required Object who}) => '${className} வகுப்பில் ${who}',
			'home.doubts.headline.hasOne' => ({required Object who}) => '${who} ஒரு சந்தேகம் கேட்டுள்ளார்',
			'home.doubts.headline.hasMany' => ({required Object who}) => '${who} சந்தேகங்கள் கேட்டுள்ளனர்',
			'home.doubts.headline.askedQ' => ({required Object who, required Object q}) => '${who} Q${q} பற்றிக் கேட்டுள்ளனர்',
			'home.doubts.headline.askedTitle' => ({required Object who, required Object title}) => '${who} ${title} பற்றிக் கேட்டுள்ளனர்',
			'home.doubts.headline.sameQuestion' => 'அதே கேள்வி',
			'home.doubts.meter.total' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} திறந்த சந்தேகம்', other: '${n} திறந்த சந்தேகங்கள்', ), 
			'home.doubts.meter.onTitle' => ({required Object total, required Object title}) => '${total}, ${title} பற்றியவை',
			'home.doubts.meter.fromClass' => ({required Object total, required Object n, required Object className}) => '${total}-இல் ${n} ${className} வகுப்பிலிருந்து',
			'home.doubts.meter.onPlace' => ({required Object total, required Object n, required Object place}) => '${total}-இல் ${n} ${place} பற்றியவை',
			'home.firstClass.overline' => 'தொடங்குவோம்',
			'home.firstClass.title' => 'உங்கள் முதல் வகுப்பில் தொடங்குங்கள்.',
			'home.firstClass.body' => 'ஒரு வகுப்பை உருவாக்கி, அதன் சேர்வதற்கான குறியீட்டைப் பகிருங்கள். மாணவர்கள் வேலையைச் சமர்ப்பிக்கத் தொடங்கியதும், இன்றைய மதிப்பீடு, நாளைய அட்டவணை, யாருக்கு உதவி தேவை என எல்லாம் இங்கே தெரியும்.',
			'home.firstClass.button' => 'வகுப்பை உருவாக்கு',
			'home.format.about.minutes' => ({required Object n}) => 'சுமார் ${n} நிமிடம்',
			'home.format.about.hours' => ({required Object h}) => 'சுமார் ${h} மணி',
			'home.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்',
			'home.format.duration.minutes' => ({required Object m}) => '${m} நி',
			'home.format.duration.hours' => ({required Object h}) => '${h} ம',
			'home.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h} ம ${m} நி',
			'home.givenBack.overline' => 'இந்த வாரம் மிச்சமான நேரம்',
			'home.givenBack.none' => 'புறவயப் பதில்கள் வர வர உங்களுக்காக மதிப்பிடப்படுகின்றன. மிச்சமான நேரம் இங்கே சேர்ந்துகொண்டே போகும்.',
			'home.givenBack.evening' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதிலிலிருந்து ஒரு முழு மாலை.', other: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதில்களிலிருந்து ஒரு முழு மாலை.', ), 
			'home.givenBack.from' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதிலிலிருந்து.', other: 'உங்களுக்காக மதிப்பிடப்பட்ட ${n} பதில்களிலிருந்து.', ), 
			'home.givenBack.chart' => ({required Object summary}) => 'ஒவ்வொரு நாளும் உங்களுக்காக மதிப்பிடப்பட்ட பதில்கள்: ${summary}',
			'home.givenBack.today' => 'இன்று',
			'home.givenBack.todayLower' => 'இன்று',
			'home.givenBack.tip' => ({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${day} · உங்களுக்காக ${n} பதில் மதிப்பிடப்பட்டது', other: '${day} · உங்களுக்காக ${n} பதில்கள் மதிப்பிடப்பட்டன', ), 
			'home.givenBack.letters.0' => 'தி',
			'home.givenBack.letters.1' => 'செ',
			'home.givenBack.letters.2' => 'பு',
			'home.givenBack.letters.3' => 'வி',
			'home.givenBack.letters.4' => 'வெ',
			'home.givenBack.letters.5' => 'ச',
			'home.givenBack.letters.6' => 'ஞா',
			'home.greeting.morning' => 'காலை வணக்கம்',
			'home.greeting.afternoon' => 'மதிய வணக்கம்',
			'home.greeting.evening' => 'மாலை வணக்கம்',
			'home.greeting.named' => ({required Object part, required Object name}) => '${part}, ${name}.',
			'home.greeting.plain' => ({required Object part}) => '${part}.',
			'home.greeting.deskSetup.lead' => 'வாருங்கள்,',
			'home.greeting.deskSetup.marked' => 'உங்களைத் தயார்படுத்துவோம்.',
			'home.greeting.deskClear.lead' => 'உங்கள் மேசை',
			'home.greeting.deskClear.marked' => 'காலியாக உள்ளது.',
			'home.greeting.deskBusy.lead' => 'வாருங்கள்,',
			'home.greeting.deskBusy.marked' => 'மேசையைக் காலி செய்வோம்.',
			'home.nextUp.overline' => 'அடுத்து',
			'home.nextUp.overlineAbout' => ({required Object about}) => 'அடுத்து · ${about}',
			'home.nextUp.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} எழுத்துப் பதிலை மதிப்பிடுங்கள்', other: '${n} எழுத்துப் பதில்களை மதிப்பிடுங்கள்', ), 
			'home.nextUp.markHandIns' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'சமர்ப்பிக்கப்பட்ட ${n} வேலையை மதிப்பிடுங்கள்', other: 'சமர்ப்பிக்கப்பட்ட ${n} வேலைகளை மதிப்பிடுங்கள்', ), 
			'home.nextUp.waiting' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'சமர்ப்பிக்கப்பட்ட ${n} வேலை உங்களுக்காகக் காத்திருக்கிறது.', other: 'சமர்ப்பிக்கப்பட்ட ${n} வேலைகள் உங்களுக்காகக் காத்திருக்கின்றன.', ), 
			'home.nextUp.start' => 'மதிப்பிடத் தொடங்கு',
			'home.nextUp.later' => 'பிறகு',
			'home.nextUp.nothingTitle' => 'மதிப்பிட எதுவும் இல்லை.',
			'home.nextUp.nothingBody' => 'கடைசி தேதி வந்த எல்லா வேலைகளும் மதிப்பிடப்பட்டுவிட்டன. புதியவை கடைசி தேதி வந்ததும் இங்கே வரும்.',
			'home.nextUp.setNew' => 'புதிய வேலை கொடு',
			'home.page.loading' => 'உங்கள் நாள் தயாராகிறது…',
			'home.page.loadFailed' => 'உங்கள் நாளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'home.page.later' => 'பின்னர் பார்க்க வைக்கப்பட்டது. அடுத்த முறை இன்றைய பக்கத்தைத் திறக்கும்போது இது மீண்டும் தோன்றும்.',
			'home.progress.nothingTitle' => 'இன்று எதுவும் இல்லை',
			'home.progress.nothingLine' => 'மதிப்பிடவோ வகுப்புகளுக்கோ எதுவும் காத்திருக்கவில்லை. மாலை உங்களுடையது.',
			'home.progress.doneToday' => ({required Object total, required Object done}) => 'இன்று ${total}-இல் ${done} முடிந்தது',
			'home.progress.allDone' => 'வேறு எதுவும் காத்திருக்கவில்லை. மாலை உங்களுடையது.',
			'home.progress.thenEvening' => ({required Object left}) => '${left} அதன் பிறகு மாலை உங்களுடையது.',
			'home.progress.left.fewMinutes' => 'இன்னும் சில நிமிடங்களே உள்ளன.',
			'home.progress.left.minutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'இன்னும் சுமார் ${n} நிமிடம் உள்ளது.', other: 'இன்னும் சுமார் ${n} நிமிடங்கள் உள்ளன.', ), 
			'home.progress.left.hours' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'இன்னும் சுமார் ${n} மணி நேரம் உள்ளது.', other: 'இன்னும் சுமார் ${n} மணி நேரம் உள்ளது.', ), 
			'home.progress.left.hoursMinutes' => ({required Object h, required Object m}) => 'இன்னும் சுமார் ${h} மணி ${m} நிமிடங்கள் உள்ளன.',
			'home.tomorrow.overline' => ({required Object date}) => 'நாளை · ${date}',
			'home.tomorrow.empty' => 'அட்டவணையில் எதுவும் இல்லை. திட்டமிடும்போது வகுப்பிலிருந்து ஒரு அமர்வைச் சேருங்கள்.',
			'home.tomorrow.openClasses' => 'வகுப்புகளைத் திற',
			'home.tomorrow.more' => ({required Object n}) => 'வகுப்புகளில் மேலும் ${n}',
			'home.tomorrow.rowLabel' => ({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. வகுப்பைத் திற',
			'home.tomorrow.rowLabelReady' => ({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} தயார். வகுப்பைத் திற',
			'home.tomorrow.headline.none' => 'நாளை வகுப்புகள் இல்லை',
			'home.tomorrow.headline.allReady' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வகுப்பு, தயார்', other: '${n} வகுப்புகள், அனைத்தும் தயார்', ), 
			'home.tomorrow.headline.toPrepare' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வகுப்புக்குத் தயாராக வேண்டும்', other: '${n} வகுப்புகளுக்குத் தயாராக வேண்டும்', ), 
			'home.tomorrow.headline.someReady' => ({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வகுப்பு, ${ready} தயார்', other: '${n} வகுப்புகள், ${ready} தயார்', ), 
			'home.zuro.questionTonight' => 'இன்றிரவு நாம் என்ன உருவாக்கலாம்?',
			'home.zuro.questionToday' => 'இன்று நாம் என்ன உருவாக்கலாம்?',
			'home.zuro.open' => 'Zuro-வைத் திற',
			'home.zuro.ask' => ({required Object label}) => 'Zuro-விடம் கேள்: ${label}',
			'home.zuro.hint' => 'கேளுங்கள், அல்லது மாணவர், தாள் அல்லது கோப்பை இணையுங்கள்',
			'home.zuro.send' => 'Zuro-வுக்கு அனுப்பு',
			'home.zuro.suggest.recap' => ({required Object chapter}) => '${chapter} பற்றிய 10 நிமிட மீள்பார்வை',
			'home.zuro.suggest.recapFor' => ({required Object className, required Object chapter}) => '${className} வகுப்புக்கு ${chapter} பற்றிய 10 நிமிட மீள்பார்வை',
			'home.zuro.suggest.feedback' => ({required Object title}) => '${title}-க்கான கருத்து வரைவுகள்',
			'home.zuro.suggest.warmUp' => ({required Object title}) => '${title}-க்கான வார்ம்-அப் வினாடி வினா',
			'home.zuro.suggest.reportCard' => ({required Object name}) => '${name}-இன் அறிக்கை அட்டை',
			'home.zuro.suggest.defaults.0' => '10 கேள்விகள் கொண்ட பயிற்சித் தொகுப்பு',
			'home.zuro.suggest.defaults.1' => 'என் வங்கிகளிலிருந்து ஒரு யூனிட் தேர்வு',
			'home.zuro.suggest.defaults.2' => 'ஒரு வகுப்புக்கான அறிக்கை அட்டைகள்',
			'landing.ais.overline' => 'இரண்டு AI, ஒரு வகுப்பறை',
			'landing.ais.title' => 'Zuro ஆசிரியருடன் வேலை செய்கிறது. Pilo மாணவருடன் அமர்கிறது.',
			'landing.ais.lede' => 'அவை ஒருபோதும் ஒன்றின் இடத்தை மற்றொன்று எடுப்பதில்லை. Zuro வரைவுகளைத் தயாரிக்கிறது, முடிவு ஆசிரியருடையது. Pilo குறிப்பு தருகிறது, மாணவர் தானே விடையைக் கண்டுபிடிக்கிறார்.',
			'landing.ais.zuroTag' => 'ஆசிரியர் அறையில் உங்கள் கூர்மையான சக ஊழியர்',
			'landing.ais.zuroPoints.0' => 'உங்கள் வினா வங்கியிலிருந்து சில நிமிடங்களில் வினாத்தாளை உருவாக்குகிறது',
			'landing.ais.zuroPoints.1' => 'எந்த வினாவுக்கும் புதிய வடிவங்களை, மாற்றங்களைக் குறித்துக் காட்டி உருவாக்குகிறது',
			'landing.ais.zuroPoints.2' => 'மதிப்பெண், கருத்துகளின் வரைவை எழுதுகிறது. நீங்கள் சரிபார்த்து, திருத்தி வெளியிடுங்கள்',
			'landing.ais.zuroPoints.3' => 'பருவத்தின் உண்மையான வேலையிலிருந்து அறிக்கை அட்டைகளை எழுதுகிறது',
			'landing.ais.piloTag' => 'பொறுமையான மூத்த வகுப்புத் தோழன், எப்போதும்',
			'landing.ais.piloPoints.0' => 'விடை தருவதற்கு முன் குறிப்பு தருகிறது',
			'landing.ais.piloPoints.1' => 'நீங்கள் என்ன முயன்றீர்கள் என்று கேட்டு, சரியாகச் செய்ததிலிருந்து தொடங்குகிறது',
			'landing.ais.piloPoints.2' => 'ஒவ்வொரு படியாக, உங்கள் வேகத்தில் செல்கிறது',
			'landing.ais.piloPoints.3' => 'நீங்கள் சிந்திக்கும் மொழியிலேயே விளக்குகிறது',
			'landing.closing.title' => 'உங்கள் மாலை நேரங்களைத் திரும்பப் பெறுங்கள்.',
			'landing.closing.lede' => 'சில நிமிடங்களில் உங்கள் முதல் வகுப்பை அமையுங்கள். உங்கள் சொந்த வினாக்களைக் கொண்டு வாருங்கள், அல்லது Zuro-வுடன் தொடங்குங்கள்.',
			'landing.closing.getStarted' => 'தொடங்குங்கள்',
			'landing.closing.signIn' => 'உள்நுழை',
			'landing.features.overline' => 'இது என்ன செய்கிறது',
			'landing.features.title' => 'பாடத்திற்கும் அறிக்கை அட்டைக்கும் இடைப்பட்ட அனைத்தும்.',
			'landing.footer.line' => 'கற்பித்தல் என்பது காகித வேலை மட்டுமல்ல. Tarklo என்றால் “तर्क लो”: சிந்தித்து விடை காணுங்கள்.',
			'landing.footer.madeFor' => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் உருவாக்கப்பட்டது',
			'landing.footer.productTitle' => 'தயாரிப்பு',
			'landing.footer.zuro' => 'ஆசிரியர்களுக்கான Zuro',
			'landing.footer.pilo' => 'மாணவர்களுக்கான Pilo',
			'landing.footer.features' => 'இது என்ன செய்கிறது',
			'landing.footer.how' => 'இது எப்படி வேலை செய்கிறது',
			'landing.footer.comingSoon' => 'விரைவில்',
			'landing.footer.company.title' => 'நிறுவனம்',
			'landing.footer.company.about' => 'எங்களைப் பற்றி',
			'landing.footer.company.contact' => 'தொடர்புக்கு',
			'landing.footer.company.careers' => 'வேலைவாய்ப்பு',
			'landing.footer.help.title' => 'உதவி',
			'landing.footer.help.helpCentre' => 'உதவி மையம்',
			'landing.footer.help.privacy' => 'தனியுரிமைக் கொள்கை',
			'landing.footer.help.terms' => 'விதிமுறைகள்',
			'landing.hero.badge' => 'Zuro மற்றும் Pilo-வைச் சந்தியுங்கள்',
			'landing.hero.eyebrow' => 'ஆசிரியர்களுக்கும் மாணவர்களுக்கும் ஒரே வகுப்பறை',
			'landing.hero.headlineLead' => 'கற்பித்தல் என்பது ',
			'landing.hero.headlineMark' => 'காகித வேலை',
			'landing.hero.headlineTail' => ' மட்டுமல்ல.',
			'landing.hero.lede' => 'Tarklo வினாத்தாள்களைத் தயாரிக்கிறது, மதிப்பீட்டின் வரைவுகளை எழுதுகிறது, அறிக்கைகளை உருவாக்குகிறது; ஆசிரியர்களுக்கு மாலை நேரங்கள் திரும்பக் கிடைக்கின்றன. மாணவர்களுக்கு, ஒவ்வொரு படியாகச் சிந்திக்க உதவும் பொறுமையான ஆசிரியர் கிடைக்கிறார்.',
			'landing.hero.getStarted' => 'தொடங்குங்கள்',
			'landing.hero.seeHow' => 'இது எப்படி வேலை செய்கிறது என்று பாருங்கள்',
			'landing.hero.claims.0' => 'தொடங்க இலவசம்',
			'landing.hero.claims.1' => 'English, हिन्दी, मराठी, தமிழ்',
			'landing.hero.claims.2' => 'இணையம், Android மற்றும் iOS',
			'landing.how.overline' => 'இது எப்படி வேலை செய்கிறது',
			'landing.how.title' => 'உருவாக்குங்கள். மதிப்பிடுங்கள். அவர்கள் வளர்வதைப் பாருங்கள்.',
			'landing.how.steps.0.title' => 'உருவாக்கு',
			'landing.how.steps.0.body' => 'உங்கள் வங்கியிலிருந்து வினாக்களைத் தேர்ந்தெடுங்கள் அல்லது Zuro-விடம் கேளுங்கள். கூடுதல் வேலை இல்லாமல், வடிவங்கள் ஒவ்வொரு மாணவரையும் நேர்மையாக வைத்திருக்கும்.',
			'landing.how.steps.1.title' => 'மதிப்பிடு',
			'landing.how.steps.1.body' => 'மாணவர்கள் காகிதத்திலோ திரையிலோ சமர்ப்பிக்கிறார்கள். Zuro மதிப்பெண், கருத்துகளின் வரைவைத் தயாரிக்கிறது; நீங்கள் சரிபார்த்து வெளியிடுகிறீர்கள்.',
			'landing.how.steps.2.title' => 'வளர்',
			'landing.how.steps.2.body' => 'ஒவ்வொரு மாணவரும் எங்கே தடுமாறினார்களோ அங்கிருந்து Pilo தொடர்கிறது; அடுத்த வகுப்புக்கு முன் யாருக்கு உங்கள் உதவி தேவை என்று நீங்கள் பார்க்கலாம்.',
			'landing.marquee.jobs.0' => 'வினாத்தாள்கள்',
			'landing.marquee.jobs.1' => 'புதிய வடிவங்கள்',
			'landing.marquee.jobs.2' => 'மதிப்பீடும் கருத்தும்',
			'landing.marquee.jobs.3' => 'அறிக்கை அட்டைகள்',
			'landing.marquee.jobs.4' => 'வருகைப் பதிவு',
			'landing.marquee.jobs.5' => 'பாடத் திட்டங்கள்',
			'landing.marquee.jobs.6' => 'வினா வங்கிகள்',
			'landing.marquee.jobs.7' => 'தனிப்பட்ட பயிற்சி',
			'landing.nav.sections.ais' => 'Zuro மற்றும் Pilo',
			'landing.nav.sections.how' => 'இது எப்படி வேலை செய்கிறது',
			'landing.nav.sections.features' => 'இது என்ன செய்கிறது',
			'landing.nav.sections.students' => 'மாணவர்களுக்கு',
			'landing.nav.getStarted' => 'தொடங்குங்கள்',
			'landing.nav.signIn' => 'உள்நுழை',
			'landing.nav.openMenu' => 'மெனுவைத் திற',
			'landing.nav.closeMenu' => 'மெனுவை மூடு',
			'landing.nav.home' => 'Tarklo முகப்பு',
			'landing.nav.language' => 'மொழி',
			'landing.students.overline' => 'மாணவர்களுக்கு',
			'landing.students.title' => 'ஒரு நேரத்தில் ஒரு கேள்வி. சிவப்புக் குறிகள் இல்லை.',
			'landing.students.lede' => 'மாணவர் திரைகள் வேண்டுமென்றே அமைதியாக வைக்கப்பட்டுள்ளன. ஒரு விடையைத் தொட்டு Pilo எப்படி பதிலளிக்கிறது என்று பாருங்கள்.',
			'landing.students.points.0' => 'ஒரு திரைக்கு ஒரு வேலை, அதற்கு எவ்வளவு நேரம் ஆகும் என்பதுடன்',
			'landing.students.points.1' => 'கருத்துகள் எது சரியாக இருந்தது என்பதிலிருந்து தொடங்குகின்றன',
			'landing.students.points.2' => '“வியாழன் வரை”, ஒருபோதும் “தாமதம்” அல்ல',
			'papers.common.tryAgain' => 'மீண்டும் முயலவும்',
			'papers.common.dismiss' => 'மூடு',
			'papers.common.cancel' => 'ரத்து செய்',
			'papers.counts.papers' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} வினாத்தாள்', other: '${value} வினாத்தாள்கள்', ), 
			'papers.counts.drafts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} வரைவு', other: '${value} வரைவுகள்', ), 
			'papers.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} வினா', other: '${value} வினாக்கள்', ), 
			'papers.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${value} மதிப்பெண்', other: '${value} மதிப்பெண்கள்', ), 
			'papers.counts.parts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} பகுதி', other: '${n} பகுதிகள்', ), 
			'papers.detail.pick' => 'இங்கே பார்க்க ஒரு வினாத்தாளைத் தேர்ந்தெடுங்கள்.',
			'papers.detail.opening' => 'வினாத்தாள் திறக்கிறது…',
			'papers.detail.give' => 'ஒரு வகுப்புக்குக் கொடு',
			'papers.detail.delete' => 'வினாத்தாளை நீக்கு',
			'papers.detail.options' => 'வினாத்தாள் விருப்பங்கள்',
			'papers.detail.download' => 'PDF பதிவிறக்கு',
			'papers.detail.preparing' => 'PDF தயாராகிறது…',
			'papers.detail.downloaded' => 'பதிவிறக்கப்பட்டது',
			'papers.drawer.title' => 'வினாக்களைச் சேர்',
			'papers.drawer.banks' => 'வினா வங்கிகள்',
			'papers.drawer.past' => 'முந்தைய அசைன்மென்ட்கள்',
			'papers.drawer.search' => 'வினாக்களைத் தேடுங்கள்',
			'papers.drawer.anyDifficulty' => 'எந்தக் கடினமும்',
			'papers.drawer.addN' => ({required Object questions, required Object marks}) => '${questions} சேர் · ${marks}',
			'papers.drawer.loadingBanks' => 'உங்கள் வினா வங்கிகள் ஏற்றப்படுகின்றன…',
			'papers.drawer.bankEmptyTitle' => 'இன்னும் வினா வங்கிகள் இல்லை.',
			'papers.drawer.bankEmptyBody' => 'ஒரு வங்கியை உருவாக்கி அதில் வினாக்களைச் சேர்த்து, பிறகு இங்கே தேர்ந்தெடுங்கள்.',
			'papers.drawer.openBanks' => 'வினா வங்கிகளைத் திற',
			'papers.drawer.allBanks' => 'எல்லா வங்கிகளும்',
			'papers.drawer.allAssignments' => 'எல்லா அசைன்மென்ட்களும்',
			'papers.drawer.allTypes' => 'எல்லா வகைகளும்',
			'papers.drawer.loadingPast' => 'முந்தைய அசைன்மென்ட்கள் ஏற்றப்படுகின்றன…',
			'papers.drawer.pastEmptyTitle' => 'இன்னும் முந்தைய அசைன்மென்ட்கள் இல்லை.',
			'papers.drawer.pastEmptyBody' => 'அசைன்மென்ட்களின் கடைசி தேதி கடந்ததும் அவை இங்கே தோன்றும், ஒவ்வொரு வினாவையும் எத்தனை பேர் சரியாகச் செய்தனர் என்பதுடன்.',
			'papers.drawer.noMatch' => 'பொருந்தும் வினாக்கள் இல்லை.',
			'papers.drawer.noAnswers' => 'இன்னும் பதில்கள் இல்லை',
			'papers.drawer.gotRight' => ({required Object pct}) => '${pct} பேர் சரியாகச் செய்தனர்',
			'papers.drawer.gone' => 'இப்போது உங்கள் வினா வங்கிகளில் இல்லை',
			'papers.drawer.used' => 'ஏற்கெனவே இந்த வினாத்தாளில் உள்ளது',
			'papers.errors.checkConnection' => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'papers.errors.loadPapers' => 'உங்கள் வினாத்தாள்களை ஏற்ற முடியவில்லை.',
			'papers.errors.openPaper' => 'இந்த வினாத்தாளைத் திறக்க முடியவில்லை.',
			'papers.errors.createPaper' => 'வினாத்தாளை உருவாக்க முடியவில்லை.',
			'papers.errors.deletePaper' => 'வினாத்தாளை நீக்க முடியவில்லை.',
			'papers.errors.saveChange' => 'அந்த மாற்றத்தைச் சேமிக்க முடியவில்லை.',
			'papers.errors.makeSetB' => 'Set B-ஐ உருவாக்க முடியவில்லை.',
			'papers.errors.gone' => 'இந்த வினாத்தாள் இப்போது இங்கு இல்லை. இது நீக்கப்பட்டிருக்கலாம்.',
			'papers.errors.pdf' => 'PDF-ஐ உருவாக்க முடியவில்லை. மீண்டும் முயலுங்கள்.',
			'papers.errors.markReady' => 'PDF சேமிக்கப்பட்டது, ஆனால் வினாத்தாளை \'தயார்\' எனக் குறிக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'papers.errors.loadBanks' => 'உங்கள் வினா வங்கிகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'papers.errors.loadPast' => 'முந்தைய அசைன்மென்ட்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'papers.form.title' => 'புதிய வினாத்தாள்',
			'papers.form.lead' => 'அடிப்படைகளை அமையுங்கள். பிறகு எதை வேண்டுமானாலும் மாற்றலாம்.',
			'papers.form.titleLabel' => 'தலைப்பு',
			'papers.form.titleHint' => 'மாதத் தேர்வு · நவம்பர்',
			'papers.form.classLabel' => 'வகுப்பு',
			'papers.form.time' => 'நேரம் (நிமிடம்)',
			'papers.form.marks' => 'மொத்த மதிப்பெண்கள்',
			'papers.form.zuroTitle' => 'Zuro வரையட்டும்',
			'papers.form.zuroBody' => 'Zuro மதிப்பெண்களுக்கு ஏற்ப உங்கள் வினா வங்கிகளிலிருந்து எளிது, நடுத்தரம், கடினம் கலந்த வினாக்களைத் தேர்ந்தெடுக்கும்.',
			'papers.form.create' => 'வினாத்தாளை உருவாக்கு',
			'papers.form.creating' => 'உருவாக்குகிறது…',
			'papers.form.titleMissing' => 'வினாத்தாளுக்கு ஒரு தலைப்பு கொடுங்கள்.',
			'papers.form.minutesInvalid' => 'நேரத்தை நிமிடங்களில் உள்ளிடுங்கள், அதிகபட்சம் 600.',
			'papers.form.marksInvalid' => 'மொத்த மதிப்பெண்களை உள்ளிடுங்கள், அதிகபட்சம் 1000.',
			'papers.labels.type.mcq' => 'MCQ',
			'papers.labels.type.msq' => 'MSQ',
			'papers.labels.type.nat' => 'எண்',
			'papers.labels.type.subjective' => 'எழுத்து',
			'papers.labels.type.fillBlank' => 'கோடிட்ட இடம்',
			'papers.labels.type.match' => 'பொருத்துக',
			'papers.labels.type.ordering' => 'வரிசை',
			'papers.labels.type.group' => 'குழு',
			'papers.labels.difficulty.easy' => 'எளிது',
			'papers.labels.difficulty.medium' => 'நடுத்தரம்',
			'papers.labels.difficulty.hard' => 'கடினம்',
			'papers.list.all' => 'அனைத்தும்',
			'papers.list.drafts' => 'வரைவுகள்',
			'papers.list.ready' => 'தயார்',
			'papers.list.empty' => 'இங்கே இன்னும் வினாத்தாள்கள் இல்லை.',
			'papers.list.group' => 'வினாத்தாள்கள்',
			'papers.list.statusReady' => 'தயார்',
			'papers.list.statusDraft' => 'வரைவு',
			'papers.meter.adds' => 'மதிப்பெண்கள் சரியாகக் கூடுகின்றன',
			'papers.meter.over' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மதிப்பெண் அதிகம்', other: '${n} மதிப்பெண்கள் அதிகம்', ), 
			'papers.meter.toGo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'இன்னும் ${n} மதிப்பெண்', other: 'இன்னும் ${n} மதிப்பெண்கள்', ), 
			'papers.meter.ofTotal' => ({required Object target, required Object total}) => '${target}-இல் ${total} மதிப்பெண்கள்',
			'papers.meter.semantic' => ({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target}-இல் ${total} மதிப்பெண்கள். ${easy} எளிது, ${medium} நடுத்தரம், ${hard} கடினம்.',
			'papers.meter.easy' => ({required Object value}) => '${value} எளிது',
			'papers.meter.medium' => ({required Object value}) => '${value} நடுத்தரம்',
			'papers.meter.hard' => ({required Object value}) => '${value} கடினம்',
			'papers.meter.none' => 'இன்னும் வினாக்கள் இல்லை',
			'papers.meter.toAnswer' => ({required Object about}) => 'பதிலளிக்க ${about}',
			'papers.page.overline' => 'தாள்கள்',
			'papers.page.title' => 'வினாத்தாள்கள்',
			'papers.page.newPaper' => 'புதிய வினாத்தாள்',
			'papers.page.loading' => 'உங்கள் வினாத்தாள்கள் ஏற்றப்படுகின்றன…',
			'papers.page.emptyTitle' => 'இன்னும் வினாத்தாள்கள் இல்லை.',
			'papers.page.emptyBody' => 'தலைப்பு, வகுப்பு, மதிப்பெண்களை அமையுங்கள்; பிறகு உங்கள் வினா வங்கிகள் அல்லது முந்தைய அசைன்மென்ட்களிலிருந்து வினாக்களைச் சேருங்கள்.',
			'papers.page.created' => ({required Object title}) => '${title} உருவாக்கப்பட்டது',
			'papers.page.deleted' => 'வினாத்தாள் நீக்கப்பட்டது',
			'papers.page.removed' => 'வினா நீக்கப்பட்டது',
			'papers.page.saved' => ({required Object file}) => '${file} சேமிக்கப்பட்டது',
			'papers.page.savedWithKey' => ({required Object file}) => '${file} விடைக்குறிப்புடன் சேமிக்கப்பட்டது',
			'papers.page.added' => ({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${section}-இல் ${n} வினா சேர்க்கப்பட்டது', other: '${section}-இல் ${n} வினாக்கள் சேர்க்கப்பட்டன', ), 
			'papers.page.deleteTitle' => 'இந்த வினாத்தாளை நீக்கவா?',
			'papers.page.deleteBody' => ({required Object title}) => '${title}-உம் அதன் பிரிவுகளும் நீக்கப்படும். வினாக்கள் உங்கள் வினா வங்கிகளில் இருக்கும்.',
			'papers.page.deleteConfirm' => 'வினாத்தாளை நீக்கு',
			'papers.preview.setA' => 'Set A',
			'papers.preview.setB' => 'Set B',
			'papers.preview.label' => 'முன்னோட்டம்',
			'papers.preview.answerKey' => 'விடைக்குறிப்பு',
			'papers.preview.empty' => 'நீங்கள் சேர்க்கும் வினாக்கள் இங்கே தோன்றும்.',
			'papers.sections.empty' => 'இந்தப் பிரிவில் இன்னும் வினாக்கள் இல்லை.',
			'papers.sections.add' => 'வினா வங்கிகள் அல்லது முந்தைய அசைன்மென்ட்களிலிருந்து சேர்',
			'papers.sections.rename' => ({required Object name}) => '${name}-இன் பெயரை மாற்று',
			'papers.sections.nameMissing' => 'பிரிவுக்கு ஒரு பெயர் கொடுங்கள்.',
			'papers.sections.nameHint' => 'பிரிவு A',
			'papers.sections.noteHint' => 'புறவய வினாக்கள்',
			'papers.sections.save' => 'பிரிவைச் சேமி',
			'papers.sections.up' => 'மேலே நகர்த்து',
			'papers.sections.down' => 'கீழே நகர்த்து',
			'papers.sections.remove' => 'நீக்கு',
			'papers.time.min' => ({required Object n}) => '${n} நிமிடம்',
			'papers.time.hours' => ({required Object h}) => '${h} மணி',
			'papers.time.hoursMinutes' => ({required Object h, required Object m}) => '${h} மணி ${m} நிமிடம்',
			'papers.time.aboutMin' => ({required Object n}) => 'சுமார் ${n} நிமிடம்',
			'papers.time.aboutHours' => ({required Object h}) => 'சுமார் ${h} மணி',
			'papers.time.aboutHoursMinutes' => ({required Object h, required Object m}) => 'சுமார் ${h} மணி ${m} நிமிடம்',
			'papers.time.ago.now' => 'இப்போதுதான்',
			_ => null,
		} ?? switch (path) {
			'papers.time.ago.minutes' => ({required Object n}) => '${n} நிமிடங்களுக்கு முன்',
			'papers.time.ago.hours' => ({required Object n}) => '${n} மணி நேரத்துக்கு முன்',
			'papers.time.ago.today' => 'இன்று',
			'papers.time.ago.tomorrow' => 'நாளை',
			'papers.time.ago.yesterday' => 'நேற்று',
			'papers.time.edited.now' => 'இப்போதுதான் திருத்தப்பட்டது',
			'papers.time.edited.yesterday' => 'நேற்று திருத்தப்பட்டது',
			'papers.time.edited.when' => ({required Object when}) => '${when} திருத்தப்பட்டது',
			'papers.zuro.draftLine' => ({required Object marks}) => 'இந்த வினாத்தாளை நான் வரைந்து தரட்டுமா? உங்கள் வினா வங்கிகளிலிருந்து ${marks} மதிப்பெண்களுக்குப் பொருந்தும் வினாக்களை, எளிது, நடுத்தரம், கடினம் கலந்து தேர்ந்தெடுப்பேன்.',
			'papers.zuro.draftNotConnected' => 'Zuro இன்னும் இணைக்கப்படவில்லை. Zuro சேவை தொடங்கியதும் இது செயல்படும்.',
			'papers.zuro.setBReady' => 'Set B தயார்: அதே வினாக்களும் மதிப்பெண்களும், ஒவ்வொரு விருப்பப் பட்டியலும் புதிய வரிசையில். விடைக்குறிப்பும் அதற்கேற்ப மாறும்.',
			'papers.zuro.setBNotConnected' => 'Set B-இல் எண்களை மாற்ற Zuro தேவை; அது இன்னும் இணைக்கப்படவில்லை. Zuro சேவை தொடங்கியதும் இது செயல்படும்.',
			'papers.zuro.setBOffer' => 'அருகில் இருப்பவர்களுக்கு வேறு வினாத்தாள் கிடைக்க இரண்டாவது செட் வேண்டுமா? விருப்பங்களைக் கலந்து, எண்களை மாற்றித் தருகிறேன்.',
			'papers.zuro.draftButton' => 'Zuro-வை வைத்து வரை',
			'papers.zuro.setBButton' => 'Set B உருவாக்கு',
			'papers.zuro.makingSetB' => 'Set B உருவாகிறது…',
			'reports.assignments.title' => 'அசைன்மென்ட்கள்',
			'reports.assignments.sub' => 'புதியவை முதலில்',
			'reports.assignments.empty' => 'இன்னும் அசைன்மென்ட்கள் இல்லை',
			'reports.assignments.colAssignment' => 'அசைன்மென்ட்',
			'reports.assignments.colScore' => 'மதிப்பெண்',
			'reports.assignments.colAgainst' => 'வகுப்புடன் ஒப்பீடு',
			'reports.assignments.colHandedIn' => 'சமர்ப்பித்தது',
			'reports.assignments.notMarked' => 'மதிப்பிடப்படவில்லை',
			'reports.assignments.noScore' => 'மதிப்பெண் இல்லை',
			'reports.assignments.classPct' => ({required Object pct}) => 'வகுப்பு ${pct}',
			'reports.chapters.title' => 'அத்தியாயம் வாரியாக',
			'reports.chapters.sub' => 'சராசரி மதிப்பெண். ஒன்றைக் கிளிக் செய்து Zuro-விடம் அதைப் பற்றிக் கேளுங்கள்.',
			'reports.chapters.emptyTitle' => 'இன்னும் அத்தியாயங்கள் இல்லை',
			'reports.chapters.emptyBody' => 'பதில்கள் மதிப்பிடப்படும்போது அத்தியாயங்கள் நிரம்பும்.',
			'reports.chapters.ask' => ({required Object name}) => '${name} பற்றி Zuro-விடம் கேள்',
			'reports.chapters.paler' => 'வெளிர் பட்டைகள் 60%-க்குக் கீழ் உள்ளவை.',
			'reports.chapters.tip' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${name}: ${n} பதிலில் ${pct}', other: '${name}: ${n} பதில்களில் ${pct}', ), 
			'reports.chapters.rowLabel' => ({required Object name, required Object pct}) => '${name}, ${pct}. இதைப் பற்றி Zuro-விடம் கேளுங்கள்',
			'reports.chapters.studentSub' => ({required Object name}) => 'பட்டை: ${name}. கோடு: வகுப்பு.',
			'reports.chapters.studentTip' => ({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (வகுப்பு ${classPct})',
			'reports.csv.title' => 'Tarklo அறிக்கை',
			'reports.csv.period' => 'காலம்',
			'reports.csv.range' => ({required Object from, required Object to}) => '${from} முதல் ${to} வரை',
			'reports.csv.summary' => 'சுருக்கம்',
			'reports.csv.measure' => 'அளவீடு',
			'reports.csv.value' => 'மதிப்பு',
			'reports.csv.change' => 'கடந்த மாதத்துடன் மாற்றம் (புள்ளிகள்)',
			'reports.csv.average' => 'சராசரி (%)',
			'reports.csv.onTimeRate' => 'நேரத்தில் சமர்ப்பித்தவை (%)',
			'reports.csv.answersMarked' => 'மதிப்பிடப்பட்ட பதில்கள்',
			'reports.csv.autoMarked' => 'தானாக மதிப்பிடப்பட்டவை',
			'reports.csv.toWatch' => 'கவனிக்க வேண்டிய மாணவர்கள்',
			'reports.csv.weekly' => 'வாராந்திர சராசரி (%)',
			'reports.csv.weekStarting' => 'வாரத் தொடக்கம்',
			'reports.csv.chapters' => 'அத்தியாயங்கள்',
			'reports.csv.chapter' => 'அத்தியாயம்',
			'reports.csv.answers' => 'பதில்கள்',
			'reports.csv.byType' => 'கேள்வி வகை வாரியாக சராசரி',
			'reports.csv.type' => 'வகை',
			'reports.csv.latestTest' => 'சமீபத்திய தேர்வு',
			'reports.csv.score' => 'மதிப்பெண் (%)',
			'reports.csv.needLook' => 'கவனிக்க வேண்டிய மாணவர்கள்',
			'reports.csv.student' => 'மாணவர்',
			'reports.csv.className' => 'வகுப்பு',
			'reports.csv.pointsDown' => 'குறைந்த புள்ளிகள்',
			'reports.csv.trend' => 'போக்கு (%)',
			'reports.csv.weakestChapter' => 'பலவீனமான அத்தியாயம்',
			'reports.csv.rollNo' => 'ரோல் எண்',
			'reports.csv.classAverage' => 'வகுப்பு சராசரி (%)',
			'reports.csv.handedIn' => 'சமர்ப்பித்தவை',
			'reports.csv.onTime' => 'நேரத்தில்',
			'reports.csv.late' => 'தாமதம்',
			'reports.csv.missing' => 'சமர்ப்பிக்கவில்லை',
			'reports.csv.standing' => 'இடம்',
			'reports.csv.standingOf' => ({required Object total, required Object rank}) => '${total}-இல் ${rank}',
			'reports.csv.work' => 'வேலை',
			'reports.csv.assignment' => 'அசைன்மென்ட்',
			'reports.csv.due' => 'கடைசி தேதி',
			'reports.csv.status' => 'நிலை',
			'reports.csv.lostByType' => 'கேள்வி வகை வாரியாக இழந்த மதிப்பெண்கள்',
			'reports.csv.lost' => 'இழப்பு',
			'reports.csv.possible' => 'மொத்தம்',
			'reports.empty.title' => 'மதிப்பெண்கள் வெளியிடப்பட்டதும் அறிக்கைகள் நிரம்பும்',
			'reports.empty.body' => ({required Object period}) => '${period} எதுவும் மதிப்பிடப்படவில்லை. ஒரு அசைன்மென்டிலிருந்து மதிப்பெண்களை வெளியிடுங்கள், அல்லது இன்னும் பின்னோக்கிப் பாருங்கள்.',
			'reports.empty.bodyIn' => ({required Object className, required Object period}) => '${className} வகுப்பில் ${period} எதுவும் மதிப்பிடப்படவில்லை. ஒரு அசைன்மென்டிலிருந்து மதிப்பெண்களை வெளியிடுங்கள், அல்லது இன்னும் பின்னோக்கிப் பாருங்கள்.',
			'reports.empty.showSixMonths' => 'கடந்த 6 மாதங்களைக் காட்டு',
			'reports.errors.classes' => 'உங்கள் வகுப்புகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'reports.errors.overview' => 'அறிக்கையை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'reports.errors.student' => 'இந்த மாணவரின் அறிக்கையை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'reports.errors.rosters' => 'உங்கள் மாணவர்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'reports.errors.studentNotFound' => 'உங்கள் வகுப்புகளில் அந்த மாணவரைக் காணவில்லை.',
			'reports.errors.reportCards' => 'அறிக்கை அட்டைகளை உருவாக்க முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'reports.errors.file' => 'கோப்பைச் சேமிக்க முடியவில்லை. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.',
			'reports.errors.noStudents' => ({required Object className}) => '${className} வகுப்பில் இன்னும் மாணவர்கள் இல்லை.',
			'reports.export.export' => 'ஏற்றுமதி',
			'reports.export.exporting' => 'ஏற்றுமதி செய்கிறது…',
			'reports.export.reportAsPdf' => 'அறிக்கை PDF-ஆக',
			'reports.export.marksSheet' => 'மதிப்பெண்கள் விரிதாளாக',
			'reports.export.cardAsPdf' => 'அறிக்கை அட்டை PDF-ஆக',
			'reports.export.cardForEach' => 'ஒவ்வொரு மாணவருக்கும் அறிக்கை அட்டை',
			'reports.export.pickClass' => 'வகுப்பைத் தேர்ந்தெடுங்கள்',
			'reports.export.tryAgain' => 'மீண்டும் முயல்',
			'reports.export.close' => 'மூடு',
			'reports.export.cancel' => 'ரத்து செய்',
			'reports.export.whichClass' => 'எந்த வகுப்புக்கான அறிக்கை அட்டைகள்?',
			'reports.export.oneClassAtATime' => 'அறிக்கை அட்டைகள் ஒரு நேரத்தில் ஒரு வகுப்புக்கு உருவாக்கப்படும், ஒவ்வொரு மாணவருக்கும் ஒரு பக்கம்.',
			'reports.export.making' => ({required Object className}) => '${className} வகுப்புக்கான அறிக்கை அட்டைகள் உருவாகின்றன',
			'reports.export.finding' => ({required Object className}) => '${className} வகுப்பின் மாணவர்களைத் தேடுகிறது…',
			'reports.export.progress' => ({required Object total, required Object done}) => '${total}-இல் ${done}',
			'reports.export.savedCards' => ({required Object className, required Object file}) => '${className} வகுப்புக்கான அறிக்கை அட்டைகள் ${file} எனச் சேமிக்கப்பட்டன',
			'reports.export.saved' => ({required Object file}) => '${file} சேமிக்கப்பட்டது',
			'reports.filters.classes' => 'வகுப்புகள்',
			'reports.filters.oneStudent' => 'ஒரு மாணவர்',
			'reports.filters.allClasses' => 'எல்லா வகுப்புகளும்',
			'reports.format.due.todayAt' => ({required Object time}) => 'இன்று ${time}-க்குள் சமர்ப்பிக்க வேண்டும்',
			'reports.format.due.tomorrowAt' => ({required Object time}) => 'நாளை ${time}-க்குள் சமர்ப்பிக்க வேண்டும்',
			'reports.format.due.closedYesterday' => 'நேற்று முடிந்தது',
			'reports.format.due.closed' => ({required Object date}) => '${date} அன்று முடிந்தது',
			'reports.format.due.on' => ({required Object date}) => '${date} வரை சமர்ப்பிக்கலாம்',
			'reports.header.overline' => 'அறிக்கைகள்',
			'reports.header.titleClasses' => 'உங்கள் வகுப்புகளின் முன்னேற்றம்',
			'reports.header.titleStudent' => ({required Object name}) => '${name}-இன் முன்னேற்றம்',
			'reports.header.thisStudent' => 'இந்த மாணவர்',
			'reports.header.roll' => ({required Object no}) => 'ரோல் எண் ${no}',
			'reports.header.summaryAll' => ({required Object classes, required Object students}) => '${classes}, ${students}',
			'reports.header.summaryOne' => ({required Object className, required Object students}) => '${className} · ${students}',
			'reports.header.classCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வகுப்பு', other: '${n} வகுப்புகள்', ), 
			'reports.header.studentCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர்', other: '${n} மாணவர்கள்', ), 
			'reports.kpi.average' => 'சராசரி',
			'reports.kpi.classAverage' => 'வகுப்பு சராசரி',
			'reports.kpi.onTime' => 'நேரத்தில் சமர்ப்பித்தவை',
			'reports.kpi.answersMarked' => 'மதிப்பிடப்பட்ட பதில்கள்',
			'reports.kpi.toWatch' => 'கவனிக்க வேண்டிய மாணவர்கள்',
			'reports.kpi.autoMarked' => ({required Object count}) => '${count} உங்களுக்காகத் தானாக மதிப்பிடப்பட்டன',
			'reports.kpi.keepingUp' => 'எல்லோரும் ஈடுகொடுக்கிறார்கள்',
			'reports.kpi.watchRule' => 'வகுப்பைவிட 10+ புள்ளிகள் குறைவு, அல்லது சரிவு',
			'reports.kpi.noEarlier' => 'ஒப்பிட முந்தைய மதிப்பெண்கள் இல்லை',
			'reports.kpi.noChange' => 'மாற்றம் இல்லை',
			'reports.kpi.noChangeNote' => ({required Object note}) => '${note} மாற்றம் இல்லை',
			'reports.kpi.vsLastMonth' => 'கடந்த மாதத்துடன் ஒப்பிடும்போது',
			'reports.kpi.points' => ({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${sign}${n} புள்ளி', other: '${sign}${n} புள்ளிகள்', ), 
			'reports.labels.status.onTime' => 'நேரத்தில்',
			'reports.labels.status.late' => 'தாமதம்',
			'reports.labels.status.missing' => 'சமர்ப்பிக்கவில்லை',
			'reports.labels.status.none' => 'இன்னும் கடைசி தேதி வரவில்லை',
			'reports.labels.type.mcq' => 'MCQ',
			'reports.labels.type.msq' => 'MSQ',
			'reports.labels.type.nat' => 'எண் விடை',
			'reports.labels.type.subjective' => 'எழுத்து',
			'reports.labels.type.fillBlank' => 'கோடிட்ட இடங்களை நிரப்புக',
			'reports.labels.type.match' => 'பொருத்துக',
			'reports.labels.type.ordering' => 'வரிசைப்படுத்துக',
			'reports.labels.standingTop' => ({required Object pct}) => 'முதல் ${pct}%',
			'reports.labels.standingLower' => ({required Object pct}) => 'கடைசி ${pct}%',
			'reports.labels.ordinal' => ({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('ta'))(n, one: '${n}', two: '${n}', few: '${n}', other: '${n}', ), 
			'reports.lost.title' => 'மதிப்பெண்கள் எங்கே போகின்றன',
			'reports.lost.sub' => ({required Object period, required Object name}) => '${period} ${name} இழந்த மதிப்பெண்கள், கேள்வி வகை வாரியாக',
			'reports.lost.noAnswers' => 'இன்னும் மதிப்பிடப்பட்ட பதில்கள் இல்லை.',
			'reports.lost.noneLost' => 'இதுவரை மதிப்பெண்கள் இழக்கப்படவில்லை.',
			'reports.lost.lost' => 'இழப்பு',
			'reports.lost.ofMarks' => ({required Object possible, required Object lost}) => '${possible}-இல் ${lost}',
			'reports.lost.label' => ({required Object type, required Object possible, required Object lost}) => '${type}: ${possible}-இல் ${lost} மதிப்பெண்கள் இழப்பு',
			'reports.page.loading' => 'உங்கள் அறிக்கைகள் ஏற்றப்படுகின்றன…',
			'reports.page.loadingReport' => 'அறிக்கை ஏற்றப்படுகிறது…',
			'reports.page.emptyTitle' => 'இன்னும் வகுப்புகள் இல்லை',
			'reports.page.emptyBody' => 'ஒரு வகுப்பும் அதன் மதிப்பிடப்பட்ட வேலையும் இருந்தால் அறிக்கைகள் நிரம்பும். முதலில் ஒரு வகுப்பை உருவாக்குங்கள்.',
			'reports.page.createClass' => 'வகுப்பை உருவாக்கு',
			'reports.period.label.w4' => 'கடந்த மாதம்',
			'reports.period.label.w8' => 'கடந்த 2 மாதங்கள்',
			'reports.period.label.w12' => 'இந்தப் பருவம்',
			'reports.period.label.w26' => 'கடந்த 6 மாதங்கள்',
			'reports.period.phrase.w4' => 'கடந்த மாதம்',
			'reports.period.phrase.w8' => 'கடந்த 2 மாதங்கள்',
			'reports.period.phrase.w12' => 'இந்தப் பருவம்',
			'reports.period.phrase.w26' => 'கடந்த 6 மாதங்கள்',
			'reports.period.lastWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'கடந்த ${n} வாரம்', other: 'கடந்த ${n} வாரங்கள்', ), 
			'reports.period.weeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வாரம்', other: '${n} வாரங்கள்', ), 
			'reports.period.semantic' => ({required Object label}) => 'காலம்: ${label}',
			'reports.picker.pick' => 'மாணவரைத் தேர்ந்தெடுங்கள்',
			'reports.picker.label' => ({required Object name}) => 'மாணவரைத் தேர்ந்தெடுங்கள். இப்போது ${name} காட்டப்படுகிறது',
			'reports.picker.find' => 'மாணவரைத் தேடுங்கள்',
			'reports.picker.toWatch' => 'கவனிக்க',
			'reports.picker.none' => 'இன்னும் எந்த மாணவரும் உங்கள் வகுப்புகளில் சேரவில்லை.',
			'reports.picker.noMatch' => ({required Object query}) => '"${query}" உடன் பொருந்துபவர் யாருமில்லை.',
			'reports.picker.item' => ({required Object name, required Object className}) => '${name}, ${className}',
			'reports.spread.title' => 'மதிப்பெண் பரவல்',
			'reports.spread.subNone' => 'சமீபத்தில் மதிப்பிடப்பட்ட தேர்வு இங்கே தெரியும்.',
			'reports.spread.sub' => ({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${title} · ${className} · ${n} மாணவர் · சராசரி ${pct} (அடர் பட்டை)', other: '${title} · ${className} · ${n} மாணவர்கள் · சராசரி ${pct} (அடர் பட்டை)', ), 
			'reports.spread.emptyTitle' => 'இன்னும் மதிப்பிடப்பட்ட தேர்வு இல்லை',
			'reports.spread.emptyBody' => 'ஒரு தேர்வு மதிப்பிடப்பட்டதும், அதன் மதிப்பெண்கள் இங்கே பரவலாகத் தெரியும்.',
			'reports.spread.byType' => 'கேள்வி வகை வாரியாக',
			'reports.spread.noType' => 'இன்னும் வகை வாரியாக எந்தப் பதிலும் மதிப்பிடப்படவில்லை.',
			'reports.spread.band' => ({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} மாணவர் ${range} பெற்றார்', other: '${n} மாணவர்கள் ${range} பெற்றனர்', ), 
			'reports.spread.typeValue' => ({required Object type, required Object pct}) => '${type}: ${pct}',
			'reports.student.noStudentsTitle' => 'இன்னும் மாணவர்கள் இல்லை',
			'reports.student.noStudentsBody' => 'மாணவர்கள் உங்கள் வகுப்பில் குறியீட்டுடன் சேர்ந்ததும் இங்கே தெரிவார்கள்.',
			'reports.student.goClasses' => 'வகுப்புகளுக்குச் செல்',
			'reports.student.noWorkTitle' => ({required Object name}) => '${name}-இடமிருந்து இன்னும் வேலை இல்லை',
			'reports.student.noWorkBody' => ({required Object className}) => '${className} வகுப்பின் ஒரு அசைன்மென்ட் மதிப்பிடப்பட்டு வெளியிடப்பட்டதும் மதிப்பெண்கள் இங்கே தெரியும்.',
			'reports.student.draftNote' => 'பெற்றோருக்கான குறிப்பை வரை',
			'reports.student.card' => 'அறிக்கை அட்டை',
			'reports.student.making' => 'உருவாக்குகிறது…',
			'reports.student.drafting' => ({required Object name}) => 'Zuro ${name} பற்றிய குறிப்பை வரைகிறது',
			'reports.student.noteTitle' => 'பெற்றோருக்கான குறிப்பு',
			'reports.student.noteBody' => ({required Object name}) => 'Zuro ${name}-இன் அறிக்கையிலிருந்து குறிப்பை வரையும்; அது ${name}-இன் சுயவிவரத்தில் உள்ள பெற்றோர் தொடர்புக்குச் செல்லும் முன் நீங்கள் அதைத் திருத்தலாம்.',
			'reports.student.onTimeOf' => ({required Object total, required Object done}) => '${total}-இல் ${done}',
			'reports.student.nothingDue' => 'இன்னும் சமர்ப்பிக்க எதுவும் இல்லை',
			'reports.student.neverLate' => 'ஒருபோதும் தாமதமில்லை',
			'reports.student.late' => ({required Object n}) => '${n} தாமதம்',
			'reports.student.missing' => ({required Object n}) => '${n} சமர்ப்பிக்கவில்லை',
			'reports.student.classAverage' => ({required Object pct}) => 'வகுப்பு சராசரி ${pct}',
			'reports.student.pilo' => 'Pilo உடன் பயிற்சி',
			'reports.student.notTracked' => 'இன்னும் கண்காணிக்கப்படவில்லை',
			'reports.student.piloNote' => 'பயிற்சி கண்காணிக்கப்படும்போது Pilo உடனான நிமிடங்கள் இங்கே தெரியும்',
			'reports.student.standing' => 'வகுப்பில் இடம்',
			'reports.student.standingNone' => 'இன்னும் போதிய மதிப்பெண்கள் இல்லை',
			'reports.student.standingLine' => ({required Object className, required Object total, required Object rank}) => '${className} வகுப்பில் சராசரி அடிப்படையில் ${total}-இல் இடம் ${rank}',
			'reports.watchlist.title' => 'கவனிக்க வேண்டிய மாணவர்கள்',
			'reports.watchlist.sub' => 'தங்கள் வகுப்பைவிட 10 அல்லது அதற்கு மேற்பட்ட புள்ளிகள் குறைவு, அல்லது சமீபத்திய வேலையில் சரிவு',
			'reports.watchlist.none' => 'இப்போது யாரையும் கவனிக்கத் தேவையில்லை. யாரும் தங்கள் வகுப்பைவிட 10 புள்ளிகள் குறைவாகவோ சரிந்தோ இல்லை.',
			'reports.watchlist.student' => 'மாணவர்',
			'reports.watchlist.average' => 'சராசரி',
			'reports.watchlist.trend' => 'போக்கு',
			'reports.watchlist.weakest' => 'பலவீனம்',
			'reports.watchlist.openReport' => ({required Object name}) => '${name}-இன் அறிக்கையைத் திற',
			'reports.watchlist.avgLabel' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'சராசரி ${pct}, ${n} புள்ளி குறைவு', other: 'சராசரி ${pct}, ${n} புள்ளிகள் குறைவு', ), 
			'reports.watchlist.trendLabel' => ({required Object values}) => 'போக்கு ${values}',
			'reports.watchlist.practice' => 'பயிற்சித் தொகுப்பு',
			'reports.watchlist.working' => 'Zuro செய்கிறது',
			'reports.watchlist.makePractice' => 'பயிற்சித் தொகுப்பை உருவாக்கு',
			'reports.weekly.title' => 'காலப்போக்கில் சராசரி',
			'reports.weekly.sub' => 'மதிப்பிடப்பட்ட வேலையின் வாராந்திர சராசரி',
			'reports.weekly.all' => 'அனைத்தும்',
			'reports.weekly.noMarks' => 'மதிப்பெண்கள் இல்லை',
			'reports.weekly.weekOf' => ({required Object date}) => '${date} வாரம்',
			'reports.weekly.chart' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: 'வாராந்திர சராசரி வரைபடம், ${n} வாரம். சமீபத்திய வாரம் ${pct}. ஒவ்வொரு வாரத்தையும் படிக்க இடது, வலது அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.', other: 'வாராந்திர சராசரி வரைபடம், ${n} வாரங்கள். சமீபத்திய வாரம் ${pct}. ஒவ்வொரு வாரத்தையும் படிக்க இடது, வலது அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.', ), 
			'reports.weekly.showNumbers' => 'எண்களைக் காட்டு',
			'reports.weekly.hideNumbers' => 'எண்களை மறை',
			'reports.weekly.emptyTitle' => 'காட்ட வாரங்கள் இல்லை',
			'reports.weekly.emptyBody' => 'மதிப்பிடப்பட்ட வேலை இங்கே வாரம் வாரமாகத் தெரியும்.',
			'reports.weekly.colWeek' => 'வாரம்',
			'reports.weekly.colAll' => 'அனைத்தும்',
			'reports.weekly.showAll' => 'எல்லா வகுப்புகளையும் காட்டு',
			'reports.weekly.show' => ({required Object className}) => '${className} வகுப்பைக் காட்டு',
			'reports.work.title' => 'ஒவ்வொரு வேலையும்',
			'reports.work.sub' => 'ஒவ்வொரு அசைன்மென்டிலும் வகுப்பு சராசரியுடன் ஒப்பிட்ட மதிப்பெண்',
			'reports.work.classAverage' => 'வகுப்பு சராசரி',
			'reports.work.missing' => 'சமர்ப்பிக்கவில்லை',
			'reports.work.emptyTitle' => 'இன்னும் வரைய எதுவும் இல்லை',
			'reports.work.emptyBody' => 'வேலைக்கான கடைசி தேதி வந்ததும் அது இங்கே தெரியும்.',
			'reports.work.notMarkedYet' => 'இன்னும் மதிப்பிடப்படவில்லை',
			'reports.work.classShort' => 'வகுப்பு',
			'reports.work.handedLate' => 'தாமதமாகச் சமர்ப்பித்தது',
			'reports.work.chart' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${n} வேலையில் ${name}-இன் மதிப்பெண்கள், வகுப்பு சராசரியுடன் ஒப்பிடப்பட்டவை. ஒவ்வொன்றையும் படிக்க அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.', other: '${n} வேலைகளில் ${name}-இன் மதிப்பெண்கள், வகுப்பு சராசரியுடன் ஒப்பிடப்பட்டவை. ஒவ்வொன்றையும் படிக்க அம்புக்குறி விசைகளைப் பயன்படுத்துங்கள்.', ), 
			'reports.zuro.action' => 'பயிற்சித் தொகுப்பை உருவாக்கு',
			'reports.zuro.asking' => 'Zuro-விடம் கேட்கிறது…',
			'reports.zuro.weakest' => 'பலவீனமான அத்தியாயம்',
			'reports.zuro.focusOverline' => ({required Object name}) => 'Zuro · ${name}',
			'reports.zuro.focusAll' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${name}-இன் சராசரி ${n} பதிலில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.', other: '${name}-இன் சராசரி ${n} பதில்களில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.', ), 
			'reports.zuro.focusIn' => ({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(n, one: '${className} வகுப்பில் ${name}-இன் சராசரி ${n} பதிலில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.', other: '${className} வகுப்பில் ${name}-இன் சராசரி ${n} பதில்களில் ${pct}. Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும், எளிய கேள்விகள் முதலில்.', ), 
			'reports.zuro.weakAll' => ({required Object name, required Object pct}) => 'உங்கள் எல்லா வகுப்புகளிலும் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct}. அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.',
			'reports.zuro.weakAllIn' => ({required Object name, required Object pct, required Object className}) => 'உங்கள் எல்லா வகுப்புகளிலும் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct} (${className}). அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.',
			'reports.zuro.weakIn' => ({required Object className, required Object name, required Object pct}) => '${className} வகுப்பில் ${name} மிகவும் பலவீனமான அத்தியாயம், ${pct}. அடுத்த தேர்வுக்கு முன் Zuro அதற்கு ஒரு சிறிய பயிற்சித் தொகுப்பை உருவாக்கும்.',
			'reports.zuro.none' => 'இன்னும் எந்த அத்தியாயமும் தனித்துத் தெரியவில்லை. மேலும் பதில்கள் மதிப்பிடப்பட்டதும், மீண்டும் பார்க்க வேண்டிய அத்தியாயம் இங்கே தெரியும்.',
			'reports.zuro.studentRead' => ({required Object name}) => '${name} பற்றிய Zuro-வின் பார்வை',
			'reports.zuro.studentBody' => ({required Object name}) => '${name} பற்றிய Zuro-வின் பார்வை இங்கே வரும்: எது நன்றாக நடக்கிறது, எந்த அத்தியாயத்தில் உழைக்க வேண்டும், அதற்கேற்ற ஒரு பயிற்சித் தொகுப்பு.',
			'teacherProfile.account.title' => 'உள்நுழைவும் சாதனங்களும்',
			'teacherProfile.account.signedIn' => 'உள்நுழைந்த கணக்கு',
			'teacherProfile.account.password' => 'கடவுச்சொல்',
			'teacherProfile.account.passwordHelp' => ({required Object email}) => 'மின்னஞ்சல் மூலம் அமையுங்கள் அல்லது மாற்றுங்கள். ${email} முகவரிக்கு ஒரு இணைப்பை அனுப்புவோம்.',
			'teacherProfile.account.passwordButton' => 'எனக்கு இணைப்பை மின்னஞ்சல் செய்',
			'teacherProfile.account.passwordSending' => 'அனுப்புகிறது…',
			'teacherProfile.account.passwordSent' => 'கடவுச்சொல்லை அமைப்பதற்கான இணைப்பை உங்களுக்கு மின்னஞ்சல் செய்துள்ளோம்',
			'teacherProfile.account.passwordError' => 'மின்னஞ்சலை அனுப்ப முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'teacherProfile.account.email' => 'மின்னஞ்சல் முகவரி',
			'teacherProfile.account.emailHelp' => 'இதை மாற்றினால் புதிய முகவரிக்கு உறுதிப்படுத்தல் அனுப்பப்படும். அதுவரை பழையது செயல்படும்.',
			'teacherProfile.account.devices' => 'இவற்றில் உள்நுழைந்துள்ளீர்கள்',
			'teacherProfile.account.thisDevice' => 'இந்த உலாவி',
			'teacherProfile.account.thisDevicePill' => 'இந்தச் சாதனம்',
			'teacherProfile.account.otherDevices' => 'மற்ற சாதனங்கள் இன்னும் பட்டியலிடப்படவில்லை.',
			'teacherProfile.account.signOut' => 'வெளியேறு',
			'teacherProfile.account.changeEmail' => 'மின்னஞ்சலை மாற்று',
			'teacherProfile.billing.title' => 'திட்டமும் கட்டணமும்',
			'teacherProfile.billing.sub' => 'மாணவர்களிடம் ஒருபோதும் கட்டணம் வசூலிக்கப்படுவதில்லை; அவர்கள் மதிப்பிடப்பட்ட தங்கள் வேலையைப் பார்க்கும் உரிமையையும் இழப்பதில்லை.',
			'teacherProfile.billing.soonTitle' => 'கட்டணம் இன்னும் தொடங்கவில்லை',
			'teacherProfile.billing.soonBody' => 'இப்போது எந்தக் கட்டணமும் வசூலிக்கப்படவில்லை. திட்டங்கள் தொடங்கும்போது உங்கள் திட்டம், புதுப்பிப்பு, விலைப்பட்டியல்கள், கட்டண முறை ஆகியவை இங்கே தெரியும்.',
			'teacherProfile.billing.points.0' => 'உங்கள் திட்டமும் அது எப்போது புதுப்பிக்கப்படும் என்பதும்',
			'teacherProfile.billing.points.1' => 'இந்த மாதம் Zuro செய்த செயல்கள்',
			'teacherProfile.billing.points.2' => 'GST பதிவிறக்கங்களுடன் விலைப்பட்டியல்கள்',
			'teacherProfile.billing.points.3' => 'கட்டண முறை',
			'teacherProfile.data.title' => 'உங்கள் தரவு',
			'teacherProfile.data.download' => 'என் தரவைப் பதிவிறக்கு',
			'teacherProfile.data.downloadHelp' => 'உங்கள் சுயவிவரம், அமைப்புகள், வகுப்புகள், பணிகள், சந்தேகங்கள் ஒரே கோப்பாக.',
			'teacherProfile.data.downloadButton' => 'பதிவிறக்கு',
			'teacherProfile.data.downloading' => 'தயாராகிறது…',
			'teacherProfile.data.downloaded' => 'பதிவிறக்கப்பட்டது',
			'teacherProfile.data.downloadError' => 'உங்கள் தரவைப் பதிவிறக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'teacherProfile.data.delete' => 'என் கணக்கை நீக்கு',
			'teacherProfile.data.deleteHelp' => 'கணக்கை நீக்குவது இன்னும் செயலியில் இல்லை.',
			'teacherProfile.notify.title' => 'அறிவிப்புகள்',
			'teacherProfile.notify.sub' => 'ஒவ்வொன்றும் உங்களை எங்கே சென்றடைய வேண்டும் என்பதைத் தேர்ந்தெடுங்கள். கணக்கு, பாதுகாப்பு மின்னஞ்சல்கள் எப்போதும் வரும்; உள்நுழைவு எச்சரிக்கையோ ரசீதோ தவறாது.',
			'teacherProfile.notify.colWhat' => 'என்ன',
			'teacherProfile.notify.colApp' => 'Tarklo-வில்',
			'teacherProfile.notify.colEmail' => 'மின்னஞ்சல்',
			'teacherProfile.notify.required' => 'கட்டாயம்',
			'teacherProfile.notify.inApp' => ({required Object what}) => '${what}, Tarklo-வில்',
			'teacherProfile.notify.byEmail' => ({required Object what}) => '${what}, மின்னஞ்சலில்',
			'teacherProfile.notify.groups.classes' => 'வகுப்புகள்',
			'teacherProfile.notify.groups.marking' => 'மதிப்பீடு',
			'teacherProfile.notify.groups.doubts' => 'சந்தேகங்கள்',
			'teacherProfile.notify.groups.summaries' => 'சுருக்கங்கள்',
			'teacherProfile.notify.groups.alwaysOn' => 'எப்போதும் இயக்கத்தில்',
			'teacherProfile.notify.events.homeworkHandedIn.title' => 'வீட்டுப்பாடம் சமர்ப்பிக்கப்பட்டது',
			'teacherProfile.notify.events.homeworkHandedIn.detail' => 'மாணவர்கள் சமர்ப்பிக்கும்போது, ஒவ்வொரு பணிக்கும் தொகுத்து',
			'teacherProfile.notify.events.studentsJoined.title' => 'மாணவர்கள் வகுப்பில் சேர்ந்தனர்',
			'teacherProfile.notify.events.studentsJoined.detail' => 'குறியீட்டுடன் யாராவது சேர்ந்திருந்தால், நாளுக்கு ஒரு முறை',
			'teacherProfile.notify.events.classComments.title' => 'வகுப்புப் பதிவுகளில் கருத்துகள்',
			'teacherProfile.notify.events.classComments.detail' => '',
			'teacherProfile.notify.events.zuroDraftedMarks.title' => 'Zuro மதிப்பெண் வரைவு தயாரித்தது',
			'teacherProfile.notify.events.zuroDraftedMarks.detail' => 'எழுத்துப் பதில்கள் உங்கள் பார்வைக்குத் தயார்',
			'teacherProfile.notify.events.extensionRequests.title' => 'கூடுதல் நேரம் கேட்டனர்',
			'teacherProfile.notify.events.extensionRequests.detail' => 'ஒரு மாணவர் நீட்டிப்பு கேட்டார்',
			'teacherProfile.notify.events.markQuestions.title' => 'மதிப்பெண் பற்றிக் கேட்டனர்',
			'teacherProfile.notify.events.markQuestions.detail' => 'ஒரு மாணவர் ஒரு மதிப்பெண்ணைப் பற்றிக் கேள்வி எழுப்பினார்',
			'teacherProfile.notify.events.doubtsDigest.title' => 'சந்தேகங்களின் சுருக்கம்',
			'teacherProfile.notify.events.doubtsDigest.detail' => 'Zuro தொகுத்த திறந்த சந்தேகங்கள், நாளுக்கு ஒரு முறை',
			'teacherProfile.notify.events.urgentDoubts.title' => 'அவசரச் சந்தேகங்கள்',
			'teacherProfile.notify.events.urgentDoubts.detail' => 'தேர்வுக்கு முன் பல மாணவர்கள் தடுமாறுகிறார்கள்',
			'teacherProfile.notify.events.weeklySummary.title' => 'வாராந்திரச் சுருக்கம்',
			'teacherProfile.notify.events.weeklySummary.detail' => 'மிச்சமான நேரம், வகுப்புகள் எங்கே தடுமாறுகின்றன',
			'teacherProfile.notify.events.productNews.title' => 'தயாரிப்புச் செய்திகள்',
			'teacherProfile.notify.events.productNews.detail' => 'புதிய வசதிகள். மாதத்துக்கு இரண்டு முறைக்கு மேல் இல்லை',
			'teacherProfile.notify.events.account.title' => 'கணக்கும் பாதுகாப்பும்',
			'teacherProfile.notify.events.account.detail' => 'உள்நுழைவு எச்சரிக்கைகள், கடவுச்சொல், மின்னஞ்சல் மாற்றங்கள்',
			'teacherProfile.notify.events.billing.title' => 'கட்டணம்',
			'teacherProfile.notify.events.billing.detail' => 'ரசீதுகள், தோல்வியடைந்த கட்டணங்கள், சோதனைக் காலத்தின் முடிவு',
			'teacherProfile.notify.digestBefore' => 'சந்தேகங்களின் சுருக்கத்தை அனுப்பு',
			'teacherProfile.notify.digestLabel' => 'சுருக்கத்தின் நேரம்',
			'teacherProfile.notify.weeklyBefore' => 'வாராந்திரச் சுருக்கம்',
			'teacherProfile.notify.weeklyLabel' => 'வாராந்திரச் சுருக்கத்தின் நாள்',
			'teacherProfile.notify.weekly.sunday' => 'ஞாயிறு, மாலை 6 மணி',
			'teacherProfile.notify.weekly.saturday' => 'சனி, மாலை 6 மணி',
			'teacherProfile.notify.weekly.monday' => 'திங்கள், காலை 7 மணி',
			'teacherProfile.notify.quiet' => 'அமைதி நேரம்',
			'teacherProfile.notify.quietHelp' => ({required Object from, required Object to}) => '${from} முதல் ${to} வரை அறிவிப்புகளோ மின்னஞ்சல்களோ இல்லை.',
			'teacherProfile.page.title' => 'சுயவிவரமும் அமைப்புகளும்',
			'teacherProfile.page.sub' => 'உங்கள் விவரங்கள், Zuro உங்களுக்காக எப்படி வேலை செய்கிறது, நாங்கள் உங்களுக்கு என்ன மின்னஞ்சல் அனுப்புகிறோம், உங்கள் திட்டம்.',
			'teacherProfile.page.loading' => 'உங்கள் அமைப்புகள் ஏற்றப்படுகின்றன…',
			'teacherProfile.page.loadError' => 'அமைப்புகளை ஏற்ற முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'teacherProfile.page.saveError' => 'இதைச் சேமிக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'teacherProfile.page.navLabel' => 'அமைப்புகளின் பிரிவுகள்',
			'teacherProfile.page.soon' => 'விரைவில்',
			'teacherProfile.page.sections.profile' => 'சுயவிவரம்',
			'teacherProfile.page.sections.teaching' => 'கற்பித்தல்',
			'teacherProfile.page.sections.zuro' => 'Zuro',
			'teacherProfile.page.sections.notify' => 'அறிவிப்புகள்',
			'teacherProfile.page.sections.billing' => 'திட்டமும் கட்டணமும்',
			'teacherProfile.page.sections.school' => 'பள்ளி',
			'teacherProfile.page.sections.account' => 'உள்நுழைவும் சாதனங்களும்',
			'teacherProfile.page.sections.data' => 'உங்கள் தரவு',
			'teacherProfile.profile.teacher' => 'ஆசிரியர்',
			'teacherProfile.profile.signedInAs' => ({required Object email}) => '${email} ஆக உள்நுழைந்துள்ளீர்கள்',
			'teacherProfile.profile.changePhoto' => 'படத்தை மாற்று',
			'teacherProfile.profile.photoSoon' => 'படங்கள் இன்னும் ஆதரிக்கப்படவில்லை',
			'teacherProfile.profile.displayName' => 'மாணவர்கள் பார்க்கும் பெயர்',
			'teacherProfile.profile.displayNameHelp' => 'வகுப்புப் பதிவுகளிலும் பதில்களிலும் காட்டப்படும். கீழே இருந்து தேர்ந்தெடுக்கலாம் அல்லது உங்கள் சொந்தப் பெயரை எழுதலாம்.',
			'teacherProfile.profile.firstName' => 'முதல் பெயர்',
			'teacherProfile.profile.lastName' => 'குடும்பப் பெயர்',
			'teacherProfile.profile.phone' => 'தொலைபேசி',
			'teacherProfile.profile.email' => 'மின்னஞ்சல்',
			'teacherProfile.profile.emailHelp' => 'இதை மாற்ற, உள்நுழைவும் சாதனங்களும் பகுதியைப் பாருங்கள்.',
			'teacherProfile.profile.language' => 'Tarklo மொழி',
			'teacherProfile.profile.languageHelp' => 'பொத்தான்கள், மெனுக்கள், Pilo சொல்வது. Hinglish தேர்ந்தால் செயலி ஆங்கிலத்திலேயே இருக்கும்.',
			'teacherProfile.profile.languageHinglish' => 'Hinglish',
			'teacherProfile.profile.bio' => 'மாணவர்களுக்கும் பெற்றோருக்கும் ஒரு வரி',
			'teacherProfile.profile.bioHint' => 'இயற்பியல், வகுப்பு 9 மற்றும் 10. உங்கள் சந்தேகங்களை Pilo வழியாகக் கேளுங்கள்; அடுத்த நாள் காலைக்குள் பதில் சொல்வேன்.',
			'teacherProfile.profile.firstNameRequired' => 'உங்கள் முதல் பெயரைச் சேருங்கள்.',
			'teacherProfile.profile.tooLong' => ({required Object max}) => '${max} எழுத்துகளுக்குள் வைத்துக்கொள்ளுங்கள்.',
			'teacherProfile.profile.phoneChars' => 'எண்களை மட்டும் பயன்படுத்துங்கள்; விரும்பினால் + மற்றும் நாட்டுக் குறியீடும்.',
			'teacherProfile.profile.phoneLength' => 'இந்த எண் சரியாகத் தெரியவில்லை. சரிபார்த்து மீண்டும் முயலுங்கள்.',
			'teacherProfile.profile.suggest.full' => ({required Object first, required Object last}) => '${first} ${last}',
			'teacherProfile.profile.suggest.first' => ({required Object first}) => '${first}',
			'teacherProfile.profile.suggest.ms' => ({required Object last}) => '${last} மேடம்',
			'teacherProfile.profile.suggest.mr' => ({required Object last}) => '${last} சார்',
			'teacherProfile.profile.suggest.maam' => ({required Object first}) => '${first} மேடம்',
			'teacherProfile.profile.suggest.sir' => ({required Object first}) => '${first} சார்',
			'teacherProfile.school.title' => 'பள்ளி',
			'teacherProfile.school.sub' => 'பகிரப்பட்ட வங்கிகளும் நேரசூசியும் உங்கள் பள்ளியிடமிருந்து வரும். உங்கள் சொந்த வகுப்புகளும் வங்கிகளும் உங்களுடையவையாகவே இருக்கும்.',
			'teacherProfile.school.soonTitle' => 'பள்ளிகள் இன்னும் இணைக்கப்படவில்லை',
			'teacherProfile.school.soonBody' => 'உங்கள் பள்ளி Tarklo-வில் இணைந்ததும் இங்கே தெரியும்; அது உங்களுடன் பகிரும் வங்கிகளும் நேரசூசியும் உட்பட. உங்கள் சொந்த வகுப்புகளும் வங்கிகளும் எப்போதும் உங்களுடையவையே.',
			'teacherProfile.teaching.title' => 'கற்பித்தல்',
			'teacherProfile.teaching.sub' => 'வினாக்களைத் தேர்ந்தெடுக்கவும், வினாத்தாள்களை அமைக்கவும், உங்கள் மதிப்பீட்டுடன் பொருந்தவும் Zuro இதைப் பயன்படுத்துகிறது.',
			'teacherProfile.teaching.subjects' => 'பாடங்கள்',
			'teacherProfile.teaching.noSubjects' => 'இன்னும் பாடங்கள் இல்லை',
			'teacherProfile.teaching.addSubject' => 'பாடம் சேர்',
			'teacherProfile.teaching.removeSubject' => ({required Object subject}) => '${subject} நீக்கு',
			'teacherProfile.teaching.addTitle' => 'ஒரு பாடத்தைச் சேருங்கள்',
			'teacherProfile.teaching.addBody' => 'வங்கிகளையும் வினாத்தாள்களையும் பரிந்துரைக்க Zuro இதைப் பயன்படுத்துகிறது.',
			'teacherProfile.teaching.addHint' => 'எடுத்துக்காட்டு: வேதியியல் (வகுப்பு 10)',
			'teacherProfile.teaching.add' => 'சேர்',
			'teacherProfile.teaching.cancel' => 'ரத்துசெய்',
			'teacherProfile.teaching.board' => 'வாரியம்',
			'teacherProfile.teaching.boardOther' => 'மாநில வாரியம், பிற',
			'teacherProfile.teaching.paperFormat' => 'வழக்கமான வினாத்தாள் வடிவம்',
			'teacherProfile.teaching.formatSections' => 'பிரிவுகள் A, B, C (வாரிய முறை)',
			'teacherProfile.teaching.formatList' => 'வினாக்களின் ஒரே பட்டியல்',
			'teacherProfile.teaching.roundMarks' => 'மதிப்பெண்களை முழுமையாக்கு',
			'teacherProfile.teaching.roundWhole' => 'முழு மதிப்பெண்கள்',
			'teacherProfile.teaching.roundHalf' => 'அரை மதிப்பெண்கள்',
			'teacherProfile.teaching.lateWork' => 'தாமதமாகச் சமர்ப்பிக்கும் வேலை',
			'teacherProfile.teaching.lateSeven' => '7 நாட்கள் வரை ஏற்று, தாமதம் எனக் குறி',
			'teacherProfile.teaching.lateUntil' => 'நான் மூடும் வரை ஏற்றுக்கொள்',
			'teacherProfile.teaching.lateNone' => 'ஏற்காதே',
			'teacherProfile.zuro.title' => 'Zuro',
			'teacherProfile.zuro.introTitle' => 'Zuro வரைவு தயாரிக்கிறது; முடிவு உங்களுடையது.',
			'teacherProfile.zuro.introBody' => 'நீங்கள் அனுப்பும் வரை எதுவும் மாணவர்களுக்குச் செல்லாது. Zuro எப்படிப் பேசுகிறது, உங்களுக்காக என்ன தயார் செய்கிறது என்பதை இந்த அமைப்புகள் மாற்றுகின்றன.',
			'teacherProfile.zuro.language' => 'Zuro மொழி',
			'teacherProfile.zuro.languageHelp' => 'பதில்களுக்கும் குரலுக்கும். நீங்கள் எந்த மொழியிலும் பேசலாம்.',
			'teacherProfile.zuro.langEn' => 'ஆங்கிலம்',
			'teacherProfile.zuro.langHinglish' => 'Hinglish',
			'teacherProfile.zuro.langHi' => 'இந்தி',
			'teacherProfile.zuro.readBack' => 'ஒவ்வொரு மாற்றத்துக்கும் முன் திரும்பச் சொல்வது',
			'teacherProfile.zuro.readBackHelp' => 'Zuro எதை உருவாக்கும், அனுப்பும் அல்லது மதிப்பிடும் என்று சொல்லி, உங்கள் சம்மதத்துக்காகக் காத்திருக்கும். எப்போதும் இயக்கத்தில்.',
			'teacherProfile.zuro.draftMarks' => 'எழுத்துப் பதில்கள் வந்ததும் மதிப்பெண் வரைவு தயாரி',
			'teacherProfile.zuro.draftMarksHelp' => 'வகுப்புகளில் உங்கள் பார்வைக்குத் தயாராக இருக்கும். நீங்கள் வெளியிடும் வரை மாணவர்களுக்கு எதுவும் தெரியாது.',
			'teacherProfile.zuro.groupDoubts' => 'மாணவர் சந்தேகங்களைத் தலைப்புகளாகத் தொகு',
			'teacherProfile.zuro.groupDoubtsHelp' => 'சந்தேகங்கள் பகுதி மாணவர்கள் எங்கே தடுமாறுகிறார்கள் என்பதையும், மீண்டும் கற்பிக்கும் பரிந்துரையையும் காட்டும்.',
			'teacherProfile.zuro.readDocs' => 'நான் பதிவேற்றிய ஆவணங்களை Zuro படிக்கட்டும்',
			'teacherProfile.zuro.readDocsHelp' => 'உங்கள் பாடத்திட்டம், குறிப்புகள், NCERT பாடங்கள்; இதனால் பதில்கள் பக்கத்தைக் குறிப்பிடும்.',
			'teacherProfile.zuro.voiceSpeed' => 'Zuro குரலின் வேகம்',
			'teacherProfile.zuro.voiceSpeedHelp' => 'Zuro உடன் பேச',
			'teacherProfile.zuro.slower' => 'மெதுவாக',
			'teacherProfile.zuro.normal' => 'வழக்கம்',
			'teacherProfile.zuro.faster' => 'வேகமாக',
			_ => null,
		};
	}
}
