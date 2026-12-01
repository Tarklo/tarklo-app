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
class TranslationsHi extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsHi _root = this; // ignore: unused_field

	@override 
	TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$assignments$hi assignments = _Translations$assignments$hi._(_root);
	@override late final _Translations$auth$hi auth = _Translations$auth$hi._(_root);
	@override late final _Translations$banks$hi banks = _Translations$banks$hi._(_root);
	@override late final _Translations$classes$hi classes = _Translations$classes$hi._(_root);
	@override late final _Translations$doubts$hi doubts = _Translations$doubts$hi._(_root);
	@override late final _Translations$home$hi home = _Translations$home$hi._(_root);
	@override late final _Translations$landing$hi landing = _Translations$landing$hi._(_root);
	@override late final _Translations$papers$hi papers = _Translations$papers$hi._(_root);
	@override late final _Translations$reports$hi reports = _Translations$reports$hi._(_root);
	@override late final _Translations$teacherProfile$hi teacherProfile = _Translations$teacherProfile$hi._(_root);
}

// Path: assignments
class _Translations$assignments$hi extends Translations$assignments$en {
	_Translations$assignments$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$assigned$hi assigned = _Translations$assignments$assigned$hi._(_root);
	@override late final _Translations$assignments$basket$hi basket = _Translations$assignments$basket$hi._(_root);
	@override late final _Translations$assignments$classStep$hi classStep = _Translations$assignments$classStep$hi._(_root);
	@override late final _Translations$assignments$counts$hi counts = _Translations$assignments$counts$hi._(_root);
	@override late final _Translations$assignments$due$hi due = _Translations$assignments$due$hi._(_root);
	@override late final _Translations$assignments$errors$hi errors = _Translations$assignments$errors$hi._(_root);
	@override late final _Translations$assignments$footer$hi footer = _Translations$assignments$footer$hi._(_root);
	@override late final _Translations$assignments$kinds$hi kinds = _Translations$assignments$kinds$hi._(_root);
	@override late final _Translations$assignments$labels$hi labels = _Translations$assignments$labels$hi._(_root);
	@override late final _Translations$assignments$options$hi options = _Translations$assignments$options$hi._(_root);
	@override late final _Translations$assignments$page$hi page = _Translations$assignments$page$hi._(_root);
	@override late final _Translations$assignments$pick$hi pick = _Translations$assignments$pick$hi._(_root);
	@override late final _Translations$assignments$preview$hi preview = _Translations$assignments$preview$hi._(_root);
	@override late final _Translations$assignments$questions$hi questions = _Translations$assignments$questions$hi._(_root);
	@override late final _Translations$assignments$review$hi review = _Translations$assignments$review$hi._(_root);
	@override late final _Translations$assignments$settings$hi settings = _Translations$assignments$settings$hi._(_root);
	@override late final _Translations$assignments$sources$hi sources = _Translations$assignments$sources$hi._(_root);
	@override late final _Translations$assignments$steps$hi steps = _Translations$assignments$steps$hi._(_root);
	@override late final _Translations$assignments$summary$hi summary = _Translations$assignments$summary$hi._(_root);
	@override late final _Translations$assignments$zuro$hi zuro = _Translations$assignments$zuro$hi._(_root);
}

// Path: auth
class _Translations$auth$hi extends Translations$auth$en {
	_Translations$auth$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$auth$a11y$hi a11y = _Translations$auth$a11y$hi._(_root);
	@override late final _Translations$auth$errors$hi errors = _Translations$auth$errors$hi._(_root);
	@override late final _Translations$auth$forgot$hi forgot = _Translations$auth$forgot$hi._(_root);
	@override late final _Translations$auth$form$hi form = _Translations$auth$form$hi._(_root);
	@override late final _Translations$auth$hero$hi hero = _Translations$auth$hero$hi._(_root);
	@override late final _Translations$auth$legal$hi legal = _Translations$auth$legal$hi._(_root);
	@override late final _Translations$auth$toast$hi toast = _Translations$auth$toast$hi._(_root);
	@override late final _Translations$auth$verifyEmail$hi verifyEmail = _Translations$auth$verifyEmail$hi._(_root);
}

// Path: banks
class _Translations$banks$hi extends Translations$banks$en {
	_Translations$banks$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$bankForm$hi bankForm = _Translations$banks$bankForm$hi._(_root);
	@override late final _Translations$banks$bulk$hi bulk = _Translations$banks$bulk$hi._(_root);
	@override late final _Translations$banks$card$hi card = _Translations$banks$card$hi._(_root);
	@override late final _Translations$banks$cardMenu$hi cardMenu = _Translations$banks$cardMenu$hi._(_root);
	@override late final _Translations$banks$common$hi common = _Translations$banks$common$hi._(_root);
	@override late final _Translations$banks$detail$hi detail = _Translations$banks$detail$hi._(_root);
	@override late final _Translations$banks$editor$hi editor = _Translations$banks$editor$hi._(_root);
	@override late final _Translations$banks$errors$hi errors = _Translations$banks$errors$hi._(_root);
	@override late final _Translations$banks$labels$hi labels = _Translations$banks$labels$hi._(_root);
	@override late final _Translations$banks$list$hi list = _Translations$banks$list$hi._(_root);
	@override late final _Translations$banks$more$hi more = _Translations$banks$more$hi._(_root);
	@override late final _Translations$banks$moreHow$hi moreHow = _Translations$banks$moreHow$hi._(_root);
	@override late final _Translations$banks$page$hi page = _Translations$banks$page$hi._(_root);
	@override late final _Translations$banks$scoring$hi scoring = _Translations$banks$scoring$hi._(_root);
	@override late final _Translations$banks$stats$hi stats = _Translations$banks$stats$hi._(_root);
	@override late final _Translations$banks$tags$hi tags = _Translations$banks$tags$hi._(_root);
	@override late final _Translations$banks$toasts$hi toasts = _Translations$banks$toasts$hi._(_root);
	@override late final _Translations$banks$types$hi types = _Translations$banks$types$hi._(_root);
	@override late final _Translations$banks$zuro$hi zuro = _Translations$banks$zuro$hi._(_root);
}

// Path: classes
class _Translations$classes$hi extends Translations$classes$en {
	_Translations$classes$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$hi assignment = _Translations$classes$assignment$hi._(_root);
	@override late final _Translations$classes$assignments$hi assignments = _Translations$classes$assignments$hi._(_root);
	@override late final _Translations$classes$attendance$hi attendance = _Translations$classes$attendance$hi._(_root);
	@override late final _Translations$classes$cards$hi cards = _Translations$classes$cards$hi._(_root);
	@override late final _Translations$classes$common$hi common = _Translations$classes$common$hi._(_root);
	@override late final _Translations$classes$counts$hi counts = _Translations$classes$counts$hi._(_root);
	@override late final _Translations$classes$csv$hi csv = _Translations$classes$csv$hi._(_root);
	@override late final _Translations$classes$errors$hi errors = _Translations$classes$errors$hi._(_root);
	@override late final _Translations$classes$form$hi form = _Translations$classes$form$hi._(_root);
	@override late final _Translations$classes$format$hi format = _Translations$classes$format$hi._(_root);
	@override late final _Translations$classes$header$hi header = _Translations$classes$header$hi._(_root);
	@override late final _Translations$classes$invite$hi invite = _Translations$classes$invite$hi._(_root);
	@override late final _Translations$classes$labels$hi labels = _Translations$classes$labels$hi._(_root);
	@override late final _Translations$classes$marking$hi marking = _Translations$classes$marking$hi._(_root);
	@override late final _Translations$classes$marks$hi marks = _Translations$classes$marks$hi._(_root);
	@override late final _Translations$classes$materials$hi materials = _Translations$classes$materials$hi._(_root);
	@override late final _Translations$classes$page$hi page = _Translations$classes$page$hi._(_root);
	@override late final _Translations$classes$post$hi post = _Translations$classes$post$hi._(_root);
	@override late final _Translations$classes$stream$hi stream = _Translations$classes$stream$hi._(_root);
	@override late final _Translations$classes$students$hi students = _Translations$classes$students$hi._(_root);
	@override late final _Translations$classes$typeMix$hi typeMix = _Translations$classes$typeMix$hi._(_root);
	@override late final _Translations$classes$zuro$hi zuro = _Translations$classes$zuro$hi._(_root);
}

// Path: doubts
class _Translations$doubts$hi extends Translations$doubts$en {
	_Translations$doubts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$common$hi common = _Translations$doubts$common$hi._(_root);
	@override late final _Translations$doubts$detail$hi detail = _Translations$doubts$detail$hi._(_root);
	@override late final _Translations$doubts$errors$hi errors = _Translations$doubts$errors$hi._(_root);
	@override late final _Translations$doubts$format$hi format = _Translations$doubts$format$hi._(_root);
	@override late final _Translations$doubts$groups$hi groups = _Translations$doubts$groups$hi._(_root);
	@override late final _Translations$doubts$inbox$hi inbox = _Translations$doubts$inbox$hi._(_root);
	@override late final _Translations$doubts$labels$hi labels = _Translations$doubts$labels$hi._(_root);
	@override late final _Translations$doubts$page$hi page = _Translations$doubts$page$hi._(_root);
	@override late final _Translations$doubts$replyAll$hi replyAll = _Translations$doubts$replyAll$hi._(_root);
	@override late final _Translations$doubts$stats$hi stats = _Translations$doubts$stats$hi._(_root);
	@override late final _Translations$doubts$summary$hi summary = _Translations$doubts$summary$hi._(_root);
	@override late final _Translations$doubts$toasts$hi toasts = _Translations$doubts$toasts$hi._(_root);
}

// Path: home
class _Translations$home$hi extends Translations$home$en {
	_Translations$home$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$doubts$hi doubts = _Translations$home$doubts$hi._(_root);
	@override late final _Translations$home$firstClass$hi firstClass = _Translations$home$firstClass$hi._(_root);
	@override late final _Translations$home$format$hi format = _Translations$home$format$hi._(_root);
	@override late final _Translations$home$givenBack$hi givenBack = _Translations$home$givenBack$hi._(_root);
	@override late final _Translations$home$greeting$hi greeting = _Translations$home$greeting$hi._(_root);
	@override late final _Translations$home$nextUp$hi nextUp = _Translations$home$nextUp$hi._(_root);
	@override late final _Translations$home$page$hi page = _Translations$home$page$hi._(_root);
	@override late final _Translations$home$progress$hi progress = _Translations$home$progress$hi._(_root);
	@override late final _Translations$home$tomorrow$hi tomorrow = _Translations$home$tomorrow$hi._(_root);
	@override late final _Translations$home$zuro$hi zuro = _Translations$home$zuro$hi._(_root);
}

// Path: landing
class _Translations$landing$hi extends Translations$landing$en {
	_Translations$landing$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$ais$hi ais = _Translations$landing$ais$hi._(_root);
	@override late final _Translations$landing$closing$hi closing = _Translations$landing$closing$hi._(_root);
	@override late final _Translations$landing$features$hi features = _Translations$landing$features$hi._(_root);
	@override late final _Translations$landing$footer$hi footer = _Translations$landing$footer$hi._(_root);
	@override late final _Translations$landing$hero$hi hero = _Translations$landing$hero$hi._(_root);
	@override late final _Translations$landing$how$hi how = _Translations$landing$how$hi._(_root);
	@override late final _Translations$landing$marquee$hi marquee = _Translations$landing$marquee$hi._(_root);
	@override late final _Translations$landing$nav$hi nav = _Translations$landing$nav$hi._(_root);
	@override late final _Translations$landing$students$hi students = _Translations$landing$students$hi._(_root);
}

// Path: papers
class _Translations$papers$hi extends Translations$papers$en {
	_Translations$papers$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$common$hi common = _Translations$papers$common$hi._(_root);
	@override late final _Translations$papers$counts$hi counts = _Translations$papers$counts$hi._(_root);
	@override late final _Translations$papers$detail$hi detail = _Translations$papers$detail$hi._(_root);
	@override late final _Translations$papers$drawer$hi drawer = _Translations$papers$drawer$hi._(_root);
	@override late final _Translations$papers$errors$hi errors = _Translations$papers$errors$hi._(_root);
	@override late final _Translations$papers$form$hi form = _Translations$papers$form$hi._(_root);
	@override late final _Translations$papers$labels$hi labels = _Translations$papers$labels$hi._(_root);
	@override late final _Translations$papers$list$hi list = _Translations$papers$list$hi._(_root);
	@override late final _Translations$papers$meter$hi meter = _Translations$papers$meter$hi._(_root);
	@override late final _Translations$papers$page$hi page = _Translations$papers$page$hi._(_root);
	@override late final _Translations$papers$preview$hi preview = _Translations$papers$preview$hi._(_root);
	@override late final _Translations$papers$sections$hi sections = _Translations$papers$sections$hi._(_root);
	@override late final _Translations$papers$time$hi time = _Translations$papers$time$hi._(_root);
	@override late final _Translations$papers$zuro$hi zuro = _Translations$papers$zuro$hi._(_root);
}

// Path: reports
class _Translations$reports$hi extends Translations$reports$en {
	_Translations$reports$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$assignments$hi assignments = _Translations$reports$assignments$hi._(_root);
	@override late final _Translations$reports$chapters$hi chapters = _Translations$reports$chapters$hi._(_root);
	@override late final _Translations$reports$csv$hi csv = _Translations$reports$csv$hi._(_root);
	@override late final _Translations$reports$empty$hi empty = _Translations$reports$empty$hi._(_root);
	@override late final _Translations$reports$errors$hi errors = _Translations$reports$errors$hi._(_root);
	@override late final _Translations$reports$export$hi export = _Translations$reports$export$hi._(_root);
	@override late final _Translations$reports$filters$hi filters = _Translations$reports$filters$hi._(_root);
	@override late final _Translations$reports$format$hi format = _Translations$reports$format$hi._(_root);
	@override late final _Translations$reports$header$hi header = _Translations$reports$header$hi._(_root);
	@override late final _Translations$reports$kpi$hi kpi = _Translations$reports$kpi$hi._(_root);
	@override late final _Translations$reports$labels$hi labels = _Translations$reports$labels$hi._(_root);
	@override late final _Translations$reports$lost$hi lost = _Translations$reports$lost$hi._(_root);
	@override late final _Translations$reports$page$hi page = _Translations$reports$page$hi._(_root);
	@override late final _Translations$reports$period$hi period = _Translations$reports$period$hi._(_root);
	@override late final _Translations$reports$picker$hi picker = _Translations$reports$picker$hi._(_root);
	@override late final _Translations$reports$spread$hi spread = _Translations$reports$spread$hi._(_root);
	@override late final _Translations$reports$student$hi student = _Translations$reports$student$hi._(_root);
	@override late final _Translations$reports$watchlist$hi watchlist = _Translations$reports$watchlist$hi._(_root);
	@override late final _Translations$reports$weekly$hi weekly = _Translations$reports$weekly$hi._(_root);
	@override late final _Translations$reports$work$hi work = _Translations$reports$work$hi._(_root);
	@override late final _Translations$reports$zuro$hi zuro = _Translations$reports$zuro$hi._(_root);
}

// Path: teacherProfile
class _Translations$teacherProfile$hi extends Translations$teacherProfile$en {
	_Translations$teacherProfile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$account$hi account = _Translations$teacherProfile$account$hi._(_root);
	@override late final _Translations$teacherProfile$billing$hi billing = _Translations$teacherProfile$billing$hi._(_root);
	@override late final _Translations$teacherProfile$data$hi data = _Translations$teacherProfile$data$hi._(_root);
	@override late final _Translations$teacherProfile$notify$hi notify = _Translations$teacherProfile$notify$hi._(_root);
	@override late final _Translations$teacherProfile$page$hi page = _Translations$teacherProfile$page$hi._(_root);
	@override late final _Translations$teacherProfile$profile$hi profile = _Translations$teacherProfile$profile$hi._(_root);
	@override late final _Translations$teacherProfile$school$hi school = _Translations$teacherProfile$school$hi._(_root);
	@override late final _Translations$teacherProfile$teaching$hi teaching = _Translations$teacherProfile$teaching$hi._(_root);
	@override late final _Translations$teacherProfile$zuro$hi zuro = _Translations$teacherProfile$zuro$hi._(_root);
}

// Path: assignments.assigned
class _Translations$assignments$assigned$hi extends Translations$assignments$assigned$en {
	_Translations$assignments$assigned$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} को असाइन किया गया';
	@override String body({required Object students, required Object title}) => '${students} अब ${title} देख सकते हैं। जमा किया काम कक्षाएँ → असाइनमेंट में दिखेगा।';
	@override String bodyDue({required Object students, required Object title, required Object due}) => '${students} अब ${title} देख सकते हैं। इसकी अंतिम तारीख ${due} है, और जमा किया काम कक्षाएँ → असाइनमेंट में दिखेगा।';
	@override String get open => 'कक्षाओं में खोलें';
	@override String get alsoSave => 'प्रश्नपत्र के रूप में भी सहेजें';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get savedToPapers => 'प्रश्नपत्र में सहेजा गया';
	@override String get savedToast => 'प्रश्नपत्र में सहेजा गया ताकि आप इसे प्रिंट कर सकें या दोबारा इस्तेमाल कर सकें';
	@override String get setAnother => 'एक और बनाएँ';
	@override String openClass({required Object name}) => '${name} खोलें';
	@override String get done => 'हो गया';
}

// Path: assignments.basket
class _Translations$assignments$basket$hi extends Translations$assignments$basket$en {
	_Translations$assignments$basket$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'इस असाइनमेंट में';
	@override String get empty => 'आप जो प्रश्न चुनेंगे वे यहाँ दिखेंगे।';
	@override String get drag => 'क्रम बदलने के लिए खींचें';
	@override String remove({required Object n}) => 'प्रश्न ${n} हटाएँ';
	@override String up({required Object n}) => 'प्रश्न ${n} ऊपर ले जाएँ';
	@override String down({required Object n}) => 'प्रश्न ${n} नीचे ले जाएँ';
	@override String marksFor({required Object n}) => 'प्रश्न ${n} के अंक';
	@override String less({required Object n}) => 'प्रश्न ${n} के लिए एक अंक कम';
	@override String more({required Object n}) => 'प्रश्न ${n} के लिए एक अंक ज़्यादा';
}

// Path: assignments.classStep
class _Translations$assignments$classStep$hi extends Translations$assignments$classStep$en {
	_Translations$assignments$classStep$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'यह किसके लिए है?';
	@override String get lead => 'एक या कई कक्षाएँ चुनें। हर कक्षा को अपनी अलग प्रति मिलती है, इसलिए अंक अलग-अलग रहते हैं।';
	@override String get loading => 'आपकी कक्षाएँ लोड हो रही हैं…';
	@override String get emptyTitle => 'अभी कोई कक्षा नहीं।';
	@override String get emptyBody => 'पहले एक कक्षा बनाएँ, फिर उसके लिए काम तय करें।';
	@override String get goToClasses => 'कक्षाओं पर जाएँ';
	@override String get tip => 'किसी कक्षा के पेज से शुरू किया? वह कक्षा पहले से चुनी हुई है।';
	@override String get nothingDue => 'अभी कुछ जमा करना बाकी नहीं';
	@override String nextDue({required Object title}) => 'आगे जमा करना है: ${title}';
}

// Path: assignments.counts
class _Translations$assignments$counts$hi extends Translations$assignments$counts$en {
	_Translations$assignments$counts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} छात्र',
		other: '${value} छात्र',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} प्रश्न',
		other: '${value} प्रश्न',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} अंक',
		other: '${value} अंक',
	);
	@override String parts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} भाग',
		other: '${value} भाग',
	);
	@override String groups({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} समूह',
		other: '${value} समूह',
	);
	@override String markUnit({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'अंक',
		other: 'अंक',
	);
}

// Path: assignments.due
class _Translations$assignments$due$hi extends Translations$assignments$due$en {
	_Translations$assignments$due$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => 'अंतिम तारीख';
	@override String get pickDate => 'तारीख चुनें';
	@override String get pickDateSemantic => 'अंतिम तारीख चुनें';
	@override String semantic({required Object date, required Object time}) => 'अंतिम तारीख ${date}, ${time}। तारीख बदलें';
	@override late final _Translations$assignments$due$presets$hi presets = _Translations$assignments$due$presets$hi._(_root);
	@override late final _Translations$assignments$due$times$hi times = _Translations$assignments$due$times$hi._(_root);
	@override late final _Translations$assignments$due$picker$hi picker = _Translations$assignments$due$picker$hi._(_root);
	@override late final _Translations$assignments$due$latePicker$hi latePicker = _Translations$assignments$due$latePicker$hi._(_root);
}

// Path: assignments.errors
class _Translations$assignments$errors$hi extends Translations$assignments$errors$en {
	_Translations$assignments$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'कम से कम एक कक्षा चुनें।';
	@override String get questions => 'कम से कम एक प्रश्न जोड़ें।';
	@override String get title => 'असाइनमेंट को एक शीर्षक दें।';
	@override String get dueMissing => 'अंतिम तारीख चुनें।';
	@override String get duePassed => 'ऐसी अंतिम तारीख चुनें जो बीत न चुकी हो।';
	@override String get lateBeforeDue => 'देर से जमा किया काम अंतिम तारीख के बाद तक स्वीकार करना होगा।';
	@override late final _Translations$assignments$errors$load$hi load = _Translations$assignments$errors$load$hi._(_root);
	@override String get assign => 'इसे असाइन नहीं कर सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get draft => 'ड्राफ़्ट सहेज नहीं सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get paperSave => 'इसे प्रश्नपत्र में सहेज नहीं सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
}

// Path: assignments.footer
class _Translations$assignments$footer$hi extends Translations$assignments$footer$en {
	_Translations$assignments$footer$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get next => 'आगे बढ़ें';
	@override String get back => 'वापस';
	@override String get assign => 'असाइन करें';
	@override String assignTo({required Object name}) => '${name} को असाइन करें';
	@override String assignToMany({required Object count}) => '${count} कक्षाओं को असाइन करें';
	@override String get assigning => 'असाइन हो रहा है…';
	@override String get assigned => 'असाइन हुआ';
	@override String get saveDraft => 'ड्राफ़्ट के रूप में सहेजें';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get saved => 'सहेजा गया';
	@override String get noClass => 'अभी कोई कक्षा नहीं';
	@override String due({required Object date}) => 'अंतिम तारीख ${date}';
}

// Path: assignments.kinds
class _Translations$assignments$kinds$hi extends Translations$assignments$kinds$en {
	_Translations$assignments$kinds$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get practice => 'अभ्यास';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'टेस्ट';
	@override String get quiz => 'क्विज़';
	@override String get practiceSet => 'अभ्यास सेट';
	@override late final _Translations$assignments$kinds$help$hi help = _Translations$assignments$kinds$help$hi._(_root);
}

// Path: assignments.labels
class _Translations$assignments$labels$hi extends Translations$assignments$labels$en {
	_Translations$assignments$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$labels$type$hi type = _Translations$assignments$labels$type$hi._(_root);
	@override late final _Translations$assignments$labels$difficulty$hi difficulty = _Translations$assignments$labels$difficulty$hi._(_root);
}

// Path: assignments.options
class _Translations$assignments$options$hi extends Translations$assignments$options$en {
	_Translations$assignments$options$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get lateTitle => 'देर से जमा किया काम स्वीकार करें';
	@override String get lateHelp => 'कक्षाओं में \'देर से\' चिह्नित होता है; छात्र फिर भी जमा कर सकते हैं।';
	@override String get lateUntil => 'देर से जमा किया काम इस तारीख तक स्वीकार करें';
	@override String get anyTime => 'कभी भी';
	@override String get shuffleTitle => 'हर छात्र के लिए प्रश्न और विकल्प फेंटें';
	@override String get shuffleHelp => 'पास बैठे छात्रों को अलग क्रम मिलता है।';
	@override String get piloTitle => 'Pilo को संकेत देने दें';
	@override String get piloHelp => 'Pilo उत्तर बताए बिना इशारा देता है। इस्तेमाल हुए संकेत रिपोर्ट में दिखते हैं।';
	@override String get answersTitle => 'अंतिम तारीख के बाद उत्तर दिखाएँ';
	@override String get answersHelp => 'बंद होने के बाद छात्र सही उत्तर देख सकते हैं।';
}

// Path: assignments.page
class _Translations$assignments$page$hi extends Translations$assignments$page$en {
	_Translations$assignments$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'नया असाइनमेंट';
	@override String get titleSent => 'असाइनमेंट भेज दिया गया';
	@override String get classes => 'कक्षाएँ';
	@override String get backToClasses => 'कक्षाओं पर वापस';
	@override String get gettingReady => 'सब कुछ तैयार हो रहा है…';
	@override String get draftSaved => 'कक्षाएँ → असाइनमेंट में ड्राफ़्ट के रूप में सहेजा गया';
	@override String get draftKept => 'कक्षाओं पर वापस। आपका ड्राफ़्ट सुरक्षित है।';
	@override String get draftRestored => 'आपका ड्राफ़्ट वहीं से खोल दिया जहाँ आपने छोड़ा था।';
}

// Path: assignments.pick
class _Translations$assignments$pick$hi extends Translations$assignments$pick$en {
	_Translations$assignments$pick$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get inGroup => 'आपके चुने समूह में';
	@override String groupLine({required Object parts, required Object marks}) => 'समूह · ${parts} · ${marks}';
}

// Path: assignments.preview
class _Translations$assignments$preview$hi extends Translations$assignments$preview$en {
	_Translations$assignments$preview$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'छात्र को क्या दिखेगा';
	@override String get notStarted => 'शुरू नहीं हुआ';
	@override String get hint => 'अटक गए? Pilo आपको संकेत दे सकता है।';
	@override String questionOf({required Object count}) => '${count} में से प्रश्न 1';
	@override String get partA => 'भाग (a)';
	@override String get typeAnswer => 'अपना उत्तर लिखें';
	@override String get writeAnswer => 'अपना उत्तर लिखें';
	@override String get choose => 'चुनें';
}

// Path: assignments.questions
class _Translations$assignments$questions$hi extends Translations$assignments$questions$en {
	_Translations$assignments$questions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कौन-से प्रश्न?';
	@override String get lead => 'अपने बनाए प्रश्नपत्र से शुरू करें, प्रश्न बैंक से चुनें, या पिछले असाइनमेंट के प्रश्न दोबारा इस्तेमाल करें।';
	@override String get search => 'प्रश्न खोजें';
	@override late final _Translations$assignments$questions$tabs$hi tabs = _Translations$assignments$questions$tabs$hi._(_root);
}

// Path: assignments.review
class _Translations$assignments$review$hi extends Translations$assignments$review$en {
	_Translations$assignments$review$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'जाँचें और असाइन करें';
	@override String get lead => 'यही भेजा जाएगा। कुछ भी बदलना हो तो \'बदलें\' दबाएँ।';
	@override String get edit => 'बदलें';
	@override String get noDue => 'कोई अंतिम तारीख नहीं';
	@override late final _Translations$assignments$review$rows$hi rows = _Translations$assignments$review$rows$hi._(_root);
	@override late final _Translations$assignments$review$editRow$hi editRow = _Translations$assignments$review$editRow$hi._(_root);
}

// Path: assignments.settings
class _Translations$assignments$settings$hi extends Translations$assignments$settings$en {
	_Translations$assignments$settings$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कब और कैसे?';
	@override String get lead => 'छात्र शीर्षक, निर्देश और अंतिम तारीख देखते हैं।';
	@override String get titleLabel => 'शीर्षक';
	@override String get titleHint => 'लेंस सूत्र का अभ्यास';
	@override String get instructionsLabel => 'निर्देश';
	@override String get instructionsHint => 'संख्यात्मक प्रश्नों में पूरी विधि लिखें।';
	@override String get kind => 'प्रकार';
	@override String get marks => 'अंक';
	@override String get marksHelp => 'चुने हुए प्रश्नों से अपने-आप जुड़ जाते हैं।';
	@override String get options => 'विकल्प';
}

// Path: assignments.sources
class _Translations$assignments$sources$hi extends Translations$assignments$sources$en {
	_Translations$assignments$sources$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$sources$bank$hi bank = _Translations$assignments$sources$bank$hi._(_root);
	@override late final _Translations$assignments$sources$paper$hi paper = _Translations$assignments$sources$paper$hi._(_root);
	@override late final _Translations$assignments$sources$past$hi past = _Translations$assignments$sources$past$hi._(_root);
}

// Path: assignments.steps
class _Translations$assignments$steps$hi extends Translations$assignments$steps$en {
	_Translations$assignments$steps$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get group => 'चरण';
	@override String get classes => 'कक्षा';
	@override String get questions => 'प्रश्न';
	@override String get settings => 'सेटिंग';
	@override String get review => 'समीक्षा';
	@override String get assigned => 'असाइन किया गया';
	@override String plain({required Object n, required Object name}) => 'चरण ${n}, ${name}';
	@override String done({required Object n, required Object name}) => 'चरण ${n}, ${name}, पूरा हुआ';
	@override String current({required Object n, required Object name}) => 'चरण ${n}, ${name}, मौजूदा चरण';
}

// Path: assignments.summary
class _Translations$assignments$summary$hi extends Translations$assignments$summary$en {
	_Translations$assignments$summary$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get and => 'और';
	@override late final _Translations$assignments$summary$mix$hi mix = _Translations$assignments$summary$mix$hi._(_root);
	@override late final _Translations$assignments$summary$options$hi options = _Translations$assignments$summary$options$hi._(_root);
	@override late final _Translations$assignments$summary$due$hi due = _Translations$assignments$summary$due$hi._(_root);
}

// Path: assignments.zuro
class _Translations$assignments$zuro$hi extends Translations$assignments$zuro$en {
	_Translations$assignments$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro की जाँच';
	@override String get body => 'भेजने से पहले Zuro इसे पूरा पढ़ सकता है: इसमें कितना समय लगेगा, क्या हाथ से जाँचना होगा, और आसान-कठिन प्रश्नों का मेल ठीक है या नहीं।';
	@override String get ask => 'Zuro से जँचवाएँ';
}

// Path: auth.a11y
class _Translations$auth$a11y$hi extends Translations$auth$a11y$en {
	_Translations$auth$a11y$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get language => 'भाषा';
	@override String get showPassword => 'पासवर्ड दिखाएँ';
	@override String get hidePassword => 'पासवर्ड छिपाएँ';
	@override String get countryCode => 'देश कोड';
	@override String get codeLabel => '6 अंकों का कोड';
}

// Path: auth.errors
class _Translations$auth$errors$hi extends Translations$auth$errors$en {
	_Translations$auth$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get email => 'मान्य ईमेल पता डालें।';
	@override String get password => 'कम से कम 8 अक्षर रखें।';
	@override String get passwordSignIn => 'अपना पासवर्ड डालें।';
	@override String get name => 'अपना नाम डालें।';
	@override String get phone => '10 अंकों का फ़ोन नंबर डालें।';
	@override String get code => 'सभी 6 अंक डालें।';
	@override String get credentials => 'ईमेल और पासवर्ड मेल नहीं खाते। फिर से कोशिश करें या पासवर्ड रीसेट करें।';
	@override String get googleAccount => 'यह ईमेल Google से साइन इन होता है। Google से जारी रखें चुनें।';
	@override String get emailTaken => 'इस ईमेल से पहले से एक खाता है। साइन इन करें।';
	@override String get google => 'Google साइन इन पूरा नहीं हुआ। फिर से कोशिश करें।';
	@override String get offline => 'Tarklo तक नहीं पहुँच सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get generic => 'कुछ गड़बड़ हो गई। थोड़ी देर में फिर से कोशिश करें।';
	@override String get tooSoon => 'अभी बहुत सारे ईमेल भेजे जा चुके हैं। थोड़ी देर बाद फिर से कोशिश करें।';
	@override String get phoneUnavailable => 'फ़ोन से साइन इन अभी उपलब्ध नहीं है। फ़िलहाल ईमेल या Google इस्तेमाल करें।';
}

// Path: auth.forgot
class _Translations$auth$forgot$hi extends Translations$auth$forgot$en {
	_Translations$auth$forgot$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपना पासवर्ड रीसेट करें';
	@override String get sub => 'नया पासवर्ड बनाने के लिए हम आपको एक लिंक ईमेल करेंगे।';
	@override String get sendLink => 'रीसेट लिंक भेजें';
	@override String get sentSub => 'नया पासवर्ड चुनने के लिए लिंक खोलें।';
	@override String sentBody({required Object email}) => '${email} पर रीसेट लिंक भेजा गया है। यह 1 घंटे तक काम करेगा।';
}

// Path: auth.form
class _Translations$auth$form$hi extends Translations$auth$form$en {
	_Translations$auth$form$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'फिर से स्वागत है';
	@override String get welcomeUp => 'अपनी कक्षा से जुड़ें';
	@override String get sub => 'जहाँ छोड़ा था, वहीं से शुरू करने के लिए साइन इन करें।';
	@override String get subUp => 'एक मिनट में अपना खाता बनाएँ।';
	@override String get tabSignIn => 'साइन इन';
	@override String get tabCreate => 'खाता बनाएँ';
	@override String get google => 'Google से जारी रखें';
	@override String get or => 'या';
	@override String get name => 'पूरा नाम';
	@override String get email => 'ईमेल';
	@override String get password => 'पासवर्ड';
	@override String get forgot => 'पासवर्ड भूल गए?';
	@override String get signIn => 'साइन इन करें';
	@override String get create => 'खाता बनाएँ';
	@override String get usePhone => 'फ़ोन नंबर से साइन इन करें';
	@override String get useEmail => 'ईमेल से साइन इन करें';
	@override String get phone => 'फ़ोन नंबर';
	@override String get sendCode => 'कोड भेजें';
	@override String codeSent({required Object number}) => '${number} पर भेजा गया 6 अंकों का कोड डालें।';
	@override String get verify => 'सत्यापित करें और साइन इन करें';
	@override String get resend => 'नया कोड भेजें';
	@override String get back => 'साइन इन पर वापस जाएँ';
	@override String get changeNumber => 'नंबर बदलें';
	@override late final _Translations$auth$form$busy$hi busy = _Translations$auth$form$busy$hi._(_root);
	@override String get done => 'आप अंदर हैं';
}

// Path: auth.hero
class _Translations$auth$hero$hi extends Translations$auth$hero$en {
	_Translations$auth$hero$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pre => 'पढ़ाना ';
	@override String get mark => 'कागज़ी काम';
	@override String get post => ' से कहीं बढ़कर है।';
	@override String get sub => 'शिक्षकों और छात्रों की एक ही कक्षा। कागज़ी काम Tarklo संभाले, आप पढ़ाने पर ध्यान दें।';
	@override String get zuroCap => 'शिक्षकों के लिए। जाँच, ड्राफ़्ट और योजना में साथ।';
	@override String get piloCap => 'छात्रों के लिए। धैर्यवान ट्यूटर, एक-एक कदम।';
}

// Path: auth.legal
class _Translations$auth$legal$hi extends Translations$auth$legal$en {
	_Translations$auth$legal$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pre => 'जारी रखकर आप हमारी ';
	@override String get terms => 'शर्तों';
	@override String get mid => ' और ';
	@override String get privacy => 'गोपनीयता नीति';
	@override String get post => ' से सहमत होते हैं।';
}

// Path: auth.toast
class _Translations$auth$toast$hi extends Translations$auth$toast$en {
	_Translations$auth$toast$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get emailResent => 'ईमेल फिर से भेजा गया';
	@override String get codeResent => 'नया कोड भेजा गया';
}

// Path: auth.verifyEmail
class _Translations$auth$verifyEmail$hi extends Translations$auth$verifyEmail$en {
	_Translations$auth$verifyEmail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपना इनबॉक्स देखें';
	@override String get sub => 'बस एक कदम और।';
	@override String body({required Object email}) => '${email} पर हमने एक लिंक भेजा है। खाता बनाना पूरा करने के लिए उसे खोलें।';
	@override String get openGmail => 'Gmail खोलें';
	@override String get verified => 'मैंने सत्यापित कर लिया, आगे बढ़ें';
	@override String get resend => 'ईमेल दोबारा भेजें';
	@override String resendIn({required Object time}) => '${time} में दोबारा भेजें';
	@override String get otherEmail => 'दूसरा ईमेल इस्तेमाल करें';
	@override String get waiting => 'आपके लिंक खोलने का इंतज़ार है';
	@override String get spam => 'नहीं मिला? स्पैम या प्रमोशन फ़ोल्डर देखें।';
}

// Path: banks.bankForm
class _Translations$banks$bankForm$hi extends Translations$banks$bankForm$en {
	_Translations$banks$bankForm$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'नया प्रश्न बैंक';
	@override String get editTitle => 'बैंक संपादित करें';
	@override String get newSub => 'एक बैंक में एक विषय के प्रश्न रहते हैं। प्रश्न अभी जोड़ें या बाद में।';
	@override String get editSub => 'इसका नाम, विषय, कक्षा या टैग बदलें।';
	@override String get name => 'नाम';
	@override String get namePlaceholder => 'विद्युत धारा';
	@override String get nameRequired => 'बैंक को एक नाम दें।';
	@override String get nameTooLong => 'नाम 120 अक्षरों से कम रखें।';
	@override String get subject => 'विषय';
	@override String get subjectPlaceholder => 'भौतिक विज्ञान';
	@override String get grade => 'कक्षा';
	@override String get saveChanges => 'बदलाव सहेजें';
	@override String get create => 'बैंक बनाएँ';
	@override String get creating => 'बना रहे हैं…';
}

// Path: banks.bulk
class _Translations$banks$bulk$hi extends Translations$banks$bulk$en {
	_Translations$banks$bulk$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get selected => 'चुने गए';
	@override String get ariaSelected => 'चुने गए प्रश्न';
	@override String get move => 'ले जाएँ';
	@override String get clearSelection => 'चयन हटाएँ';
	@override String moveTitle({required Object n}) => '${n} को इसमें ले जाएँ';
	@override String get noOtherBanks => 'अभी कोई और बैंक नहीं।';
	@override String get papersFailed => 'आपके प्रश्नपत्र लोड नहीं हो सके।';
	@override String get papersLoading => 'आपके ड्राफ़्ट प्रश्नपत्र लोड हो रहे हैं…';
	@override String get noPapers => 'अभी कोई ड्राफ़्ट प्रश्नपत्र नहीं।';
	@override String get openPapers => 'प्रश्नपत्र खोलें';
	@override String addTitle({required Object n}) => '${n} को इसमें जोड़ें';
	@override String get back => 'वापस';
}

// Path: banks.card
class _Translations$banks$card$hi extends Translations$banks$card$en {
	_Translations$banks$card$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get isNew => 'नया';
	@override String get open => 'प्रश्न खोलें';
	@override String get close => 'प्रश्न बंद करें';
	@override String get select => 'प्रश्न चुनें';
	@override String answer({required Object value}) => 'उत्तर ${value}';
	@override String get markedIdeal => 'आदर्श उत्तर के आधार पर जाँचा जाता है';
	@override String markedPoints({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${count} अंकन बिंदु के आधार पर जाँचा जाता है',
		other: '${count} अंकन बिंदुओं के आधार पर जाँचा जाता है',
	);
	@override String words({required Object range}) => '${range} शब्द';
	@override String get accepts => 'स्वीकार्य';
	@override String get matrixMatch => 'मैट्रिक्स मैच';
	@override String get key => 'उत्तर कुंजी';
	@override String scored({required Object how}) => 'अंकन: ${how}';
	@override String orderingNote({required Object how}) => 'विद्यार्थियों को क्रम बदलकर दिखाया जाता है · अंकन: ${how}';
	@override String get noParts => 'अभी कोई भाग नहीं। संपादित करें से जोड़ें।';
	@override String get working => 'हल की विधि';
	@override String get workingRequired => 'हल की विधि आवश्यक';
	@override String get workingOptional => 'हल की विधि वैकल्पिक';
	@override String workingMarks({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${what} · ${n} अंक',
		other: '${what} · ${n} अंक',
	);
	@override String get rightAnswer => 'सही उत्तर';
}

// Path: banks.cardMenu
class _Translations$banks$cardMenu$hi extends Translations$banks$cardMenu$en {
	_Translations$banks$cardMenu$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get makeVariants => 'वेरिएंट बनाएँ';
	@override String get split => 'भागों में बाँटें';
	@override String get duplicate => 'प्रतिलिपि बनाएँ';
	@override String get convert => 'MCQ में बदलें';
	@override String get moveToBank => 'दूसरे बैंक में ले जाएँ';
	@override String get more => 'और';
	@override String get noOtherTitle => 'कोई और बैंक नहीं है';
	@override String get noOtherBody => 'प्रश्न ले जाने के लिए एक और बैंक बनाएँ।';
	@override String get moveTo => 'यहाँ ले जाएँ';
	@override String get papersFailedTitle => 'आपके प्रश्नपत्र लोड नहीं हो सके';
	@override String get papersFailedBody => 'अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get papersLoading => 'आपके ड्राफ़्ट प्रश्नपत्र लोड हो रहे हैं…';
	@override String get noPapersTitle => 'अभी कोई ड्राफ़्ट प्रश्नपत्र नहीं';
	@override String get noPapersBody => 'प्रश्नपत्र में एक शुरू करें, फिर यहाँ से प्रश्न जोड़ें।';
	@override String get openPapers => 'प्रश्नपत्र खोलें';
	@override String get addToDraft => 'ड्राफ़्ट प्रश्नपत्र में जोड़ें';
}

// Path: banks.common
class _Translations$banks$common$hi extends Translations$banks$common$en {
	_Translations$banks$common$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} अंक',
		other: '${value} अंक',
	);
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String get today => 'आज';
	@override String get tomorrow => 'आने वाला कल';
	@override String get yesterday => 'बीता कल';
	@override String classGrade({required Object grade}) => 'कक्षा ${grade}';
	@override String get untitledPaper => 'बिना शीर्षक का प्रश्नपत्र';
	@override String get notSavedYet => 'अभी सहेजा नहीं गया';
	@override String get cancel => 'रद्द करें';
	@override String get tryAgain => 'फिर से कोशिश करें';
	@override String get dismiss => 'बंद करें';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get edit => 'संपादित करें';
	@override String get delete => 'हटाएँ';
	@override String get addToPaper => 'प्रश्नपत्र में जोड़ें';
	@override String get listI => 'सूची I';
	@override String get listII => 'सूची II';
}

// Path: banks.detail
class _Translations$banks$detail$hi extends Translations$banks$detail$en {
	_Translations$banks$detail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String updated({required Object when}) => '${when} अपडेट किया';
	@override String get renameBank => 'बैंक का नाम बदलें';
	@override String get editTags => 'टैग संपादित करें';
	@override String get deleteBank => 'बैंक हटाएँ';
	@override String get bankOptions => 'बैंक के विकल्प';
	@override String get addQuestion => 'प्रश्न जोड़ें';
	@override String sort({required Object sort}) => 'क्रम: ${sort}';
	@override String get loading => 'प्रश्न लोड हो रहे हैं…';
	@override String get readyMade => 'तैयार प्रारूप';
	@override String get labelImage => 'चित्र पर नाम लिखें';
	@override String get passageParts => 'गद्यांश + भाग';
	@override String get labelImageSoon => 'चित्र पर नाम लिखें जल्द आ रहा है: विद्यार्थी चित्र के भागों पर नाम लिखेंगे या मानचित्र पर पिन लगाएँगे।';
	@override String get emptyTitle => 'अभी कोई प्रश्न नहीं';
	@override String get emptyBody => 'अपना पहला प्रश्न जोड़ें, या Zuro से विषय के कुछ प्रश्नों का ड्राफ़्ट बनवाएँ।';
	@override String get askZuro => 'Zuro से पूछें';
	@override String noMatchTitle({required Object query}) => '“${query}” से कुछ मेल नहीं खाता';
	@override String get noMatchBody => 'कोई दूसरा शब्द आज़माएँ, या खोज हटा दें।';
	@override String get clearSearch => 'खोज हटाएँ';
	@override String get hereTitle => 'यहाँ अभी कोई प्रश्न नहीं';
	@override String get hereGroups => 'यहाँ अभी कोई प्रश्न समूह नहीं';
	@override String hereType({required Object type}) => 'यहाँ अभी कोई ${type} प्रश्न नहीं';
	@override String get hereBody => 'सभी पर जाएँ, या इस प्रकार का एक प्रश्न जोड़ें।';
	@override String get showAll => 'सभी दिखाएँ';
	@override String addType({required Object type}) => '${type} जोड़ें';
}

// Path: banks.editor
class _Translations$banks$editor$hi extends Translations$banks$editor$en {
	_Translations$banks$editor$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$editor$assertion$hi assertion = _Translations$banks$editor$assertion$hi._(_root);
	@override late final _Translations$banks$editor$blanks$hi blanks = _Translations$banks$editor$blanks$hi._(_root);
	@override late final _Translations$banks$editor$choice$hi choice = _Translations$banks$editor$choice$hi._(_root);
	@override late final _Translations$banks$editor$fields$hi fields = _Translations$banks$editor$fields$hi._(_root);
	@override late final _Translations$banks$editor$group$hi group = _Translations$banks$editor$group$hi._(_root);
	@override late final _Translations$banks$editor$match$hi match = _Translations$banks$editor$match$hi._(_root);
	@override late final _Translations$banks$editor$nat$hi nat = _Translations$banks$editor$nat$hi._(_root);
	@override late final _Translations$banks$editor$ordering$hi ordering = _Translations$banks$editor$ordering$hi._(_root);
	@override late final _Translations$banks$editor$points$hi points = _Translations$banks$editor$points$hi._(_root);
	@override late final _Translations$banks$editor$shell$hi shell = _Translations$banks$editor$shell$hi._(_root);
	@override late final _Translations$banks$editor$trueFalse$hi trueFalse = _Translations$banks$editor$trueFalse$hi._(_root);
	@override late final _Translations$banks$editor$working$hi working = _Translations$banks$editor$working$hi._(_root);
	@override late final _Translations$banks$editor$written$hi written = _Translations$banks$editor$written$hi._(_root);
}

// Path: banks.errors
class _Translations$banks$errors$hi extends Translations$banks$errors$en {
	_Translations$banks$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loadBanks => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get loadQuestions => 'इस बैंक के प्रश्न लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get loadQuestion => 'प्रश्न लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get saveBank => 'बैंक सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String deleteBank({required Object name}) => '${name} हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String deleteQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'प्रश्न हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
		other: 'प्रश्न हटाए नहीं जा सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
	);
	@override String moveQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'प्रश्न ले जाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
		other: 'प्रश्न ले जाए नहीं जा सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
	);
	@override String addToPaper({required Object paper}) => '${paper} में नहीं जोड़ा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get duplicate => 'प्रश्न की प्रतिलिपि नहीं बन सकी। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String makeMcqReason({required Object reason}) => 'MCQ नहीं बन सका: ${reason}';
	@override String get makeMcq => 'MCQ नहीं बन सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get removeMcq => 'MCQ हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get saveQuestion => 'प्रश्न सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get saveGroup => 'समूह सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get reorderParts => 'भागों का क्रम नहीं बदला जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get takePartOut => 'भाग बाहर नहीं निकाला जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
}

// Path: banks.labels
class _Translations$banks$labels$hi extends Translations$banks$labels$en {
	_Translations$banks$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$labels$sort$hi sort = _Translations$banks$labels$sort$hi._(_root);
	@override late final _Translations$banks$labels$difficulty$hi difficulty = _Translations$banks$labels$difficulty$hi._(_root);
	@override String get essay => 'निबंध';
}

// Path: banks.list
class _Translations$banks$list$hi extends Translations$banks$list$en {
	_Translations$banks$list$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get ariaBanks => 'प्रश्न बैंक';
	@override String get noMatch => 'इस खोज से कोई बैंक मेल नहीं खाता।';
	@override String count({required Object count}) => '${count} प्रश्न';
	@override String countOf({required Object count, required Object hits}) => '${count} में से ${hits} प्रश्न';
	@override String tileLabel({required Object name, required Object count}) => '${name}, ${count}';
}

// Path: banks.more
class _Translations$banks$more$hi extends Translations$banks$more$en {
	_Translations$banks$more$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get passage => 'गद्यांश';
	@override String get passageEmpty => 'एक बार छपता है, फिर भाग एक ही क्रमांक के नीचे।';
	@override String passageParts({required Object parts}) => 'एक बार छपता है, फिर भाग ${parts} के रूप में एक ही क्रमांक के नीचे।';
	@override String get marks => 'अंक';
	@override String get marksEmpty => 'भागों के अंकों का योग।';
	@override String marksSum({required Object sum, required Object total}) => '${sum} = ${total}, भागों के अंकों का योग।';
	@override String get variables => 'चर';
	@override String get howVariants => 'वेरिएंट कैसे काम करते हैं';
	@override String get howVariantsBody => 'Zuro केवल नीले मान बदलता है और नया उत्तर निकालता है, इसलिए विधि वही रहती है।';
	@override String get markingPoints => 'अंकन बिंदु';
	@override String get noMarkingPoints => 'अभी कोई अंकन बिंदु नहीं। संपादित करें से जोड़ें।';
	@override String get idealAnswer => 'आदर्श उत्तर';
	@override String get notWritten => 'अभी लिखा नहीं गया।';
	@override String get answer => 'उत्तर';
	@override String get noAnswer => 'कोई उत्तर तय नहीं है।';
	@override String get variants => 'वेरिएंट';
	@override String get reshuffle => 'Zuro विकल्पों का क्रम बदल देता है, ताकि पास-पास बैठे विद्यार्थियों के उत्तर एक जैसे न हों।';
	@override String get noTags => 'अभी कोई टैग नहीं।';
	@override String get blanks => 'रिक्त स्थान';
	@override String get kindNumber => 'संख्या';
	@override String kindNumberTol({required Object tol}) => 'संख्या · ± ${tol}';
	@override String get kindTextCase => 'टेक्स्ट · छोटे-बड़े अक्षर मायने रखते हैं';
	@override String get kindTextNoCase => 'टेक्स्ट · छोटे-बड़े अक्षर मायने नहीं रखते';
	@override String get marking => 'अंकन';
	@override String get blanksMarking => 'अंक सभी रिक्त स्थानों में बराबर बँटते हैं। उत्तरों के आगे-पीछे की खाली जगह हटाकर, छोटे-बड़े अक्षरों का भेद किए बिना मिलान होता है।';
	@override String get loadFailed => 'चर लोड नहीं हो सके।';
	@override String get loadingVars => 'चर लोड हो रहे हैं…';
	@override String get noVariables => 'कोई चर नहीं।';
}

// Path: banks.moreHow
class _Translations$banks$moreHow$hi extends Translations$banks$moreHow$en {
	_Translations$banks$moreHow$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get howMarked => 'अंकन कैसे होता है';
	@override String get matchMany => 'हर पंक्ति कई मदों से मेल खा सकती है।';
	@override String get matchOne => 'सूची II की हर मद एक ही बार इस्तेमाल होती है।';
	@override String get onPaper => 'प्रश्नपत्र पर';
	@override String get printedTable => 'सूची I / सूची II की तालिका के रूप में छपता है।';
	@override String get printedGrid => 'सूची I / सूची II की तालिका के रूप में, टिक करने के खानों सहित छपता है।';
	@override String get perPosition => 'प्रति स्थान: हर मद अपनी सही जगह पर हो तो उसका हिस्सा मिलता है।';
	@override String get allOrNothing => 'सब या कुछ नहीं: पूरा क्रम सही होने पर ही अंक मिलते हैं।';
	@override String get adjacent => 'आस-पास की जोड़ियाँ: सही क्रम की हर जोड़ी का हिस्सा मिलता है, इसलिए शुरुआत की एक चूक से सब कुछ नहीं जाता।';
	@override String get examStyle => 'परीक्षा शैली';
	@override String get examStyleBody => 'MCQ में बदलें से चुनने के लिए चार क्रम बन जाते हैं।';
}

// Path: banks.page
class _Translations$banks$page$hi extends Translations$banks$page$en {
	_Translations$banks$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'प्रश्न बैंक';
	@override String get title => 'आपके बनाए हर प्रश्न';
	@override String banks({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${count} बैंक',
		other: '${count} बैंक',
	);
	@override String questions({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${count} प्रश्न',
		other: '${count} प्रश्न',
	);
	@override String get searchHint => 'बैंक और प्रश्न खोजें';
	@override String get newBank => 'नया बैंक';
	@override String get loading => 'आपके प्रश्न बैंक लोड हो रहे हैं…';
	@override String get emptyTitle => 'अभी कोई प्रश्न बैंक नहीं है';
	@override String get emptyBody => 'एक बैंक में एक विषय के प्रश्न रहते हैं, जैसे ओम का नियम। एक बनाएँ, फिर प्रकार के अनुसार प्रश्न जोड़ें।';
}

// Path: banks.scoring
class _Translations$banks$scoring$hi extends Translations$banks$scoring$en {
	_Translations$banks$scoring$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$scoring$name$hi name = _Translations$banks$scoring$name$hi._(_root);
	@override late final _Translations$banks$scoring$matchRule$hi matchRule = _Translations$banks$scoring$matchRule$hi._(_root);
}

// Path: banks.stats
class _Translations$banks$stats$hi extends Translations$banks$stats$en {
	_Translations$banks$stats$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get questions => 'प्रश्न';
	@override String get totalMarks => 'कुल अंक';
	@override String about({required Object value}) => 'औसतन ${value} अंक प्रति प्रश्न';
	@override String get difficulty => 'कठिनाई';
	@override String get tip => 'कोई भी प्रश्न चुनें। मैं उसके नए वेरिएंट बना सकता हूँ, या लंबे लिखित प्रश्न को भागों में बाँट सकता हूँ।';
}

// Path: banks.tags
class _Translations$banks$tags$hi extends Translations$banks$tags$en {
	_Translations$banks$tags$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => 'टैग';
	@override String tooMany({required Object max}) => 'आप अधिकतम ${max} टैग जोड़ सकते हैं।';
	@override String get typeOne => 'टैग लिखें और Enter दबाएँ';
	@override String get another => 'एक और जोड़ें';
	@override String upTo({required Object max}) => 'अधिकतम ${max} टैग।';
	@override String get bankHelp => 'अधिकतम 5 टैग। इनसे आपको और Zuro को बाद में प्रश्न ढूँढने में मदद मिलती है।';
	@override String get editorHelp => 'टैग से आपको और Zuro को बाद में प्रश्न ढूँढने में मदद मिलती है।';
	@override String fewer({required Object what}) => '${what} कम करें';
	@override String more({required Object what}) => '${what} बढ़ाएँ';
	@override String get marksNoun => 'अंक';
	@override String get methodNoun => 'विधि अंक';
}

// Path: banks.toasts
class _Translations$banks$toasts$hi extends Translations$banks$toasts$en {
	_Translations$banks$toasts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String created({required Object name}) => '${name} बनाया गया';
	@override String get saved => 'बैंक सहेजा गया';
	@override String deleted({required Object name}) => '${name} हटाया गया';
	@override String get questionUpdated => 'प्रश्न अपडेट किया गया';
	@override String kindSaved({required Object kind}) => '${kind} सहेजा गया';
	@override String kindSavedTo({required Object kind, required Object bank}) => '${kind} ${bank} में सहेजा गया';
	@override String groupSaved({required Object bank}) => 'प्रश्न समूह ${bank} में सहेजा गया';
	@override String get groupUpdated => 'प्रश्न समूह अपडेट किया गया';
	@override String mcqMade({required Object bank}) => '${bank} में MCQ बन गया';
	@override String get theBank => 'बैंक';
	@override String then({required Object first, required Object second}) => '${first}। ${second}';
	@override String questionsDeleted({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'प्रश्न हटाया गया',
		other: '${n} प्रश्न हटाए गए',
	);
	@override String moved({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${bank} में ले जाया गया',
		other: '${n} प्रश्न ${bank} में ले जाए गए',
	);
	@override String get thePaper => 'प्रश्नपत्र';
	@override String alreadyIn({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'पहले से ${paper} में है',
		other: 'ये सब पहले से ${paper} में हैं',
	);
	@override String added({required Object paper}) => '${paper} में जोड़ा गया';
	@override String addedSome({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${paper} में ${added} जोड़े गए। ${n} पहले से वहाँ था।',
		other: '${paper} में ${added} जोड़े गए। ${n} पहले से वहाँ थे।',
	);
	@override String get duplicated => 'प्रश्न की प्रतिलिपि बनी';
}

// Path: banks.types
class _Translations$banks$types$hi extends Translations$banks$types$en {
	_Translations$banks$types$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$types$long$hi long = _Translations$banks$types$long$hi._(_root);
	@override late final _Translations$banks$types$short$hi short = _Translations$banks$types$short$hi._(_root);
	@override String get all => 'सभी';
	@override String get groups => 'समूह';
	@override late final _Translations$banks$types$kind$hi kind = _Translations$banks$types$kind$hi._(_root);
}

// Path: banks.zuro
class _Translations$banks$zuro$hi extends Translations$banks$zuro$en {
	_Translations$banks$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get original => 'मूल';
	@override String get makingVariants => 'Zuro वेरिएंट बना रहा है';
	@override String get splitting => 'Zuro प्रश्न को भागों में बाँट रहा है';
	@override String get whenVariables => 'जब यह जुड़ जाएगा, Zuro केवल नीले मान बदलेगा और हर नया उत्तर निकालेगा। कौन-से वेरिएंट रखने हैं, यह आप चुनते हैं।';
	@override String get whenOptions => 'जब यह जुड़ जाएगा, Zuro विकल्पों का क्रम बदलेगा और उत्तर उनके साथ खिसकेगा। कौन-से वेरिएंट रखने हैं, यह आप चुनते हैं।';
	@override String get whenSplit => 'जब यह जुड़ जाएगा, Zuro इसे भागों में बाँटेगा, हर भाग के अंकों के साथ, और जो आप रखेंगे उन्हें मूल प्रश्न के नीचे सहेजेगा।';
	@override String get saveVariants => 'वेरिएंट सहेजें';
	@override String get saveNew => 'नए प्रश्न के रूप में सहेजें';
}

// Path: classes.assignment
class _Translations$classes$assignment$hi extends Translations$classes$assignment$en {
	_Translations$classes$assignment$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$chip$hi chip = _Translations$classes$assignment$chip$hi._(_root);
	@override late final _Translations$classes$assignment$detail$hi detail = _Translations$classes$assignment$detail$hi._(_root);
	@override late final _Translations$classes$assignment$draft$hi draft = _Translations$classes$assignment$draft$hi._(_root);
}

// Path: classes.assignments
class _Translations$classes$assignments$hi extends Translations$classes$assignments$en {
	_Translations$classes$assignments$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'असाइनमेंट लोड हो रहे हैं…';
	@override String get noneTitle => 'अभी कोई असाइनमेंट नहीं';
	@override String get noneBody => 'किसी पेपर या अपने प्रश्न बैंक से काम दें। जमा किया गया काम और अंक यहाँ दिखेंगे।';
	@override String marksSaved({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${title} में ${n} अंक सहेजा गया',
		other: '${title} में ${n} अंक सहेजे गए',
	);
	@override String rowLabel({required Object title, required Object status, required Object action}) => '${title}। ${status}। ${action}';
	@override String get open => 'खोलें';
	@override String get close => 'बंद करें';
	@override String get draft => 'ड्राफ़्ट';
	@override String get nothingIn => 'कुछ जमा नहीं हुआ';
	@override String get released => 'जारी किया गया';
	@override String get markWithZuro => 'Zuro से जाँचें';
	@override String get notAssigned => 'अभी असाइन नहीं किया';
	@override String handedIn({required Object total, required Object count}) => '${total} में से ${count} ने जमा किया';
	@override String late({required Object n}) => '${n} देर से';
	@override String missing({required Object n}) => '${n} छूटे';
}

// Path: classes.attendance
class _Translations$classes$attendance$hi extends Translations$classes$attendance$en {
	_Translations$classes$attendance$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get saved => 'उपस्थिति सहेजी गई';
	@override String allMarked({required Object total}) => 'सभी ${total} उपस्थित चिह्नित किए गए';
	@override String moreMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} और छात्र उपस्थित चिह्नित किया गया',
		other: '${n} और छात्र उपस्थित चिह्नित किए गए',
	);
	@override String get loading => 'उपस्थिति लोड हो रही है…';
	@override String get allPresent => 'सभी उपस्थित';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get byVoice => 'बोलकर उपस्थिति लें';
	@override String get noneTitle => 'अभी कोई छात्र नहीं';
	@override String noneBody({required Object name}) => 'छात्रों के ${name} से जुड़ने पर रजिस्टर भर जाएगा।';
	@override String get voiceNote => 'बोलकर उपस्थिति लेने के लिए Zuro चाहिए, जो अभी जुड़ा नहीं है। अभी नीचे हर छात्र को चिह्नित करें।';
	@override String get voiceLink => '‘Zuro से बात करें’ खोलें';
	@override late final _Translations$classes$attendance$cols$hi cols = _Translations$classes$attendance$cols$hi._(_root);
	@override String roll({required Object rollNo}) => 'रोल ${rollNo}';
	@override String lastDays({required Object n, required Object words}) => 'पिछले ${n}: ${words}';
}

// Path: classes.cards
class _Translations$classes$cards$hi extends Translations$classes$cards$en {
	_Translations$classes$cards$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get noStudents => 'अभी कोई छात्र नहीं';
	@override String get allMarked => 'सब जाँचे जा चुके';
	@override String toMark({required Object n}) => '${n} जाँचने बाकी';
	@override String nextDue({required Object next}) => 'अगली जमा तिथि ${next}';
	@override String get newClass => 'नई कक्षा';
}

// Path: classes.common
class _Translations$classes$common$hi extends Translations$classes$common$en {
	_Translations$classes$common$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get dismiss => 'बंद करें';
	@override String joinCodeLabel({required Object code}) => 'जॉइन कोड ${code}';
	@override String get joinCodeCopied => 'जॉइन कोड कॉपी हुआ';
}

// Path: classes.counts
class _Translations$classes$counts$hi extends Translations$classes$counts$en {
	_Translations$classes$counts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String student({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र',
		other: '${n} छात्र',
	);
	@override String answer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} उत्तर',
		other: '${n} उत्तर',
	);
	@override String mark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} अंक',
		other: '${n} अंक',
	);
	@override String comment({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} टिप्पणी',
		other: '${n} टिप्पणियाँ',
	);
	@override String methodMark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} विधि अंक',
		other: '${n} विधि अंक',
	);
}

// Path: classes.csv
class _Translations$classes$csv$hi extends Translations$classes$csv$en {
	_Translations$classes$csv$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'जाँचना बाकी';
	@override String get missing => 'जमा नहीं किया';
	@override String get rollNo => 'रोल नं.';
	@override String get student => 'छात्र';
	@override String get average => 'औसत (%)';
	@override String classAverage({required Object unit}) => 'कक्षा का औसत (${unit})';
	@override String get unitMarks => 'अंक';
	@override String columnMarks({required Object title, required Object points}) => '${title} (${points} अंक)';
}

// Path: classes.errors
class _Translations$classes$errors$hi extends Translations$classes$errors$en {
	_Translations$classes$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loadClasses => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String archive({required Object name}) => '${name} को संग्रहित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String restore({required Object name}) => '${name} को वापस नहीं लाया जा सका। संग्रहित कक्षाओं से फिर कोशिश करें।';
	@override String delete({required Object name}) => '${name} को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get deleteUnnamed => 'कक्षा को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadAssignment => 'यह असाइनमेंट लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadAssignments => 'असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get remind => 'रिमाइंडर नहीं भेजा जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get release => 'अंक जारी नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get assign => 'इसे असाइन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get deleteAssignment => 'असाइनमेंट हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get saveNote => 'नोट सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get saveAttendance => 'उपस्थिति सहेजी नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadAttendance => 'उपस्थिति लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadDay => 'इस दिन का रजिस्टर लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadAnswers => 'उत्तर लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get saveMark => 'अंक सहेजा नहीं जा सका। फिर कोशिश करें।';
	@override String get loadMarks => 'अंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get pasteLink => 'लिंक पेस्ट करें।';
	@override String get fullLink => 'https:// से शुरू होने वाला पूरा लिंक पेस्ट करें';
	@override String get chooseFile => 'कोई इमेज (PNG, JPEG, WebP या HEIC) या PDF चुनें।';
	@override String get tooBig => 'वह फ़ाइल 8 MB से बड़ी है। कोई छोटी फ़ाइल चुनें।';
	@override String get loadMaterials => 'सामग्री लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get addMaterial => 'इसे जोड़ा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get uploadFile => 'फ़ाइल अपलोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String deleteMaterial({required Object title}) => '${title} को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadStream => 'स्ट्रीम लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get unpin => 'पोस्ट को अनपिन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get pin => 'पोस्ट को पिन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get deletePost => 'पोस्ट हटाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get sendComment => 'टिप्पणी नहीं भेजी जा सकी। फिर कोशिश करें।';
	@override String get deleteComment => 'टिप्पणी हटाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadStudents => 'छात्रों की सूची लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get removeStudent => 'छात्र को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
}

// Path: classes.form
class _Translations$classes$form$hi extends Translations$classes$form$en {
	_Translations$classes$form$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'नई कक्षा';
	@override String get editTitle => 'कक्षा बदलें';
	@override String readyBody({required Object name}) => '${name} तैयार है। छात्र इस कोड से जुड़ेंगे।';
	@override String get editBody => 'नाम, विषय या टैग बदलें।';
	@override String get newBody => 'इसे वैसा नाम दें जैसा आप स्टाफ़ रूम में कहते हैं।';
	@override String get done => 'हो गया';
	@override String get cancel => 'रद्द करें';
	@override String get saveChanges => 'बदलाव सहेजें';
	@override String get make => 'कक्षा बनाएँ';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get making => 'बना रहे हैं…';
	@override String get nameRequired => 'कक्षा को एक नाम दें, जैसे 10 B।';
	@override String get nameTooLong => 'नाम 120 अक्षरों से छोटा रखें।';
	@override String saved({required Object name}) => '${name} में बदलाव सहेजे गए';
	@override String get saveFailed => 'कक्षा सहेजी नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get makeFailed => 'कक्षा बनाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get name => 'नाम';
	@override String get subject => 'विषय';
	@override String get subjectHint => 'Physics';
	@override String get tags => 'टैग';
	@override String get tagHint => 'टैग जोड़ें और Enter दबाएँ';
	@override String get tagHelp => 'टैग से कक्षाओं में फ़र्क करना आसान होता है: बोर्ड परीक्षा, सेक्शन B।';
}

// Path: classes.format
class _Translations$classes$format$hi extends Translations$classes$format$en {
	_Translations$classes$format$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$format$relDay$hi relDay = _Translations$classes$format$relDay$hi._(_root);
	@override late final _Translations$classes$format$due$hi due = _Translations$classes$format$due$hi._(_root);
	@override late final _Translations$classes$format$ago$hi ago = _Translations$classes$format$ago$hi._(_root);
	@override late final _Translations$classes$format$preset$hi preset = _Translations$classes$format$preset$hi._(_root);
	@override String todayAt({required Object time}) => 'आज · ${time}';
	@override late final _Translations$classes$format$lateWork$hi lateWork = _Translations$classes$format$lateWork$hi._(_root);
}

// Path: classes.header
class _Translations$classes$header$hi extends Translations$classes$header$en {
	_Translations$classes$header$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get edit => 'कक्षा बदलें';
	@override String get archive => 'कक्षा संग्रहित करें';
	@override String get delete => 'कक्षा हटाएँ';
	@override String get options => 'कक्षा के विकल्प';
	@override String get invite => 'छात्रों को बुलाएँ';
	@override String get newAssignment => 'नया असाइनमेंट';
	@override String get owner => 'मुख्य शिक्षक';
	@override String get coTeacher => 'सह-शिक्षक';
	@override String get joinCode => 'जॉइन कोड';
	@override String taughtBy({required Object names}) => 'पढ़ाने वाले: ${names}';
	@override late final _Translations$classes$header$tabs$hi tabs = _Translations$classes$header$tabs$hi._(_root);
}

// Path: classes.invite
class _Translations$classes$invite$hi extends Translations$classes$invite$en {
	_Translations$classes$invite$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'छात्रों को बुलाएँ';
	@override String subtitle({required Object name}) => 'छात्र ${name} से जुड़ने के लिए ऐप में यह कोड डालते हैं।';
	@override String get done => 'हो गया';
	@override String get copy => 'कोड कॉपी करें';
	@override String get copied => 'कॉपी हुआ';
	@override String get newCode => 'नया कोड';
	@override String get making => 'बना रहे हैं…';
	@override String get newCodeMade => 'नया कोड बन गया। पुराना कोड अब काम नहीं करेगा।';
	@override String get newCodeFailed => 'नया कोड नहीं बन सका। फिर कोशिश करें।';
	@override String noteNew({required Object name}) => 'नया कोड बनने पर पुराना कोड काम करना बंद कर देता है। ${name} में पहले से मौजूद छात्र बने रहते हैं।';
	@override String get noteFound => 'यह कोड आपको "छात्रों को बुलाएँ" में फिर मिल जाएगा।';
}

// Path: classes.labels
class _Translations$classes$labels$hi extends Translations$classes$labels$en {
	_Translations$classes$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$labels$attendance$hi attendance = _Translations$classes$labels$attendance$hi._(_root);
	@override late final _Translations$classes$labels$kind$hi kind = _Translations$classes$labels$kind$hi._(_root);
	@override late final _Translations$classes$labels$group$hi group = _Translations$classes$labels$group$hi._(_root);
	@override late final _Translations$classes$labels$type$hi type = _Translations$classes$labels$type$hi._(_root);
	@override late final _Translations$classes$labels$preset$hi preset = _Translations$classes$labels$preset$hi._(_root);
}

// Path: classes.marking
class _Translations$classes$marking$hi extends Translations$classes$marking$en {
	_Translations$classes$marking$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$marking$answer$hi answer = _Translations$classes$marking$answer$hi._(_root);
	@override late final _Translations$classes$marking$card$hi card = _Translations$classes$marking$card$hi._(_root);
	@override late final _Translations$classes$marking$drawer$hi drawer = _Translations$classes$marking$drawer$hi._(_root);
	@override late final _Translations$classes$marking$handIn$hi handIn = _Translations$classes$marking$handIn$hi._(_root);
}

// Path: classes.marks
class _Translations$classes$marks$hi extends Translations$classes$marks$en {
	_Translations$classes$marks$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String exported({required Object name}) => '${name} के अंक स्प्रेडशीट के रूप में एक्सपोर्ट हुए';
	@override String get exportFailed => 'अंक एक्सपोर्ट नहीं हो सके। फिर कोशिश करें।';
	@override String get loading => 'अंक लोड हो रहे हैं…';
	@override String get noneTitle => 'अभी कोई अंक नहीं';
	@override String noStudentsBody({required Object name}) => 'छात्र ${name} से जुड़कर काम जमा करेंगे तो अंक यहाँ दिखेंगे।';
	@override String get noAssignmentsBody => 'आप कोई असाइनमेंट देंगे और छात्र उसे जमा करेंगे तो अंक यहाँ दिखेंगे।';
	@override String get percent => 'प्रतिशत';
	@override String get marks => 'अंक';
	@override String get export => 'एक्सपोर्ट';
	@override String get exporting => 'एक्सपोर्ट हो रहा है…';
	@override String get exportDone => 'एक्सपोर्ट हुआ';
	@override String get legend => 'रंग पैमाना: हल्का मतलब कम, गहरा मतलब ज़्यादा';
	@override String get low => 'कम';
	@override String get high => 'ज़्यादा';
	@override String get average => 'औसत';
	@override String get classAverage => 'कक्षा का औसत';
	@override late final _Translations$classes$marks$cell$hi cell = _Translations$classes$marks$cell$hi._(_root);
	@override late final _Translations$classes$marks$detail$hi detail = _Translations$classes$marks$detail$hi._(_root);
}

// Path: classes.materials
class _Translations$classes$materials$hi extends Translations$classes$materials$en {
	_Translations$classes$materials$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String deleteTitle({required Object title}) => '${title} हटाएँ?';
	@override String deleteBody({required Object name}) => '${name} के छात्र इसे सामग्री में नहीं देख पाएँगे।';
	@override String get delete => 'हटाएँ';
	@override String get loading => 'सामग्री लोड हो रही है…';
	@override String get noneTitle => 'अभी कोई सामग्री नहीं';
	@override String noneBody({required Object name}) => 'नोट्स, वर्कशीट, वीडियो या लिंक जोड़ें। ${name} के छात्र उन्हें अपने सामग्री टैब में पाएँगे।';
	@override String get add => 'सामग्री जोड़ें';
	@override String get seenIn => 'छात्र इन्हें अपने सामग्री टैब में देखते हैं।';
	@override String downloaded({required Object file}) => '${file} डाउनलोड हुई';
	@override String get downloadFailed => 'डाउनलोड नहीं हो सका। फिर कोशिश करें।';
	@override String get openFailed => 'वह लिंक नहीं खुल सका।';
	@override String download({required Object title}) => '${title} डाउनलोड करें';
	@override String open({required Object title}) => '${title} खोलें';
	@override String options({required Object title}) => '${title} के विकल्प';
	@override String get pickTitle => 'कक्षा के लिए फ़ाइल चुनें';
	@override String get openFileFailed => 'वह फ़ाइल नहीं खुल सकी। कोई दूसरी चुनें।';
	@override String get readFileFailed => 'वह फ़ाइल पढ़ी नहीं जा सकी। कोई दूसरी चुनें।';
	@override String get titleRequired => 'इसे एक शीर्षक दें।';
	@override String get fileRequired => 'अपलोड करने के लिए फ़ाइल चुनें।';
	@override String added({required Object title}) => '${title} सामग्री में जोड़ी गई';
	@override String get tabLink => 'लिंक';
	@override String get tabVideo => 'वीडियो';
	@override String get tabFile => 'फ़ाइल';
	@override String get title => 'शीर्षक';
	@override String get titleHint => 'जैसे Lens formula notes';
	@override String get videoLink => 'वीडियो लिंक';
	@override String get chooseFile => 'फ़ाइल चुनें';
	@override String get chooseAnother => 'दूसरी चुनें';
	@override String get fileHelp => 'कोई इमेज या PDF, अधिकतम 8 MB।';
	@override String get cancel => 'रद्द करें';
	@override String get addBtn => 'जोड़ें';
	@override String get uploading => 'अपलोड हो रहा है…';
	@override String get adding => 'जोड़ रहे हैं…';
}

// Path: classes.page
class _Translations$classes$page$hi extends Translations$classes$page$en {
	_Translations$classes$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'कक्षाएँ';
	@override String get title => 'आपकी कक्षाएँ';
	@override String get loading => 'आपकी कक्षाएँ लोड हो रही हैं…';
	@override String archived({required Object name}) => '${name} संग्रहित की गई';
	@override String deleteTitle({required Object name}) => '${name} को हटाएँ?';
	@override String get deleteBody => 'इससे कक्षा की स्ट्रीम, असाइनमेंट और अंक उसमें मौजूद सभी के लिए हट जाएँगे। इसे वापस नहीं किया जा सकता। रिकॉर्ड रखने के लिए इसके बजाय संग्रहित करें।';
	@override String get deleteConfirm => 'कक्षा हटाएँ';
	@override String deleted({required Object name}) => '${name} हटा दी गई';
	@override String classWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'कक्षा',
		other: 'कक्षाएँ',
	);
	@override String studentWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'छात्र',
		other: 'छात्र',
	);
	@override String get toMarkWord => 'जाँचने बाकी';
	@override String get noneTitle => 'अभी कोई कक्षा नहीं';
	@override String get noneBody => 'अपनी पहली कक्षा बनाएँ, फिर उसका जॉइन कोड साझा करें ताकि छात्र जुड़ सकें।';
	@override String get newClass => 'नई कक्षा';
}

// Path: classes.post
class _Translations$classes$post$hi extends Translations$classes$post$en {
	_Translations$classes$post$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pinToTop => 'ऊपर पिन करें';
	@override String get unpin => 'अनपिन करें';
	@override String get delete => 'पोस्ट हटाएँ';
	@override String get options => 'पोस्ट के विकल्प';
	@override String get pinned => 'पिन किया हुआ';
	@override String get deleted => 'पोस्ट हटा दी गई';
	@override String get commentDeleted => 'टिप्पणी हटा दी गई';
	@override String get newAssignment => 'नया असाइनमेंट:';
	@override String postedAgo({required Object ago}) => '${ago} पोस्ट किया गया';
	@override String openIn({required Object title}) => '${title} को असाइनमेंट में खोलें';
	@override String get comment => 'टिप्पणी';
	@override String get hideComments => 'टिप्पणियाँ छिपाएँ';
	@override String get writeComment => 'टिप्पणी लिखें';
	@override String get send => 'भेजें';
	@override String get sending => 'भेज रहे हैं…';
	@override String get deleteComment => 'टिप्पणी हटाएँ';
}

// Path: classes.stream
class _Translations$classes$stream$hi extends Translations$classes$stream$en {
	_Translations$classes$stream$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'स्ट्रीम लोड हो रही है…';
	@override String get empty => 'अभी कुछ पोस्ट नहीं हुआ। कक्षा की शुरुआत के लिए कोई नोट साझा करें।';
	@override String posted({required Object name}) => '${name} में पोस्ट किया गया';
	@override String get postFailed => 'पोस्ट नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get titleHint => 'शीर्षक (वैकल्पिक)';
	@override String get bodyHint => 'कक्षा के साथ कुछ साझा करें';
	@override String get attachHint => 'अटैचमेंट का नाम, जैसे Unit test syllabus.pdf';
	@override String get removeAttach => 'अटैचमेंट का नाम हटाएँ';
	@override String get addAttach => 'अटैचमेंट का नाम जोड़ें';
	@override String get dontPin => 'पिन न करें';
	@override String get pinnedToTop => 'ऊपर पिन किया गया';
	@override String get cancel => 'रद्द करें';
	@override String get post => 'पोस्ट करें';
	@override String get posting => 'पोस्ट हो रही है…';
	@override String get comingUp => 'आने वाले';
	@override String get loadDueFailed => 'जमा करने की तारीखें लोड नहीं हो सकीं।';
	@override String get nothingDue => 'कुछ भी जमा करना बाकी नहीं।';
	@override String get noDate => 'तारीख नहीं';
	@override String get joinCode => 'जॉइन कोड';
	@override String get copyCode => 'कोड कॉपी करें';
	@override String get teachers => 'शिक्षक';
	@override String get owner => 'मुख्य शिक्षक';
	@override String get coTeacher => 'सह-शिक्षक';
}

// Path: classes.students
class _Translations$classes$students$hi extends Translations$classes$students$en {
	_Translations$classes$students$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String removed({required Object student, required Object name}) => '${student} को ${name} से हटाया गया';
	@override String get loading => 'छात्र लोड हो रहे हैं…';
	@override String get noneTitle => 'अभी कोई छात्र नहीं';
	@override String noneBody({required Object name}) => 'छात्र Tarklo ऐप में इस कोड से ${name} से जुड़ते हैं।';
	@override String get searchHint => 'छात्र खोजें';
	@override String noMatch({required Object query}) => '“${query}” से कोई छात्र मेल नहीं खाता।';
	@override late final _Translations$classes$students$cols$hi cols = _Translations$classes$students$cols$hi._(_root);
	@override String get noMarks => 'अभी कोई अंक नहीं';
	@override String get notYet => 'अभी तक नहीं';
	@override String get report => 'रिपोर्ट';
	@override String get removeFromClass => 'कक्षा से हटाएँ';
	@override String options({required Object name}) => '${name} के विकल्प';
	@override String get flagMissing => 'काम जमा नहीं';
	@override String get flagLate => 'देर से';
	@override String get flagDropping => 'गिरावट';
	@override String trendLabel({required Object values}) => 'रुझान ${values}';
}

// Path: classes.typeMix
class _Translations$classes$typeMix$hi extends Translations$classes$typeMix$en {
	_Translations$classes$typeMix$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get none => 'कोई प्रश्न नहीं';
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} संख्यात्मक';
	@override String subjective({required Object n}) => '${n} लिखित';
	@override String fillBlank({required Object n}) => '${n} रिक्त स्थान';
	@override String match({required Object n}) => '${n} मिलान';
	@override String ordering({required Object n}) => '${n} क्रम';
	@override String group({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} समूह',
		other: '${n} समूह',
	);
}

// Path: classes.zuro
class _Translations$classes$zuro$hi extends Translations$classes$zuro$en {
	_Translations$classes$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String ready({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र ने ${title} जमा नहीं किया (${due})। क्या मैं उसे याद दिलाने के लिए संदेश भेज दूँ?',
		other: '${n} छात्रों ने ${title} जमा नहीं किया (${due})। क्या मैं उन्हें याद दिलाने के लिए संदेश भेज दूँ?',
	);
	@override String working({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र के लिए संदेश तैयार कर रहा हूँ…',
		other: '${n} छात्रों के लिए संदेश तैयार कर रहा हूँ…',
	);
	@override String reminded({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र को याद दिलाया गया',
		other: '${n} छात्रों को याद दिलाया गया',
	);
	@override String get sendNudge => 'याद दिलाएँ';
	@override String get notNow => 'अभी नहीं';
	@override String get sendReminder => 'इसके बजाय रिमाइंडर भेजें';
	@override String get sending => 'भेज रहे हैं…';
}

// Path: doubts.common
class _Translations$doubts$common$hi extends Translations$doubts$common$en {
	_Translations$doubts$common$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get draft => 'Zuro से ड्राफ़्ट बनवाएँ';
	@override String get draftNotConnected => 'Zuro अभी जुड़ा नहीं है, इसलिए वह यह जवाब नहीं लिख सकता। फ़िलहाल इसे खुद लिखें।';
	@override String get sending => 'भेजा जा रहा है…';
	@override String get marking => 'चिह्नित हो रहा है…';
	@override String get cancel => 'रद्द करें';
	@override String get dismiss => 'बंद करें';
}

// Path: doubts.detail
class _Translations$doubts$detail$hi extends Translations$doubts$detail$en {
	_Translations$doubts$detail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get opening => 'बातचीत खुल रही है…';
	@override String replyHint({required Object name}) => '${name} को जवाब दें। वे इसे अपने सवालों में देखेंगे।';
	@override String get reply => 'जवाब दें';
	@override String get inClass => 'कक्षा में';
	@override String inClassNote({required Object name}) => '‘कक्षा में’ से ${name} को पता चलता है कि आप इसे कक्षा में समझाएँगे।';
	@override String piloChat({required Object name}) => 'Pilo चैट · ${name} ने साझा की';
	@override String notShared({required Object name}) => '${name} ने Pilo चैट से सवाल पूछा, पर उसे साझा नहीं किया।';
	@override String get thread => 'बातचीत';
	@override String get noReplies => 'अभी कोई जवाब नहीं। पहला जवाब आपका होगा।';
	@override String get pilo => 'PILO';
	@override String piloHint({required Object hint}) => 'PILO · संकेत ${hint}';
	@override String teacherTag({required Object name}) => '${name} · शिक्षक';
}

// Path: doubts.errors
class _Translations$doubts$errors$hi extends Translations$doubts$errors$en {
	_Translations$doubts$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get load => 'आपके सवाल लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get detail => 'यह सवाल खुल नहीं सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get send => 'आपका जवाब भेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get inClass => 'इसे कक्षा के लिए चिह्नित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
}

// Path: doubts.format
class _Translations$doubts$format$hi extends Translations$doubts$format$en {
	_Translations$doubts$format$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$format$about$hi about = _Translations$doubts$format$about$hi._(_root);
	@override late final _Translations$doubts$format$ago$hi ago = _Translations$doubts$format$ago$hi._(_root);
}

// Path: doubts.groups
class _Translations$doubts$groups$hi extends Translations$doubts$groups$en {
	_Translations$doubts$groups$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'वे कहाँ अटके हैं';
	@override String get subtitle => 'खुले सवाल, कक्षा और सवाल के हिसाब से';
	@override String get none => 'यहाँ कोई खुला सवाल नहीं। छात्र जैसे-जैसे पूछेंगे, नए सवाल कक्षा और सवाल के हिसाब से यहाँ जुड़ेंगे।';
	@override String get noQuestion => 'असाइनमेंट के किसी सवाल से न जुड़े सवाल';
	@override String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र',
		other: '${n} छात्र',
	);
	@override String moreDoubts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '· ${n} सवाल',
		other: '· ${n} सवाल',
	);
	@override String practiceMany({required Object n}) => 'इन ${n} के लिए अभ्यास सेट बनाएँ';
	@override String practiceOne({required Object name}) => '${name} के लिए अभ्यास सेट बनाएँ';
	@override String replyMany({required Object n}) => 'सभी ${n} को जवाब दें';
	@override String replyOne({required Object name}) => '${name} को जवाब दें';
	@override String get teachInClass => 'कक्षा में समझाना है';
	@override String get showAll => 'सभी सवाल दिखाएँ';
	@override String get showTheirs => 'इनके सवाल दिखाएँ';
	@override String get inClassNote => '‘कक्षा में’ चुनने पर ये सवाल कक्षा के लिए चिह्नित हो जाते हैं, और हर छात्र को एक नोट मिलता है कि आप इसे समझाएँगे।';
	@override String get practiceNotConnected => 'Zuro अभी जुड़ा नहीं है, इसलिए वह अभ्यास सेट नहीं बना सकता। Zuro सेवा चालू होने पर यह काम करेगा।';
}

// Path: doubts.inbox
class _Translations$doubts$inbox$hi extends Translations$doubts$inbox$en {
	_Translations$doubts$inbox$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'इनबॉक्स';
	@override String get open => 'खुले';
	@override String get answered => 'जवाब दिए';
	@override String answeredCount({required Object n}) => 'जवाब दिए · ${n}';
	@override String get emptyOpen => 'यहाँ कुछ खुला नहीं है।';
	@override String get emptyAnswered => 'अभी कोई जवाब दिया हुआ सवाल नहीं। आपके जवाब यहाँ दिखेंगे।';
	@override String get showAll => 'सभी सवाल दिखाएँ';
	@override String get piloPrefix => 'Pilo:';
	@override String openDoubt({required Object name}) => '${name} का सवाल खोलें';
	@override String closeDoubt({required Object name}) => '${name} का सवाल बंद करें';
}

// Path: doubts.labels
class _Translations$doubts$labels$hi extends Translations$doubts$labels$en {
	_Translations$doubts$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get theStudent => 'छात्र';
	@override String get assignment => 'असाइनमेंट';
	@override String get noAssignment => 'किसी असाइनमेंट में नहीं';
	@override String namesAnd({required Object names, required Object last}) => '${names} और ${last}';
	@override String namesMore({required Object names, required Object n}) => '${names} और ${n} और';
	@override late final _Translations$doubts$labels$kind$hi kind = _Translations$doubts$labels$kind$hi._(_root);
	@override late final _Translations$doubts$labels$status$hi status = _Translations$doubts$labels$status$hi._(_root);
}

// Path: doubts.page
class _Translations$doubts$page$hi extends Translations$doubts$page$en {
	_Translations$doubts$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सवाल';
	@override String get subtitle => 'छात्रों ने जो पूछा और आपको भेजा, वह इस हिसाब से बँटा हुआ कि वे कहाँ अटके।';
	@override String get allClasses => 'सभी कक्षाएँ';
	@override String get loading => 'सवाल लोड हो रहे हैं…';
	@override String get emptyTitle => 'अभी कोई कक्षा नहीं';
	@override String get emptyBody => 'आपकी कक्षाओं के छात्र जब पूछेंगे, तब सवाल यहाँ आएँगे। पहले एक कक्षा बनाएँ।';
	@override String get createClass => 'कक्षा बनाएँ';
}

// Path: doubts.replyAll
class _Translations$doubts$replyAll$hi extends Translations$doubts$replyAll$en {
	_Translations$doubts$replyAll$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} को एक जवाब';
	@override String get hint => 'एक जवाब लिखें। हर छात्र इसे अपने सवालों में देखेगा।';
	@override String get sendOne => 'भेजें';
	@override String sendMany({required Object n}) => '${n} को भेजें';
}

// Path: doubts.stats
class _Translations$doubts$stats$hi extends Translations$doubts$stats$en {
	_Translations$doubts$stats$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get notTracked => 'अभी ट्रैक नहीं होता';
	@override String get settled => 'इस हफ़्ते Pilo ने खुद सुलझाए सवाल';
	@override String get passedOn => 'आपके पास आए, अभी खुले';
	@override String get noReplies => 'अभी कोई जवाब नहीं';
	@override String get median => 'आपके जवाब देने का सामान्य समय';
}

// Path: doubts.summary
class _Translations$doubts$summary$hi extends Translations$doubts$summary$en {
	_Translations$doubts$summary$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get caughtUp => 'सब देख लिया गया। छात्रों के नए सवाल यहाँ आएँगे।';
	@override String open({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} खुला सवाल',
		other: '${n} खुले सवाल',
	);
	@override String places({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} जगह',
		other: '${n} जगह',
	);
	@override String count({required Object doubts}) => '${doubts}।';
	@override String inPlaces({required Object doubts, required Object places}) => '${doubts}, ${places} पर।';
	@override String mostIn({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${doubts}, ${places} पर। सबसे ज़्यादा: ${className} के ${n} छात्र ${where} पर।',
		other: '${doubts}, ${places} पर। सबसे ज़्यादा: ${className} के ${n} छात्र ${where} पर।',
	);
	@override String get explainer => 'कक्षा और असाइनमेंट के सवाल के हिसाब से बँटे हुए। छात्र क्यों रुकते हैं, इस पर Zuro की राय Zuro के जुड़ने के बाद आएगी।';
	@override String get hear => 'सुनें';
	@override String get hearNotConnected => 'Zuro अभी जुड़ा नहीं है, इसलिए वह इसे पढ़कर नहीं सुना सकता। Zuro सेवा चालू होने पर सुनें काम करेगा।';
}

// Path: doubts.toasts
class _Translations$doubts$toasts$hi extends Translations$doubts$toasts$en {
	_Translations$doubts$toasts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String sent({required Object name}) => 'भेज दिया। ${name} को यह उनके सवालों में दिखेगा';
	@override String replied({required Object name}) => '${name} को आपका जवाब उनके सवालों में दिखेगा';
	@override String markedOne({required Object name}) => 'कक्षा के लिए चिह्नित किया। ${name} को नोट मिलेगा कि आप इसे समझाएँगे';
	@override String markedMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'कक्षा के लिए चिह्नित किया। ${n} छात्र को नोट मिलेगा कि आप इसे समझाएँगे',
		other: 'कक्षा के लिए चिह्नित किया। ${n} छात्रों को नोट मिलेगा कि आप इसे समझाएँगे',
	);
	@override String groupSentOne({required Object name}) => 'भेज दिया। ${name} को आपका जवाब उनके सवालों में दिखेगा';
	@override String groupSentMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'भेज दिया। ${n} छात्र को आपका जवाब उनके सवालों में दिखेगा',
		other: 'भेज दिया। ${n} छात्रों को आपका जवाब उनके सवालों में दिखेगा',
	);
}

// Path: home.doubts
class _Translations$home$doubts$hi extends Translations$home$doubts$en {
	_Translations$home$doubts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'Pilo से आए सवाल';
	@override String get empty => 'जब Pilo किसी छात्र का सवाल संकेतों से नहीं सुलझा पाता, तो वह सवाल यहाँ आपके पास आता है।';
	@override String get open => 'सवाल खोलें';
	@override String faceLabel({required Object name}) => '${name} के सवाल खोलें';
	@override late final _Translations$home$doubts$headline$hi headline = _Translations$home$doubts$headline$hi._(_root);
	@override late final _Translations$home$doubts$meter$hi meter = _Translations$home$doubts$meter$hi._(_root);
}

// Path: home.firstClass
class _Translations$home$firstClass$hi extends Translations$home$firstClass$en {
	_Translations$home$firstClass$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'शुरुआत';
	@override String get title => 'अपनी पहली कक्षा से शुरू करें।';
	@override String get body => 'एक कक्षा बनाएँ और उसका जॉइन कोड साझा करें। जब आपके छात्र काम जमा करेंगे, तब आज की जाँच, कल का टाइमटेबल और किसे मदद चाहिए, सब यहाँ दिखेगा।';
	@override String get button => 'कक्षा बनाएँ';
}

// Path: home.format
class _Translations$home$format$hi extends Translations$home$format$en {
	_Translations$home$format$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$format$about$hi about = _Translations$home$format$about$hi._(_root);
	@override late final _Translations$home$format$duration$hi duration = _Translations$home$format$duration$hi._(_root);
}

// Path: home.givenBack
class _Translations$home$givenBack$hi extends Translations$home$givenBack$en {
	_Translations$home$givenBack$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'इस हफ़्ते बचाया समय';
	@override String get none => 'वस्तुनिष्ठ उत्तर आपके लिए आते ही जाँच लिए जाते हैं। बचा हुआ समय यहाँ जुड़ता जाता है।';
	@override String evening({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'आपके लिए जाँचे गए ${n} उत्तर से पूरी एक शाम बची।',
		other: 'आपके लिए जाँचे गए ${n} उत्तरों से पूरी एक शाम बची।',
	);
	@override String from({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'आपके लिए जाँचे गए ${n} उत्तर से।',
		other: 'आपके लिए जाँचे गए ${n} उत्तरों से।',
	);
	@override String chart({required Object summary}) => 'हर दिन आपके लिए जाँचे गए उत्तर: ${summary}';
	@override String get today => 'आज';
	@override String get todayLower => 'आज';
	@override String tip({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${day} · आपके लिए ${n} उत्तर जाँचा गया',
		other: '${day} · आपके लिए ${n} उत्तर जाँचे गए',
	);
	@override List<String> get letters => [
		'सो',
		'मं',
		'बु',
		'गु',
		'शु',
		'श',
		'र',
	];
}

// Path: home.greeting
class _Translations$home$greeting$hi extends Translations$home$greeting$en {
	_Translations$home$greeting$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get morning => 'सुप्रभात';
	@override String get afternoon => 'नमस्कार';
	@override String get evening => 'शुभ संध्या';
	@override String named({required Object part, required Object name}) => '${part}, ${name}।';
	@override String plain({required Object part}) => '${part}।';
	@override late final _Translations$home$greeting$deskSetup$hi deskSetup = _Translations$home$greeting$deskSetup$hi._(_root);
	@override late final _Translations$home$greeting$deskClear$hi deskClear = _Translations$home$greeting$deskClear$hi._(_root);
	@override late final _Translations$home$greeting$deskBusy$hi deskBusy = _Translations$home$greeting$deskBusy$hi._(_root);
}

// Path: home.nextUp
class _Translations$home$nextUp$hi extends Translations$home$nextUp$en {
	_Translations$home$nextUp$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'अगला काम';
	@override String overlineAbout({required Object about}) => 'अगला काम · ${about}';
	@override String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} लिखित उत्तर जाँचें',
		other: '${n} लिखित उत्तर जाँचें',
	);
	@override String markHandIns({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} जमा किया काम जाँचें',
		other: '${n} जमा किए काम जाँचें',
	);
	@override String waiting({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} जमा किया काम आपकी जाँच का इंतज़ार कर रहा है।',
		other: '${n} जमा किए काम आपकी जाँच का इंतज़ार कर रहे हैं।',
	);
	@override String get start => 'जाँचना शुरू करें';
	@override String get later => 'बाद में';
	@override String get nothingTitle => 'जाँचने को कुछ नहीं।';
	@override String get nothingBody => 'जिन कामों की अंतिम तारीख आ चुकी है, वे सब जाँचे जा चुके हैं। नए काम अंतिम तारीख के बाद यहाँ दिखेंगे।';
	@override String get setNew => 'नया काम दें';
}

// Path: home.page
class _Translations$home$page$hi extends Translations$home$page$en {
	_Translations$home$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'आपका दिन तैयार हो रहा है…';
	@override String get loadFailed => 'आपका दिन लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get later => 'बाद के लिए रख दिया। अगली बार आज का पेज खोलने पर यह फिर दिखेगा।';
}

// Path: home.progress
class _Translations$home$progress$hi extends Translations$home$progress$en {
	_Translations$home$progress$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get nothingTitle => 'आज कुछ नहीं है';
	@override String get nothingLine => 'जाँचने या पढ़ाने के लिए कुछ बाकी नहीं। शाम आपकी अपनी है।';
	@override String doneToday({required Object total, required Object done}) => 'आज ${total} में से ${done} पूरे हुए';
	@override String get allDone => 'और कुछ बाकी नहीं। शाम आपकी अपनी है।';
	@override String thenEvening({required Object left}) => '${left} उसके बाद शाम आपकी अपनी है।';
	@override late final _Translations$home$progress$left$hi left = _Translations$home$progress$left$hi._(_root);
}

// Path: home.tomorrow
class _Translations$home$tomorrow$hi extends Translations$home$tomorrow$en {
	_Translations$home$tomorrow$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String overline({required Object date}) => 'कल · ${date}';
	@override String get empty => 'टाइमटेबल में कुछ नहीं है। कोई सत्र तय करें तो उसे कक्षा से जोड़ें।';
	@override String get openClasses => 'कक्षाएँ खोलें';
	@override String more({required Object n}) => 'कक्षाओं में ${n} और';
	@override String rowLabel({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}। कक्षा खोलें';
	@override String rowLabelReady({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} तैयार। कक्षा खोलें';
	@override late final _Translations$home$tomorrow$headline$hi headline = _Translations$home$tomorrow$headline$hi._(_root);
}

// Path: home.zuro
class _Translations$home$zuro$hi extends Translations$home$zuro$en {
	_Translations$home$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get questionTonight => 'आज रात हम क्या बनाएँ?';
	@override String get questionToday => 'आज हम क्या बनाएँ?';
	@override String get open => 'Zuro खोलें';
	@override String ask({required Object label}) => 'Zuro से पूछें: ${label}';
	@override String get hint => 'पूछें, या कोई छात्र, पेपर या फ़ाइल जोड़ें';
	@override String get send => 'Zuro को भेजें';
	@override late final _Translations$home$zuro$suggest$hi suggest = _Translations$home$zuro$suggest$hi._(_root);
}

// Path: landing.ais
class _Translations$landing$ais$hi extends Translations$landing$ais$en {
	_Translations$landing$ais$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'दो AI, एक कक्षा';
	@override String get title => 'Zuro शिक्षक के साथ काम करता है। Pilo छात्र के साथ बैठता है।';
	@override String get lede => 'वे कभी एक-दूसरे की जगह नहीं लेते। Zuro ड्राफ़्ट बनाता है और फ़ैसला शिक्षक का होता है। Pilo संकेत देता है और छात्र खुद हल निकालता है।';
	@override String get zuroTag => 'स्टाफ़ रूम में आपका तेज़ सहकर्मी';
	@override List<String> get zuroPoints => [
		'आपके प्रश्न बैंक से मिनटों में प्रश्न-पत्र बनाता है',
		'किसी भी प्रश्न के नए वेरिएंट बनाता है, बदलाव चिह्नित करके',
		'अंक और फ़ीडबैक का ड्राफ़्ट लिखता है। आप जाँचें, सुधारें और जारी करें',
		'सत्र के असली काम से रिपोर्ट कार्ड लिखता है',
	];
	@override String get piloTag => 'एक धैर्यवान बड़ा साथी, कभी भी';
	@override List<String> get piloPoints => [
		'उत्तर देने से पहले संकेत देता है',
		'पूछता है कि आपने क्या कोशिश की, और जो सही था वहीं से शुरू करता है',
		'एक-एक कदम, आपकी गति से',
		'उसी भाषा में समझाता है जिसमें आप सोचते हैं',
	];
}

// Path: landing.closing
class _Translations$landing$closing$hi extends Translations$landing$closing$en {
	_Translations$landing$closing$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपनी शामें वापस पाएँ।';
	@override String get lede => 'कुछ ही मिनटों में अपनी पहली कक्षा बनाएँ। अपने प्रश्न लाएँ, या Zuro से शुरू करें।';
	@override String get getStarted => 'शुरू करें';
	@override String get signIn => 'साइन इन';
}

// Path: landing.features
class _Translations$landing$features$hi extends Translations$landing$features$en {
	_Translations$landing$features$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'यह क्या करता है';
	@override String get title => 'पाठ से रिपोर्ट कार्ड तक, बीच का सब कुछ।';
}

// Path: landing.footer
class _Translations$landing$footer$hi extends Translations$landing$footer$en {
	_Translations$landing$footer$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get line => 'पढ़ाना कागज़ी काम से कहीं बढ़कर है। Tarklo, यानी तर्क लो: सोचकर हल निकालो।';
	@override String get madeFor => 'शिक्षकों और छात्रों के लिए बना';
	@override String get productTitle => 'उत्पाद';
	@override String get zuro => 'शिक्षकों के लिए Zuro';
	@override String get pilo => 'छात्रों के लिए Pilo';
	@override String get features => 'यह क्या करता है';
	@override String get how => 'कैसे काम करता है';
	@override String get comingSoon => 'जल्द आ रहा है';
	@override late final _Translations$landing$footer$company$hi company = _Translations$landing$footer$company$hi._(_root);
	@override late final _Translations$landing$footer$help$hi help = _Translations$landing$footer$help$hi._(_root);
}

// Path: landing.hero
class _Translations$landing$hero$hi extends Translations$landing$hero$en {
	_Translations$landing$hero$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get badge => 'Zuro और Pilo से मिलिए';
	@override String get eyebrow => 'शिक्षकों और छात्रों की एक ही कक्षा';
	@override String get headlineLead => 'पढ़ाना ';
	@override String get headlineMark => 'कागज़ी काम';
	@override String get headlineTail => ' से कहीं बढ़कर है।';
	@override String get lede => 'Tarklo प्रश्न-पत्र बनाता है, जाँच के ड्राफ़्ट तैयार करता है और रिपोर्ट लिखता है, ताकि शिक्षकों को उनकी शामें वापस मिलें। छात्रों को एक धैर्यवान ट्यूटर मिलता है जो एक-एक कदम पर सोचना सिखाता है।';
	@override String get getStarted => 'शुरू करें';
	@override String get seeHow => 'देखें कैसे काम करता है';
	@override List<String> get claims => [
		'शुरू करना मुफ़्त',
		'English, हिन्दी, मराठी, தமிழ்',
		'वेब, Android और iOS',
	];
}

// Path: landing.how
class _Translations$landing$how$hi extends Translations$landing$how$en {
	_Translations$landing$how$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'कैसे काम करता है';
	@override String get title => 'बनाएँ। जाँचें। उन्हें आगे बढ़ते देखें।';
	@override List<dynamic> get steps => [
		_Translations$landing$how$steps$0$hi._(_root),
		_Translations$landing$how$steps$1$hi._(_root),
		_Translations$landing$how$steps$2$hi._(_root),
	];
}

// Path: landing.marquee
class _Translations$landing$marquee$hi extends Translations$landing$marquee$en {
	_Translations$landing$marquee$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override List<String> get jobs => [
		'प्रश्न-पत्र',
		'नए वेरिएंट',
		'जाँच और फ़ीडबैक',
		'रिपोर्ट कार्ड',
		'उपस्थिति',
		'पाठ योजनाएँ',
		'प्रश्न बैंक',
		'व्यक्तिगत ट्यूशन',
	];
}

// Path: landing.nav
class _Translations$landing$nav$hi extends Translations$landing$nav$en {
	_Translations$landing$nav$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$nav$sections$hi sections = _Translations$landing$nav$sections$hi._(_root);
	@override String get getStarted => 'शुरू करें';
	@override String get signIn => 'साइन इन';
	@override String get openMenu => 'मेनू खोलें';
	@override String get closeMenu => 'मेनू बंद करें';
	@override String get home => 'Tarklo होम';
	@override String get language => 'भाषा';
}

// Path: landing.students
class _Translations$landing$students$hi extends Translations$landing$students$en {
	_Translations$landing$students$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'छात्रों के लिए';
	@override String get title => 'एक बार में एक सवाल। कोई लाल बैज नहीं।';
	@override String get lede => 'छात्रों की स्क्रीन जानबूझकर शांत रखी गई हैं। कोई उत्तर चुनें और देखें कि Pilo कैसे जवाब देता है।';
	@override List<String> get points => [
		'हर स्क्रीन पर एक काम, और उसमें कितना समय लगेगा',
		'फ़ीडबैक की शुरुआत इससे कि क्या सही था',
		'“गुरुवार तक”, कभी “देर हो गई” नहीं',
	];
}

// Path: papers.common
class _Translations$papers$common$hi extends Translations$papers$common$en {
	_Translations$papers$common$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'फिर से कोशिश करें';
	@override String get dismiss => 'बंद करें';
	@override String get cancel => 'रद्द करें';
}

// Path: papers.counts
class _Translations$papers$counts$hi extends Translations$papers$counts$en {
	_Translations$papers$counts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String papers({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} प्रश्नपत्र',
		other: '${value} प्रश्नपत्र',
	);
	@override String drafts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} ड्राफ़्ट',
		other: '${value} ड्राफ़्ट',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} प्रश्न',
		other: '${value} प्रश्न',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${value} अंक',
		other: '${value} अंक',
	);
	@override String parts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} भाग',
		other: '${n} भाग',
	);
}

// Path: papers.detail
class _Translations$papers$detail$hi extends Translations$papers$detail$en {
	_Translations$papers$detail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pick => 'यहाँ देखने के लिए कोई प्रश्नपत्र चुनें।';
	@override String get opening => 'प्रश्नपत्र खुल रहा है…';
	@override String get give => 'किसी कक्षा को दें';
	@override String get delete => 'प्रश्नपत्र हटाएँ';
	@override String get options => 'प्रश्नपत्र के विकल्प';
	@override String get download => 'PDF डाउनलोड करें';
	@override String get preparing => 'PDF तैयार हो रही है…';
	@override String get downloaded => 'डाउनलोड हो गया';
}

// Path: papers.drawer
class _Translations$papers$drawer$hi extends Translations$papers$drawer$en {
	_Translations$papers$drawer$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रश्न जोड़ें';
	@override String get banks => 'प्रश्न बैंक';
	@override String get past => 'पिछले असाइनमेंट';
	@override String get search => 'प्रश्न खोजें';
	@override String get anyDifficulty => 'कोई भी कठिनाई';
	@override String addN({required Object questions, required Object marks}) => '${questions} जोड़ें · ${marks}';
	@override String get loadingBanks => 'आपके प्रश्न बैंक लोड हो रहे हैं…';
	@override String get bankEmptyTitle => 'अभी कोई प्रश्न बैंक नहीं।';
	@override String get bankEmptyBody => 'एक बैंक बनाएँ और उसमें प्रश्न जोड़ें, फिर उन्हें यहाँ चुनें।';
	@override String get openBanks => 'प्रश्न बैंक खोलें';
	@override String get allBanks => 'सभी बैंक';
	@override String get allAssignments => 'सभी असाइनमेंट';
	@override String get allTypes => 'सभी प्रकार';
	@override String get loadingPast => 'पिछले असाइनमेंट लोड हो रहे हैं…';
	@override String get pastEmptyTitle => 'अभी कोई पिछला असाइनमेंट नहीं।';
	@override String get pastEmptyBody => 'असाइनमेंट की अंतिम तारीख बीतने के बाद वे यहाँ दिखते हैं, साथ में यह भी कि हर प्रश्न कितनों ने सही किया।';
	@override String get noMatch => 'कोई प्रश्न मेल नहीं खाता।';
	@override String get noAnswers => 'अभी कोई उत्तर नहीं';
	@override String gotRight({required Object pct}) => '${pct} ने सही किया';
	@override String get gone => 'अब आपके प्रश्न बैंक में नहीं है';
	@override String get used => 'पहले से इस प्रश्नपत्र में है';
}

// Path: papers.errors
class _Translations$papers$errors$hi extends Translations$papers$errors$en {
	_Translations$papers$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get checkConnection => 'अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadPapers => 'आपके प्रश्नपत्र लोड नहीं हो सके।';
	@override String get openPaper => 'यह प्रश्नपत्र खोला नहीं जा सका।';
	@override String get createPaper => 'प्रश्नपत्र बनाया नहीं जा सका।';
	@override String get deletePaper => 'प्रश्नपत्र हटाया नहीं जा सका।';
	@override String get saveChange => 'वह बदलाव सहेजा नहीं जा सका।';
	@override String get makeSetB => 'Set B नहीं बन सका।';
	@override String get gone => 'यह प्रश्नपत्र अब यहाँ नहीं है। शायद इसे हटा दिया गया है।';
	@override String get pdf => 'PDF नहीं बन सकी। फिर कोशिश करें।';
	@override String get markReady => 'PDF सहेज ली गई है, लेकिन प्रश्नपत्र को तैयार के रूप में चिह्नित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadBanks => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get loadPast => 'पिछले असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
}

// Path: papers.form
class _Translations$papers$form$hi extends Translations$papers$form$en {
	_Translations$papers$form$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'नया प्रश्नपत्र';
	@override String get lead => 'मूल बातें तय करें। बाद में कुछ भी बदला जा सकता है।';
	@override String get titleLabel => 'शीर्षक';
	@override String get titleHint => 'मासिक टेस्ट · नवंबर';
	@override String get classLabel => 'कक्षा';
	@override String get time => 'समय (मिनट)';
	@override String get marks => 'कुल अंक';
	@override String get zuroTitle => 'Zuro से तैयार करवाएँ';
	@override String get zuroBody => 'Zuro अंकों के हिसाब से आपके प्रश्न बैंक से प्रश्न चुनता है, आसान, मध्यम और कठिन के मेल के साथ।';
	@override String get create => 'प्रश्नपत्र बनाएँ';
	@override String get creating => 'बना रहे हैं…';
	@override String get titleMissing => 'प्रश्नपत्र को एक शीर्षक दें।';
	@override String get minutesInvalid => 'समय मिनट में लिखें, अधिकतम 600।';
	@override String get marksInvalid => 'कुल अंक लिखें, अधिकतम 1000।';
}

// Path: papers.labels
class _Translations$papers$labels$hi extends Translations$papers$labels$en {
	_Translations$papers$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$labels$type$hi type = _Translations$papers$labels$type$hi._(_root);
	@override late final _Translations$papers$labels$difficulty$hi difficulty = _Translations$papers$labels$difficulty$hi._(_root);
}

// Path: papers.list
class _Translations$papers$list$hi extends Translations$papers$list$en {
	_Translations$papers$list$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get all => 'सभी';
	@override String get drafts => 'ड्राफ़्ट';
	@override String get ready => 'तैयार';
	@override String get empty => 'यहाँ अभी कोई प्रश्नपत्र नहीं।';
	@override String get group => 'प्रश्नपत्र';
	@override String get statusReady => 'तैयार';
	@override String get statusDraft => 'ड्राफ़्ट';
}

// Path: papers.meter
class _Translations$papers$meter$hi extends Translations$papers$meter$en {
	_Translations$papers$meter$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get adds => 'अंक ठीक जुड़ते हैं';
	@override String over({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} अंक ज़्यादा',
		other: '${n} अंक ज़्यादा',
	);
	@override String toGo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} अंक बाकी',
		other: '${n} अंक बाकी',
	);
	@override String ofTotal({required Object target, required Object total}) => '${target} में से ${total} अंक';
	@override String semantic({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target} में से ${total} अंक। ${easy} आसान, ${medium} मध्यम, ${hard} कठिन।';
	@override String easy({required Object value}) => '${value} आसान';
	@override String medium({required Object value}) => '${value} मध्यम';
	@override String hard({required Object value}) => '${value} कठिन';
	@override String get none => 'अभी कोई प्रश्न नहीं';
	@override String toAnswer({required Object about}) => 'हल करने में ${about}';
}

// Path: papers.page
class _Translations$papers$page$hi extends Translations$papers$page$en {
	_Translations$papers$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'पेपर';
	@override String get title => 'प्रश्नपत्र';
	@override String get newPaper => 'नया प्रश्नपत्र';
	@override String get loading => 'आपके प्रश्नपत्र लोड हो रहे हैं…';
	@override String get emptyTitle => 'अभी कोई प्रश्नपत्र नहीं।';
	@override String get emptyBody => 'शीर्षक, कक्षा और अंक तय करें, फिर अपने प्रश्न बैंक या पिछले असाइनमेंट से प्रश्न जोड़ें।';
	@override String created({required Object title}) => '${title} बनाया गया';
	@override String get deleted => 'प्रश्नपत्र हटाया गया';
	@override String get removed => 'प्रश्न हटाया गया';
	@override String saved({required Object file}) => '${file} सहेजा गया';
	@override String savedWithKey({required Object file}) => '${file} उत्तर कुंजी के साथ सहेजा गया';
	@override String added({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${section} में ${n} प्रश्न जोड़ा गया',
		other: '${section} में ${n} प्रश्न जोड़े गए',
	);
	@override String get deleteTitle => 'यह प्रश्नपत्र हटाएँ?';
	@override String deleteBody({required Object title}) => '${title} और उसके खंड हटा दिए जाएँगे। प्रश्न आपके प्रश्न बैंक में बने रहेंगे।';
	@override String get deleteConfirm => 'प्रश्नपत्र हटाएँ';
}

// Path: papers.preview
class _Translations$papers$preview$hi extends Translations$papers$preview$en {
	_Translations$papers$preview$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get setA => 'Set A';
	@override String get setB => 'Set B';
	@override String get label => 'पूर्वावलोकन';
	@override String get answerKey => 'उत्तर कुंजी';
	@override String get empty => 'आप जो प्रश्न जोड़ेंगे वे यहाँ दिखेंगे।';
}

// Path: papers.sections
class _Translations$papers$sections$hi extends Translations$papers$sections$en {
	_Translations$papers$sections$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get empty => 'इस खंड में अभी कोई प्रश्न नहीं।';
	@override String get add => 'प्रश्न बैंक या पिछले असाइनमेंट से जोड़ें';
	@override String rename({required Object name}) => '${name} का नाम बदलें';
	@override String get nameMissing => 'खंड को एक नाम दें।';
	@override String get nameHint => 'खंड A';
	@override String get noteHint => 'वस्तुनिष्ठ प्रश्न';
	@override String get save => 'खंड सहेजें';
	@override String get up => 'ऊपर ले जाएँ';
	@override String get down => 'नीचे ले जाएँ';
	@override String get remove => 'हटाएँ';
}

// Path: papers.time
class _Translations$papers$time$hi extends Translations$papers$time$en {
	_Translations$papers$time$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String min({required Object n}) => '${n} मिनट';
	@override String hours({required Object h}) => '${h} घंटे';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} घंटे ${m} मिनट';
	@override String aboutMin({required Object n}) => 'लगभग ${n} मिनट';
	@override String aboutHours({required Object h}) => 'लगभग ${h} घंटे';
	@override String aboutHoursMinutes({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट';
	@override late final _Translations$papers$time$ago$hi ago = _Translations$papers$time$ago$hi._(_root);
	@override late final _Translations$papers$time$edited$hi edited = _Translations$papers$time$edited$hi._(_root);
}

// Path: papers.zuro
class _Translations$papers$zuro$hi extends Translations$papers$zuro$en {
	_Translations$papers$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String draftLine({required Object marks}) => 'क्या मैं यह प्रश्नपत्र तैयार कर दूँ? मैं आपके प्रश्न बैंक से ${marks} अंक के हिसाब से प्रश्न चुनूँगा, आसान, मध्यम और कठिन के मेल के साथ।';
	@override String get draftNotConnected => 'Zuro अभी जुड़ा नहीं है। Zuro सेवा चालू होने पर यह काम करेगा।';
	@override String get setBReady => 'Set B तैयार है: वही प्रश्न और अंक, हर विकल्प सूची नए क्रम में। उत्तर कुंजी भी साथ बदलती है।';
	@override String get setBNotConnected => 'Set B में संख्याएँ बदलने के लिए Zuro चाहिए, जो अभी जुड़ा नहीं है। Zuro सेवा चालू होने पर यह काम करेगा।';
	@override String get setBOffer => 'क्या एक दूसरा सेट चाहिए ताकि पास बैठे छात्रों को अलग प्रश्नपत्र मिले? मैं विकल्प फेंट दूँगा और संख्याएँ बदल दूँगा।';
	@override String get draftButton => 'Zuro से तैयार कराएँ';
	@override String get setBButton => 'Set B बनाएँ';
	@override String get makingSetB => 'Set B बन रहा है…';
}

// Path: reports.assignments
class _Translations$reports$assignments$hi extends Translations$reports$assignments$en {
	_Translations$reports$assignments$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'असाइनमेंट';
	@override String get sub => 'सबसे नए पहले';
	@override String get empty => 'अभी कोई असाइनमेंट नहीं';
	@override String get colAssignment => 'असाइनमेंट';
	@override String get colScore => 'स्कोर';
	@override String get colAgainst => 'कक्षा के मुकाबले';
	@override String get colHandedIn => 'जमा किया';
	@override String get notMarked => 'जाँचा नहीं गया';
	@override String get noScore => 'स्कोर नहीं';
	@override String classPct({required Object pct}) => 'कक्षा ${pct}';
}

// Path: reports.chapters
class _Translations$reports$chapters$hi extends Translations$reports$chapters$en {
	_Translations$reports$chapters$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अध्याय के अनुसार';
	@override String get sub => 'औसत अंक। किसी पर क्लिक करके Zuro से उसके बारे में पूछें।';
	@override String get emptyTitle => 'अभी कोई अध्याय नहीं';
	@override String get emptyBody => 'उत्तर जाँचे जाने के साथ अध्याय भरते जाते हैं।';
	@override String ask({required Object name}) => 'Zuro से ${name} के बारे में पूछें';
	@override String get paler => 'हल्के रंग की पट्टियाँ 60% से नीचे हैं।';
	@override String tip({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${name}: ${n} उत्तर पर ${pct}',
		other: '${name}: ${n} उत्तरों पर ${pct}',
	);
	@override String rowLabel({required Object name, required Object pct}) => '${name}, ${pct}। Zuro से इसके बारे में पूछें';
	@override String studentSub({required Object name}) => 'पट्टी: ${name}। रेखा: कक्षा।';
	@override String studentTip({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (कक्षा ${classPct})';
}

// Path: reports.csv
class _Translations$reports$csv$hi extends Translations$reports$csv$en {
	_Translations$reports$csv$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarklo रिपोर्ट';
	@override String get period => 'अवधि';
	@override String range({required Object from, required Object to}) => '${from} से ${to}';
	@override String get summary => 'सारांश';
	@override String get measure => 'माप';
	@override String get value => 'मान';
	@override String get change => 'पिछले महीने से बदलाव (अंक)';
	@override String get average => 'औसत (%)';
	@override String get onTimeRate => 'समय पर जमा (%)';
	@override String get answersMarked => 'जाँचे गए उत्तर';
	@override String get autoMarked => 'अपने आप जाँचे गए';
	@override String get toWatch => 'ध्यान देने वाले छात्र';
	@override String get weekly => 'साप्ताहिक औसत (%)';
	@override String get weekStarting => 'हफ़्ते की शुरुआत';
	@override String get chapters => 'अध्याय';
	@override String get chapter => 'अध्याय';
	@override String get answers => 'उत्तर';
	@override String get byType => 'सवाल के प्रकार के अनुसार औसत';
	@override String get type => 'प्रकार';
	@override String get latestTest => 'सबसे हाल का टेस्ट';
	@override String get score => 'स्कोर (%)';
	@override String get needLook => 'जिन छात्रों पर ध्यान चाहिए';
	@override String get student => 'छात्र';
	@override String get className => 'कक्षा';
	@override String get pointsDown => 'गिरे हुए अंक';
	@override String get trend => 'रुझान (%)';
	@override String get weakestChapter => 'सबसे कमज़ोर अध्याय';
	@override String get rollNo => 'रोल नं.';
	@override String get classAverage => 'कक्षा का औसत (%)';
	@override String get handedIn => 'जमा किया';
	@override String get onTime => 'समय पर';
	@override String get late => 'देर से';
	@override String get missing => 'जमा नहीं किया';
	@override String get standing => 'स्थान';
	@override String standingOf({required Object total, required Object rank}) => '${total} में से ${rank}';
	@override String get work => 'काम';
	@override String get assignment => 'असाइनमेंट';
	@override String get due => 'अंतिम तारीख';
	@override String get status => 'स्थिति';
	@override String get lostByType => 'सवाल के प्रकार के अनुसार कटे अंक';
	@override String get lost => 'कटे';
	@override String get possible => 'कुल';
}

// Path: reports.empty
class _Translations$reports$empty$hi extends Translations$reports$empty$en {
	_Translations$reports$empty$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अंक जारी होने पर रिपोर्ट भरती हैं';
	@override String body({required Object period}) => '${period} कुछ भी जाँचा नहीं गया। किसी असाइनमेंट के अंक जारी करें, या और पीछे देखें।';
	@override String bodyIn({required Object className, required Object period}) => '${className} में ${period} कुछ भी जाँचा नहीं गया। किसी असाइनमेंट के अंक जारी करें, या और पीछे देखें।';
	@override String get showSixMonths => 'पिछले 6 महीने दिखाएँ';
}

// Path: reports.errors
class _Translations$reports$errors$hi extends Translations$reports$errors$en {
	_Translations$reports$errors$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get overview => 'रिपोर्ट लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get student => 'इस छात्र की रिपोर्ट लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get rosters => 'आपके छात्र लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get studentNotFound => 'आपकी कक्षाओं में यह छात्र नहीं मिला।';
	@override String get reportCards => 'रिपोर्ट कार्ड नहीं बन सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get file => 'फ़ाइल सेव नहीं हो सकी। थोड़ी देर में फिर कोशिश करें।';
	@override String noStudents({required Object className}) => '${className} में अभी कोई छात्र नहीं है।';
}

// Path: reports.export
class _Translations$reports$export$hi extends Translations$reports$export$en {
	_Translations$reports$export$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get export => 'एक्सपोर्ट';
	@override String get exporting => 'एक्सपोर्ट हो रहा है…';
	@override String get reportAsPdf => 'रिपोर्ट PDF में';
	@override String get marksSheet => 'अंक स्प्रेडशीट में';
	@override String get cardAsPdf => 'रिपोर्ट कार्ड PDF में';
	@override String get cardForEach => 'हर छात्र का रिपोर्ट कार्ड';
	@override String get pickClass => 'कक्षा चुनें';
	@override String get tryAgain => 'फिर कोशिश करें';
	@override String get close => 'बंद करें';
	@override String get cancel => 'रद्द करें';
	@override String get whichClass => 'किस कक्षा के रिपोर्ट कार्ड?';
	@override String get oneClassAtATime => 'रिपोर्ट कार्ड एक बार में एक कक्षा के बनते हैं, हर छात्र का एक पेज।';
	@override String making({required Object className}) => '${className} के रिपोर्ट कार्ड बन रहे हैं';
	@override String finding({required Object className}) => '${className} के छात्र ढूँढे जा रहे हैं…';
	@override String progress({required Object total, required Object done}) => '${total} में से ${done}';
	@override String savedCards({required Object className, required Object file}) => '${className} के रिपोर्ट कार्ड ${file} नाम से सेव हुए';
	@override String saved({required Object file}) => '${file} सेव हुई';
}

// Path: reports.filters
class _Translations$reports$filters$hi extends Translations$reports$filters$en {
	_Translations$reports$filters$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'कक्षाएँ';
	@override String get oneStudent => 'एक छात्र';
	@override String get allClasses => 'सभी कक्षाएँ';
}

// Path: reports.format
class _Translations$reports$format$hi extends Translations$reports$format$en {
	_Translations$reports$format$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$format$due$hi due = _Translations$reports$format$due$hi._(_root);
}

// Path: reports.header
class _Translations$reports$header$hi extends Translations$reports$header$en {
	_Translations$reports$header$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get overline => 'रिपोर्ट';
	@override String get titleClasses => 'आपकी कक्षाओं का प्रदर्शन';
	@override String titleStudent({required Object name}) => '${name} का प्रदर्शन';
	@override String get thisStudent => 'यह छात्र';
	@override String roll({required Object no}) => 'रोल नं. ${no}';
	@override String summaryAll({required Object classes, required Object students}) => '${classes}, ${students}';
	@override String summaryOne({required Object className, required Object students}) => '${className} · ${students}';
	@override String classCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} कक्षा',
		other: '${n} कक्षाएँ',
	);
	@override String studentCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र',
		other: '${n} छात्र',
	);
}

// Path: reports.kpi
class _Translations$reports$kpi$hi extends Translations$reports$kpi$en {
	_Translations$reports$kpi$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get average => 'औसत';
	@override String get classAverage => 'कक्षा का औसत';
	@override String get onTime => 'समय पर जमा किया';
	@override String get answersMarked => 'जाँचे गए उत्तर';
	@override String get toWatch => 'ध्यान देने वाले छात्र';
	@override String autoMarked({required Object count}) => '${count} आपके लिए अपने आप जाँचे गए';
	@override String get keepingUp => 'सब ठीक चल रहे हैं';
	@override String get watchRule => 'कक्षा से 10+ अंक नीचे, या गिरावट में';
	@override String get noEarlier => 'तुलना के लिए पहले के अंक नहीं हैं';
	@override String get noChange => 'कोई बदलाव नहीं';
	@override String noChangeNote({required Object note}) => '${note} कोई बदलाव नहीं';
	@override String get vsLastMonth => 'पिछले महीने की तुलना में';
	@override String points({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${sign}${n} अंक',
		other: '${sign}${n} अंक',
	);
}

// Path: reports.labels
class _Translations$reports$labels$hi extends Translations$reports$labels$en {
	_Translations$reports$labels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$labels$status$hi status = _Translations$reports$labels$status$hi._(_root);
	@override late final _Translations$reports$labels$type$hi type = _Translations$reports$labels$type$hi._(_root);
	@override String standingTop({required Object pct}) => 'शीर्ष ${pct}%';
	@override String standingLower({required Object pct}) => 'निचले ${pct}%';
	@override String ordinal({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('hi'))(n,
		one: '${n}',
		two: '${n}',
		few: '${n}',
		other: '${n}',
	);
}

// Path: reports.lost
class _Translations$reports$lost$hi extends Translations$reports$lost$en {
	_Translations$reports$lost$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अंक कहाँ कटते हैं';
	@override String sub({required Object period, required Object name}) => '${period} ${name} के जो अंक कटे, वे सवाल के प्रकार के अनुसार';
	@override String get noAnswers => 'अभी कोई जाँचा हुआ उत्तर नहीं।';
	@override String get noneLost => 'अब तक कोई अंक नहीं कटा।';
	@override String get lost => 'कटे';
	@override String ofMarks({required Object possible, required Object lost}) => '${possible} में से ${lost}';
	@override String label({required Object type, required Object possible, required Object lost}) => '${type}: ${possible} में से ${lost} अंक कटे';
}

// Path: reports.page
class _Translations$reports$page$hi extends Translations$reports$page$en {
	_Translations$reports$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'आपकी रिपोर्ट लोड हो रही हैं…';
	@override String get loadingReport => 'रिपोर्ट लोड हो रही है…';
	@override String get emptyTitle => 'अभी कोई कक्षा नहीं';
	@override String get emptyBody => 'कक्षा और उसका जाँचा हुआ काम होने पर रिपोर्ट भरने लगती हैं। पहले एक कक्षा बनाएँ।';
	@override String get createClass => 'कक्षा बनाएँ';
}

// Path: reports.period
class _Translations$reports$period$hi extends Translations$reports$period$en {
	_Translations$reports$period$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$period$label$hi label = _Translations$reports$period$label$hi._(_root);
	@override late final _Translations$reports$period$phrase$hi phrase = _Translations$reports$period$phrase$hi._(_root);
	@override String lastWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'पिछला ${n} हफ़्ता',
		other: 'पिछले ${n} हफ़्ते',
	);
	@override String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} हफ़्ता',
		other: '${n} हफ़्ते',
	);
	@override String semantic({required Object label}) => 'अवधि: ${label}';
}

// Path: reports.picker
class _Translations$reports$picker$hi extends Translations$reports$picker$en {
	_Translations$reports$picker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pick => 'छात्र चुनें';
	@override String label({required Object name}) => 'छात्र चुनें। अभी ${name} दिख रहा है';
	@override String get find => 'छात्र ढूँढें';
	@override String get toWatch => 'ध्यान दें';
	@override String get none => 'अभी तक कोई छात्र आपकी कक्षाओं से नहीं जुड़ा।';
	@override String noMatch({required Object query}) => '"${query}" से कोई मेल नहीं खाता।';
	@override String item({required Object name, required Object className}) => '${name}, ${className}';
}

// Path: reports.spread
class _Translations$reports$spread$hi extends Translations$reports$spread$en {
	_Translations$reports$spread$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अंकों का फैलाव';
	@override String get subNone => 'सबसे हाल का जाँचा हुआ टेस्ट यहाँ दिखेगा।';
	@override String sub({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${title} · ${className} · ${n} छात्र · औसत ${pct} (गहरी पट्टी)',
		other: '${title} · ${className} · ${n} छात्र · औसत ${pct} (गहरी पट्टी)',
	);
	@override String get emptyTitle => 'अभी कोई जाँचा हुआ टेस्ट नहीं';
	@override String get emptyBody => 'टेस्ट जाँचे जाने पर उसके अंक यहाँ फैलकर दिखेंगे।';
	@override String get byType => 'सवाल के प्रकार के अनुसार';
	@override String get noType => 'अभी प्रकार के अनुसार कोई उत्तर जाँचा नहीं गया।';
	@override String band({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र ने ${range} पाए',
		other: '${n} छात्रों ने ${range} पाए',
	);
	@override String typeValue({required Object type, required Object pct}) => '${type}: ${pct}';
}

// Path: reports.student
class _Translations$reports$student$hi extends Translations$reports$student$en {
	_Translations$reports$student$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get noStudentsTitle => 'अभी कोई छात्र नहीं';
	@override String get noStudentsBody => 'छात्र जब आपकी किसी कक्षा के कोड से जुड़ेंगे, तब यहाँ दिखेंगे।';
	@override String get goClasses => 'कक्षाओं में जाएँ';
	@override String noWorkTitle({required Object name}) => '${name} का अभी कोई काम नहीं';
	@override String noWorkBody({required Object className}) => '${className} का कोई असाइनमेंट जाँचे और जारी किए जाने पर अंक यहाँ दिखेंगे।';
	@override String get draftNote => 'अभिभावकों के लिए नोट का ड्राफ़्ट';
	@override String get card => 'रिपोर्ट कार्ड';
	@override String get making => 'बन रहा है…';
	@override String drafting({required Object name}) => 'Zuro ${name} के बारे में नोट का ड्राफ़्ट बना रहा है';
	@override String get noteTitle => 'अभिभावकों के लिए नोट';
	@override String noteBody({required Object name}) => 'Zuro ${name} की रिपोर्ट से नोट का ड्राफ़्ट बनाता है; आप उसे बदल सकते हैं, फिर वह ${name} की प्रोफ़ाइल में दिए अभिभावक के संपर्क पर जाता है।';
	@override String onTimeOf({required Object total, required Object done}) => '${total} में से ${done}';
	@override String get nothingDue => 'अभी कुछ जमा करना बाकी नहीं';
	@override String get neverLate => 'कभी देर नहीं हुई';
	@override String late({required Object n}) => '${n} देर से';
	@override String missing({required Object n}) => '${n} जमा नहीं हुए';
	@override String classAverage({required Object pct}) => 'कक्षा का औसत ${pct}';
	@override String get pilo => 'Pilo के साथ अभ्यास';
	@override String get notTracked => 'अभी ट्रैक नहीं होता';
	@override String get piloNote => 'अभ्यास ट्रैक होने पर Pilo के साथ बिताए मिनट यहाँ दिखेंगे';
	@override String get standing => 'कक्षा में स्थान';
	@override String get standingNone => 'अभी पर्याप्त अंक नहीं';
	@override String standingLine({required Object className, required Object total, required Object rank}) => '${className} में औसत के आधार पर ${total} में से रैंक ${rank}';
}

// Path: reports.watchlist
class _Translations$reports$watchlist$hi extends Translations$reports$watchlist$en {
	_Translations$reports$watchlist$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'जिन छात्रों पर ध्यान चाहिए';
	@override String get sub => 'अपनी कक्षा से 10 या ज़्यादा अंक नीचे, या हाल के काम में गिरावट';
	@override String get none => 'अभी किसी पर ध्यान देने की ज़रूरत नहीं। कोई अपनी कक्षा से 10 अंक नीचे या गिरावट में नहीं है।';
	@override String get student => 'छात्र';
	@override String get average => 'औसत';
	@override String get trend => 'रुझान';
	@override String get weakest => 'सबसे कमज़ोर';
	@override String openReport({required Object name}) => '${name} की रिपोर्ट खोलें';
	@override String avgLabel({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'औसत ${pct}, ${n} अंक नीचे',
		other: 'औसत ${pct}, ${n} अंक नीचे',
	);
	@override String trendLabel({required Object values}) => 'रुझान ${values}';
	@override String get practice => 'अभ्यास सेट';
	@override String get working => 'Zuro कर रहा है';
	@override String get makePractice => 'अभ्यास सेट बनवाएँ';
}

// Path: reports.weekly
class _Translations$reports$weekly$hi extends Translations$reports$weekly$en {
	_Translations$reports$weekly$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'समय के साथ औसत';
	@override String get sub => 'जाँचे गए काम का साप्ताहिक औसत';
	@override String get all => 'सभी';
	@override String get noMarks => 'अंक नहीं';
	@override String weekOf({required Object date}) => '${date} वाला हफ़्ता';
	@override String chart({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'साप्ताहिक औसत का चार्ट, ${n} हफ़्ता। आख़िरी हफ़्ता ${pct}। हर हफ़्ता पढ़ने के लिए बाएँ और दाएँ तीर वाली कुंजियाँ दबाएँ।',
		other: 'साप्ताहिक औसत का चार्ट, ${n} हफ़्ते। आख़िरी हफ़्ता ${pct}। हर हफ़्ता पढ़ने के लिए बाएँ और दाएँ तीर वाली कुंजियाँ दबाएँ।',
	);
	@override String get showNumbers => 'आँकड़े दिखाएँ';
	@override String get hideNumbers => 'आँकड़े छिपाएँ';
	@override String get emptyTitle => 'दिखाने के लिए कोई हफ़्ता नहीं';
	@override String get emptyBody => 'जाँचा गया काम यहाँ हफ़्ते-दर-हफ़्ते दिखेगा।';
	@override String get colWeek => 'हफ़्ता';
	@override String get colAll => 'सभी';
	@override String get showAll => 'सभी कक्षाएँ दिखाएँ';
	@override String show({required Object className}) => '${className} दिखाएँ';
}

// Path: reports.work
class _Translations$reports$work$hi extends Translations$reports$work$en {
	_Translations$reports$work$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'हर काम का स्कोर';
	@override String get sub => 'हर असाइनमेंट का स्कोर, कक्षा के औसत के मुकाबले';
	@override String get classAverage => 'कक्षा का औसत';
	@override String get missing => 'जमा नहीं किया';
	@override String get emptyTitle => 'अभी दिखाने को कुछ नहीं';
	@override String get emptyBody => 'काम की अंतिम तारीख आने पर वह यहाँ दिखेगा।';
	@override String get notMarkedYet => 'अभी जाँचा नहीं गया';
	@override String get classShort => 'कक्षा';
	@override String get handedLate => 'देर से जमा किया';
	@override String chart({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} काम पर ${name} के स्कोर, कक्षा के औसत के मुकाबले। हर एक को पढ़ने के लिए तीर वाली कुंजियाँ दबाएँ।',
		other: '${n} कामों पर ${name} के स्कोर, कक्षा के औसत के मुकाबले। हर एक को पढ़ने के लिए तीर वाली कुंजियाँ दबाएँ।',
	);
}

// Path: reports.zuro
class _Translations$reports$zuro$hi extends Translations$reports$zuro$en {
	_Translations$reports$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get action => 'अभ्यास सेट बनवाएँ';
	@override String get asking => 'Zuro से पूछ रहे हैं…';
	@override String get weakest => 'सबसे कमज़ोर अध्याय';
	@override String focusOverline({required Object name}) => 'Zuro · ${name}';
	@override String focusAll({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${name} का औसत ${n} उत्तर पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।',
		other: '${name} का औसत ${n} उत्तरों पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।',
	);
	@override String focusIn({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${className} में ${name} का औसत ${n} उत्तर पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।',
		other: '${className} में ${name} का औसत ${n} उत्तरों पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।',
	);
	@override String weakAll({required Object name, required Object pct}) => 'आपकी सभी कक्षाओं में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।';
	@override String weakAllIn({required Object name, required Object pct, required Object className}) => 'आपकी सभी कक्षाओं में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर (${className})। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।';
	@override String weakIn({required Object className, required Object name, required Object pct}) => '${className} में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।';
	@override String get none => 'अभी कोई अध्याय अलग से नहीं दिखता। जब और उत्तर जाँचे जाएँगे, तब दोबारा देखने लायक अध्याय यहाँ दिखेगा।';
	@override String studentRead({required Object name}) => '${name} पर Zuro की राय';
	@override String studentBody({required Object name}) => '${name} पर Zuro की राय यहाँ आएगी: क्या अच्छा चल रहा है, किस अध्याय पर काम करना है, और उसके हिसाब से एक अभ्यास सेट।';
}

// Path: teacherProfile.account
class _Translations$teacherProfile$account$hi extends Translations$teacherProfile$account$en {
	_Translations$teacherProfile$account$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'साइन इन और डिवाइस';
	@override String get signedIn => 'साइन इन खाता';
	@override String get password => 'पासवर्ड';
	@override String passwordHelp({required Object email}) => 'ईमेल से सेट करें या बदलें। हम ${email} पर एक लिंक भेजते हैं।';
	@override String get passwordButton => 'मुझे लिंक ईमेल करें';
	@override String get passwordSending => 'भेजा जा रहा है…';
	@override String get passwordSent => 'हमने आपको पासवर्ड सेट करने का लिंक ईमेल किया है';
	@override String get passwordError => 'ईमेल नहीं भेजा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get email => 'ईमेल पता';
	@override String get emailHelp => 'इसे बदलने पर नए पते पर पुष्टि भेजी जाती है। तब तक पुराना पता काम करता रहता है।';
	@override String get devices => 'इन पर साइन इन';
	@override String get thisDevice => 'यह ब्राउज़र';
	@override String get thisDevicePill => 'यह डिवाइस';
	@override String get otherDevices => 'दूसरे डिवाइस अभी सूची में नहीं दिखते।';
	@override String get signOut => 'साइन आउट';
	@override String get changeEmail => 'ईमेल बदलें';
}

// Path: teacherProfile.billing
class _Translations$teacherProfile$billing$hi extends Translations$teacherProfile$billing$en {
	_Translations$teacherProfile$billing$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्लान और बिलिंग';
	@override String get sub => 'छात्रों से कभी शुल्क नहीं लिया जाता और उनके जाँचे हुए काम तक उनकी पहुँच कभी नहीं जाती।';
	@override String get soonTitle => 'बिलिंग अभी शुरू नहीं हुई है';
	@override String get soonBody => 'अभी कोई शुल्क नहीं लिया जा रहा। जब प्लान शुरू होंगे, यहीं आपका प्लान, नवीनीकरण, इनवॉइस और भुगतान का तरीका दिखेगा।';
	@override List<String> get points => [
		'आपका प्लान और उसका नवीनीकरण कब है',
		'इस महीने Zuro की कितनी कार्रवाइयाँ हुईं',
		'GST डाउनलोड वाले इनवॉइस',
		'भुगतान का तरीका',
	];
}

// Path: teacherProfile.data
class _Translations$teacherProfile$data$hi extends Translations$teacherProfile$data$en {
	_Translations$teacherProfile$data$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपका डेटा';
	@override String get download => 'मेरा डेटा डाउनलोड करें';
	@override String get downloadHelp => 'आपकी प्रोफ़ाइल, सेटिंग्स, कक्षाएँ, असाइनमेंट और सवाल, एक ही फ़ाइल में।';
	@override String get downloadButton => 'डाउनलोड';
	@override String get downloading => 'तैयार हो रहा है…';
	@override String get downloaded => 'डाउनलोड हो गया';
	@override String get downloadError => 'आपका डेटा डाउनलोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get delete => 'मेरा खाता हटाएँ';
	@override String get deleteHelp => 'खाता हटाना अभी ऐप में उपलब्ध नहीं है।';
}

// Path: teacherProfile.notify
class _Translations$teacherProfile$notify$hi extends Translations$teacherProfile$notify$en {
	_Translations$teacherProfile$notify$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सूचनाएँ';
	@override String get sub => 'चुनें कि हर सूचना आप तक कहाँ पहुँचे। खाते और सुरक्षा के ईमेल हमेशा आते हैं, ताकि साइन इन अलर्ट या रसीद न छूटे।';
	@override String get colWhat => 'क्या';
	@override String get colApp => 'Tarklo में';
	@override String get colEmail => 'ईमेल';
	@override String get required => 'ज़रूरी';
	@override String inApp({required Object what}) => '${what}, Tarklo में';
	@override String byEmail({required Object what}) => '${what}, ईमेल से';
	@override late final _Translations$teacherProfile$notify$groups$hi groups = _Translations$teacherProfile$notify$groups$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$hi events = _Translations$teacherProfile$notify$events$hi._(_root);
	@override String get digestBefore => 'सवालों का सारांश भेजें';
	@override String get digestLabel => 'सारांश का समय';
	@override String get weeklyBefore => 'साप्ताहिक सारांश';
	@override String get weeklyLabel => 'साप्ताहिक सारांश का दिन';
	@override late final _Translations$teacherProfile$notify$weekly$hi weekly = _Translations$teacherProfile$notify$weekly$hi._(_root);
	@override String get quiet => 'शांत घंटे';
	@override String quietHelp({required Object from, required Object to}) => '${from} से ${to} के बीच कोई सूचना या ईमेल नहीं।';
}

// Path: teacherProfile.page
class _Translations$teacherProfile$page$hi extends Translations$teacherProfile$page$en {
	_Translations$teacherProfile$page$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफ़ाइल और सेटिंग्स';
	@override String get sub => 'आपके विवरण, Zuro आपके लिए कैसे काम करता है, हम आपको क्या ईमेल करते हैं, और आपका प्लान।';
	@override String get loading => 'आपकी सेटिंग्स लोड हो रही हैं…';
	@override String get loadError => 'सेटिंग्स लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get saveError => 'यह सेव नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';
	@override String get navLabel => 'सेटिंग्स के हिस्से';
	@override String get soon => 'जल्द';
	@override late final _Translations$teacherProfile$page$sections$hi sections = _Translations$teacherProfile$page$sections$hi._(_root);
}

// Path: teacherProfile.profile
class _Translations$teacherProfile$profile$hi extends Translations$teacherProfile$profile$en {
	_Translations$teacherProfile$profile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get teacher => 'शिक्षक';
	@override String signedInAs({required Object email}) => '${email} से साइन इन';
	@override String get changePhoto => 'फ़ोटो बदलें';
	@override String get photoSoon => 'फ़ोटो अभी उपलब्ध नहीं हैं';
	@override String get displayName => 'छात्रों को दिखने वाला नाम';
	@override String get displayNameHelp => 'कक्षा की पोस्ट और जवाबों में दिखता है। नीचे से चुनें या अपना लिखें।';
	@override String get firstName => 'पहला नाम';
	@override String get lastName => 'उपनाम';
	@override String get phone => 'फ़ोन';
	@override String get email => 'ईमेल';
	@override String get emailHelp => 'इसे बदलने के लिए साइन इन और डिवाइस देखें।';
	@override String get language => 'Tarklo की भाषा';
	@override String get languageHelp => 'बटन, मेनू और Pilo जो कहता है। Hinglish चुनने पर ऐप अंग्रेज़ी में रहता है।';
	@override String get languageHinglish => 'Hinglish';
	@override String get bio => 'छात्रों और अभिभावकों के लिए एक पंक्ति';
	@override String get bioHint => 'भौतिकी, कक्षा 9 और 10। अपने सवाल Pilo से पूछें; मैं अगली सुबह तक जवाब देता/देती हूँ।';
	@override String get firstNameRequired => 'अपना पहला नाम डालें।';
	@override String tooLong({required Object max}) => '${max} अक्षरों से कम रखें।';
	@override String get phoneChars => 'सिर्फ़ अंक डालें; चाहें तो + और देश कोड भी।';
	@override String get phoneLength => 'यह नंबर सही नहीं लगता। जाँचकर फिर से कोशिश करें।';
	@override late final _Translations$teacherProfile$profile$suggest$hi suggest = _Translations$teacherProfile$profile$suggest$hi._(_root);
}

// Path: teacherProfile.school
class _Translations$teacherProfile$school$hi extends Translations$teacherProfile$school$en {
	_Translations$teacherProfile$school$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'स्कूल';
	@override String get sub => 'साझा बैंक और समय-सारणी आपके स्कूल से आती हैं। आपकी अपनी कक्षाएँ और बैंक आपके ही रहते हैं।';
	@override String get soonTitle => 'स्कूल अभी जुड़े नहीं हैं';
	@override String get soonBody => 'जब आपका स्कूल Tarklo से जुड़ेगा, वह यहाँ दिखेगा, साथ में वे बैंक और समय-सारणी जो वह आपसे साझा करता है। आपकी अपनी कक्षाएँ और बैंक हमेशा आपके ही रहते हैं।';
}

// Path: teacherProfile.teaching
class _Translations$teacherProfile$teaching$hi extends Translations$teacherProfile$teaching$en {
	_Translations$teacherProfile$teaching$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पढ़ाना';
	@override String get sub => 'Zuro इसका इस्तेमाल प्रश्न चुनने, प्रश्न-पत्र बनाने और आपकी जाँच से मेल बिठाने में करता है।';
	@override String get subjects => 'विषय';
	@override String get noSubjects => 'अभी कोई विषय नहीं';
	@override String get addSubject => 'विषय जोड़ें';
	@override String removeSubject({required Object subject}) => '${subject} हटाएँ';
	@override String get addTitle => 'एक विषय जोड़ें';
	@override String get addBody => 'Zuro इसका इस्तेमाल बैंक और प्रश्न-पत्र सुझाने में करता है।';
	@override String get addHint => 'जैसे: रसायन (कक्षा 10)';
	@override String get add => 'जोड़ें';
	@override String get cancel => 'रद्द करें';
	@override String get board => 'बोर्ड';
	@override String get boardOther => 'राज्य बोर्ड, अन्य';
	@override String get paperFormat => 'आम तौर पर प्रश्न-पत्र का रूप';
	@override String get formatSections => 'खंड A, B, C (बोर्ड जैसा)';
	@override String get formatList => 'प्रश्नों की एक सूची';
	@override String get roundMarks => 'अंक राउंड करें';
	@override String get roundWhole => 'पूरे अंक';
	@override String get roundHalf => 'आधे अंक';
	@override String get lateWork => 'देर से जमा काम';
	@override String get lateSeven => '7 दिन तक लें, देर से जमा चिह्नित करके';
	@override String get lateUntil => 'मेरे बंद करने तक लें';
	@override String get lateNone => 'न लें';
}

// Path: teacherProfile.zuro
class _Translations$teacherProfile$zuro$hi extends Translations$teacherProfile$zuro$en {
	_Translations$teacherProfile$zuro$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro';
	@override String get introTitle => 'Zuro ड्राफ़्ट बनाता है; फ़ैसला आपका।';
	@override String get introBody => 'जब तक आप न भेजें, कुछ भी छात्रों तक नहीं पहुँचता। ये सेटिंग्स तय करती हैं कि Zuro कैसे बोलता है और आपके लिए क्या तैयार रखता है।';
	@override String get language => 'Zuro की भाषा';
	@override String get languageHelp => 'जवाब और आवाज़ के लिए। आप फिर भी किसी भी भाषा में बोल सकते हैं।';
	@override String get langEn => 'अंग्रेज़ी';
	@override String get langHinglish => 'Hinglish';
	@override String get langHi => 'हिन्दी';
	@override String get readBack => 'हर बदलाव से पहले दोहराकर बताना';
	@override String get readBackHelp => 'Zuro बताता है कि वह क्या बनाएगा, भेजेगा या जाँचेगा, और आपकी हाँ का इंतज़ार करता है। हमेशा चालू।';
	@override String get draftMarks => 'लिखित उत्तर आते ही अंकों का ड्राफ़्ट बनाना';
	@override String get draftMarksHelp => 'कक्षाओं में आपकी समीक्षा के लिए तैयार। आपके जारी करने तक छात्र कुछ नहीं देखते।';
	@override String get groupDoubts => 'छात्रों के सवालों को विषयों में बाँटना';
	@override String get groupDoubtsHelp => 'सवाल में दिखता है कि छात्र कहाँ अटकते हैं, और दोबारा पढ़ाने का सुझाव।';
	@override String get readDocs => 'Zuro को मेरे अपलोड किए दस्तावेज़ पढ़ने दें';
	@override String get readDocsHelp => 'आपका पाठ्यक्रम, नोट्स और NCERT के अध्याय, ताकि जवाब में पृष्ठ का हवाला हो।';
	@override String get voiceSpeed => 'Zuro की आवाज़ की गति';
	@override String get voiceSpeedHelp => 'Zuro से बात करने के लिए';
	@override String get slower => 'धीमी';
	@override String get normal => 'सामान्य';
	@override String get faster => 'तेज़';
}

// Path: assignments.due.presets
class _Translations$assignments$due$presets$hi extends Translations$assignments$due$presets$en {
	_Translations$assignments$due$presets$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'कल';
	@override String get monday => 'सोमवार';
	@override String get week => 'एक हफ़्ते में';
	@override String get custom => 'तारीख चुनें';
}

// Path: assignments.due.times
class _Translations$assignments$due$times$hi extends Translations$assignments$due$times$en {
	_Translations$assignments$due$times$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get morning => 'सुबह 9:00';
	@override String get afternoon => 'शाम 5:00';
	@override String get night => 'रात 11:59';
}

// Path: assignments.due.picker
class _Translations$assignments$due$picker$hi extends Translations$assignments$due$picker$en {
	_Translations$assignments$due$picker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get help => 'अंतिम तारीख';
	@override String get confirm => 'तारीख तय करें';
}

// Path: assignments.due.latePicker
class _Translations$assignments$due$latePicker$hi extends Translations$assignments$due$latePicker$en {
	_Translations$assignments$due$latePicker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get help => 'देर से जमा किया काम कब तक स्वीकार करें';
	@override String get confirm => 'तारीख तय करें';
}

// Path: assignments.errors.load
class _Translations$assignments$errors$load$hi extends Translations$assignments$errors$load$en {
	_Translations$assignments$errors$load$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get papers => 'आपके प्रश्नपत्र लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get paper => 'वह प्रश्नपत्र लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get banks => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get questions => 'प्रश्न लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
	@override String get past => 'पिछले असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';
}

// Path: assignments.kinds.help
class _Translations$assignments$kinds$help$hi extends Translations$assignments$kinds$help$en {
	_Translations$assignments$kinds$help$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get practice => 'कम दबाव वाला, घर पर अभ्यास के लिए।';
	@override String get worksheet => 'कक्षा का काम या गृहकार्य।';
	@override String get test => 'टेस्ट में Pilo के संकेत शुरू में बंद रहते हैं।';
	@override String get quiz => 'एक विषय पर छोटी जाँच।';
	@override String get practiceSet => 'किसी छात्र के पूछे विषय पर अतिरिक्त अभ्यास।';
}

// Path: assignments.labels.type
class _Translations$assignments$labels$type$hi extends Translations$assignments$labels$type$en {
	_Translations$assignments$labels$type$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लिखित';
	@override String get fillBlank => 'रिक्त स्थान';
	@override String get match => 'मिलान';
	@override String get ordering => 'क्रम';
	@override String get group => 'समूह';
}

// Path: assignments.labels.difficulty
class _Translations$assignments$labels$difficulty$hi extends Translations$assignments$labels$difficulty$en {
	_Translations$assignments$labels$difficulty$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get easy => 'आसान';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठिन';
}

// Path: assignments.questions.tabs
class _Translations$assignments$questions$tabs$hi extends Translations$assignments$questions$tabs$en {
	_Translations$assignments$questions$tabs$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get paper => 'प्रश्नपत्र';
	@override String get bank => 'प्रश्न बैंक';
	@override String get past => 'पिछले असाइनमेंट';
	@override String get paperShort => 'प्रश्नपत्र';
	@override String get bankShort => 'बैंक';
	@override String get pastShort => 'पुराना काम';
}

// Path: assignments.review.rows
class _Translations$assignments$review$rows$hi extends Translations$assignments$review$rows$en {
	_Translations$assignments$review$rows$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'कक्षाएँ';
	@override String get questions => 'प्रश्न';
	@override String get marks => 'अंक';
	@override String get title => 'शीर्षक';
	@override String get kind => 'प्रकार';
	@override String get instructions => 'निर्देश';
	@override String get due => 'अंतिम तारीख';
	@override String get options => 'विकल्प';
}

// Path: assignments.review.editRow
class _Translations$assignments$review$editRow$hi extends Translations$assignments$review$editRow$en {
	_Translations$assignments$review$editRow$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'कक्षाएँ बदलें';
	@override String get questions => 'प्रश्न बदलें';
	@override String get marks => 'अंक बदलें';
	@override String get title => 'शीर्षक बदलें';
	@override String get kind => 'प्रकार बदलें';
	@override String get instructions => 'निर्देश बदलें';
	@override String get due => 'अंतिम तारीख बदलें';
	@override String get options => 'विकल्प बदलें';
}

// Path: assignments.sources.bank
class _Translations$assignments$sources$bank$hi extends Translations$assignments$sources$bank$en {
	_Translations$assignments$sources$bank$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'आपके प्रश्न बैंक लोड हो रहे हैं…';
	@override String get emptyTitle => 'अभी कोई प्रश्न बैंक नहीं।';
	@override String get emptyBody => 'किसी बैंक में प्रश्न जोड़ें, फिर उन्हें यहाँ चुनें।';
	@override String get openBanks => 'प्रश्न बैंक खोलें';
	@override String get allBanks => 'सभी बैंक';
	@override String get allTypes => 'सभी प्रकार';
	@override String get noMatch => 'कोई प्रश्न मेल नहीं खाता।';
	@override String get noneInBank => 'इस बैंक में अभी कोई प्रश्न नहीं।';
}

// Path: assignments.sources.paper
class _Translations$assignments$sources$paper$hi extends Translations$assignments$sources$paper$en {
	_Translations$assignments$sources$paper$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'आपके प्रश्नपत्र लोड हो रहे हैं…';
	@override String get emptyTitle => 'यहाँ अभी कोई प्रश्नपत्र नहीं।';
	@override String get emptyBody => 'प्रश्नपत्र में एक बनाएँ, या अपने प्रश्न बैंक से चुनें।';
	@override String get openPapers => 'प्रश्नपत्र खोलें';
	@override String get tip => 'प्रश्नपत्र चुनने पर उसके सभी प्रश्न जुड़ जाते हैं। फिर भी आप अलग-अलग प्रश्न हटा या जोड़ सकते हैं।';
	@override String allIn({required Object title}) => '${title} का हर प्रश्न पहले से जुड़ा है।';
	@override String added({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${title} से ${n} प्रश्न जोड़ा गया',
		other: '${title} से ${n} प्रश्न जोड़े गए',
	);
	@override String get draft => 'ड्राफ़्ट';
	@override String get addedButton => 'जुड़ गया';
	@override String get use => 'यह प्रश्नपत्र इस्तेमाल करें';
	@override String get adding => 'जोड़ रहे हैं…';
	@override String open({required Object title, required Object meta}) => '${title} खोलें, ${meta}';
	@override String get loadingOne => 'प्रश्नपत्र लोड हो रहा है…';
	@override String get allAdded => 'सब जुड़ गए';
	@override String addAll({required Object count}) => 'सभी ${count} जोड़ें';
	@override String get noQuestions => 'इस प्रश्नपत्र में अभी कोई प्रश्न नहीं।';
	@override String get allPapers => 'सभी प्रश्नपत्र';
}

// Path: assignments.sources.past
class _Translations$assignments$sources$past$hi extends Translations$assignments$sources$past$en {
	_Translations$assignments$sources$past$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get loading => 'पिछले असाइनमेंट लोड हो रहे हैं…';
	@override String get emptyTitle => 'अभी कोई पिछला असाइनमेंट नहीं।';
	@override String get emptyBody => 'असाइनमेंट बंद होने के बाद उसके प्रश्न यहाँ दिखेंगे, साथ में यह भी कि हर प्रश्न कितनों ने सही किया।';
	@override String get noQuestions => 'इस असाइनमेंट में कोई प्रश्न नहीं था।';
	@override String get noMatch => 'कोई प्रश्न मेल नहीं खाता।';
	@override String noAnswers({required Object name}) => '${name} से अभी कोई उत्तर नहीं आया';
	@override String right({required Object name, required Object rate}) => '${name} के ${rate} ने सही किया';
	@override String rightOn({required Object name, required Object rate, required Object date}) => '${name} के ${rate} ने ${date} को सही किया';
}

// Path: assignments.summary.mix
class _Translations$assignments$summary$mix$hi extends Translations$assignments$summary$mix$en {
	_Translations$assignments$summary$mix$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} संख्यात्मक';
	@override String subjective({required Object n}) => '${n} लिखित';
	@override String fillBlank({required Object n}) => '${n} रिक्त स्थान भरें';
	@override String match({required Object n}) => '${n} मिलान करें';
	@override String ordering({required Object n}) => '${n} क्रम में लगाएँ';
	@override String groups({required Object groups, required Object parts}) => '${groups}, कुल ${parts}';
}

// Path: assignments.summary.options
class _Translations$assignments$summary$options$hi extends Translations$assignments$summary$options$en {
	_Translations$assignments$summary$options$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get late => 'देर से जमा किया काम स्वीकार';
	@override String lateUntil({required Object date}) => '${date} तक देर से जमा किया काम स्वीकार';
	@override String get shuffle => 'हर छात्र के लिए फेंटा गया';
	@override String get pilo => 'Pilo के संकेत चालू';
	@override String get answers => 'बंद होने के बाद उत्तर दिखते हैं';
	@override String get none => 'कुछ नहीं';
}

// Path: assignments.summary.due
class _Translations$assignments$summary$due$hi extends Translations$assignments$summary$due$en {
	_Translations$assignments$summary$due$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज जमा करना है';
	@override String get tomorrow => 'कल जमा करना है';
	@override String day({required Object day}) => '${day} तक जमा करना है';
	@override String on({required Object date}) => '${date} तक जमा करना है';
}

// Path: auth.form.busy
class _Translations$auth$form$busy$hi extends Translations$auth$form$busy$en {
	_Translations$auth$form$busy$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get signIn => 'साइन इन हो रहा है…';
	@override String get create => 'खाता बन रहा है…';
	@override String get send => 'भेजा जा रहा है…';
	@override String get verify => 'जाँच हो रही है…';
}

// Path: banks.editor.assertion
class _Translations$banks$editor$assertion$hi extends Translations$banks$editor$assertion$en {
	_Translations$banks$editor$assertion$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get assertion => 'अभिकथन (A)';
	@override String get assertionHint => 'घरेलू तारों में ताँबे का उपयोग होता है।';
	@override String get reason => 'कारण (R)';
	@override String get reasonHint => 'ताँबे की प्रतिरोधकता कम होती है।';
	@override String get correct => 'सही विकल्प';
	@override String get help => 'चारों मानक विकल्प आपके लिए भरे हुए हैं। यह इसी फ़ॉर्म में बदला जा सकता है।';
	@override String get writeAssertion => 'अभिकथन लिखें।';
	@override String get writeReason => 'कारण लिखें।';
	@override List<String> get options => [
		'A और R दोनों सही हैं, और R, A की व्याख्या करता है',
		'A और R दोनों सही हैं, पर R, A की व्याख्या नहीं करता',
		'A सही है, R गलत है',
		'A गलत है, R सही है',
	];
}

// Path: banks.editor.blanks
class _Translations$banks$editor$blanks$hi extends Translations$banks$editor$blanks$en {
	_Translations$banks$editor$blanks$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get sentence => 'वाक्य';
	@override String hint({required Object blank}) => 'आवेश का SI मात्रक ${blank} है।';
	@override String get insert => 'कर्सर की जगह रिक्त स्थान डालें';
	@override String insertHelp({required Object a, required Object b}) => 'रिक्त स्थान ${a}, ${b} के रूप में दिखते हैं। एक रिक्त स्थान एक-शब्द के उत्तर के लिए भी चलता है।';
	@override String get accepted => 'स्वीकार्य उत्तर';
	@override String get addFirst => 'उत्तर तय करने के लिए वाक्य में एक रिक्त स्थान जोड़ें।';
	@override String get matchHelp => 'टेक्स्ट का मिलान छोटे-बड़े अक्षर और अतिरिक्त खाली जगह देखे बिना होता है। संख्याओं के लिए आप त्रुटि सीमा तय कर सकते हैं।';
	@override String get preview => 'आपका वाक्य यहाँ दिखेगा।';
	@override String get text => 'टेक्स्ट';
	@override String get number => 'संख्या';
	@override String get separate => 'उत्तरों को कॉमा से अलग करें';
	@override String get tolerance => 'त्रुटि सीमा ±';
	@override String get writeSentence => 'वाक्य लिखें।';
	@override String addBlank({required Object button}) => '${button} से कम से कम एक रिक्त स्थान जोड़ें।';
	@override String gaps({required Object first, required Object last}) => 'रिक्त स्थानों को बिना किसी छूट के ${first} से ${last} तक क्रमांकित करें।';
	@override String get needAnswer => 'कम से कम एक स्वीकार्य उत्तर दें।';
	@override String get numbersOnly => 'संख्या वाला रिक्त स्थान केवल संख्याएँ स्वीकार करता है।';
	@override String get tolZero => '0 या उससे अधिक की त्रुटि सीमा रखें।';
}

// Path: banks.editor.choice
class _Translations$banks$editor$choice$hi extends Translations$banks$editor$choice$en {
	_Translations$banks$editor$choice$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcqHint => 'परिपथ में धारा कौन-सा उपकरण मापता है?';
	@override String get msqHint => 'प्रतिरोध इनमें से किन पर निर्भर करता है? सभी सही विकल्प चुनें।';
	@override String get options => 'विकल्प';
	@override String get tickMany => 'हर सही उत्तर पर टिक करें।';
	@override String get tickOne => 'सही उत्तर पर टिक करें।';
	@override String option({required Object letter}) => 'विकल्प ${letter}';
	@override String optionRight({required Object letter}) => 'विकल्प ${letter} सही है';
	@override String removeOption({required Object letter}) => 'विकल्प ${letter} हटाएँ';
	@override String get addOption => 'विकल्प जोड़ें';
	@override String get rightAnswer => 'सही उत्तर';
	@override String get markRight => 'सही के रूप में चिह्नित करें';
	@override String get needTwo => 'कम से कम 2 विकल्प जोड़ें।';
	@override String get pickRight => 'सही उत्तर चुनें।';
	@override String get tickOneRight => 'कम से कम एक सही उत्तर पर टिक करें।';
}

// Path: banks.editor.fields
class _Translations$banks$editor$fields$hi extends Translations$banks$editor$fields$en {
	_Translations$banks$editor$fields$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get question => 'प्रश्न';
	@override String get writeQuestion => 'प्रश्न लिखें।';
	@override String get answer => 'उत्तर';
	@override String get marking => 'अंकन';
	@override String get studentsSee => 'विद्यार्थी यह देखेंगे';
	@override String get fillEvery => 'हर मद भरें, या खाली मदें हटा दें।';
}

// Path: banks.editor.group
class _Translations$banks$editor$group$hi extends Translations$banks$editor$group$en {
	_Translations$banks$editor$group$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get needTitle => 'समूह को एक शीर्षक या गद्यांश दें।';
	@override String get title => 'शीर्षक';
	@override String get titleHint => 'परिपथ पढ़ना';
	@override String get passage => 'गद्यांश, आँकड़े या चित्र';
	@override String get passageHint => 'एक विद्यार्थी 6 V की बैटरी और दो प्रतिरोधकों को अमीटर के साथ श्रेणी क्रम में जोड़ता है…';
	@override String get passageHelp => 'भागों के ऊपर, एक बार छपता है।';
	@override String get parts => 'भाग';
	@override String get noParts => 'अभी कोई भाग नहीं। पहला भाग उसके प्रकार से जोड़ें।';
	@override String get addPart => 'भाग जोड़ें';
	@override String get partsHelp => 'भाग एक ही क्रमांक के नीचे (a), (b), (c) के रूप में छपते हैं। अंक भागों के अंकों से जुड़ते हैं। जो भाग आप बाहर निकालेंगे, वह बैंक में अपने आप में एक प्रश्न बनकर रहेगा।';
	@override String get save => 'समूह सहेजें';
	@override String get untitledPart => 'बिना शीर्षक का भाग';
	@override String editPart({required Object part}) => 'भाग ${part} संपादित करें';
	@override String moveUp({required Object part}) => 'भाग ${part} ऊपर ले जाएँ';
	@override String moveDown({required Object part}) => 'भाग ${part} नीचे ले जाएँ';
	@override String takeOut({required Object part}) => 'भाग ${part} को समूह से बाहर निकालें';
}

// Path: banks.editor.match
class _Translations$banks$editor$match$hi extends Translations$banks$editor$match$en {
	_Translations$banks$editor$match$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => 'सूची I की हर राशि का मिलान सूची II में उसके SI मात्रक से करें।';
	@override String get kind => 'प्रकार';
	@override String get oneToOne => 'एक-से-एक';
	@override String get matrix => 'मैट्रिक्स मैच';
	@override String get oneHelp => 'सूची II की हर मद एक ही बार इस्तेमाल होती है, जैसा ज़्यादातर बोर्ड के प्रश्नपत्रों में होता है।';
	@override String get manyHelp => 'एक पंक्ति कई मदों से मेल खा सकती है, जैसे JEE के मैट्रिक्स मैच में।';
	@override String get lengths => 'दोनों सूचियाँ अलग-अलग लंबाई की हो सकती हैं।';
	@override String get key => 'उत्तर कुंजी';
	@override String get keyHelp => 'जहाँ सूची I की पंक्ति सूची II की मद से मेल खाती हो, वहाँ टिक करें।';
	@override String get wrongTick => 'एक ग़लत अतिरिक्त टिक एक सही टिक को रद्द कर देता है।';
	@override String item({required Object label}) => 'मद ${label}';
	@override String remove({required Object label}) => '${label} हटाएँ';
	@override String get addToI => 'सूची I में जोड़ें';
	@override String get addToII => 'सूची II में जोड़ें';
	@override String matches({required Object a, required Object b}) => '${a} का मिलान ${b} से';
	@override String get tickOne => 'उत्तर कुंजी में कम से कम एक मिलान पर टिक करें।';
}

// Path: banks.editor.nat
class _Translations$banks$editor$nat$hi extends Translations$banks$editor$nat$en {
	_Translations$banks$editor$nat$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => '12 Ω प्रतिरोध के एक तार में 0.5 A धारा बहती है। उसके सिरों के बीच विभवांतर ज्ञात कीजिए।';
	@override String get tolerance => 'त्रुटि सीमा';
	@override String get toleranceHelp => '± दोनों ओर स्वीकार्य';
	@override String get note => 'त्रुटि सीमा के भीतर आने वाले किसी भी उत्तर पर विद्यार्थियों को अंक मिलते हैं। ज़रूरी हो तो मात्रक भी लिखें।';
	@override String get giveAnswer => 'उत्तर दें।';
	@override String get numberZero => '0 या उससे बड़ी संख्या डालें।';
}

// Path: banks.editor.ordering
class _Translations$banks$editor$ordering$hi extends Translations$banks$editor$ordering$en {
	_Translations$banks$editor$ordering$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => 'जल चक्र की अवस्थाओं को क्रम में लगाइए।';
	@override String get items => 'मदें, सही क्रम में';
	@override String get addItem => 'मद जोड़ें';
	@override String get help => 'आप जिस क्रम में लिखेंगे वही उत्तर है। विद्यार्थियों को ये बदले हुए क्रम में दिखते हैं। क्रम बदलने के लिए पकड़ को खींचें, या तीरों का उपयोग करें।';
	@override String get adjacent => 'सही क्रम की हर पास-पास की जोड़ी का हिस्सा मिलता है, इसलिए शुरुआत की एक चूक से थोड़ा ही नुकसान होता है।';
	@override String get perPosition => 'अपनी सही जगह पर रखी हर मद का हिस्सा मिलता है।';
	@override String get allOrNothing => 'पूरा क्रम सही होने पर ही अंक मिलते हैं।';
	@override String get dontConvert => 'न बदलें';
	@override String get convert => 'MCQ में बदलें';
	@override String get drag => 'क्रम बदलने के लिए खींचें';
	@override String item({required Object n}) => 'मद ${n}';
	@override String moveUp({required Object n}) => 'मद ${n} ऊपर ले जाएँ';
	@override String moveDown({required Object n}) => 'मद ${n} नीचे ले जाएँ';
	@override String remove({required Object n}) => 'मद ${n} हटाएँ';
	@override String get needThree => 'चार अलग क्रम बनाने के लिए MCQ में कम से कम 3 मदें चाहिए।';
	@override String get fillAll => 'चारों क्रम देखने के लिए हर मद भरें।';
	@override String get savedNote => 'सहेजने पर यह इसी बैंक में अलग MCQ के रूप में सहेजा जाएगा। सही क्रम हरे रंग में है।';
	@override String get needTwo => 'कम से कम 2 मदें जोड़ें।';
	@override String get convertNeed => 'MCQ के लिए कम से कम 3 मदें चाहिए।';
}

// Path: banks.editor.points
class _Translations$banks$editor$points$hi extends Translations$banks$editor$points$en {
	_Translations$banks$editor$points$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अंकन बिंदु';
	@override String get help => 'पूरे उत्तर में क्या कहना ज़रूरी है, और हर बिंदु के अंक।';
	@override String get placeholder => 'अमीटर श्रेणी क्रम में';
	@override String remove({required Object n}) => 'अंकन बिंदु ${n} हटाएँ';
	@override String get add => 'अंकन बिंदु जोड़ें';
	@override String sum({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'बिंदुओं का योग ${total} अंक में से ${sum} है।',
		other: 'बिंदुओं का योग ${total} अंक में से ${sum} है।',
	);
}

// Path: banks.editor.shell
class _Translations$banks$editor$shell$hi extends Translations$banks$editor$shell$en {
	_Translations$banks$editor$shell$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String edit({required Object kind}) => 'संपादित करें · ${kind}';
	@override String create({required Object kind}) => 'नया · ${kind}';
	@override String partOf({required Object bank, required Object group}) => '${bank} में ${group}';
	@override String get loading => 'प्रश्न लोड हो रहा है…';
	@override String get save => 'प्रश्न सहेजें';
	@override String get variables => 'चर';
	@override String get variablesNote => 'Zuro वेरिएंट बनाते समय इन्हें बदलता है। इनके नाम घुमावदार कोष्ठक में जैसे हैं वैसे ही रखें।';
	@override String get marks => 'अंक';
	@override String get difficulty => 'कठिनाई स्तर';
}

// Path: banks.editor.trueFalse
class _Translations$banks$editor$trueFalse$hi extends Translations$banks$editor$trueFalse$en {
	_Translations$banks$editor$trueFalse$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get statement => 'कथन';
	@override String get hint => 'प्रकाश काँच में हवा की तुलना में तेज़ चलता है।';
	@override String get isLabel => 'कथन है';
	@override String get trueLabel => 'सही';
	@override String get falseLabel => 'गलत';
	@override String get help => 'दो विकल्पों वाले MCQ के रूप में सहेजा जाता है, इसलिए यह MCQ की तरह छपता और जाँचा जाता है।';
	@override String get write => 'कथन लिखें।';
}

// Path: banks.editor.working
class _Translations$banks$editor$working$hi extends Translations$banks$editor$working$en {
	_Translations$banks$editor$working$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'विद्यार्थी की हल की विधि';
	@override String get help => 'विद्यार्थियों से अपनी विधि की फ़ोटो या PDF अपलोड करने को कहें। अपने आप जाँचे जाने वाले उत्तर पर इसका असर नहीं होता।';
	@override String get notNeeded => 'ज़रूरी नहीं';
	@override String get optionalLabel => 'वैकल्पिक';
	@override String get requiredLabel => 'आवश्यक';
	@override String get marksFor => 'हल की विधि के अंक';
	@override String ofPoints({required Object points}) => '${points} में से';
	@override String get files => 'चित्र या PDF · अधिकतम 3 फ़ाइलें · हल की विधि आप जाँचते हैं';
}

// Path: banks.editor.written
class _Translations$banks$editor$written$hi extends Translations$banks$editor$written$en {
	_Translations$banks$editor$written$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => 'ओम का नियम बताइए और उसे सत्यापित करने का एक प्रयोग समझाइए।';
	@override String get essayHint => 'समझाइए कि फ़्यूज़ घरेलू परिपथ की रक्षा कैसे करता है।';
	@override String get fewest => 'न्यूनतम शब्द';
	@override String get most => 'अधिकतम शब्द';
	@override String get linesHelp => 'प्रश्नपत्र में लगभग हर 12 शब्द के लिए एक पंक्ति छोड़ी जाती है।';
	@override String get strong => 'एक अच्छे उत्तर में क्या होना चाहिए';
	@override String get ideal => 'आदर्श उत्तर';
	@override String get essayIdealHint => 'धारा बहुत अधिक होने पर फ़्यूज़ पिघल जाता है और तारों के गरम होने से पहले परिपथ टूट जाता है…';
	@override String get idealHint => 'किसी चालक में बहने वाली धारा उसके सिरों के विभवांतर के समानुपाती होती है…';
	@override String get sayStrong => 'बताएँ कि एक अच्छे उत्तर में क्या होना चाहिए।';
	@override String get writeIdeal => 'आदर्श उत्तर लिखें।';
	@override String get wholeNumber => 'पूर्ण संख्या डालें।';
	@override String get atLeastFewest => 'कम से कम न्यूनतम शब्दों जितने।';
}

// Path: banks.labels.sort
class _Translations$banks$labels$sort$hi extends Translations$banks$labels$sort$en {
	_Translations$banks$labels$sort$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get newest => 'सबसे नए पहले';
	@override String get hardest => 'सबसे कठिन पहले';
	@override String get mostMarks => 'सबसे ज़्यादा अंक पहले';
	@override String get byType => 'प्रकार के अनुसार';
}

// Path: banks.labels.difficulty
class _Translations$banks$labels$difficulty$hi extends Translations$banks$labels$difficulty$en {
	_Translations$banks$labels$difficulty$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get easy => 'आसान';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठिन';
}

// Path: banks.scoring.name
class _Translations$banks$scoring$name$hi extends Translations$banks$scoring$name$en {
	_Translations$banks$scoring$name$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'प्रति जोड़ी';
	@override String get perRow => 'प्रति पंक्ति';
	@override String get adjacentPairs => 'आस-पास की जोड़ियाँ';
	@override String get perPosition => 'प्रति स्थान';
	@override String get allOrNothing => 'सब या कुछ नहीं';
}

// Path: banks.scoring.matchRule
class _Translations$banks$scoring$matchRule$hi extends Translations$banks$scoring$matchRule$en {
	_Translations$banks$scoring$matchRule$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'हर सही जोड़ी अपने हिस्से के अंक दिलाती है।';
	@override String get perRow => 'किसी पंक्ति के अंक तभी मिलते हैं जब उसका हर मिलान सही हो।';
	@override String get allOrNothing => 'अंक तभी मिलते हैं जब हर मिलान सही हो।';
}

// Path: banks.types.long
class _Translations$banks$types$long$hi extends Translations$banks$types$long$en {
	_Translations$banks$types$long$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'बहुविकल्पीय';
	@override String get msq => 'सभी सही विकल्प चुनें';
	@override String get nat => 'संख्यात्मक उत्तर';
	@override String get subjective => 'लिखित उत्तर';
	@override String get fillBlank => 'रिक्त स्थान भरें';
	@override String get match => 'मिलान करें';
	@override String get ordering => 'क्रम में लगाएँ';
	@override String get group => 'प्रश्न समूह';
}

// Path: banks.types.short
class _Translations$banks$types$short$hi extends Translations$banks$types$short$en {
	_Translations$banks$types$short$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लिखित';
	@override String get fillBlank => 'रिक्त स्थान';
	@override String get match => 'मिलान';
	@override String get ordering => 'क्रम';
	@override String get group => 'समूह';
}

// Path: banks.types.kind
class _Translations$banks$types$kind$hi extends Translations$banks$types$kind$en {
	_Translations$banks$types$kind$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'सही या गलत';
	@override String get assertionReason => 'अभिकथन और कारण';
	@override String get essay => 'निबंध या दीर्घ उत्तर';
}

// Path: classes.assignment.chip
class _Translations$classes$assignment$chip$hi extends Translations$classes$assignment$chip$en {
	_Translations$classes$assignment$chip$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get missing => 'छूटा';
	@override String get notIn => 'जमा नहीं';
	@override String get toMark => 'जाँचना है';
	@override String get handedIn => 'जमा किया';
	@override String get handedInLate => 'देर से जमा किया';
	@override String get notHandedIn => 'अभी जमा नहीं किया';
	@override String scoreOf({required Object points, required Object score}) => '${points} में से ${score}';
	@override String get released => 'जारी';
	@override String get reminded => 'याद दिलाया';
	@override String openAnswers({required Object tip}) => '${tip}। उनके उत्तर खोलें';
}

// Path: classes.assignment.detail
class _Translations$classes$assignment$detail$hi extends Translations$classes$assignment$detail$en {
	_Translations$classes$assignment$detail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'फिर कोशिश करें';
	@override String get openName => 'उनके उत्तर देखने और नोट छोड़ने के लिए किसी नाम को खोलें।';
	@override String noStudents({required Object name}) => '${name} में अभी कोई छात्र नहीं।';
	@override String remind({required Object n}) => 'जमा न करने वाले ${n} को याद दिलाएँ';
	@override String get reminding => 'याद दिला रहे हैं…';
	@override String release({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} अंक जारी करें',
		other: '${n} अंक जारी करें',
	);
	@override String get releasing => 'जारी हो रहे हैं…';
	@override String get noNewMarks => 'जारी करने के लिए कोई नए अंक नहीं';
	@override String releasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र को अंक जारी किए गए',
		other: '${n} छात्रों को अंक जारी किए गए',
	);
	@override String marksReleasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र को अंक जारी हो चुके हैं',
		other: '${n} छात्रों को अंक जारी हो चुके हैं',
	);
	@override String get review => 'अंक देखें';
	@override String get delete => 'असाइनमेंट हटाएँ';
	@override String get options => 'असाइनमेंट के विकल्प';
	@override String deleted({required Object title}) => '${title} हटाया गया';
}

// Path: classes.assignment.draft
class _Translations$classes$assignment$draft$hi extends Translations$classes$assignment$draft$en {
	_Translations$classes$assignment$draft$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get asSet => 'तय किया हुआ';
	@override String assigned({required Object name, required Object date}) => '${name} को असाइन किया गया, जमा करने की तारीख ${date}';
	@override String get deleted => 'ड्राफ़्ट हटाया गया';
	@override String hint({required Object name}) => 'अभी असाइन नहीं किया गया। ${name} को भेजने के लिए जमा करने की तारीख चुनें।';
	@override String assign({required Object name}) => '${name} को असाइन करें';
	@override String get assigning => 'असाइन हो रहा है…';
	@override String get delete => 'ड्राफ़्ट हटाएँ';
	@override String get options => 'ड्राफ़्ट के विकल्प';
}

// Path: classes.attendance.cols
class _Translations$classes$attendance$cols$hi extends Translations$classes$attendance$cols$en {
	_Translations$classes$attendance$cols$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get student => 'छात्र';
	@override String get session => 'यह सत्र';
	@override String get month => 'इस महीने';
	@override String get last5 => 'पिछले 5';
}

// Path: classes.format.relDay
class _Translations$classes$format$relDay$hi extends Translations$classes$format$relDay$en {
	_Translations$classes$format$relDay$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get tomorrow => 'कल';
	@override String get yesterday => 'बीता कल';
}

// Path: classes.format.due
class _Translations$classes$format$due$hi extends Translations$classes$format$due$en {
	_Translations$classes$format$due$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get none => 'कोई अंतिम तारीख नहीं';
	@override String get today => 'आज जमा करना है';
	@override String get tomorrow => 'कल जमा करना है';
	@override String inDays({required Object days}) => '${days} दिन में जमा करना है';
	@override String todayAt({required Object time}) => 'आज ${time} तक जमा करना है';
	@override String tomorrowAt({required Object time}) => 'कल ${time} तक जमा करना है';
	@override String on({required Object date}) => '${date} तक जमा करना है';
	@override String get closedYesterday => 'कल बंद हुआ';
	@override String closed({required Object date}) => '${date} को बंद हुआ';
}

// Path: classes.format.ago
class _Translations$classes$format$ago$hi extends Translations$classes$format$ago$en {
	_Translations$classes$format$ago$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get now => 'अभी-अभी';
	@override String minutes({required Object n}) => '${n} मिनट पहले';
	@override String hours({required Object n}) => '${n} घंटे पहले';
}

// Path: classes.format.preset
class _Translations$classes$format$preset$hi extends Translations$classes$format$preset$en {
	_Translations$classes$format$preset$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'कल';
	@override String get in3Days => '3 दिन में';
	@override String get inAWeek => 'एक हफ़्ते में';
}

// Path: classes.format.lateWork
class _Translations$classes$format$lateWork$hi extends Translations$classes$format$lateWork$en {
	_Translations$classes$format$lateWork$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get accepted => 'देर से जमा किया काम स्वीकार है';
	@override String until({required Object date, required Object time}) => 'देर से जमा किया काम ${date}, ${time} तक स्वीकार';
}

// Path: classes.header.tabs
class _Translations$classes$header$tabs$hi extends Translations$classes$header$tabs$en {
	_Translations$classes$header$tabs$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get stream => 'स्ट्रीम';
	@override String get assignments => 'असाइनमेंट';
	@override String get students => 'छात्र';
	@override String get attendance => 'उपस्थिति';
	@override String get marks => 'अंक';
	@override String get materials => 'सामग्री';
}

// Path: classes.labels.attendance
class _Translations$classes$labels$attendance$hi extends Translations$classes$labels$attendance$en {
	_Translations$classes$labels$attendance$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get present => 'उपस्थित';
	@override String get late => 'देर से';
	@override String get absent => 'अनुपस्थित';
	@override String get notMarked => 'चिह्नित नहीं';
}

// Path: classes.labels.kind
class _Translations$classes$labels$kind$hi extends Translations$classes$labels$kind$en {
	_Translations$classes$labels$kind$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get practice => 'अभ्यास';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'टेस्ट';
	@override String get quiz => 'क्विज़';
	@override String get practiceSet => 'अभ्यास सेट';
}

// Path: classes.labels.group
class _Translations$classes$labels$group$hi extends Translations$classes$labels$group$en {
	_Translations$classes$labels$group$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'जाँचने बाकी';
	@override String get comingUp => 'आने वाले';
	@override String get done => 'पूरे हुए';
	@override String get drafts => 'ड्राफ़्ट';
}

// Path: classes.labels.type
class _Translations$classes$labels$type$hi extends Translations$classes$labels$type$en {
	_Translations$classes$labels$type$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लिखित';
	@override String get fillBlank => 'रिक्त स्थान भरें';
	@override String get match => 'मिलान करें';
	@override String get ordering => 'क्रम में लगाएँ';
	@override String get group => 'प्रश्न समूह';
}

// Path: classes.labels.preset
class _Translations$classes$labels$preset$hi extends Translations$classes$labels$preset$en {
	_Translations$classes$labels$preset$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'सही या ग़लत';
	@override String get assertionReason => 'कथन और कारण';
	@override String get essay => 'निबंध';
}

// Path: classes.marking.answer
class _Translations$classes$marking$answer$hi extends Translations$classes$marking$answer$en {
	_Translations$classes$marking$answer$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get noAnswerWritten => 'कोई उत्तर नहीं लिखा गया।';
	@override String get noAnswer => 'कोई उत्तर नहीं';
	@override String get tickRight => 'सही';
	@override String get tickWrong => 'ग़लत';
	@override String get key => 'उत्तर कुंजी';
	@override String keyLine({required Object items}) => 'उत्तर कुंजी: ${items}';
	@override String get rightOrder => 'सही क्रम';
	@override String rightOrderLine({required Object items}) => 'सही क्रम: ${items}';
	@override String blank({required Object id, required Object answer, required Object verdict}) => 'रिक्त ${id}: ${answer}, ${verdict}';
	@override String get leftEmpty => 'खाली छोड़ा';
	@override String get empty => 'खाली';
	@override String get notMatched => 'मिलान नहीं किया';
	@override String get shared => 'हर भाग के लिए साझा';
	@override String get working => 'हल';
	@override String get workingMissing => 'हल नहीं मिला';
	@override String workingPhoto({required Object name}) => 'हल की फ़ोटो ${name}';
	@override String get close => 'बंद करें';
	@override String downloaded({required Object name}) => '${name} डाउनलोड हुई';
	@override String downloadFailed({required Object name}) => '${name} डाउनलोड नहीं हो सकी। फिर कोशिश करें।';
	@override String download({required Object name}) => '${name} डाउनलोड करें';
}

// Path: classes.marking.card
class _Translations$classes$marking$card$hi extends Translations$classes$marking$card$en {
	_Translations$classes$marking$card$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get marked => 'जाँचा गया';
	@override String get toMark => 'जाँचना है';
	@override String get setMark => 'सहेजने के लिए अंक दें';
	@override String get feedbackHint => 'छात्र के लिए फ़ीडबैक (वैकल्पिक)';
	@override String get saveChanges => 'बदलाव सहेजें';
	@override String get saveMark => 'अंक सहेजें';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get saved => 'सहेजा गया';
	@override String get correct => 'सही';
	@override String get partlyRight => 'आंशिक सही';
	@override String get notCorrect => 'सही नहीं';
	@override String get autoMarked => 'स्वतः जाँचा गया';
	@override String autoScore({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${total} में से ${auto} अपने आप जाँचे गए — विधि का अंक आपका है',
		other: '${total} में से ${auto} अपने आप जाँचे गए — विधि के ${n} अंक आपके हैं',
	);
}

// Path: classes.marking.drawer
class _Translations$classes$marking$drawer$hi extends Translations$classes$marking$drawer$en {
	_Translations$classes$marking$drawer$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro से जाँचें';
	@override String get loading => 'उत्तर लोड हो रहे हैं…';
	@override String get noneTitle => 'अभी कुछ जमा नहीं हुआ';
	@override String get noneBody => 'छात्रों के जमा करते ही उत्तर यहाँ दिखेंगे।';
	@override String toMarkSubtitle({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${title} · ${n} उत्तर जाँचना बाकी',
		other: '${title} · ${n} उत्तर जाँचना बाकी',
	);
	@override String markedOf({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} में से ${done} उत्तर जाँचा गया',
		other: '${n} में से ${done} उत्तर जाँचे गए',
	);
	@override String get done => 'हो गया';
	@override String get reviewLater => 'बाद में देखें';
	@override String autoMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'उत्तर अपने आप जाँचा जाता है। हर छात्र का हल देखें, विधि अंक जोड़ें, फिर सहेजें।',
		other: 'उत्तर अपने आप जाँचा जाता है। हर छात्र का हल देखें, ${n} विधि अंक जोड़ें, फिर सहेजें।',
	);
	@override String get subjectiveNoPoints => 'स्टेपर से हर अंक तय करें, फ़ीडबैक की एक पंक्ति जोड़ें, फिर सहेजें।';
	@override String get subjectivePoints => 'हर उत्तर जिन अंकन बिंदुओं को पूरा करता है, उन पर टिक करें। स्टेपर से बदलने तक अंक टिक के अनुसार रहता है।';
	@override String autoOnly({required Object type}) => '${type} के उत्तर छात्रों के जमा करते ही अपने आप जाँचे जाते हैं।';
	@override String get noAnswers => 'इस प्रश्न के अभी कोई उत्तर नहीं।';
	@override String chipPending({required Object type, required Object total, required Object pending}) => '${type} · ${total} में से ${pending} जाँचने बाकी';
	@override String chipDone({required Object type}) => '${type} · सब जाँचे जा चुके';
	@override String get workingRequired => 'हल दिखाना ज़रूरी';
	@override String get workingOptional => 'हल दिखाना वैकल्पिक';
	@override String get markingPoints => 'अंकन बिंदु';
	@override String get modelAnswer => 'आदर्श उत्तर';
}

// Path: classes.marking.handIn
class _Translations$classes$marking$handIn$hi extends Translations$classes$marking$handIn$en {
	_Translations$classes$marking$handIn$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String handedInAt({required Object date, required Object time}) => '${date}, ${time} को जमा किया';
	@override String get late => 'देर से';
	@override String noAnswers({required Object name}) => '${name} के अभी कोई उत्तर नहीं।';
	@override String get theirAnswer => 'उनका उत्तर';
	@override String score({required Object points, required Object score}) => '${points} में से ${score}';
	@override String scoreReleased({required Object points, required Object score}) => '${points} में से ${score} · जारी';
	@override String get close => 'बंद करें';
	@override String get noteTitle => 'छात्र के लिए नोट';
	@override String noteReleased({required Object name}) => 'अंक जारी हो चुके हैं, इसलिए ${name} को यह नोट तुरंत दिखेगा।';
	@override String noteHeld({required Object name}) => 'आप अंक जारी करेंगे तब ${name} को यह नोट दिखेगा।';
	@override String get noteHint => 'क्या अच्छा रहा और आगे किस पर काम करना है';
	@override String get saveNote => 'नोट सहेजें';
	@override String get saving => 'सहेज रहे हैं…';
	@override String get saved => 'सहेजा गया';
}

// Path: classes.marks.cell
class _Translations$classes$marks$cell$hi extends Translations$classes$marks$cell$en {
	_Translations$classes$marks$cell$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'जाँचना है';
	@override String get missing => 'छूटा हुआ';
	@override String get notIn => 'जमा नहीं';
}

// Path: classes.marks.detail
class _Translations$classes$marks$detail$hi extends Translations$classes$marks$detail$en {
	_Translations$classes$marks$detail$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String score({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)';
	@override String scoreLate({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), देर से';
	@override String get toMark => 'जमा किया, जाँचना बाकी';
	@override String get missing => 'छूटा हुआ';
	@override String get notIn => 'अभी जमा नहीं किया';
}

// Path: classes.students.cols
class _Translations$classes$students$cols$hi extends Translations$classes$students$cols$en {
	_Translations$classes$students$cols$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get roll => 'रोल';
	@override String get student => 'छात्र';
	@override String get average => 'औसत';
	@override String get onTime => 'समय पर';
	@override String get trend => 'रुझान';
	@override String get flags => 'चेतावनी';
	@override String get lastSeen => 'आख़िरी बार देखा';
}

// Path: doubts.format.about
class _Translations$doubts$format$about$hi extends Translations$doubts$format$about$en {
	_Translations$doubts$format$about$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'लगभग ${n} मिनट';
	@override String hours({required Object h}) => 'लगभग ${h} घंटे';
	@override String hoursMinutes({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट';
}

// Path: doubts.format.ago
class _Translations$doubts$format$ago$hi extends Translations$doubts$format$ago$en {
	_Translations$doubts$format$ago$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get now => 'अभी-अभी';
	@override String minutes({required Object n}) => '${n} मिनट पहले';
	@override String hours({required Object n}) => '${n} घंटे पहले';
	@override String get today => 'आज';
	@override String get tomorrow => 'कल';
	@override String get yesterday => 'बीता कल';
}

// Path: doubts.labels.kind
class _Translations$doubts$labels$kind$hi extends Translations$doubts$labels$kind$en {
	_Translations$doubts$labels$kind$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get extension => 'ज़्यादा समय माँगा';
	@override String get markQuery => 'अंक के बारे में पूछा';
}

// Path: doubts.labels.status
class _Translations$doubts$labels$status$hi extends Translations$doubts$labels$status$en {
	_Translations$doubts$labels$status$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get answered => 'जवाब दिया';
	@override String get inClass => 'कक्षा में';
	@override String get solved => 'सुलझा';
	@override String get withdrawn => 'वापस लिया';
	@override String get open => 'खुला';
}

// Path: home.doubts.headline
class _Translations$home$doubts$headline$hi extends Translations$home$doubts$headline$en {
	_Translations$home$doubts$headline$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get none => 'कोई खुला सवाल नहीं';
	@override String fromStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'आपके छात्रों के ${n} खुला सवाल',
		other: 'आपके छात्रों के ${n} खुले सवाल',
	);
	@override String whoName({required Object name}) => '${name}';
	@override String whoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} छात्र',
		other: '${n} छात्रों',
	);
	@override String inClass({required Object className, required Object who}) => '${className} के ${who}';
	@override String hasOne({required Object who}) => '${who} को एक सवाल है';
	@override String hasMany({required Object who}) => '${who} को सवाल हैं';
	@override String askedQ({required Object who, required Object q}) => '${who} ने Q${q} के बारे में पूछा';
	@override String askedTitle({required Object who, required Object title}) => '${who} ने ${title} के बारे में पूछा';
	@override String get sameQuestion => 'उसी सवाल';
}

// Path: home.doubts.meter
class _Translations$home$doubts$meter$hi extends Translations$home$doubts$meter$en {
	_Translations$home$doubts$meter$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String total({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} खुला सवाल',
		other: '${n} खुले सवाल',
	);
	@override String onTitle({required Object total, required Object title}) => '${total}, ${title} पर';
	@override String fromClass({required Object total, required Object n, required Object className}) => '${total} में से ${n} ${className} से हैं';
	@override String onPlace({required Object total, required Object n, required Object place}) => '${total} में से ${n} ${place} पर हैं';
}

// Path: home.format.about
class _Translations$home$format$about$hi extends Translations$home$format$about$en {
	_Translations$home$format$about$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'लगभग ${n} मिनट';
	@override String hours({required Object h}) => 'लगभग ${h} घंटे';
	@override String hoursMinutes({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट';
}

// Path: home.format.duration
class _Translations$home$format$duration$hi extends Translations$home$format$duration$en {
	_Translations$home$format$duration$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object m}) => '${m} मि';
	@override String hours({required Object h}) => '${h} घं';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} घं ${m} मि';
}

// Path: home.greeting.deskSetup
class _Translations$home$greeting$deskSetup$hi extends Translations$home$greeting$deskSetup$en {
	_Translations$home$greeting$deskSetup$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get lead => 'चलिए,';
	@override String get marked => 'आपका सेटअप कर लें।';
}

// Path: home.greeting.deskClear
class _Translations$home$greeting$deskClear$hi extends Translations$home$greeting$deskClear$en {
	_Translations$home$greeting$deskClear$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get lead => 'आपका डेस्क';
	@override String get marked => 'साफ़ है।';
}

// Path: home.greeting.deskBusy
class _Translations$home$greeting$deskBusy$hi extends Translations$home$greeting$deskBusy$en {
	_Translations$home$greeting$deskBusy$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get lead => 'चलिए,';
	@override String get marked => 'डेस्क साफ़ करें।';
}

// Path: home.progress.left
class _Translations$home$progress$left$hi extends Translations$home$progress$left$en {
	_Translations$home$progress$left$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get fewMinutes => 'बस कुछ ही मिनट बचे हैं।';
	@override String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'लगभग ${n} मिनट बचा है।',
		other: 'लगभग ${n} मिनट बचे हैं।',
	);
	@override String hours({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: 'लगभग ${n} घंटा बचा है।',
		other: 'लगभग ${n} घंटे बचे हैं।',
	);
	@override String hoursMinutes({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट बचे हैं।';
}

// Path: home.tomorrow.headline
class _Translations$home$tomorrow$headline$hi extends Translations$home$tomorrow$headline$en {
	_Translations$home$tomorrow$headline$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get none => 'कल कोई कक्षा नहीं';
	@override String allReady({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} कक्षा, तैयार',
		other: '${n} कक्षाएँ, सब तैयार',
	);
	@override String toPrepare({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} कक्षा की तैयारी बाकी',
		other: '${n} कक्षाओं की तैयारी बाकी',
	);
	@override String someReady({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n,
		one: '${n} कक्षा, ${ready} तैयार',
		other: '${n} कक्षाएँ, ${ready} तैयार',
	);
}

// Path: home.zuro.suggest
class _Translations$home$zuro$suggest$hi extends Translations$home$zuro$suggest$en {
	_Translations$home$zuro$suggest$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String recap({required Object chapter}) => '${chapter} पर 10 मिनट का दोहराव';
	@override String recapFor({required Object className, required Object chapter}) => '${className} के लिए ${chapter} पर 10 मिनट का दोहराव';
	@override String feedback({required Object title}) => '${title} के लिए फ़ीडबैक के ड्राफ़्ट';
	@override String warmUp({required Object title}) => '${title} के लिए वार्म-अप क्विज़';
	@override String reportCard({required Object name}) => '${name} का रिपोर्ट कार्ड';
	@override List<String> get defaults => [
		'10 सवालों का अभ्यास सेट',
		'मेरे बैंक से एक यूनिट टेस्ट',
		'एक कक्षा के रिपोर्ट कार्ड',
	];
}

// Path: landing.footer.company
class _Translations$landing$footer$company$hi extends Translations$landing$footer$company$en {
	_Translations$landing$footer$company$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कंपनी';
	@override String get about => 'हमारे बारे में';
	@override String get contact => 'संपर्क';
	@override String get careers => 'करियर';
}

// Path: landing.footer.help
class _Translations$landing$footer$help$hi extends Translations$landing$footer$help$en {
	_Translations$landing$footer$help$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'मदद';
	@override String get helpCentre => 'सहायता केंद्र';
	@override String get privacy => 'गोपनीयता नीति';
	@override String get terms => 'शर्तें';
}

// Path: landing.how.steps.0
class _Translations$landing$how$steps$0$hi extends Translations$landing$how$steps$0$en {
	_Translations$landing$how$steps$0$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'बनाएँ';
	@override String get body => 'अपने बैंक से प्रश्न चुनें या Zuro से कहें। वेरिएंट हर छात्र को ईमानदार रखते हैं, बिना अतिरिक्त मेहनत के।';
}

// Path: landing.how.steps.1
class _Translations$landing$how$steps$1$hi extends Translations$landing$how$steps$1$en {
	_Translations$landing$how$steps$1$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'जाँचें';
	@override String get body => 'छात्र कागज़ पर या स्क्रीन पर जमा करते हैं। Zuro अंक और फ़ीडबैक का ड्राफ़्ट बनाता है; आप जाँचकर जारी करते हैं।';
}

// Path: landing.how.steps.2
class _Translations$landing$how$steps$2$hi extends Translations$landing$how$steps$2$en {
	_Translations$landing$how$steps$2$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'बढ़ें';
	@override String get body => 'जहाँ हर छात्र अटका, Pilo वहीं से आगे बढ़ाता है, और अगली कक्षा से पहले आप देख लेते हैं कि किसे आपकी ज़रूरत है।';
}

// Path: landing.nav.sections
class _Translations$landing$nav$sections$hi extends Translations$landing$nav$sections$en {
	_Translations$landing$nav$sections$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get ais => 'Zuro और Pilo';
	@override String get how => 'कैसे काम करता है';
	@override String get features => 'यह क्या करता है';
	@override String get students => 'छात्रों के लिए';
}

// Path: papers.labels.type
class _Translations$papers$labels$type$hi extends Translations$papers$labels$type$en {
	_Translations$papers$labels$type$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लिखित';
	@override String get fillBlank => 'रिक्त स्थान';
	@override String get match => 'मिलान';
	@override String get ordering => 'क्रम';
	@override String get group => 'समूह';
}

// Path: papers.labels.difficulty
class _Translations$papers$labels$difficulty$hi extends Translations$papers$labels$difficulty$en {
	_Translations$papers$labels$difficulty$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get easy => 'आसान';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठिन';
}

// Path: papers.time.ago
class _Translations$papers$time$ago$hi extends Translations$papers$time$ago$en {
	_Translations$papers$time$ago$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get now => 'अभी-अभी';
	@override String minutes({required Object n}) => '${n} मिनट पहले';
	@override String hours({required Object n}) => '${n} घंटे पहले';
	@override String get today => 'आज';
	@override String get tomorrow => 'कल';
	@override String get yesterday => 'बीता कल';
}

// Path: papers.time.edited
class _Translations$papers$time$edited$hi extends Translations$papers$time$edited$en {
	_Translations$papers$time$edited$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get now => 'अभी-अभी बदला गया';
	@override String get yesterday => 'बीते कल बदला गया';
	@override String when({required Object when}) => '${when} बदला गया';
}

// Path: reports.format.due
class _Translations$reports$format$due$hi extends Translations$reports$format$due$en {
	_Translations$reports$format$due$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String todayAt({required Object time}) => 'आज ${time} तक जमा करना है';
	@override String tomorrowAt({required Object time}) => 'कल ${time} तक जमा करना है';
	@override String get closedYesterday => 'कल बंद हुआ';
	@override String closed({required Object date}) => '${date} को बंद हुआ';
	@override String on({required Object date}) => '${date} तक जमा करना है';
}

// Path: reports.labels.status
class _Translations$reports$labels$status$hi extends Translations$reports$labels$status$en {
	_Translations$reports$labels$status$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get onTime => 'समय पर';
	@override String get late => 'देर से';
	@override String get missing => 'जमा नहीं किया';
	@override String get none => 'अभी देय नहीं';
}

// Path: reports.labels.type
class _Translations$reports$labels$type$hi extends Translations$reports$labels$type$en {
	_Translations$reports$labels$type$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लिखित';
	@override String get fillBlank => 'रिक्त स्थान भरें';
	@override String get match => 'मिलान करें';
	@override String get ordering => 'क्रम में लगाएँ';
}

// Path: reports.period.label
class _Translations$reports$period$label$hi extends Translations$reports$period$label$en {
	_Translations$reports$period$label$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'पिछला महीना';
	@override String get w8 => 'पिछले 2 महीने';
	@override String get w12 => 'इस सत्र';
	@override String get w26 => 'पिछले 6 महीने';
}

// Path: reports.period.phrase
class _Translations$reports$period$phrase$hi extends Translations$reports$period$phrase$en {
	_Translations$reports$period$phrase$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'पिछला महीना';
	@override String get w8 => 'पिछले 2 महीने';
	@override String get w12 => 'इस सत्र';
	@override String get w26 => 'पिछले 6 महीने';
}

// Path: teacherProfile.notify.groups
class _Translations$teacherProfile$notify$groups$hi extends Translations$teacherProfile$notify$groups$en {
	_Translations$teacherProfile$notify$groups$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get classes => 'कक्षाएँ';
	@override String get marking => 'जाँच';
	@override String get doubts => 'सवाल';
	@override String get summaries => 'सारांश';
	@override String get alwaysOn => 'हमेशा चालू';
}

// Path: teacherProfile.notify.events
class _Translations$teacherProfile$notify$events$hi extends Translations$teacherProfile$notify$events$en {
	_Translations$teacherProfile$notify$events$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$notify$events$homeworkHandedIn$hi homeworkHandedIn = _Translations$teacherProfile$notify$events$homeworkHandedIn$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$studentsJoined$hi studentsJoined = _Translations$teacherProfile$notify$events$studentsJoined$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$classComments$hi classComments = _Translations$teacherProfile$notify$events$classComments$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$zuroDraftedMarks$hi zuroDraftedMarks = _Translations$teacherProfile$notify$events$zuroDraftedMarks$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$extensionRequests$hi extensionRequests = _Translations$teacherProfile$notify$events$extensionRequests$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$markQuestions$hi markQuestions = _Translations$teacherProfile$notify$events$markQuestions$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$doubtsDigest$hi doubtsDigest = _Translations$teacherProfile$notify$events$doubtsDigest$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$urgentDoubts$hi urgentDoubts = _Translations$teacherProfile$notify$events$urgentDoubts$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$weeklySummary$hi weeklySummary = _Translations$teacherProfile$notify$events$weeklySummary$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$productNews$hi productNews = _Translations$teacherProfile$notify$events$productNews$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$account$hi account = _Translations$teacherProfile$notify$events$account$hi._(_root);
	@override late final _Translations$teacherProfile$notify$events$billing$hi billing = _Translations$teacherProfile$notify$events$billing$hi._(_root);
}

// Path: teacherProfile.notify.weekly
class _Translations$teacherProfile$notify$weekly$hi extends Translations$teacherProfile$notify$weekly$en {
	_Translations$teacherProfile$notify$weekly$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'रविवार, शाम 6 बजे';
	@override String get saturday => 'शनिवार, शाम 6 बजे';
	@override String get monday => 'सोमवार, सुबह 7 बजे';
}

// Path: teacherProfile.page.sections
class _Translations$teacherProfile$page$sections$hi extends Translations$teacherProfile$page$sections$en {
	_Translations$teacherProfile$page$sections$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get profile => 'प्रोफ़ाइल';
	@override String get teaching => 'पढ़ाना';
	@override String get zuro => 'Zuro';
	@override String get notify => 'सूचनाएँ';
	@override String get billing => 'प्लान और बिलिंग';
	@override String get school => 'स्कूल';
	@override String get account => 'साइन इन और डिवाइस';
	@override String get data => 'आपका डेटा';
}

// Path: teacherProfile.profile.suggest
class _Translations$teacherProfile$profile$suggest$hi extends Translations$teacherProfile$profile$suggest$en {
	_Translations$teacherProfile$profile$suggest$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String full({required Object first, required Object last}) => '${first} ${last}';
	@override String first({required Object first}) => '${first}';
	@override String ms({required Object last}) => '${last} मैम';
	@override String mr({required Object last}) => '${last} सर';
	@override String maam({required Object first}) => '${first} मैम';
	@override String sir({required Object first}) => '${first} सर';
}

// Path: teacherProfile.notify.events.homeworkHandedIn
class _Translations$teacherProfile$notify$events$homeworkHandedIn$hi extends Translations$teacherProfile$notify$events$homeworkHandedIn$en {
	_Translations$teacherProfile$notify$events$homeworkHandedIn$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'होमवर्क जमा हुआ';
	@override String get detail => 'जब छात्र जमा करते हैं, हर असाइनमेंट के हिसाब से इकट्ठा';
}

// Path: teacherProfile.notify.events.studentsJoined
class _Translations$teacherProfile$notify$events$studentsJoined$hi extends Translations$teacherProfile$notify$events$studentsJoined$en {
	_Translations$teacherProfile$notify$events$studentsJoined$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'छात्र कक्षा से जुड़े';
	@override String get detail => 'दिन में एक बार, अगर कोई कोड से जुड़ा हो';
}

// Path: teacherProfile.notify.events.classComments
class _Translations$teacherProfile$notify$events$classComments$hi extends Translations$teacherProfile$notify$events$classComments$en {
	_Translations$teacherProfile$notify$events$classComments$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कक्षा की पोस्ट पर टिप्पणियाँ';
	@override String get detail => '';
}

// Path: teacherProfile.notify.events.zuroDraftedMarks
class _Translations$teacherProfile$notify$events$zuroDraftedMarks$hi extends Translations$teacherProfile$notify$events$zuroDraftedMarks$en {
	_Translations$teacherProfile$notify$events$zuroDraftedMarks$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro ने अंकों का ड्राफ़्ट बनाया';
	@override String get detail => 'लिखित उत्तर आपकी समीक्षा के लिए तैयार';
}

// Path: teacherProfile.notify.events.extensionRequests
class _Translations$teacherProfile$notify$events$extensionRequests$hi extends Translations$teacherProfile$notify$events$extensionRequests$en {
	_Translations$teacherProfile$notify$events$extensionRequests$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'और समय माँगा';
	@override String get detail => 'किसी छात्र ने समय बढ़ाने को कहा';
}

// Path: teacherProfile.notify.events.markQuestions
class _Translations$teacherProfile$notify$events$markQuestions$hi extends Translations$teacherProfile$notify$events$markQuestions$en {
	_Translations$teacherProfile$notify$events$markQuestions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अंक के बारे में पूछा';
	@override String get detail => 'किसी छात्र ने किसी अंक पर सवाल उठाया';
}

// Path: teacherProfile.notify.events.doubtsDigest
class _Translations$teacherProfile$notify$events$doubtsDigest$hi extends Translations$teacherProfile$notify$events$doubtsDigest$en {
	_Translations$teacherProfile$notify$events$doubtsDigest$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सवालों का सारांश';
	@override String get detail => 'Zuro के बाँटे हुए खुले सवाल, दिन में एक बार';
}

// Path: teacherProfile.notify.events.urgentDoubts
class _Translations$teacherProfile$notify$events$urgentDoubts$hi extends Translations$teacherProfile$notify$events$urgentDoubts$en {
	_Translations$teacherProfile$notify$events$urgentDoubts$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'ज़रूरी सवाल';
	@override String get detail => 'टेस्ट से पहले कई छात्र अटके हैं';
}

// Path: teacherProfile.notify.events.weeklySummary
class _Translations$teacherProfile$notify$events$weeklySummary$hi extends Translations$teacherProfile$notify$events$weeklySummary$en {
	_Translations$teacherProfile$notify$events$weeklySummary$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'साप्ताहिक सारांश';
	@override String get detail => 'कितना समय बचा, और कक्षाएँ कहाँ अटकी हैं';
}

// Path: teacherProfile.notify.events.productNews
class _Translations$teacherProfile$notify$events$productNews$hi extends Translations$teacherProfile$notify$events$productNews$en {
	_Translations$teacherProfile$notify$events$productNews$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोडक्ट की खबरें';
	@override String get detail => 'नई सुविधाएँ। महीने में दो बार से ज़्यादा नहीं';
}

// Path: teacherProfile.notify.events.account
class _Translations$teacherProfile$notify$events$account$hi extends Translations$teacherProfile$notify$events$account$en {
	_Translations$teacherProfile$notify$events$account$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता और सुरक्षा';
	@override String get detail => 'साइन इन अलर्ट, पासवर्ड और ईमेल में बदलाव';
}

// Path: teacherProfile.notify.events.billing
class _Translations$teacherProfile$notify$events$billing$hi extends Translations$teacherProfile$notify$events$billing$en {
	_Translations$teacherProfile$notify$events$billing$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'बिलिंग';
	@override String get detail => 'रसीदें, असफल भुगतान, ट्रायल का अंत';
}

/// The flat map containing all translations for locale <hi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'assignments.assigned.title' => ({required Object names}) => '${names} को असाइन किया गया',
			'assignments.assigned.body' => ({required Object students, required Object title}) => '${students} अब ${title} देख सकते हैं। जमा किया काम कक्षाएँ → असाइनमेंट में दिखेगा।',
			'assignments.assigned.bodyDue' => ({required Object students, required Object title, required Object due}) => '${students} अब ${title} देख सकते हैं। इसकी अंतिम तारीख ${due} है, और जमा किया काम कक्षाएँ → असाइनमेंट में दिखेगा।',
			'assignments.assigned.open' => 'कक्षाओं में खोलें',
			'assignments.assigned.alsoSave' => 'प्रश्नपत्र के रूप में भी सहेजें',
			'assignments.assigned.saving' => 'सहेज रहे हैं…',
			'assignments.assigned.savedToPapers' => 'प्रश्नपत्र में सहेजा गया',
			'assignments.assigned.savedToast' => 'प्रश्नपत्र में सहेजा गया ताकि आप इसे प्रिंट कर सकें या दोबारा इस्तेमाल कर सकें',
			'assignments.assigned.setAnother' => 'एक और बनाएँ',
			'assignments.assigned.openClass' => ({required Object name}) => '${name} खोलें',
			'assignments.assigned.done' => 'हो गया',
			'assignments.basket.title' => 'इस असाइनमेंट में',
			'assignments.basket.empty' => 'आप जो प्रश्न चुनेंगे वे यहाँ दिखेंगे।',
			'assignments.basket.drag' => 'क्रम बदलने के लिए खींचें',
			'assignments.basket.remove' => ({required Object n}) => 'प्रश्न ${n} हटाएँ',
			'assignments.basket.up' => ({required Object n}) => 'प्रश्न ${n} ऊपर ले जाएँ',
			'assignments.basket.down' => ({required Object n}) => 'प्रश्न ${n} नीचे ले जाएँ',
			'assignments.basket.marksFor' => ({required Object n}) => 'प्रश्न ${n} के अंक',
			'assignments.basket.less' => ({required Object n}) => 'प्रश्न ${n} के लिए एक अंक कम',
			'assignments.basket.more' => ({required Object n}) => 'प्रश्न ${n} के लिए एक अंक ज़्यादा',
			'assignments.classStep.title' => 'यह किसके लिए है?',
			'assignments.classStep.lead' => 'एक या कई कक्षाएँ चुनें। हर कक्षा को अपनी अलग प्रति मिलती है, इसलिए अंक अलग-अलग रहते हैं।',
			'assignments.classStep.loading' => 'आपकी कक्षाएँ लोड हो रही हैं…',
			'assignments.classStep.emptyTitle' => 'अभी कोई कक्षा नहीं।',
			'assignments.classStep.emptyBody' => 'पहले एक कक्षा बनाएँ, फिर उसके लिए काम तय करें।',
			'assignments.classStep.goToClasses' => 'कक्षाओं पर जाएँ',
			'assignments.classStep.tip' => 'किसी कक्षा के पेज से शुरू किया? वह कक्षा पहले से चुनी हुई है।',
			'assignments.classStep.nothingDue' => 'अभी कुछ जमा करना बाकी नहीं',
			'assignments.classStep.nextDue' => ({required Object title}) => 'आगे जमा करना है: ${title}',
			'assignments.counts.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} छात्र', other: '${value} छात्र', ), 
			'assignments.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} प्रश्न', other: '${value} प्रश्न', ), 
			'assignments.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} अंक', other: '${value} अंक', ), 
			'assignments.counts.parts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} भाग', other: '${value} भाग', ), 
			'assignments.counts.groups' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} समूह', other: '${value} समूह', ), 
			'assignments.counts.markUnit' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'अंक', other: 'अंक', ), 
			'assignments.due.label' => 'अंतिम तारीख',
			'assignments.due.pickDate' => 'तारीख चुनें',
			'assignments.due.pickDateSemantic' => 'अंतिम तारीख चुनें',
			'assignments.due.semantic' => ({required Object date, required Object time}) => 'अंतिम तारीख ${date}, ${time}। तारीख बदलें',
			'assignments.due.presets.tomorrow' => 'कल',
			'assignments.due.presets.monday' => 'सोमवार',
			'assignments.due.presets.week' => 'एक हफ़्ते में',
			'assignments.due.presets.custom' => 'तारीख चुनें',
			'assignments.due.times.morning' => 'सुबह 9:00',
			'assignments.due.times.afternoon' => 'शाम 5:00',
			'assignments.due.times.night' => 'रात 11:59',
			'assignments.due.picker.help' => 'अंतिम तारीख',
			'assignments.due.picker.confirm' => 'तारीख तय करें',
			'assignments.due.latePicker.help' => 'देर से जमा किया काम कब तक स्वीकार करें',
			'assignments.due.latePicker.confirm' => 'तारीख तय करें',
			'assignments.errors.classes' => 'कम से कम एक कक्षा चुनें।',
			'assignments.errors.questions' => 'कम से कम एक प्रश्न जोड़ें।',
			'assignments.errors.title' => 'असाइनमेंट को एक शीर्षक दें।',
			'assignments.errors.dueMissing' => 'अंतिम तारीख चुनें।',
			'assignments.errors.duePassed' => 'ऐसी अंतिम तारीख चुनें जो बीत न चुकी हो।',
			'assignments.errors.lateBeforeDue' => 'देर से जमा किया काम अंतिम तारीख के बाद तक स्वीकार करना होगा।',
			'assignments.errors.load.classes' => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.load.papers' => 'आपके प्रश्नपत्र लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.load.paper' => 'वह प्रश्नपत्र लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.load.banks' => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.load.questions' => 'प्रश्न लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.load.past' => 'पिछले असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.assign' => 'इसे असाइन नहीं कर सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.draft' => 'ड्राफ़्ट सहेज नहीं सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.errors.paperSave' => 'इसे प्रश्नपत्र में सहेज नहीं सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'assignments.footer.next' => 'आगे बढ़ें',
			'assignments.footer.back' => 'वापस',
			'assignments.footer.assign' => 'असाइन करें',
			'assignments.footer.assignTo' => ({required Object name}) => '${name} को असाइन करें',
			'assignments.footer.assignToMany' => ({required Object count}) => '${count} कक्षाओं को असाइन करें',
			'assignments.footer.assigning' => 'असाइन हो रहा है…',
			'assignments.footer.assigned' => 'असाइन हुआ',
			'assignments.footer.saveDraft' => 'ड्राफ़्ट के रूप में सहेजें',
			'assignments.footer.saving' => 'सहेज रहे हैं…',
			'assignments.footer.saved' => 'सहेजा गया',
			'assignments.footer.noClass' => 'अभी कोई कक्षा नहीं',
			'assignments.footer.due' => ({required Object date}) => 'अंतिम तारीख ${date}',
			'assignments.kinds.practice' => 'अभ्यास',
			'assignments.kinds.worksheet' => 'वर्कशीट',
			'assignments.kinds.test' => 'टेस्ट',
			'assignments.kinds.quiz' => 'क्विज़',
			'assignments.kinds.practiceSet' => 'अभ्यास सेट',
			'assignments.kinds.help.practice' => 'कम दबाव वाला, घर पर अभ्यास के लिए।',
			'assignments.kinds.help.worksheet' => 'कक्षा का काम या गृहकार्य।',
			'assignments.kinds.help.test' => 'टेस्ट में Pilo के संकेत शुरू में बंद रहते हैं।',
			'assignments.kinds.help.quiz' => 'एक विषय पर छोटी जाँच।',
			'assignments.kinds.help.practiceSet' => 'किसी छात्र के पूछे विषय पर अतिरिक्त अभ्यास।',
			'assignments.labels.type.mcq' => 'MCQ',
			'assignments.labels.type.msq' => 'MSQ',
			'assignments.labels.type.nat' => 'संख्यात्मक',
			'assignments.labels.type.subjective' => 'लिखित',
			'assignments.labels.type.fillBlank' => 'रिक्त स्थान',
			'assignments.labels.type.match' => 'मिलान',
			'assignments.labels.type.ordering' => 'क्रम',
			'assignments.labels.type.group' => 'समूह',
			'assignments.labels.difficulty.easy' => 'आसान',
			'assignments.labels.difficulty.medium' => 'मध्यम',
			'assignments.labels.difficulty.hard' => 'कठिन',
			'assignments.options.lateTitle' => 'देर से जमा किया काम स्वीकार करें',
			'assignments.options.lateHelp' => 'कक्षाओं में \'देर से\' चिह्नित होता है; छात्र फिर भी जमा कर सकते हैं।',
			'assignments.options.lateUntil' => 'देर से जमा किया काम इस तारीख तक स्वीकार करें',
			'assignments.options.anyTime' => 'कभी भी',
			'assignments.options.shuffleTitle' => 'हर छात्र के लिए प्रश्न और विकल्प फेंटें',
			'assignments.options.shuffleHelp' => 'पास बैठे छात्रों को अलग क्रम मिलता है।',
			'assignments.options.piloTitle' => 'Pilo को संकेत देने दें',
			'assignments.options.piloHelp' => 'Pilo उत्तर बताए बिना इशारा देता है। इस्तेमाल हुए संकेत रिपोर्ट में दिखते हैं।',
			'assignments.options.answersTitle' => 'अंतिम तारीख के बाद उत्तर दिखाएँ',
			'assignments.options.answersHelp' => 'बंद होने के बाद छात्र सही उत्तर देख सकते हैं।',
			'assignments.page.title' => 'नया असाइनमेंट',
			'assignments.page.titleSent' => 'असाइनमेंट भेज दिया गया',
			'assignments.page.classes' => 'कक्षाएँ',
			'assignments.page.backToClasses' => 'कक्षाओं पर वापस',
			'assignments.page.gettingReady' => 'सब कुछ तैयार हो रहा है…',
			'assignments.page.draftSaved' => 'कक्षाएँ → असाइनमेंट में ड्राफ़्ट के रूप में सहेजा गया',
			'assignments.page.draftKept' => 'कक्षाओं पर वापस। आपका ड्राफ़्ट सुरक्षित है।',
			'assignments.page.draftRestored' => 'आपका ड्राफ़्ट वहीं से खोल दिया जहाँ आपने छोड़ा था।',
			'assignments.pick.inGroup' => 'आपके चुने समूह में',
			'assignments.pick.groupLine' => ({required Object parts, required Object marks}) => 'समूह · ${parts} · ${marks}',
			'assignments.preview.title' => 'छात्र को क्या दिखेगा',
			'assignments.preview.notStarted' => 'शुरू नहीं हुआ',
			'assignments.preview.hint' => 'अटक गए? Pilo आपको संकेत दे सकता है।',
			'assignments.preview.questionOf' => ({required Object count}) => '${count} में से प्रश्न 1',
			'assignments.preview.partA' => 'भाग (a)',
			'assignments.preview.typeAnswer' => 'अपना उत्तर लिखें',
			'assignments.preview.writeAnswer' => 'अपना उत्तर लिखें',
			'assignments.preview.choose' => 'चुनें',
			'assignments.questions.title' => 'कौन-से प्रश्न?',
			'assignments.questions.lead' => 'अपने बनाए प्रश्नपत्र से शुरू करें, प्रश्न बैंक से चुनें, या पिछले असाइनमेंट के प्रश्न दोबारा इस्तेमाल करें।',
			'assignments.questions.search' => 'प्रश्न खोजें',
			'assignments.questions.tabs.paper' => 'प्रश्नपत्र',
			'assignments.questions.tabs.bank' => 'प्रश्न बैंक',
			'assignments.questions.tabs.past' => 'पिछले असाइनमेंट',
			'assignments.questions.tabs.paperShort' => 'प्रश्नपत्र',
			'assignments.questions.tabs.bankShort' => 'बैंक',
			'assignments.questions.tabs.pastShort' => 'पुराना काम',
			'assignments.review.title' => 'जाँचें और असाइन करें',
			'assignments.review.lead' => 'यही भेजा जाएगा। कुछ भी बदलना हो तो \'बदलें\' दबाएँ।',
			'assignments.review.edit' => 'बदलें',
			'assignments.review.noDue' => 'कोई अंतिम तारीख नहीं',
			'assignments.review.rows.classes' => 'कक्षाएँ',
			'assignments.review.rows.questions' => 'प्रश्न',
			'assignments.review.rows.marks' => 'अंक',
			'assignments.review.rows.title' => 'शीर्षक',
			'assignments.review.rows.kind' => 'प्रकार',
			'assignments.review.rows.instructions' => 'निर्देश',
			'assignments.review.rows.due' => 'अंतिम तारीख',
			'assignments.review.rows.options' => 'विकल्प',
			'assignments.review.editRow.classes' => 'कक्षाएँ बदलें',
			'assignments.review.editRow.questions' => 'प्रश्न बदलें',
			'assignments.review.editRow.marks' => 'अंक बदलें',
			'assignments.review.editRow.title' => 'शीर्षक बदलें',
			'assignments.review.editRow.kind' => 'प्रकार बदलें',
			'assignments.review.editRow.instructions' => 'निर्देश बदलें',
			'assignments.review.editRow.due' => 'अंतिम तारीख बदलें',
			'assignments.review.editRow.options' => 'विकल्प बदलें',
			'assignments.settings.title' => 'कब और कैसे?',
			'assignments.settings.lead' => 'छात्र शीर्षक, निर्देश और अंतिम तारीख देखते हैं।',
			'assignments.settings.titleLabel' => 'शीर्षक',
			'assignments.settings.titleHint' => 'लेंस सूत्र का अभ्यास',
			'assignments.settings.instructionsLabel' => 'निर्देश',
			'assignments.settings.instructionsHint' => 'संख्यात्मक प्रश्नों में पूरी विधि लिखें।',
			'assignments.settings.kind' => 'प्रकार',
			'assignments.settings.marks' => 'अंक',
			'assignments.settings.marksHelp' => 'चुने हुए प्रश्नों से अपने-आप जुड़ जाते हैं।',
			'assignments.settings.options' => 'विकल्प',
			'assignments.sources.bank.loading' => 'आपके प्रश्न बैंक लोड हो रहे हैं…',
			'assignments.sources.bank.emptyTitle' => 'अभी कोई प्रश्न बैंक नहीं।',
			'assignments.sources.bank.emptyBody' => 'किसी बैंक में प्रश्न जोड़ें, फिर उन्हें यहाँ चुनें।',
			'assignments.sources.bank.openBanks' => 'प्रश्न बैंक खोलें',
			'assignments.sources.bank.allBanks' => 'सभी बैंक',
			'assignments.sources.bank.allTypes' => 'सभी प्रकार',
			'assignments.sources.bank.noMatch' => 'कोई प्रश्न मेल नहीं खाता।',
			'assignments.sources.bank.noneInBank' => 'इस बैंक में अभी कोई प्रश्न नहीं।',
			'assignments.sources.paper.loading' => 'आपके प्रश्नपत्र लोड हो रहे हैं…',
			'assignments.sources.paper.emptyTitle' => 'यहाँ अभी कोई प्रश्नपत्र नहीं।',
			'assignments.sources.paper.emptyBody' => 'प्रश्नपत्र में एक बनाएँ, या अपने प्रश्न बैंक से चुनें।',
			'assignments.sources.paper.openPapers' => 'प्रश्नपत्र खोलें',
			'assignments.sources.paper.tip' => 'प्रश्नपत्र चुनने पर उसके सभी प्रश्न जुड़ जाते हैं। फिर भी आप अलग-अलग प्रश्न हटा या जोड़ सकते हैं।',
			'assignments.sources.paper.allIn' => ({required Object title}) => '${title} का हर प्रश्न पहले से जुड़ा है।',
			'assignments.sources.paper.added' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${title} से ${n} प्रश्न जोड़ा गया', other: '${title} से ${n} प्रश्न जोड़े गए', ), 
			'assignments.sources.paper.draft' => 'ड्राफ़्ट',
			'assignments.sources.paper.addedButton' => 'जुड़ गया',
			'assignments.sources.paper.use' => 'यह प्रश्नपत्र इस्तेमाल करें',
			'assignments.sources.paper.adding' => 'जोड़ रहे हैं…',
			'assignments.sources.paper.open' => ({required Object title, required Object meta}) => '${title} खोलें, ${meta}',
			'assignments.sources.paper.loadingOne' => 'प्रश्नपत्र लोड हो रहा है…',
			'assignments.sources.paper.allAdded' => 'सब जुड़ गए',
			'assignments.sources.paper.addAll' => ({required Object count}) => 'सभी ${count} जोड़ें',
			'assignments.sources.paper.noQuestions' => 'इस प्रश्नपत्र में अभी कोई प्रश्न नहीं।',
			'assignments.sources.paper.allPapers' => 'सभी प्रश्नपत्र',
			'assignments.sources.past.loading' => 'पिछले असाइनमेंट लोड हो रहे हैं…',
			'assignments.sources.past.emptyTitle' => 'अभी कोई पिछला असाइनमेंट नहीं।',
			'assignments.sources.past.emptyBody' => 'असाइनमेंट बंद होने के बाद उसके प्रश्न यहाँ दिखेंगे, साथ में यह भी कि हर प्रश्न कितनों ने सही किया।',
			'assignments.sources.past.noQuestions' => 'इस असाइनमेंट में कोई प्रश्न नहीं था।',
			'assignments.sources.past.noMatch' => 'कोई प्रश्न मेल नहीं खाता।',
			'assignments.sources.past.noAnswers' => ({required Object name}) => '${name} से अभी कोई उत्तर नहीं आया',
			'assignments.sources.past.right' => ({required Object name, required Object rate}) => '${name} के ${rate} ने सही किया',
			'assignments.sources.past.rightOn' => ({required Object name, required Object rate, required Object date}) => '${name} के ${rate} ने ${date} को सही किया',
			'assignments.steps.group' => 'चरण',
			'assignments.steps.classes' => 'कक्षा',
			'assignments.steps.questions' => 'प्रश्न',
			'assignments.steps.settings' => 'सेटिंग',
			'assignments.steps.review' => 'समीक्षा',
			'assignments.steps.assigned' => 'असाइन किया गया',
			'assignments.steps.plain' => ({required Object n, required Object name}) => 'चरण ${n}, ${name}',
			'assignments.steps.done' => ({required Object n, required Object name}) => 'चरण ${n}, ${name}, पूरा हुआ',
			'assignments.steps.current' => ({required Object n, required Object name}) => 'चरण ${n}, ${name}, मौजूदा चरण',
			'assignments.summary.and' => 'और',
			'assignments.summary.mix.mcq' => ({required Object n}) => '${n} MCQ',
			'assignments.summary.mix.msq' => ({required Object n}) => '${n} MSQ',
			'assignments.summary.mix.nat' => ({required Object n}) => '${n} संख्यात्मक',
			'assignments.summary.mix.subjective' => ({required Object n}) => '${n} लिखित',
			'assignments.summary.mix.fillBlank' => ({required Object n}) => '${n} रिक्त स्थान भरें',
			'assignments.summary.mix.match' => ({required Object n}) => '${n} मिलान करें',
			'assignments.summary.mix.ordering' => ({required Object n}) => '${n} क्रम में लगाएँ',
			'assignments.summary.mix.groups' => ({required Object groups, required Object parts}) => '${groups}, कुल ${parts}',
			'assignments.summary.options.late' => 'देर से जमा किया काम स्वीकार',
			'assignments.summary.options.lateUntil' => ({required Object date}) => '${date} तक देर से जमा किया काम स्वीकार',
			'assignments.summary.options.shuffle' => 'हर छात्र के लिए फेंटा गया',
			'assignments.summary.options.pilo' => 'Pilo के संकेत चालू',
			'assignments.summary.options.answers' => 'बंद होने के बाद उत्तर दिखते हैं',
			'assignments.summary.options.none' => 'कुछ नहीं',
			'assignments.summary.due.today' => 'आज जमा करना है',
			'assignments.summary.due.tomorrow' => 'कल जमा करना है',
			'assignments.summary.due.day' => ({required Object day}) => '${day} तक जमा करना है',
			'assignments.summary.due.on' => ({required Object date}) => '${date} तक जमा करना है',
			'assignments.zuro.title' => 'Zuro की जाँच',
			'assignments.zuro.body' => 'भेजने से पहले Zuro इसे पूरा पढ़ सकता है: इसमें कितना समय लगेगा, क्या हाथ से जाँचना होगा, और आसान-कठिन प्रश्नों का मेल ठीक है या नहीं।',
			'assignments.zuro.ask' => 'Zuro से जँचवाएँ',
			'auth.a11y.language' => 'भाषा',
			'auth.a11y.showPassword' => 'पासवर्ड दिखाएँ',
			'auth.a11y.hidePassword' => 'पासवर्ड छिपाएँ',
			'auth.a11y.countryCode' => 'देश कोड',
			'auth.a11y.codeLabel' => '6 अंकों का कोड',
			'auth.errors.email' => 'मान्य ईमेल पता डालें।',
			'auth.errors.password' => 'कम से कम 8 अक्षर रखें।',
			'auth.errors.passwordSignIn' => 'अपना पासवर्ड डालें।',
			'auth.errors.name' => 'अपना नाम डालें।',
			'auth.errors.phone' => '10 अंकों का फ़ोन नंबर डालें।',
			'auth.errors.code' => 'सभी 6 अंक डालें।',
			'auth.errors.credentials' => 'ईमेल और पासवर्ड मेल नहीं खाते। फिर से कोशिश करें या पासवर्ड रीसेट करें।',
			'auth.errors.googleAccount' => 'यह ईमेल Google से साइन इन होता है। Google से जारी रखें चुनें।',
			'auth.errors.emailTaken' => 'इस ईमेल से पहले से एक खाता है। साइन इन करें।',
			'auth.errors.google' => 'Google साइन इन पूरा नहीं हुआ। फिर से कोशिश करें।',
			'auth.errors.offline' => 'Tarklo तक नहीं पहुँच सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'auth.errors.generic' => 'कुछ गड़बड़ हो गई। थोड़ी देर में फिर से कोशिश करें।',
			'auth.errors.tooSoon' => 'अभी बहुत सारे ईमेल भेजे जा चुके हैं। थोड़ी देर बाद फिर से कोशिश करें।',
			'auth.errors.phoneUnavailable' => 'फ़ोन से साइन इन अभी उपलब्ध नहीं है। फ़िलहाल ईमेल या Google इस्तेमाल करें।',
			'auth.forgot.title' => 'अपना पासवर्ड रीसेट करें',
			'auth.forgot.sub' => 'नया पासवर्ड बनाने के लिए हम आपको एक लिंक ईमेल करेंगे।',
			'auth.forgot.sendLink' => 'रीसेट लिंक भेजें',
			'auth.forgot.sentSub' => 'नया पासवर्ड चुनने के लिए लिंक खोलें।',
			'auth.forgot.sentBody' => ({required Object email}) => '${email} पर रीसेट लिंक भेजा गया है। यह 1 घंटे तक काम करेगा।',
			'auth.form.welcome' => 'फिर से स्वागत है',
			'auth.form.welcomeUp' => 'अपनी कक्षा से जुड़ें',
			'auth.form.sub' => 'जहाँ छोड़ा था, वहीं से शुरू करने के लिए साइन इन करें।',
			'auth.form.subUp' => 'एक मिनट में अपना खाता बनाएँ।',
			'auth.form.tabSignIn' => 'साइन इन',
			'auth.form.tabCreate' => 'खाता बनाएँ',
			'auth.form.google' => 'Google से जारी रखें',
			'auth.form.or' => 'या',
			'auth.form.name' => 'पूरा नाम',
			'auth.form.email' => 'ईमेल',
			'auth.form.password' => 'पासवर्ड',
			'auth.form.forgot' => 'पासवर्ड भूल गए?',
			'auth.form.signIn' => 'साइन इन करें',
			'auth.form.create' => 'खाता बनाएँ',
			'auth.form.usePhone' => 'फ़ोन नंबर से साइन इन करें',
			'auth.form.useEmail' => 'ईमेल से साइन इन करें',
			'auth.form.phone' => 'फ़ोन नंबर',
			'auth.form.sendCode' => 'कोड भेजें',
			'auth.form.codeSent' => ({required Object number}) => '${number} पर भेजा गया 6 अंकों का कोड डालें।',
			'auth.form.verify' => 'सत्यापित करें और साइन इन करें',
			'auth.form.resend' => 'नया कोड भेजें',
			'auth.form.back' => 'साइन इन पर वापस जाएँ',
			'auth.form.changeNumber' => 'नंबर बदलें',
			'auth.form.busy.signIn' => 'साइन इन हो रहा है…',
			'auth.form.busy.create' => 'खाता बन रहा है…',
			'auth.form.busy.send' => 'भेजा जा रहा है…',
			'auth.form.busy.verify' => 'जाँच हो रही है…',
			'auth.form.done' => 'आप अंदर हैं',
			'auth.hero.pre' => 'पढ़ाना ',
			'auth.hero.mark' => 'कागज़ी काम',
			'auth.hero.post' => ' से कहीं बढ़कर है।',
			'auth.hero.sub' => 'शिक्षकों और छात्रों की एक ही कक्षा। कागज़ी काम Tarklo संभाले, आप पढ़ाने पर ध्यान दें।',
			'auth.hero.zuroCap' => 'शिक्षकों के लिए। जाँच, ड्राफ़्ट और योजना में साथ।',
			'auth.hero.piloCap' => 'छात्रों के लिए। धैर्यवान ट्यूटर, एक-एक कदम।',
			'auth.legal.pre' => 'जारी रखकर आप हमारी ',
			'auth.legal.terms' => 'शर्तों',
			'auth.legal.mid' => ' और ',
			'auth.legal.privacy' => 'गोपनीयता नीति',
			'auth.legal.post' => ' से सहमत होते हैं।',
			'auth.toast.emailResent' => 'ईमेल फिर से भेजा गया',
			'auth.toast.codeResent' => 'नया कोड भेजा गया',
			'auth.verifyEmail.title' => 'अपना इनबॉक्स देखें',
			'auth.verifyEmail.sub' => 'बस एक कदम और।',
			'auth.verifyEmail.body' => ({required Object email}) => '${email} पर हमने एक लिंक भेजा है। खाता बनाना पूरा करने के लिए उसे खोलें।',
			'auth.verifyEmail.openGmail' => 'Gmail खोलें',
			'auth.verifyEmail.verified' => 'मैंने सत्यापित कर लिया, आगे बढ़ें',
			'auth.verifyEmail.resend' => 'ईमेल दोबारा भेजें',
			'auth.verifyEmail.resendIn' => ({required Object time}) => '${time} में दोबारा भेजें',
			'auth.verifyEmail.otherEmail' => 'दूसरा ईमेल इस्तेमाल करें',
			'auth.verifyEmail.waiting' => 'आपके लिंक खोलने का इंतज़ार है',
			'auth.verifyEmail.spam' => 'नहीं मिला? स्पैम या प्रमोशन फ़ोल्डर देखें।',
			'banks.bankForm.newTitle' => 'नया प्रश्न बैंक',
			'banks.bankForm.editTitle' => 'बैंक संपादित करें',
			'banks.bankForm.newSub' => 'एक बैंक में एक विषय के प्रश्न रहते हैं। प्रश्न अभी जोड़ें या बाद में।',
			'banks.bankForm.editSub' => 'इसका नाम, विषय, कक्षा या टैग बदलें।',
			'banks.bankForm.name' => 'नाम',
			'banks.bankForm.namePlaceholder' => 'विद्युत धारा',
			'banks.bankForm.nameRequired' => 'बैंक को एक नाम दें।',
			'banks.bankForm.nameTooLong' => 'नाम 120 अक्षरों से कम रखें।',
			'banks.bankForm.subject' => 'विषय',
			'banks.bankForm.subjectPlaceholder' => 'भौतिक विज्ञान',
			'banks.bankForm.grade' => 'कक्षा',
			'banks.bankForm.saveChanges' => 'बदलाव सहेजें',
			'banks.bankForm.create' => 'बैंक बनाएँ',
			'banks.bankForm.creating' => 'बना रहे हैं…',
			'banks.bulk.selected' => 'चुने गए',
			'banks.bulk.ariaSelected' => 'चुने गए प्रश्न',
			'banks.bulk.move' => 'ले जाएँ',
			'banks.bulk.clearSelection' => 'चयन हटाएँ',
			'banks.bulk.moveTitle' => ({required Object n}) => '${n} को इसमें ले जाएँ',
			'banks.bulk.noOtherBanks' => 'अभी कोई और बैंक नहीं।',
			'banks.bulk.papersFailed' => 'आपके प्रश्नपत्र लोड नहीं हो सके।',
			'banks.bulk.papersLoading' => 'आपके ड्राफ़्ट प्रश्नपत्र लोड हो रहे हैं…',
			'banks.bulk.noPapers' => 'अभी कोई ड्राफ़्ट प्रश्नपत्र नहीं।',
			'banks.bulk.openPapers' => 'प्रश्नपत्र खोलें',
			'banks.bulk.addTitle' => ({required Object n}) => '${n} को इसमें जोड़ें',
			'banks.bulk.back' => 'वापस',
			'banks.card.isNew' => 'नया',
			'banks.card.open' => 'प्रश्न खोलें',
			'banks.card.close' => 'प्रश्न बंद करें',
			'banks.card.select' => 'प्रश्न चुनें',
			'banks.card.answer' => ({required Object value}) => 'उत्तर ${value}',
			'banks.card.markedIdeal' => 'आदर्श उत्तर के आधार पर जाँचा जाता है',
			'banks.card.markedPoints' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${count} अंकन बिंदु के आधार पर जाँचा जाता है', other: '${count} अंकन बिंदुओं के आधार पर जाँचा जाता है', ), 
			'banks.card.words' => ({required Object range}) => '${range} शब्द',
			'banks.card.accepts' => 'स्वीकार्य',
			'banks.card.matrixMatch' => 'मैट्रिक्स मैच',
			'banks.card.key' => 'उत्तर कुंजी',
			'banks.card.scored' => ({required Object how}) => 'अंकन: ${how}',
			'banks.card.orderingNote' => ({required Object how}) => 'विद्यार्थियों को क्रम बदलकर दिखाया जाता है · अंकन: ${how}',
			'banks.card.noParts' => 'अभी कोई भाग नहीं। संपादित करें से जोड़ें।',
			'banks.card.working' => 'हल की विधि',
			'banks.card.workingRequired' => 'हल की विधि आवश्यक',
			'banks.card.workingOptional' => 'हल की विधि वैकल्पिक',
			'banks.card.workingMarks' => ({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${what} · ${n} अंक', other: '${what} · ${n} अंक', ), 
			'banks.card.rightAnswer' => 'सही उत्तर',
			'banks.cardMenu.makeVariants' => 'वेरिएंट बनाएँ',
			'banks.cardMenu.split' => 'भागों में बाँटें',
			'banks.cardMenu.duplicate' => 'प्रतिलिपि बनाएँ',
			'banks.cardMenu.convert' => 'MCQ में बदलें',
			'banks.cardMenu.moveToBank' => 'दूसरे बैंक में ले जाएँ',
			'banks.cardMenu.more' => 'और',
			'banks.cardMenu.noOtherTitle' => 'कोई और बैंक नहीं है',
			'banks.cardMenu.noOtherBody' => 'प्रश्न ले जाने के लिए एक और बैंक बनाएँ।',
			'banks.cardMenu.moveTo' => 'यहाँ ले जाएँ',
			'banks.cardMenu.papersFailedTitle' => 'आपके प्रश्नपत्र लोड नहीं हो सके',
			'banks.cardMenu.papersFailedBody' => 'अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.cardMenu.papersLoading' => 'आपके ड्राफ़्ट प्रश्नपत्र लोड हो रहे हैं…',
			'banks.cardMenu.noPapersTitle' => 'अभी कोई ड्राफ़्ट प्रश्नपत्र नहीं',
			'banks.cardMenu.noPapersBody' => 'प्रश्नपत्र में एक शुरू करें, फिर यहाँ से प्रश्न जोड़ें।',
			'banks.cardMenu.openPapers' => 'प्रश्नपत्र खोलें',
			'banks.cardMenu.addToDraft' => 'ड्राफ़्ट प्रश्नपत्र में जोड़ें',
			'banks.common.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} अंक', other: '${value} अंक', ), 
			'banks.common.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'banks.common.today' => 'आज',
			'banks.common.tomorrow' => 'आने वाला कल',
			'banks.common.yesterday' => 'बीता कल',
			'banks.common.classGrade' => ({required Object grade}) => 'कक्षा ${grade}',
			'banks.common.untitledPaper' => 'बिना शीर्षक का प्रश्नपत्र',
			'banks.common.notSavedYet' => 'अभी सहेजा नहीं गया',
			'banks.common.cancel' => 'रद्द करें',
			'banks.common.tryAgain' => 'फिर से कोशिश करें',
			'banks.common.dismiss' => 'बंद करें',
			'banks.common.saving' => 'सहेज रहे हैं…',
			'banks.common.edit' => 'संपादित करें',
			'banks.common.delete' => 'हटाएँ',
			'banks.common.addToPaper' => 'प्रश्नपत्र में जोड़ें',
			'banks.common.listI' => 'सूची I',
			'banks.common.listII' => 'सूची II',
			'banks.detail.updated' => ({required Object when}) => '${when} अपडेट किया',
			'banks.detail.renameBank' => 'बैंक का नाम बदलें',
			'banks.detail.editTags' => 'टैग संपादित करें',
			'banks.detail.deleteBank' => 'बैंक हटाएँ',
			'banks.detail.bankOptions' => 'बैंक के विकल्प',
			'banks.detail.addQuestion' => 'प्रश्न जोड़ें',
			'banks.detail.sort' => ({required Object sort}) => 'क्रम: ${sort}',
			'banks.detail.loading' => 'प्रश्न लोड हो रहे हैं…',
			'banks.detail.readyMade' => 'तैयार प्रारूप',
			'banks.detail.labelImage' => 'चित्र पर नाम लिखें',
			'banks.detail.passageParts' => 'गद्यांश + भाग',
			'banks.detail.labelImageSoon' => 'चित्र पर नाम लिखें जल्द आ रहा है: विद्यार्थी चित्र के भागों पर नाम लिखेंगे या मानचित्र पर पिन लगाएँगे।',
			'banks.detail.emptyTitle' => 'अभी कोई प्रश्न नहीं',
			'banks.detail.emptyBody' => 'अपना पहला प्रश्न जोड़ें, या Zuro से विषय के कुछ प्रश्नों का ड्राफ़्ट बनवाएँ।',
			'banks.detail.askZuro' => 'Zuro से पूछें',
			'banks.detail.noMatchTitle' => ({required Object query}) => '“${query}” से कुछ मेल नहीं खाता',
			'banks.detail.noMatchBody' => 'कोई दूसरा शब्द आज़माएँ, या खोज हटा दें।',
			'banks.detail.clearSearch' => 'खोज हटाएँ',
			'banks.detail.hereTitle' => 'यहाँ अभी कोई प्रश्न नहीं',
			'banks.detail.hereGroups' => 'यहाँ अभी कोई प्रश्न समूह नहीं',
			'banks.detail.hereType' => ({required Object type}) => 'यहाँ अभी कोई ${type} प्रश्न नहीं',
			'banks.detail.hereBody' => 'सभी पर जाएँ, या इस प्रकार का एक प्रश्न जोड़ें।',
			'banks.detail.showAll' => 'सभी दिखाएँ',
			'banks.detail.addType' => ({required Object type}) => '${type} जोड़ें',
			'banks.editor.assertion.assertion' => 'अभिकथन (A)',
			'banks.editor.assertion.assertionHint' => 'घरेलू तारों में ताँबे का उपयोग होता है।',
			'banks.editor.assertion.reason' => 'कारण (R)',
			'banks.editor.assertion.reasonHint' => 'ताँबे की प्रतिरोधकता कम होती है।',
			'banks.editor.assertion.correct' => 'सही विकल्प',
			'banks.editor.assertion.help' => 'चारों मानक विकल्प आपके लिए भरे हुए हैं। यह इसी फ़ॉर्म में बदला जा सकता है।',
			'banks.editor.assertion.writeAssertion' => 'अभिकथन लिखें।',
			'banks.editor.assertion.writeReason' => 'कारण लिखें।',
			'banks.editor.assertion.options.0' => 'A और R दोनों सही हैं, और R, A की व्याख्या करता है',
			'banks.editor.assertion.options.1' => 'A और R दोनों सही हैं, पर R, A की व्याख्या नहीं करता',
			'banks.editor.assertion.options.2' => 'A सही है, R गलत है',
			'banks.editor.assertion.options.3' => 'A गलत है, R सही है',
			'banks.editor.blanks.sentence' => 'वाक्य',
			'banks.editor.blanks.hint' => ({required Object blank}) => 'आवेश का SI मात्रक ${blank} है।',
			'banks.editor.blanks.insert' => 'कर्सर की जगह रिक्त स्थान डालें',
			'banks.editor.blanks.insertHelp' => ({required Object a, required Object b}) => 'रिक्त स्थान ${a}, ${b} के रूप में दिखते हैं। एक रिक्त स्थान एक-शब्द के उत्तर के लिए भी चलता है।',
			'banks.editor.blanks.accepted' => 'स्वीकार्य उत्तर',
			'banks.editor.blanks.addFirst' => 'उत्तर तय करने के लिए वाक्य में एक रिक्त स्थान जोड़ें।',
			'banks.editor.blanks.matchHelp' => 'टेक्स्ट का मिलान छोटे-बड़े अक्षर और अतिरिक्त खाली जगह देखे बिना होता है। संख्याओं के लिए आप त्रुटि सीमा तय कर सकते हैं।',
			'banks.editor.blanks.preview' => 'आपका वाक्य यहाँ दिखेगा।',
			'banks.editor.blanks.text' => 'टेक्स्ट',
			'banks.editor.blanks.number' => 'संख्या',
			'banks.editor.blanks.separate' => 'उत्तरों को कॉमा से अलग करें',
			'banks.editor.blanks.tolerance' => 'त्रुटि सीमा ±',
			'banks.editor.blanks.writeSentence' => 'वाक्य लिखें।',
			'banks.editor.blanks.addBlank' => ({required Object button}) => '${button} से कम से कम एक रिक्त स्थान जोड़ें।',
			'banks.editor.blanks.gaps' => ({required Object first, required Object last}) => 'रिक्त स्थानों को बिना किसी छूट के ${first} से ${last} तक क्रमांकित करें।',
			'banks.editor.blanks.needAnswer' => 'कम से कम एक स्वीकार्य उत्तर दें।',
			'banks.editor.blanks.numbersOnly' => 'संख्या वाला रिक्त स्थान केवल संख्याएँ स्वीकार करता है।',
			'banks.editor.blanks.tolZero' => '0 या उससे अधिक की त्रुटि सीमा रखें।',
			'banks.editor.choice.mcqHint' => 'परिपथ में धारा कौन-सा उपकरण मापता है?',
			'banks.editor.choice.msqHint' => 'प्रतिरोध इनमें से किन पर निर्भर करता है? सभी सही विकल्प चुनें।',
			'banks.editor.choice.options' => 'विकल्प',
			'banks.editor.choice.tickMany' => 'हर सही उत्तर पर टिक करें।',
			'banks.editor.choice.tickOne' => 'सही उत्तर पर टिक करें।',
			'banks.editor.choice.option' => ({required Object letter}) => 'विकल्प ${letter}',
			'banks.editor.choice.optionRight' => ({required Object letter}) => 'विकल्प ${letter} सही है',
			'banks.editor.choice.removeOption' => ({required Object letter}) => 'विकल्प ${letter} हटाएँ',
			'banks.editor.choice.addOption' => 'विकल्प जोड़ें',
			'banks.editor.choice.rightAnswer' => 'सही उत्तर',
			'banks.editor.choice.markRight' => 'सही के रूप में चिह्नित करें',
			'banks.editor.choice.needTwo' => 'कम से कम 2 विकल्प जोड़ें।',
			'banks.editor.choice.pickRight' => 'सही उत्तर चुनें।',
			'banks.editor.choice.tickOneRight' => 'कम से कम एक सही उत्तर पर टिक करें।',
			'banks.editor.fields.question' => 'प्रश्न',
			'banks.editor.fields.writeQuestion' => 'प्रश्न लिखें।',
			'banks.editor.fields.answer' => 'उत्तर',
			'banks.editor.fields.marking' => 'अंकन',
			'banks.editor.fields.studentsSee' => 'विद्यार्थी यह देखेंगे',
			'banks.editor.fields.fillEvery' => 'हर मद भरें, या खाली मदें हटा दें।',
			'banks.editor.group.needTitle' => 'समूह को एक शीर्षक या गद्यांश दें।',
			'banks.editor.group.title' => 'शीर्षक',
			'banks.editor.group.titleHint' => 'परिपथ पढ़ना',
			'banks.editor.group.passage' => 'गद्यांश, आँकड़े या चित्र',
			'banks.editor.group.passageHint' => 'एक विद्यार्थी 6 V की बैटरी और दो प्रतिरोधकों को अमीटर के साथ श्रेणी क्रम में जोड़ता है…',
			'banks.editor.group.passageHelp' => 'भागों के ऊपर, एक बार छपता है।',
			'banks.editor.group.parts' => 'भाग',
			'banks.editor.group.noParts' => 'अभी कोई भाग नहीं। पहला भाग उसके प्रकार से जोड़ें।',
			'banks.editor.group.addPart' => 'भाग जोड़ें',
			'banks.editor.group.partsHelp' => 'भाग एक ही क्रमांक के नीचे (a), (b), (c) के रूप में छपते हैं। अंक भागों के अंकों से जुड़ते हैं। जो भाग आप बाहर निकालेंगे, वह बैंक में अपने आप में एक प्रश्न बनकर रहेगा।',
			'banks.editor.group.save' => 'समूह सहेजें',
			'banks.editor.group.untitledPart' => 'बिना शीर्षक का भाग',
			'banks.editor.group.editPart' => ({required Object part}) => 'भाग ${part} संपादित करें',
			'banks.editor.group.moveUp' => ({required Object part}) => 'भाग ${part} ऊपर ले जाएँ',
			'banks.editor.group.moveDown' => ({required Object part}) => 'भाग ${part} नीचे ले जाएँ',
			'banks.editor.group.takeOut' => ({required Object part}) => 'भाग ${part} को समूह से बाहर निकालें',
			'banks.editor.match.hint' => 'सूची I की हर राशि का मिलान सूची II में उसके SI मात्रक से करें।',
			'banks.editor.match.kind' => 'प्रकार',
			'banks.editor.match.oneToOne' => 'एक-से-एक',
			'banks.editor.match.matrix' => 'मैट्रिक्स मैच',
			'banks.editor.match.oneHelp' => 'सूची II की हर मद एक ही बार इस्तेमाल होती है, जैसा ज़्यादातर बोर्ड के प्रश्नपत्रों में होता है।',
			'banks.editor.match.manyHelp' => 'एक पंक्ति कई मदों से मेल खा सकती है, जैसे JEE के मैट्रिक्स मैच में।',
			'banks.editor.match.lengths' => 'दोनों सूचियाँ अलग-अलग लंबाई की हो सकती हैं।',
			'banks.editor.match.key' => 'उत्तर कुंजी',
			'banks.editor.match.keyHelp' => 'जहाँ सूची I की पंक्ति सूची II की मद से मेल खाती हो, वहाँ टिक करें।',
			'banks.editor.match.wrongTick' => 'एक ग़लत अतिरिक्त टिक एक सही टिक को रद्द कर देता है।',
			'banks.editor.match.item' => ({required Object label}) => 'मद ${label}',
			'banks.editor.match.remove' => ({required Object label}) => '${label} हटाएँ',
			'banks.editor.match.addToI' => 'सूची I में जोड़ें',
			'banks.editor.match.addToII' => 'सूची II में जोड़ें',
			'banks.editor.match.matches' => ({required Object a, required Object b}) => '${a} का मिलान ${b} से',
			'banks.editor.match.tickOne' => 'उत्तर कुंजी में कम से कम एक मिलान पर टिक करें।',
			'banks.editor.nat.hint' => '12 Ω प्रतिरोध के एक तार में 0.5 A धारा बहती है। उसके सिरों के बीच विभवांतर ज्ञात कीजिए।',
			'banks.editor.nat.tolerance' => 'त्रुटि सीमा',
			'banks.editor.nat.toleranceHelp' => '± दोनों ओर स्वीकार्य',
			'banks.editor.nat.note' => 'त्रुटि सीमा के भीतर आने वाले किसी भी उत्तर पर विद्यार्थियों को अंक मिलते हैं। ज़रूरी हो तो मात्रक भी लिखें।',
			'banks.editor.nat.giveAnswer' => 'उत्तर दें।',
			'banks.editor.nat.numberZero' => '0 या उससे बड़ी संख्या डालें।',
			'banks.editor.ordering.hint' => 'जल चक्र की अवस्थाओं को क्रम में लगाइए।',
			'banks.editor.ordering.items' => 'मदें, सही क्रम में',
			'banks.editor.ordering.addItem' => 'मद जोड़ें',
			'banks.editor.ordering.help' => 'आप जिस क्रम में लिखेंगे वही उत्तर है। विद्यार्थियों को ये बदले हुए क्रम में दिखते हैं। क्रम बदलने के लिए पकड़ को खींचें, या तीरों का उपयोग करें।',
			'banks.editor.ordering.adjacent' => 'सही क्रम की हर पास-पास की जोड़ी का हिस्सा मिलता है, इसलिए शुरुआत की एक चूक से थोड़ा ही नुकसान होता है।',
			'banks.editor.ordering.perPosition' => 'अपनी सही जगह पर रखी हर मद का हिस्सा मिलता है।',
			'banks.editor.ordering.allOrNothing' => 'पूरा क्रम सही होने पर ही अंक मिलते हैं।',
			'banks.editor.ordering.dontConvert' => 'न बदलें',
			'banks.editor.ordering.convert' => 'MCQ में बदलें',
			'banks.editor.ordering.drag' => 'क्रम बदलने के लिए खींचें',
			'banks.editor.ordering.item' => ({required Object n}) => 'मद ${n}',
			'banks.editor.ordering.moveUp' => ({required Object n}) => 'मद ${n} ऊपर ले जाएँ',
			'banks.editor.ordering.moveDown' => ({required Object n}) => 'मद ${n} नीचे ले जाएँ',
			'banks.editor.ordering.remove' => ({required Object n}) => 'मद ${n} हटाएँ',
			'banks.editor.ordering.needThree' => 'चार अलग क्रम बनाने के लिए MCQ में कम से कम 3 मदें चाहिए।',
			'banks.editor.ordering.fillAll' => 'चारों क्रम देखने के लिए हर मद भरें।',
			'banks.editor.ordering.savedNote' => 'सहेजने पर यह इसी बैंक में अलग MCQ के रूप में सहेजा जाएगा। सही क्रम हरे रंग में है।',
			'banks.editor.ordering.needTwo' => 'कम से कम 2 मदें जोड़ें।',
			_ => null,
		} ?? switch (path) {
			'banks.editor.ordering.convertNeed' => 'MCQ के लिए कम से कम 3 मदें चाहिए।',
			'banks.editor.points.title' => 'अंकन बिंदु',
			'banks.editor.points.help' => 'पूरे उत्तर में क्या कहना ज़रूरी है, और हर बिंदु के अंक।',
			'banks.editor.points.placeholder' => 'अमीटर श्रेणी क्रम में',
			'banks.editor.points.remove' => ({required Object n}) => 'अंकन बिंदु ${n} हटाएँ',
			'banks.editor.points.add' => 'अंकन बिंदु जोड़ें',
			'banks.editor.points.sum' => ({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'बिंदुओं का योग ${total} अंक में से ${sum} है।', other: 'बिंदुओं का योग ${total} अंक में से ${sum} है।', ), 
			'banks.editor.shell.edit' => ({required Object kind}) => 'संपादित करें · ${kind}',
			'banks.editor.shell.create' => ({required Object kind}) => 'नया · ${kind}',
			'banks.editor.shell.partOf' => ({required Object bank, required Object group}) => '${bank} में ${group}',
			'banks.editor.shell.loading' => 'प्रश्न लोड हो रहा है…',
			'banks.editor.shell.save' => 'प्रश्न सहेजें',
			'banks.editor.shell.variables' => 'चर',
			'banks.editor.shell.variablesNote' => 'Zuro वेरिएंट बनाते समय इन्हें बदलता है। इनके नाम घुमावदार कोष्ठक में जैसे हैं वैसे ही रखें।',
			'banks.editor.shell.marks' => 'अंक',
			'banks.editor.shell.difficulty' => 'कठिनाई स्तर',
			'banks.editor.trueFalse.statement' => 'कथन',
			'banks.editor.trueFalse.hint' => 'प्रकाश काँच में हवा की तुलना में तेज़ चलता है।',
			'banks.editor.trueFalse.isLabel' => 'कथन है',
			'banks.editor.trueFalse.trueLabel' => 'सही',
			'banks.editor.trueFalse.falseLabel' => 'गलत',
			'banks.editor.trueFalse.help' => 'दो विकल्पों वाले MCQ के रूप में सहेजा जाता है, इसलिए यह MCQ की तरह छपता और जाँचा जाता है।',
			'banks.editor.trueFalse.write' => 'कथन लिखें।',
			'banks.editor.working.title' => 'विद्यार्थी की हल की विधि',
			'banks.editor.working.help' => 'विद्यार्थियों से अपनी विधि की फ़ोटो या PDF अपलोड करने को कहें। अपने आप जाँचे जाने वाले उत्तर पर इसका असर नहीं होता।',
			'banks.editor.working.notNeeded' => 'ज़रूरी नहीं',
			'banks.editor.working.optionalLabel' => 'वैकल्पिक',
			'banks.editor.working.requiredLabel' => 'आवश्यक',
			'banks.editor.working.marksFor' => 'हल की विधि के अंक',
			'banks.editor.working.ofPoints' => ({required Object points}) => '${points} में से',
			'banks.editor.working.files' => 'चित्र या PDF · अधिकतम 3 फ़ाइलें · हल की विधि आप जाँचते हैं',
			'banks.editor.written.hint' => 'ओम का नियम बताइए और उसे सत्यापित करने का एक प्रयोग समझाइए।',
			'banks.editor.written.essayHint' => 'समझाइए कि फ़्यूज़ घरेलू परिपथ की रक्षा कैसे करता है।',
			'banks.editor.written.fewest' => 'न्यूनतम शब्द',
			'banks.editor.written.most' => 'अधिकतम शब्द',
			'banks.editor.written.linesHelp' => 'प्रश्नपत्र में लगभग हर 12 शब्द के लिए एक पंक्ति छोड़ी जाती है।',
			'banks.editor.written.strong' => 'एक अच्छे उत्तर में क्या होना चाहिए',
			'banks.editor.written.ideal' => 'आदर्श उत्तर',
			'banks.editor.written.essayIdealHint' => 'धारा बहुत अधिक होने पर फ़्यूज़ पिघल जाता है और तारों के गरम होने से पहले परिपथ टूट जाता है…',
			'banks.editor.written.idealHint' => 'किसी चालक में बहने वाली धारा उसके सिरों के विभवांतर के समानुपाती होती है…',
			'banks.editor.written.sayStrong' => 'बताएँ कि एक अच्छे उत्तर में क्या होना चाहिए।',
			'banks.editor.written.writeIdeal' => 'आदर्श उत्तर लिखें।',
			'banks.editor.written.wholeNumber' => 'पूर्ण संख्या डालें।',
			'banks.editor.written.atLeastFewest' => 'कम से कम न्यूनतम शब्दों जितने।',
			'banks.errors.loadBanks' => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.loadQuestions' => 'इस बैंक के प्रश्न लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.loadQuestion' => 'प्रश्न लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.saveBank' => 'बैंक सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.deleteBank' => ({required Object name}) => '${name} हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.deleteQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'प्रश्न हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।', other: 'प्रश्न हटाए नहीं जा सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।', ), 
			'banks.errors.moveQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'प्रश्न ले जाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।', other: 'प्रश्न ले जाए नहीं जा सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।', ), 
			'banks.errors.addToPaper' => ({required Object paper}) => '${paper} में नहीं जोड़ा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.duplicate' => 'प्रश्न की प्रतिलिपि नहीं बन सकी। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.makeMcqReason' => ({required Object reason}) => 'MCQ नहीं बन सका: ${reason}',
			'banks.errors.makeMcq' => 'MCQ नहीं बन सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.removeMcq' => 'MCQ हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.saveQuestion' => 'प्रश्न सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.saveGroup' => 'समूह सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.reorderParts' => 'भागों का क्रम नहीं बदला जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.errors.takePartOut' => 'भाग बाहर नहीं निकाला जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'banks.labels.sort.newest' => 'सबसे नए पहले',
			'banks.labels.sort.hardest' => 'सबसे कठिन पहले',
			'banks.labels.sort.mostMarks' => 'सबसे ज़्यादा अंक पहले',
			'banks.labels.sort.byType' => 'प्रकार के अनुसार',
			'banks.labels.difficulty.easy' => 'आसान',
			'banks.labels.difficulty.medium' => 'मध्यम',
			'banks.labels.difficulty.hard' => 'कठिन',
			'banks.labels.essay' => 'निबंध',
			'banks.list.ariaBanks' => 'प्रश्न बैंक',
			'banks.list.noMatch' => 'इस खोज से कोई बैंक मेल नहीं खाता।',
			'banks.list.count' => ({required Object count}) => '${count} प्रश्न',
			'banks.list.countOf' => ({required Object count, required Object hits}) => '${count} में से ${hits} प्रश्न',
			'banks.list.tileLabel' => ({required Object name, required Object count}) => '${name}, ${count}',
			'banks.more.passage' => 'गद्यांश',
			'banks.more.passageEmpty' => 'एक बार छपता है, फिर भाग एक ही क्रमांक के नीचे।',
			'banks.more.passageParts' => ({required Object parts}) => 'एक बार छपता है, फिर भाग ${parts} के रूप में एक ही क्रमांक के नीचे।',
			'banks.more.marks' => 'अंक',
			'banks.more.marksEmpty' => 'भागों के अंकों का योग।',
			'banks.more.marksSum' => ({required Object sum, required Object total}) => '${sum} = ${total}, भागों के अंकों का योग।',
			'banks.more.variables' => 'चर',
			'banks.more.howVariants' => 'वेरिएंट कैसे काम करते हैं',
			'banks.more.howVariantsBody' => 'Zuro केवल नीले मान बदलता है और नया उत्तर निकालता है, इसलिए विधि वही रहती है।',
			'banks.more.markingPoints' => 'अंकन बिंदु',
			'banks.more.noMarkingPoints' => 'अभी कोई अंकन बिंदु नहीं। संपादित करें से जोड़ें।',
			'banks.more.idealAnswer' => 'आदर्श उत्तर',
			'banks.more.notWritten' => 'अभी लिखा नहीं गया।',
			'banks.more.answer' => 'उत्तर',
			'banks.more.noAnswer' => 'कोई उत्तर तय नहीं है।',
			'banks.more.variants' => 'वेरिएंट',
			'banks.more.reshuffle' => 'Zuro विकल्पों का क्रम बदल देता है, ताकि पास-पास बैठे विद्यार्थियों के उत्तर एक जैसे न हों।',
			'banks.more.noTags' => 'अभी कोई टैग नहीं।',
			'banks.more.blanks' => 'रिक्त स्थान',
			'banks.more.kindNumber' => 'संख्या',
			'banks.more.kindNumberTol' => ({required Object tol}) => 'संख्या · ± ${tol}',
			'banks.more.kindTextCase' => 'टेक्स्ट · छोटे-बड़े अक्षर मायने रखते हैं',
			'banks.more.kindTextNoCase' => 'टेक्स्ट · छोटे-बड़े अक्षर मायने नहीं रखते',
			'banks.more.marking' => 'अंकन',
			'banks.more.blanksMarking' => 'अंक सभी रिक्त स्थानों में बराबर बँटते हैं। उत्तरों के आगे-पीछे की खाली जगह हटाकर, छोटे-बड़े अक्षरों का भेद किए बिना मिलान होता है।',
			'banks.more.loadFailed' => 'चर लोड नहीं हो सके।',
			'banks.more.loadingVars' => 'चर लोड हो रहे हैं…',
			'banks.more.noVariables' => 'कोई चर नहीं।',
			'banks.moreHow.howMarked' => 'अंकन कैसे होता है',
			'banks.moreHow.matchMany' => 'हर पंक्ति कई मदों से मेल खा सकती है।',
			'banks.moreHow.matchOne' => 'सूची II की हर मद एक ही बार इस्तेमाल होती है।',
			'banks.moreHow.onPaper' => 'प्रश्नपत्र पर',
			'banks.moreHow.printedTable' => 'सूची I / सूची II की तालिका के रूप में छपता है।',
			'banks.moreHow.printedGrid' => 'सूची I / सूची II की तालिका के रूप में, टिक करने के खानों सहित छपता है।',
			'banks.moreHow.perPosition' => 'प्रति स्थान: हर मद अपनी सही जगह पर हो तो उसका हिस्सा मिलता है।',
			'banks.moreHow.allOrNothing' => 'सब या कुछ नहीं: पूरा क्रम सही होने पर ही अंक मिलते हैं।',
			'banks.moreHow.adjacent' => 'आस-पास की जोड़ियाँ: सही क्रम की हर जोड़ी का हिस्सा मिलता है, इसलिए शुरुआत की एक चूक से सब कुछ नहीं जाता।',
			'banks.moreHow.examStyle' => 'परीक्षा शैली',
			'banks.moreHow.examStyleBody' => 'MCQ में बदलें से चुनने के लिए चार क्रम बन जाते हैं।',
			'banks.page.overline' => 'प्रश्न बैंक',
			'banks.page.title' => 'आपके बनाए हर प्रश्न',
			'banks.page.banks' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${count} बैंक', other: '${count} बैंक', ), 
			'banks.page.questions' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${count} प्रश्न', other: '${count} प्रश्न', ), 
			'banks.page.searchHint' => 'बैंक और प्रश्न खोजें',
			'banks.page.newBank' => 'नया बैंक',
			'banks.page.loading' => 'आपके प्रश्न बैंक लोड हो रहे हैं…',
			'banks.page.emptyTitle' => 'अभी कोई प्रश्न बैंक नहीं है',
			'banks.page.emptyBody' => 'एक बैंक में एक विषय के प्रश्न रहते हैं, जैसे ओम का नियम। एक बनाएँ, फिर प्रकार के अनुसार प्रश्न जोड़ें।',
			'banks.scoring.name.perPair' => 'प्रति जोड़ी',
			'banks.scoring.name.perRow' => 'प्रति पंक्ति',
			'banks.scoring.name.adjacentPairs' => 'आस-पास की जोड़ियाँ',
			'banks.scoring.name.perPosition' => 'प्रति स्थान',
			'banks.scoring.name.allOrNothing' => 'सब या कुछ नहीं',
			'banks.scoring.matchRule.perPair' => 'हर सही जोड़ी अपने हिस्से के अंक दिलाती है।',
			'banks.scoring.matchRule.perRow' => 'किसी पंक्ति के अंक तभी मिलते हैं जब उसका हर मिलान सही हो।',
			'banks.scoring.matchRule.allOrNothing' => 'अंक तभी मिलते हैं जब हर मिलान सही हो।',
			'banks.stats.questions' => 'प्रश्न',
			'banks.stats.totalMarks' => 'कुल अंक',
			'banks.stats.about' => ({required Object value}) => 'औसतन ${value} अंक प्रति प्रश्न',
			'banks.stats.difficulty' => 'कठिनाई',
			'banks.stats.tip' => 'कोई भी प्रश्न चुनें। मैं उसके नए वेरिएंट बना सकता हूँ, या लंबे लिखित प्रश्न को भागों में बाँट सकता हूँ।',
			'banks.tags.label' => 'टैग',
			'banks.tags.tooMany' => ({required Object max}) => 'आप अधिकतम ${max} टैग जोड़ सकते हैं।',
			'banks.tags.typeOne' => 'टैग लिखें और Enter दबाएँ',
			'banks.tags.another' => 'एक और जोड़ें',
			'banks.tags.upTo' => ({required Object max}) => 'अधिकतम ${max} टैग।',
			'banks.tags.bankHelp' => 'अधिकतम 5 टैग। इनसे आपको और Zuro को बाद में प्रश्न ढूँढने में मदद मिलती है।',
			'banks.tags.editorHelp' => 'टैग से आपको और Zuro को बाद में प्रश्न ढूँढने में मदद मिलती है।',
			'banks.tags.fewer' => ({required Object what}) => '${what} कम करें',
			'banks.tags.more' => ({required Object what}) => '${what} बढ़ाएँ',
			'banks.tags.marksNoun' => 'अंक',
			'banks.tags.methodNoun' => 'विधि अंक',
			'banks.toasts.created' => ({required Object name}) => '${name} बनाया गया',
			'banks.toasts.saved' => 'बैंक सहेजा गया',
			'banks.toasts.deleted' => ({required Object name}) => '${name} हटाया गया',
			'banks.toasts.questionUpdated' => 'प्रश्न अपडेट किया गया',
			'banks.toasts.kindSaved' => ({required Object kind}) => '${kind} सहेजा गया',
			'banks.toasts.kindSavedTo' => ({required Object kind, required Object bank}) => '${kind} ${bank} में सहेजा गया',
			'banks.toasts.groupSaved' => ({required Object bank}) => 'प्रश्न समूह ${bank} में सहेजा गया',
			'banks.toasts.groupUpdated' => 'प्रश्न समूह अपडेट किया गया',
			'banks.toasts.mcqMade' => ({required Object bank}) => '${bank} में MCQ बन गया',
			'banks.toasts.theBank' => 'बैंक',
			'banks.toasts.then' => ({required Object first, required Object second}) => '${first}। ${second}',
			'banks.toasts.questionsDeleted' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'प्रश्न हटाया गया', other: '${n} प्रश्न हटाए गए', ), 
			'banks.toasts.moved' => ({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${bank} में ले जाया गया', other: '${n} प्रश्न ${bank} में ले जाए गए', ), 
			'banks.toasts.thePaper' => 'प्रश्नपत्र',
			'banks.toasts.alreadyIn' => ({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'पहले से ${paper} में है', other: 'ये सब पहले से ${paper} में हैं', ), 
			'banks.toasts.added' => ({required Object paper}) => '${paper} में जोड़ा गया',
			'banks.toasts.addedSome' => ({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${paper} में ${added} जोड़े गए। ${n} पहले से वहाँ था।', other: '${paper} में ${added} जोड़े गए। ${n} पहले से वहाँ थे।', ), 
			'banks.toasts.duplicated' => 'प्रश्न की प्रतिलिपि बनी',
			'banks.types.long.mcq' => 'बहुविकल्पीय',
			'banks.types.long.msq' => 'सभी सही विकल्प चुनें',
			'banks.types.long.nat' => 'संख्यात्मक उत्तर',
			'banks.types.long.subjective' => 'लिखित उत्तर',
			'banks.types.long.fillBlank' => 'रिक्त स्थान भरें',
			'banks.types.long.match' => 'मिलान करें',
			'banks.types.long.ordering' => 'क्रम में लगाएँ',
			'banks.types.long.group' => 'प्रश्न समूह',
			'banks.types.short.mcq' => 'MCQ',
			'banks.types.short.msq' => 'MSQ',
			'banks.types.short.nat' => 'संख्यात्मक',
			'banks.types.short.subjective' => 'लिखित',
			'banks.types.short.fillBlank' => 'रिक्त स्थान',
			'banks.types.short.match' => 'मिलान',
			'banks.types.short.ordering' => 'क्रम',
			'banks.types.short.group' => 'समूह',
			'banks.types.all' => 'सभी',
			'banks.types.groups' => 'समूह',
			'banks.types.kind.trueFalse' => 'सही या गलत',
			'banks.types.kind.assertionReason' => 'अभिकथन और कारण',
			'banks.types.kind.essay' => 'निबंध या दीर्घ उत्तर',
			'banks.zuro.original' => 'मूल',
			'banks.zuro.makingVariants' => 'Zuro वेरिएंट बना रहा है',
			'banks.zuro.splitting' => 'Zuro प्रश्न को भागों में बाँट रहा है',
			'banks.zuro.whenVariables' => 'जब यह जुड़ जाएगा, Zuro केवल नीले मान बदलेगा और हर नया उत्तर निकालेगा। कौन-से वेरिएंट रखने हैं, यह आप चुनते हैं।',
			'banks.zuro.whenOptions' => 'जब यह जुड़ जाएगा, Zuro विकल्पों का क्रम बदलेगा और उत्तर उनके साथ खिसकेगा। कौन-से वेरिएंट रखने हैं, यह आप चुनते हैं।',
			'banks.zuro.whenSplit' => 'जब यह जुड़ जाएगा, Zuro इसे भागों में बाँटेगा, हर भाग के अंकों के साथ, और जो आप रखेंगे उन्हें मूल प्रश्न के नीचे सहेजेगा।',
			'banks.zuro.saveVariants' => 'वेरिएंट सहेजें',
			'banks.zuro.saveNew' => 'नए प्रश्न के रूप में सहेजें',
			'classes.assignment.chip.missing' => 'छूटा',
			'classes.assignment.chip.notIn' => 'जमा नहीं',
			'classes.assignment.chip.toMark' => 'जाँचना है',
			'classes.assignment.chip.handedIn' => 'जमा किया',
			'classes.assignment.chip.handedInLate' => 'देर से जमा किया',
			'classes.assignment.chip.notHandedIn' => 'अभी जमा नहीं किया',
			'classes.assignment.chip.scoreOf' => ({required Object points, required Object score}) => '${points} में से ${score}',
			'classes.assignment.chip.released' => 'जारी',
			'classes.assignment.chip.reminded' => 'याद दिलाया',
			'classes.assignment.chip.openAnswers' => ({required Object tip}) => '${tip}। उनके उत्तर खोलें',
			'classes.assignment.detail.tryAgain' => 'फिर कोशिश करें',
			'classes.assignment.detail.openName' => 'उनके उत्तर देखने और नोट छोड़ने के लिए किसी नाम को खोलें।',
			'classes.assignment.detail.noStudents' => ({required Object name}) => '${name} में अभी कोई छात्र नहीं।',
			'classes.assignment.detail.remind' => ({required Object n}) => 'जमा न करने वाले ${n} को याद दिलाएँ',
			'classes.assignment.detail.reminding' => 'याद दिला रहे हैं…',
			'classes.assignment.detail.release' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} अंक जारी करें', other: '${n} अंक जारी करें', ), 
			'classes.assignment.detail.releasing' => 'जारी हो रहे हैं…',
			'classes.assignment.detail.noNewMarks' => 'जारी करने के लिए कोई नए अंक नहीं',
			'classes.assignment.detail.releasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र को अंक जारी किए गए', other: '${n} छात्रों को अंक जारी किए गए', ), 
			'classes.assignment.detail.marksReleasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र को अंक जारी हो चुके हैं', other: '${n} छात्रों को अंक जारी हो चुके हैं', ), 
			'classes.assignment.detail.review' => 'अंक देखें',
			'classes.assignment.detail.delete' => 'असाइनमेंट हटाएँ',
			'classes.assignment.detail.options' => 'असाइनमेंट के विकल्प',
			'classes.assignment.detail.deleted' => ({required Object title}) => '${title} हटाया गया',
			'classes.assignment.draft.asSet' => 'तय किया हुआ',
			'classes.assignment.draft.assigned' => ({required Object name, required Object date}) => '${name} को असाइन किया गया, जमा करने की तारीख ${date}',
			'classes.assignment.draft.deleted' => 'ड्राफ़्ट हटाया गया',
			'classes.assignment.draft.hint' => ({required Object name}) => 'अभी असाइन नहीं किया गया। ${name} को भेजने के लिए जमा करने की तारीख चुनें।',
			'classes.assignment.draft.assign' => ({required Object name}) => '${name} को असाइन करें',
			'classes.assignment.draft.assigning' => 'असाइन हो रहा है…',
			'classes.assignment.draft.delete' => 'ड्राफ़्ट हटाएँ',
			'classes.assignment.draft.options' => 'ड्राफ़्ट के विकल्प',
			'classes.assignments.loading' => 'असाइनमेंट लोड हो रहे हैं…',
			'classes.assignments.noneTitle' => 'अभी कोई असाइनमेंट नहीं',
			'classes.assignments.noneBody' => 'किसी पेपर या अपने प्रश्न बैंक से काम दें। जमा किया गया काम और अंक यहाँ दिखेंगे।',
			'classes.assignments.marksSaved' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${title} में ${n} अंक सहेजा गया', other: '${title} में ${n} अंक सहेजे गए', ), 
			'classes.assignments.rowLabel' => ({required Object title, required Object status, required Object action}) => '${title}। ${status}। ${action}',
			'classes.assignments.open' => 'खोलें',
			'classes.assignments.close' => 'बंद करें',
			'classes.assignments.draft' => 'ड्राफ़्ट',
			'classes.assignments.nothingIn' => 'कुछ जमा नहीं हुआ',
			'classes.assignments.released' => 'जारी किया गया',
			'classes.assignments.markWithZuro' => 'Zuro से जाँचें',
			'classes.assignments.notAssigned' => 'अभी असाइन नहीं किया',
			'classes.assignments.handedIn' => ({required Object total, required Object count}) => '${total} में से ${count} ने जमा किया',
			'classes.assignments.late' => ({required Object n}) => '${n} देर से',
			'classes.assignments.missing' => ({required Object n}) => '${n} छूटे',
			'classes.attendance.saved' => 'उपस्थिति सहेजी गई',
			'classes.attendance.allMarked' => ({required Object total}) => 'सभी ${total} उपस्थित चिह्नित किए गए',
			'classes.attendance.moreMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} और छात्र उपस्थित चिह्नित किया गया', other: '${n} और छात्र उपस्थित चिह्नित किए गए', ), 
			'classes.attendance.loading' => 'उपस्थिति लोड हो रही है…',
			'classes.attendance.allPresent' => 'सभी उपस्थित',
			'classes.attendance.saving' => 'सहेज रहे हैं…',
			'classes.attendance.byVoice' => 'बोलकर उपस्थिति लें',
			'classes.attendance.noneTitle' => 'अभी कोई छात्र नहीं',
			'classes.attendance.noneBody' => ({required Object name}) => 'छात्रों के ${name} से जुड़ने पर रजिस्टर भर जाएगा।',
			'classes.attendance.voiceNote' => 'बोलकर उपस्थिति लेने के लिए Zuro चाहिए, जो अभी जुड़ा नहीं है। अभी नीचे हर छात्र को चिह्नित करें।',
			'classes.attendance.voiceLink' => '‘Zuro से बात करें’ खोलें',
			'classes.attendance.cols.student' => 'छात्र',
			'classes.attendance.cols.session' => 'यह सत्र',
			'classes.attendance.cols.month' => 'इस महीने',
			'classes.attendance.cols.last5' => 'पिछले 5',
			'classes.attendance.roll' => ({required Object rollNo}) => 'रोल ${rollNo}',
			'classes.attendance.lastDays' => ({required Object n, required Object words}) => 'पिछले ${n}: ${words}',
			'classes.cards.noStudents' => 'अभी कोई छात्र नहीं',
			'classes.cards.allMarked' => 'सब जाँचे जा चुके',
			'classes.cards.toMark' => ({required Object n}) => '${n} जाँचने बाकी',
			'classes.cards.nextDue' => ({required Object next}) => 'अगली जमा तिथि ${next}',
			'classes.cards.newClass' => 'नई कक्षा',
			'classes.common.dismiss' => 'बंद करें',
			'classes.common.joinCodeLabel' => ({required Object code}) => 'जॉइन कोड ${code}',
			'classes.common.joinCodeCopied' => 'जॉइन कोड कॉपी हुआ',
			'classes.counts.student' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र', other: '${n} छात्र', ), 
			'classes.counts.answer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} उत्तर', other: '${n} उत्तर', ), 
			'classes.counts.mark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} अंक', other: '${n} अंक', ), 
			'classes.counts.comment' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} टिप्पणी', other: '${n} टिप्पणियाँ', ), 
			'classes.counts.methodMark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} विधि अंक', other: '${n} विधि अंक', ), 
			'classes.csv.toMark' => 'जाँचना बाकी',
			'classes.csv.missing' => 'जमा नहीं किया',
			'classes.csv.rollNo' => 'रोल नं.',
			'classes.csv.student' => 'छात्र',
			'classes.csv.average' => 'औसत (%)',
			'classes.csv.classAverage' => ({required Object unit}) => 'कक्षा का औसत (${unit})',
			'classes.csv.unitMarks' => 'अंक',
			'classes.csv.columnMarks' => ({required Object title, required Object points}) => '${title} (${points} अंक)',
			'classes.errors.loadClasses' => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.archive' => ({required Object name}) => '${name} को संग्रहित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.restore' => ({required Object name}) => '${name} को वापस नहीं लाया जा सका। संग्रहित कक्षाओं से फिर कोशिश करें।',
			'classes.errors.delete' => ({required Object name}) => '${name} को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.deleteUnnamed' => 'कक्षा को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadAssignment' => 'यह असाइनमेंट लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadAssignments' => 'असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.remind' => 'रिमाइंडर नहीं भेजा जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.release' => 'अंक जारी नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.assign' => 'इसे असाइन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.deleteAssignment' => 'असाइनमेंट हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.saveNote' => 'नोट सहेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.saveAttendance' => 'उपस्थिति सहेजी नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadAttendance' => 'उपस्थिति लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadDay' => 'इस दिन का रजिस्टर लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadAnswers' => 'उत्तर लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.saveMark' => 'अंक सहेजा नहीं जा सका। फिर कोशिश करें।',
			'classes.errors.loadMarks' => 'अंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.pasteLink' => 'लिंक पेस्ट करें।',
			'classes.errors.fullLink' => 'https:// से शुरू होने वाला पूरा लिंक पेस्ट करें',
			'classes.errors.chooseFile' => 'कोई इमेज (PNG, JPEG, WebP या HEIC) या PDF चुनें।',
			'classes.errors.tooBig' => 'वह फ़ाइल 8 MB से बड़ी है। कोई छोटी फ़ाइल चुनें।',
			'classes.errors.loadMaterials' => 'सामग्री लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.addMaterial' => 'इसे जोड़ा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.uploadFile' => 'फ़ाइल अपलोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.deleteMaterial' => ({required Object title}) => '${title} को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadStream' => 'स्ट्रीम लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.unpin' => 'पोस्ट को अनपिन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.pin' => 'पोस्ट को पिन नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.deletePost' => 'पोस्ट हटाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.sendComment' => 'टिप्पणी नहीं भेजी जा सकी। फिर कोशिश करें।',
			'classes.errors.deleteComment' => 'टिप्पणी हटाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.loadStudents' => 'छात्रों की सूची लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.errors.removeStudent' => 'छात्र को हटाया नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.form.newTitle' => 'नई कक्षा',
			'classes.form.editTitle' => 'कक्षा बदलें',
			'classes.form.readyBody' => ({required Object name}) => '${name} तैयार है। छात्र इस कोड से जुड़ेंगे।',
			'classes.form.editBody' => 'नाम, विषय या टैग बदलें।',
			'classes.form.newBody' => 'इसे वैसा नाम दें जैसा आप स्टाफ़ रूम में कहते हैं।',
			'classes.form.done' => 'हो गया',
			'classes.form.cancel' => 'रद्द करें',
			'classes.form.saveChanges' => 'बदलाव सहेजें',
			'classes.form.make' => 'कक्षा बनाएँ',
			'classes.form.saving' => 'सहेज रहे हैं…',
			'classes.form.making' => 'बना रहे हैं…',
			'classes.form.nameRequired' => 'कक्षा को एक नाम दें, जैसे 10 B।',
			'classes.form.nameTooLong' => 'नाम 120 अक्षरों से छोटा रखें।',
			'classes.form.saved' => ({required Object name}) => '${name} में बदलाव सहेजे गए',
			'classes.form.saveFailed' => 'कक्षा सहेजी नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.form.makeFailed' => 'कक्षा बनाई नहीं जा सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.form.name' => 'नाम',
			'classes.form.subject' => 'विषय',
			'classes.form.subjectHint' => 'Physics',
			'classes.form.tags' => 'टैग',
			'classes.form.tagHint' => 'टैग जोड़ें और Enter दबाएँ',
			'classes.form.tagHelp' => 'टैग से कक्षाओं में फ़र्क करना आसान होता है: बोर्ड परीक्षा, सेक्शन B।',
			'classes.format.relDay.today' => 'आज',
			'classes.format.relDay.tomorrow' => 'कल',
			'classes.format.relDay.yesterday' => 'बीता कल',
			'classes.format.due.none' => 'कोई अंतिम तारीख नहीं',
			'classes.format.due.today' => 'आज जमा करना है',
			'classes.format.due.tomorrow' => 'कल जमा करना है',
			'classes.format.due.inDays' => ({required Object days}) => '${days} दिन में जमा करना है',
			'classes.format.due.todayAt' => ({required Object time}) => 'आज ${time} तक जमा करना है',
			'classes.format.due.tomorrowAt' => ({required Object time}) => 'कल ${time} तक जमा करना है',
			'classes.format.due.on' => ({required Object date}) => '${date} तक जमा करना है',
			'classes.format.due.closedYesterday' => 'कल बंद हुआ',
			'classes.format.due.closed' => ({required Object date}) => '${date} को बंद हुआ',
			'classes.format.ago.now' => 'अभी-अभी',
			'classes.format.ago.minutes' => ({required Object n}) => '${n} मिनट पहले',
			'classes.format.ago.hours' => ({required Object n}) => '${n} घंटे पहले',
			'classes.format.preset.tomorrow' => 'कल',
			'classes.format.preset.in3Days' => '3 दिन में',
			'classes.format.preset.inAWeek' => 'एक हफ़्ते में',
			'classes.format.todayAt' => ({required Object time}) => 'आज · ${time}',
			'classes.format.lateWork.accepted' => 'देर से जमा किया काम स्वीकार है',
			'classes.format.lateWork.until' => ({required Object date, required Object time}) => 'देर से जमा किया काम ${date}, ${time} तक स्वीकार',
			'classes.header.edit' => 'कक्षा बदलें',
			'classes.header.archive' => 'कक्षा संग्रहित करें',
			'classes.header.delete' => 'कक्षा हटाएँ',
			'classes.header.options' => 'कक्षा के विकल्प',
			'classes.header.invite' => 'छात्रों को बुलाएँ',
			'classes.header.newAssignment' => 'नया असाइनमेंट',
			'classes.header.owner' => 'मुख्य शिक्षक',
			'classes.header.coTeacher' => 'सह-शिक्षक',
			'classes.header.joinCode' => 'जॉइन कोड',
			'classes.header.taughtBy' => ({required Object names}) => 'पढ़ाने वाले: ${names}',
			'classes.header.tabs.stream' => 'स्ट्रीम',
			'classes.header.tabs.assignments' => 'असाइनमेंट',
			'classes.header.tabs.students' => 'छात्र',
			'classes.header.tabs.attendance' => 'उपस्थिति',
			'classes.header.tabs.marks' => 'अंक',
			'classes.header.tabs.materials' => 'सामग्री',
			'classes.invite.title' => 'छात्रों को बुलाएँ',
			'classes.invite.subtitle' => ({required Object name}) => 'छात्र ${name} से जुड़ने के लिए ऐप में यह कोड डालते हैं।',
			'classes.invite.done' => 'हो गया',
			'classes.invite.copy' => 'कोड कॉपी करें',
			'classes.invite.copied' => 'कॉपी हुआ',
			'classes.invite.newCode' => 'नया कोड',
			'classes.invite.making' => 'बना रहे हैं…',
			'classes.invite.newCodeMade' => 'नया कोड बन गया। पुराना कोड अब काम नहीं करेगा।',
			'classes.invite.newCodeFailed' => 'नया कोड नहीं बन सका। फिर कोशिश करें।',
			'classes.invite.noteNew' => ({required Object name}) => 'नया कोड बनने पर पुराना कोड काम करना बंद कर देता है। ${name} में पहले से मौजूद छात्र बने रहते हैं।',
			'classes.invite.noteFound' => 'यह कोड आपको "छात्रों को बुलाएँ" में फिर मिल जाएगा।',
			'classes.labels.attendance.present' => 'उपस्थित',
			'classes.labels.attendance.late' => 'देर से',
			'classes.labels.attendance.absent' => 'अनुपस्थित',
			'classes.labels.attendance.notMarked' => 'चिह्नित नहीं',
			'classes.labels.kind.practice' => 'अभ्यास',
			'classes.labels.kind.worksheet' => 'वर्कशीट',
			'classes.labels.kind.test' => 'टेस्ट',
			'classes.labels.kind.quiz' => 'क्विज़',
			'classes.labels.kind.practiceSet' => 'अभ्यास सेट',
			'classes.labels.group.toMark' => 'जाँचने बाकी',
			'classes.labels.group.comingUp' => 'आने वाले',
			'classes.labels.group.done' => 'पूरे हुए',
			'classes.labels.group.drafts' => 'ड्राफ़्ट',
			'classes.labels.type.mcq' => 'MCQ',
			'classes.labels.type.msq' => 'MSQ',
			'classes.labels.type.nat' => 'संख्यात्मक',
			'classes.labels.type.subjective' => 'लिखित',
			'classes.labels.type.fillBlank' => 'रिक्त स्थान भरें',
			'classes.labels.type.match' => 'मिलान करें',
			'classes.labels.type.ordering' => 'क्रम में लगाएँ',
			'classes.labels.type.group' => 'प्रश्न समूह',
			'classes.labels.preset.trueFalse' => 'सही या ग़लत',
			'classes.labels.preset.assertionReason' => 'कथन और कारण',
			'classes.labels.preset.essay' => 'निबंध',
			'classes.marking.answer.noAnswerWritten' => 'कोई उत्तर नहीं लिखा गया।',
			'classes.marking.answer.noAnswer' => 'कोई उत्तर नहीं',
			'classes.marking.answer.tickRight' => 'सही',
			'classes.marking.answer.tickWrong' => 'ग़लत',
			'classes.marking.answer.key' => 'उत्तर कुंजी',
			'classes.marking.answer.keyLine' => ({required Object items}) => 'उत्तर कुंजी: ${items}',
			'classes.marking.answer.rightOrder' => 'सही क्रम',
			'classes.marking.answer.rightOrderLine' => ({required Object items}) => 'सही क्रम: ${items}',
			'classes.marking.answer.blank' => ({required Object id, required Object answer, required Object verdict}) => 'रिक्त ${id}: ${answer}, ${verdict}',
			'classes.marking.answer.leftEmpty' => 'खाली छोड़ा',
			'classes.marking.answer.empty' => 'खाली',
			'classes.marking.answer.notMatched' => 'मिलान नहीं किया',
			'classes.marking.answer.shared' => 'हर भाग के लिए साझा',
			'classes.marking.answer.working' => 'हल',
			'classes.marking.answer.workingMissing' => 'हल नहीं मिला',
			'classes.marking.answer.workingPhoto' => ({required Object name}) => 'हल की फ़ोटो ${name}',
			'classes.marking.answer.close' => 'बंद करें',
			'classes.marking.answer.downloaded' => ({required Object name}) => '${name} डाउनलोड हुई',
			'classes.marking.answer.downloadFailed' => ({required Object name}) => '${name} डाउनलोड नहीं हो सकी। फिर कोशिश करें।',
			'classes.marking.answer.download' => ({required Object name}) => '${name} डाउनलोड करें',
			'classes.marking.card.marked' => 'जाँचा गया',
			'classes.marking.card.toMark' => 'जाँचना है',
			'classes.marking.card.setMark' => 'सहेजने के लिए अंक दें',
			'classes.marking.card.feedbackHint' => 'छात्र के लिए फ़ीडबैक (वैकल्पिक)',
			'classes.marking.card.saveChanges' => 'बदलाव सहेजें',
			'classes.marking.card.saveMark' => 'अंक सहेजें',
			'classes.marking.card.saving' => 'सहेज रहे हैं…',
			'classes.marking.card.saved' => 'सहेजा गया',
			'classes.marking.card.correct' => 'सही',
			'classes.marking.card.partlyRight' => 'आंशिक सही',
			'classes.marking.card.notCorrect' => 'सही नहीं',
			'classes.marking.card.autoMarked' => 'स्वतः जाँचा गया',
			'classes.marking.card.autoScore' => ({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${total} में से ${auto} अपने आप जाँचे गए — विधि का अंक आपका है', other: '${total} में से ${auto} अपने आप जाँचे गए — विधि के ${n} अंक आपके हैं', ), 
			'classes.marking.drawer.title' => 'Zuro से जाँचें',
			'classes.marking.drawer.loading' => 'उत्तर लोड हो रहे हैं…',
			'classes.marking.drawer.noneTitle' => 'अभी कुछ जमा नहीं हुआ',
			'classes.marking.drawer.noneBody' => 'छात्रों के जमा करते ही उत्तर यहाँ दिखेंगे।',
			'classes.marking.drawer.toMarkSubtitle' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${title} · ${n} उत्तर जाँचना बाकी', other: '${title} · ${n} उत्तर जाँचना बाकी', ), 
			'classes.marking.drawer.markedOf' => ({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} में से ${done} उत्तर जाँचा गया', other: '${n} में से ${done} उत्तर जाँचे गए', ), 
			'classes.marking.drawer.done' => 'हो गया',
			'classes.marking.drawer.reviewLater' => 'बाद में देखें',
			'classes.marking.drawer.autoMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'उत्तर अपने आप जाँचा जाता है। हर छात्र का हल देखें, विधि अंक जोड़ें, फिर सहेजें।', other: 'उत्तर अपने आप जाँचा जाता है। हर छात्र का हल देखें, ${n} विधि अंक जोड़ें, फिर सहेजें।', ), 
			'classes.marking.drawer.subjectiveNoPoints' => 'स्टेपर से हर अंक तय करें, फ़ीडबैक की एक पंक्ति जोड़ें, फिर सहेजें।',
			'classes.marking.drawer.subjectivePoints' => 'हर उत्तर जिन अंकन बिंदुओं को पूरा करता है, उन पर टिक करें। स्टेपर से बदलने तक अंक टिक के अनुसार रहता है।',
			'classes.marking.drawer.autoOnly' => ({required Object type}) => '${type} के उत्तर छात्रों के जमा करते ही अपने आप जाँचे जाते हैं।',
			'classes.marking.drawer.noAnswers' => 'इस प्रश्न के अभी कोई उत्तर नहीं।',
			'classes.marking.drawer.chipPending' => ({required Object type, required Object total, required Object pending}) => '${type} · ${total} में से ${pending} जाँचने बाकी',
			'classes.marking.drawer.chipDone' => ({required Object type}) => '${type} · सब जाँचे जा चुके',
			'classes.marking.drawer.workingRequired' => 'हल दिखाना ज़रूरी',
			'classes.marking.drawer.workingOptional' => 'हल दिखाना वैकल्पिक',
			'classes.marking.drawer.markingPoints' => 'अंकन बिंदु',
			'classes.marking.drawer.modelAnswer' => 'आदर्श उत्तर',
			'classes.marking.handIn.handedInAt' => ({required Object date, required Object time}) => '${date}, ${time} को जमा किया',
			'classes.marking.handIn.late' => 'देर से',
			'classes.marking.handIn.noAnswers' => ({required Object name}) => '${name} के अभी कोई उत्तर नहीं।',
			'classes.marking.handIn.theirAnswer' => 'उनका उत्तर',
			'classes.marking.handIn.score' => ({required Object points, required Object score}) => '${points} में से ${score}',
			'classes.marking.handIn.scoreReleased' => ({required Object points, required Object score}) => '${points} में से ${score} · जारी',
			'classes.marking.handIn.close' => 'बंद करें',
			'classes.marking.handIn.noteTitle' => 'छात्र के लिए नोट',
			'classes.marking.handIn.noteReleased' => ({required Object name}) => 'अंक जारी हो चुके हैं, इसलिए ${name} को यह नोट तुरंत दिखेगा।',
			'classes.marking.handIn.noteHeld' => ({required Object name}) => 'आप अंक जारी करेंगे तब ${name} को यह नोट दिखेगा।',
			'classes.marking.handIn.noteHint' => 'क्या अच्छा रहा और आगे किस पर काम करना है',
			'classes.marking.handIn.saveNote' => 'नोट सहेजें',
			'classes.marking.handIn.saving' => 'सहेज रहे हैं…',
			'classes.marking.handIn.saved' => 'सहेजा गया',
			'classes.marks.exported' => ({required Object name}) => '${name} के अंक स्प्रेडशीट के रूप में एक्सपोर्ट हुए',
			'classes.marks.exportFailed' => 'अंक एक्सपोर्ट नहीं हो सके। फिर कोशिश करें।',
			'classes.marks.loading' => 'अंक लोड हो रहे हैं…',
			'classes.marks.noneTitle' => 'अभी कोई अंक नहीं',
			'classes.marks.noStudentsBody' => ({required Object name}) => 'छात्र ${name} से जुड़कर काम जमा करेंगे तो अंक यहाँ दिखेंगे।',
			'classes.marks.noAssignmentsBody' => 'आप कोई असाइनमेंट देंगे और छात्र उसे जमा करेंगे तो अंक यहाँ दिखेंगे।',
			'classes.marks.percent' => 'प्रतिशत',
			'classes.marks.marks' => 'अंक',
			'classes.marks.export' => 'एक्सपोर्ट',
			'classes.marks.exporting' => 'एक्सपोर्ट हो रहा है…',
			'classes.marks.exportDone' => 'एक्सपोर्ट हुआ',
			'classes.marks.legend' => 'रंग पैमाना: हल्का मतलब कम, गहरा मतलब ज़्यादा',
			'classes.marks.low' => 'कम',
			'classes.marks.high' => 'ज़्यादा',
			'classes.marks.average' => 'औसत',
			'classes.marks.classAverage' => 'कक्षा का औसत',
			'classes.marks.cell.toMark' => 'जाँचना है',
			'classes.marks.cell.missing' => 'छूटा हुआ',
			'classes.marks.cell.notIn' => 'जमा नहीं',
			'classes.marks.detail.score' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)',
			'classes.marks.detail.scoreLate' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), देर से',
			'classes.marks.detail.toMark' => 'जमा किया, जाँचना बाकी',
			'classes.marks.detail.missing' => 'छूटा हुआ',
			'classes.marks.detail.notIn' => 'अभी जमा नहीं किया',
			'classes.materials.deleteTitle' => ({required Object title}) => '${title} हटाएँ?',
			'classes.materials.deleteBody' => ({required Object name}) => '${name} के छात्र इसे सामग्री में नहीं देख पाएँगे।',
			'classes.materials.delete' => 'हटाएँ',
			'classes.materials.loading' => 'सामग्री लोड हो रही है…',
			'classes.materials.noneTitle' => 'अभी कोई सामग्री नहीं',
			'classes.materials.noneBody' => ({required Object name}) => 'नोट्स, वर्कशीट, वीडियो या लिंक जोड़ें। ${name} के छात्र उन्हें अपने सामग्री टैब में पाएँगे।',
			'classes.materials.add' => 'सामग्री जोड़ें',
			'classes.materials.seenIn' => 'छात्र इन्हें अपने सामग्री टैब में देखते हैं।',
			'classes.materials.downloaded' => ({required Object file}) => '${file} डाउनलोड हुई',
			'classes.materials.downloadFailed' => 'डाउनलोड नहीं हो सका। फिर कोशिश करें।',
			'classes.materials.openFailed' => 'वह लिंक नहीं खुल सका।',
			'classes.materials.download' => ({required Object title}) => '${title} डाउनलोड करें',
			'classes.materials.open' => ({required Object title}) => '${title} खोलें',
			'classes.materials.options' => ({required Object title}) => '${title} के विकल्प',
			'classes.materials.pickTitle' => 'कक्षा के लिए फ़ाइल चुनें',
			'classes.materials.openFileFailed' => 'वह फ़ाइल नहीं खुल सकी। कोई दूसरी चुनें।',
			'classes.materials.readFileFailed' => 'वह फ़ाइल पढ़ी नहीं जा सकी। कोई दूसरी चुनें।',
			_ => null,
		} ?? switch (path) {
			'classes.materials.titleRequired' => 'इसे एक शीर्षक दें।',
			'classes.materials.fileRequired' => 'अपलोड करने के लिए फ़ाइल चुनें।',
			'classes.materials.added' => ({required Object title}) => '${title} सामग्री में जोड़ी गई',
			'classes.materials.tabLink' => 'लिंक',
			'classes.materials.tabVideo' => 'वीडियो',
			'classes.materials.tabFile' => 'फ़ाइल',
			'classes.materials.title' => 'शीर्षक',
			'classes.materials.titleHint' => 'जैसे Lens formula notes',
			'classes.materials.videoLink' => 'वीडियो लिंक',
			'classes.materials.chooseFile' => 'फ़ाइल चुनें',
			'classes.materials.chooseAnother' => 'दूसरी चुनें',
			'classes.materials.fileHelp' => 'कोई इमेज या PDF, अधिकतम 8 MB।',
			'classes.materials.cancel' => 'रद्द करें',
			'classes.materials.addBtn' => 'जोड़ें',
			'classes.materials.uploading' => 'अपलोड हो रहा है…',
			'classes.materials.adding' => 'जोड़ रहे हैं…',
			'classes.page.overline' => 'कक्षाएँ',
			'classes.page.title' => 'आपकी कक्षाएँ',
			'classes.page.loading' => 'आपकी कक्षाएँ लोड हो रही हैं…',
			'classes.page.archived' => ({required Object name}) => '${name} संग्रहित की गई',
			'classes.page.deleteTitle' => ({required Object name}) => '${name} को हटाएँ?',
			'classes.page.deleteBody' => 'इससे कक्षा की स्ट्रीम, असाइनमेंट और अंक उसमें मौजूद सभी के लिए हट जाएँगे। इसे वापस नहीं किया जा सकता। रिकॉर्ड रखने के लिए इसके बजाय संग्रहित करें।',
			'classes.page.deleteConfirm' => 'कक्षा हटाएँ',
			'classes.page.deleted' => ({required Object name}) => '${name} हटा दी गई',
			'classes.page.classWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'कक्षा', other: 'कक्षाएँ', ), 
			'classes.page.studentWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'छात्र', other: 'छात्र', ), 
			'classes.page.toMarkWord' => 'जाँचने बाकी',
			'classes.page.noneTitle' => 'अभी कोई कक्षा नहीं',
			'classes.page.noneBody' => 'अपनी पहली कक्षा बनाएँ, फिर उसका जॉइन कोड साझा करें ताकि छात्र जुड़ सकें।',
			'classes.page.newClass' => 'नई कक्षा',
			'classes.post.pinToTop' => 'ऊपर पिन करें',
			'classes.post.unpin' => 'अनपिन करें',
			'classes.post.delete' => 'पोस्ट हटाएँ',
			'classes.post.options' => 'पोस्ट के विकल्प',
			'classes.post.pinned' => 'पिन किया हुआ',
			'classes.post.deleted' => 'पोस्ट हटा दी गई',
			'classes.post.commentDeleted' => 'टिप्पणी हटा दी गई',
			'classes.post.newAssignment' => 'नया असाइनमेंट:',
			'classes.post.postedAgo' => ({required Object ago}) => '${ago} पोस्ट किया गया',
			'classes.post.openIn' => ({required Object title}) => '${title} को असाइनमेंट में खोलें',
			'classes.post.comment' => 'टिप्पणी',
			'classes.post.hideComments' => 'टिप्पणियाँ छिपाएँ',
			'classes.post.writeComment' => 'टिप्पणी लिखें',
			'classes.post.send' => 'भेजें',
			'classes.post.sending' => 'भेज रहे हैं…',
			'classes.post.deleteComment' => 'टिप्पणी हटाएँ',
			'classes.stream.loading' => 'स्ट्रीम लोड हो रही है…',
			'classes.stream.empty' => 'अभी कुछ पोस्ट नहीं हुआ। कक्षा की शुरुआत के लिए कोई नोट साझा करें।',
			'classes.stream.posted' => ({required Object name}) => '${name} में पोस्ट किया गया',
			'classes.stream.postFailed' => 'पोस्ट नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'classes.stream.titleHint' => 'शीर्षक (वैकल्पिक)',
			'classes.stream.bodyHint' => 'कक्षा के साथ कुछ साझा करें',
			'classes.stream.attachHint' => 'अटैचमेंट का नाम, जैसे Unit test syllabus.pdf',
			'classes.stream.removeAttach' => 'अटैचमेंट का नाम हटाएँ',
			'classes.stream.addAttach' => 'अटैचमेंट का नाम जोड़ें',
			'classes.stream.dontPin' => 'पिन न करें',
			'classes.stream.pinnedToTop' => 'ऊपर पिन किया गया',
			'classes.stream.cancel' => 'रद्द करें',
			'classes.stream.post' => 'पोस्ट करें',
			'classes.stream.posting' => 'पोस्ट हो रही है…',
			'classes.stream.comingUp' => 'आने वाले',
			'classes.stream.loadDueFailed' => 'जमा करने की तारीखें लोड नहीं हो सकीं।',
			'classes.stream.nothingDue' => 'कुछ भी जमा करना बाकी नहीं।',
			'classes.stream.noDate' => 'तारीख नहीं',
			'classes.stream.joinCode' => 'जॉइन कोड',
			'classes.stream.copyCode' => 'कोड कॉपी करें',
			'classes.stream.teachers' => 'शिक्षक',
			'classes.stream.owner' => 'मुख्य शिक्षक',
			'classes.stream.coTeacher' => 'सह-शिक्षक',
			'classes.students.removed' => ({required Object student, required Object name}) => '${student} को ${name} से हटाया गया',
			'classes.students.loading' => 'छात्र लोड हो रहे हैं…',
			'classes.students.noneTitle' => 'अभी कोई छात्र नहीं',
			'classes.students.noneBody' => ({required Object name}) => 'छात्र Tarklo ऐप में इस कोड से ${name} से जुड़ते हैं।',
			'classes.students.searchHint' => 'छात्र खोजें',
			'classes.students.noMatch' => ({required Object query}) => '“${query}” से कोई छात्र मेल नहीं खाता।',
			'classes.students.cols.roll' => 'रोल',
			'classes.students.cols.student' => 'छात्र',
			'classes.students.cols.average' => 'औसत',
			'classes.students.cols.onTime' => 'समय पर',
			'classes.students.cols.trend' => 'रुझान',
			'classes.students.cols.flags' => 'चेतावनी',
			'classes.students.cols.lastSeen' => 'आख़िरी बार देखा',
			'classes.students.noMarks' => 'अभी कोई अंक नहीं',
			'classes.students.notYet' => 'अभी तक नहीं',
			'classes.students.report' => 'रिपोर्ट',
			'classes.students.removeFromClass' => 'कक्षा से हटाएँ',
			'classes.students.options' => ({required Object name}) => '${name} के विकल्प',
			'classes.students.flagMissing' => 'काम जमा नहीं',
			'classes.students.flagLate' => 'देर से',
			'classes.students.flagDropping' => 'गिरावट',
			'classes.students.trendLabel' => ({required Object values}) => 'रुझान ${values}',
			'classes.typeMix.none' => 'कोई प्रश्न नहीं',
			'classes.typeMix.mcq' => ({required Object n}) => '${n} MCQ',
			'classes.typeMix.msq' => ({required Object n}) => '${n} MSQ',
			'classes.typeMix.nat' => ({required Object n}) => '${n} संख्यात्मक',
			'classes.typeMix.subjective' => ({required Object n}) => '${n} लिखित',
			'classes.typeMix.fillBlank' => ({required Object n}) => '${n} रिक्त स्थान',
			'classes.typeMix.match' => ({required Object n}) => '${n} मिलान',
			'classes.typeMix.ordering' => ({required Object n}) => '${n} क्रम',
			'classes.typeMix.group' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} समूह', other: '${n} समूह', ), 
			'classes.zuro.ready' => ({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र ने ${title} जमा नहीं किया (${due})। क्या मैं उसे याद दिलाने के लिए संदेश भेज दूँ?', other: '${n} छात्रों ने ${title} जमा नहीं किया (${due})। क्या मैं उन्हें याद दिलाने के लिए संदेश भेज दूँ?', ), 
			'classes.zuro.working' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र के लिए संदेश तैयार कर रहा हूँ…', other: '${n} छात्रों के लिए संदेश तैयार कर रहा हूँ…', ), 
			'classes.zuro.reminded' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र को याद दिलाया गया', other: '${n} छात्रों को याद दिलाया गया', ), 
			'classes.zuro.sendNudge' => 'याद दिलाएँ',
			'classes.zuro.notNow' => 'अभी नहीं',
			'classes.zuro.sendReminder' => 'इसके बजाय रिमाइंडर भेजें',
			'classes.zuro.sending' => 'भेज रहे हैं…',
			'doubts.common.draft' => 'Zuro से ड्राफ़्ट बनवाएँ',
			'doubts.common.draftNotConnected' => 'Zuro अभी जुड़ा नहीं है, इसलिए वह यह जवाब नहीं लिख सकता। फ़िलहाल इसे खुद लिखें।',
			'doubts.common.sending' => 'भेजा जा रहा है…',
			'doubts.common.marking' => 'चिह्नित हो रहा है…',
			'doubts.common.cancel' => 'रद्द करें',
			'doubts.common.dismiss' => 'बंद करें',
			'doubts.detail.opening' => 'बातचीत खुल रही है…',
			'doubts.detail.replyHint' => ({required Object name}) => '${name} को जवाब दें। वे इसे अपने सवालों में देखेंगे।',
			'doubts.detail.reply' => 'जवाब दें',
			'doubts.detail.inClass' => 'कक्षा में',
			'doubts.detail.inClassNote' => ({required Object name}) => '‘कक्षा में’ से ${name} को पता चलता है कि आप इसे कक्षा में समझाएँगे।',
			'doubts.detail.piloChat' => ({required Object name}) => 'Pilo चैट · ${name} ने साझा की',
			'doubts.detail.notShared' => ({required Object name}) => '${name} ने Pilo चैट से सवाल पूछा, पर उसे साझा नहीं किया।',
			'doubts.detail.thread' => 'बातचीत',
			'doubts.detail.noReplies' => 'अभी कोई जवाब नहीं। पहला जवाब आपका होगा।',
			'doubts.detail.pilo' => 'PILO',
			'doubts.detail.piloHint' => ({required Object hint}) => 'PILO · संकेत ${hint}',
			'doubts.detail.teacherTag' => ({required Object name}) => '${name} · शिक्षक',
			'doubts.errors.load' => 'आपके सवाल लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'doubts.errors.detail' => 'यह सवाल खुल नहीं सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'doubts.errors.send' => 'आपका जवाब भेजा नहीं जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'doubts.errors.inClass' => 'इसे कक्षा के लिए चिह्नित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'doubts.format.about.minutes' => ({required Object n}) => 'लगभग ${n} मिनट',
			'doubts.format.about.hours' => ({required Object h}) => 'लगभग ${h} घंटे',
			'doubts.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट',
			'doubts.format.ago.now' => 'अभी-अभी',
			'doubts.format.ago.minutes' => ({required Object n}) => '${n} मिनट पहले',
			'doubts.format.ago.hours' => ({required Object n}) => '${n} घंटे पहले',
			'doubts.format.ago.today' => 'आज',
			'doubts.format.ago.tomorrow' => 'कल',
			'doubts.format.ago.yesterday' => 'बीता कल',
			'doubts.groups.title' => 'वे कहाँ अटके हैं',
			'doubts.groups.subtitle' => 'खुले सवाल, कक्षा और सवाल के हिसाब से',
			'doubts.groups.none' => 'यहाँ कोई खुला सवाल नहीं। छात्र जैसे-जैसे पूछेंगे, नए सवाल कक्षा और सवाल के हिसाब से यहाँ जुड़ेंगे।',
			'doubts.groups.noQuestion' => 'असाइनमेंट के किसी सवाल से न जुड़े सवाल',
			'doubts.groups.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र', other: '${n} छात्र', ), 
			'doubts.groups.moreDoubts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '· ${n} सवाल', other: '· ${n} सवाल', ), 
			'doubts.groups.practiceMany' => ({required Object n}) => 'इन ${n} के लिए अभ्यास सेट बनाएँ',
			'doubts.groups.practiceOne' => ({required Object name}) => '${name} के लिए अभ्यास सेट बनाएँ',
			'doubts.groups.replyMany' => ({required Object n}) => 'सभी ${n} को जवाब दें',
			'doubts.groups.replyOne' => ({required Object name}) => '${name} को जवाब दें',
			'doubts.groups.teachInClass' => 'कक्षा में समझाना है',
			'doubts.groups.showAll' => 'सभी सवाल दिखाएँ',
			'doubts.groups.showTheirs' => 'इनके सवाल दिखाएँ',
			'doubts.groups.inClassNote' => '‘कक्षा में’ चुनने पर ये सवाल कक्षा के लिए चिह्नित हो जाते हैं, और हर छात्र को एक नोट मिलता है कि आप इसे समझाएँगे।',
			'doubts.groups.practiceNotConnected' => 'Zuro अभी जुड़ा नहीं है, इसलिए वह अभ्यास सेट नहीं बना सकता। Zuro सेवा चालू होने पर यह काम करेगा।',
			'doubts.inbox.title' => 'इनबॉक्स',
			'doubts.inbox.open' => 'खुले',
			'doubts.inbox.answered' => 'जवाब दिए',
			'doubts.inbox.answeredCount' => ({required Object n}) => 'जवाब दिए · ${n}',
			'doubts.inbox.emptyOpen' => 'यहाँ कुछ खुला नहीं है।',
			'doubts.inbox.emptyAnswered' => 'अभी कोई जवाब दिया हुआ सवाल नहीं। आपके जवाब यहाँ दिखेंगे।',
			'doubts.inbox.showAll' => 'सभी सवाल दिखाएँ',
			'doubts.inbox.piloPrefix' => 'Pilo:',
			'doubts.inbox.openDoubt' => ({required Object name}) => '${name} का सवाल खोलें',
			'doubts.inbox.closeDoubt' => ({required Object name}) => '${name} का सवाल बंद करें',
			'doubts.labels.theStudent' => 'छात्र',
			'doubts.labels.assignment' => 'असाइनमेंट',
			'doubts.labels.noAssignment' => 'किसी असाइनमेंट में नहीं',
			'doubts.labels.namesAnd' => ({required Object names, required Object last}) => '${names} और ${last}',
			'doubts.labels.namesMore' => ({required Object names, required Object n}) => '${names} और ${n} और',
			'doubts.labels.kind.extension' => 'ज़्यादा समय माँगा',
			'doubts.labels.kind.markQuery' => 'अंक के बारे में पूछा',
			'doubts.labels.status.answered' => 'जवाब दिया',
			'doubts.labels.status.inClass' => 'कक्षा में',
			'doubts.labels.status.solved' => 'सुलझा',
			'doubts.labels.status.withdrawn' => 'वापस लिया',
			'doubts.labels.status.open' => 'खुला',
			'doubts.page.title' => 'सवाल',
			'doubts.page.subtitle' => 'छात्रों ने जो पूछा और आपको भेजा, वह इस हिसाब से बँटा हुआ कि वे कहाँ अटके।',
			'doubts.page.allClasses' => 'सभी कक्षाएँ',
			'doubts.page.loading' => 'सवाल लोड हो रहे हैं…',
			'doubts.page.emptyTitle' => 'अभी कोई कक्षा नहीं',
			'doubts.page.emptyBody' => 'आपकी कक्षाओं के छात्र जब पूछेंगे, तब सवाल यहाँ आएँगे। पहले एक कक्षा बनाएँ।',
			'doubts.page.createClass' => 'कक्षा बनाएँ',
			'doubts.replyAll.title' => ({required Object names}) => '${names} को एक जवाब',
			'doubts.replyAll.hint' => 'एक जवाब लिखें। हर छात्र इसे अपने सवालों में देखेगा।',
			'doubts.replyAll.sendOne' => 'भेजें',
			'doubts.replyAll.sendMany' => ({required Object n}) => '${n} को भेजें',
			'doubts.stats.notTracked' => 'अभी ट्रैक नहीं होता',
			'doubts.stats.settled' => 'इस हफ़्ते Pilo ने खुद सुलझाए सवाल',
			'doubts.stats.passedOn' => 'आपके पास आए, अभी खुले',
			'doubts.stats.noReplies' => 'अभी कोई जवाब नहीं',
			'doubts.stats.median' => 'आपके जवाब देने का सामान्य समय',
			'doubts.summary.caughtUp' => 'सब देख लिया गया। छात्रों के नए सवाल यहाँ आएँगे।',
			'doubts.summary.open' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} खुला सवाल', other: '${n} खुले सवाल', ), 
			'doubts.summary.places' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} जगह', other: '${n} जगह', ), 
			'doubts.summary.count' => ({required Object doubts}) => '${doubts}।',
			'doubts.summary.inPlaces' => ({required Object doubts, required Object places}) => '${doubts}, ${places} पर।',
			'doubts.summary.mostIn' => ({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${doubts}, ${places} पर। सबसे ज़्यादा: ${className} के ${n} छात्र ${where} पर।', other: '${doubts}, ${places} पर। सबसे ज़्यादा: ${className} के ${n} छात्र ${where} पर।', ), 
			'doubts.summary.explainer' => 'कक्षा और असाइनमेंट के सवाल के हिसाब से बँटे हुए। छात्र क्यों रुकते हैं, इस पर Zuro की राय Zuro के जुड़ने के बाद आएगी।',
			'doubts.summary.hear' => 'सुनें',
			'doubts.summary.hearNotConnected' => 'Zuro अभी जुड़ा नहीं है, इसलिए वह इसे पढ़कर नहीं सुना सकता। Zuro सेवा चालू होने पर सुनें काम करेगा।',
			'doubts.toasts.sent' => ({required Object name}) => 'भेज दिया। ${name} को यह उनके सवालों में दिखेगा',
			'doubts.toasts.replied' => ({required Object name}) => '${name} को आपका जवाब उनके सवालों में दिखेगा',
			'doubts.toasts.markedOne' => ({required Object name}) => 'कक्षा के लिए चिह्नित किया। ${name} को नोट मिलेगा कि आप इसे समझाएँगे',
			'doubts.toasts.markedMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'कक्षा के लिए चिह्नित किया। ${n} छात्र को नोट मिलेगा कि आप इसे समझाएँगे', other: 'कक्षा के लिए चिह्नित किया। ${n} छात्रों को नोट मिलेगा कि आप इसे समझाएँगे', ), 
			'doubts.toasts.groupSentOne' => ({required Object name}) => 'भेज दिया। ${name} को आपका जवाब उनके सवालों में दिखेगा',
			'doubts.toasts.groupSentMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'भेज दिया। ${n} छात्र को आपका जवाब उनके सवालों में दिखेगा', other: 'भेज दिया। ${n} छात्रों को आपका जवाब उनके सवालों में दिखेगा', ), 
			'home.doubts.overline' => 'Pilo से आए सवाल',
			'home.doubts.empty' => 'जब Pilo किसी छात्र का सवाल संकेतों से नहीं सुलझा पाता, तो वह सवाल यहाँ आपके पास आता है।',
			'home.doubts.open' => 'सवाल खोलें',
			'home.doubts.faceLabel' => ({required Object name}) => '${name} के सवाल खोलें',
			'home.doubts.headline.none' => 'कोई खुला सवाल नहीं',
			'home.doubts.headline.fromStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'आपके छात्रों के ${n} खुला सवाल', other: 'आपके छात्रों के ${n} खुले सवाल', ), 
			'home.doubts.headline.whoName' => ({required Object name}) => '${name}',
			'home.doubts.headline.whoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र', other: '${n} छात्रों', ), 
			'home.doubts.headline.inClass' => ({required Object className, required Object who}) => '${className} के ${who}',
			'home.doubts.headline.hasOne' => ({required Object who}) => '${who} को एक सवाल है',
			'home.doubts.headline.hasMany' => ({required Object who}) => '${who} को सवाल हैं',
			'home.doubts.headline.askedQ' => ({required Object who, required Object q}) => '${who} ने Q${q} के बारे में पूछा',
			'home.doubts.headline.askedTitle' => ({required Object who, required Object title}) => '${who} ने ${title} के बारे में पूछा',
			'home.doubts.headline.sameQuestion' => 'उसी सवाल',
			'home.doubts.meter.total' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} खुला सवाल', other: '${n} खुले सवाल', ), 
			'home.doubts.meter.onTitle' => ({required Object total, required Object title}) => '${total}, ${title} पर',
			'home.doubts.meter.fromClass' => ({required Object total, required Object n, required Object className}) => '${total} में से ${n} ${className} से हैं',
			'home.doubts.meter.onPlace' => ({required Object total, required Object n, required Object place}) => '${total} में से ${n} ${place} पर हैं',
			'home.firstClass.overline' => 'शुरुआत',
			'home.firstClass.title' => 'अपनी पहली कक्षा से शुरू करें।',
			'home.firstClass.body' => 'एक कक्षा बनाएँ और उसका जॉइन कोड साझा करें। जब आपके छात्र काम जमा करेंगे, तब आज की जाँच, कल का टाइमटेबल और किसे मदद चाहिए, सब यहाँ दिखेगा।',
			'home.firstClass.button' => 'कक्षा बनाएँ',
			'home.format.about.minutes' => ({required Object n}) => 'लगभग ${n} मिनट',
			'home.format.about.hours' => ({required Object h}) => 'लगभग ${h} घंटे',
			'home.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट',
			'home.format.duration.minutes' => ({required Object m}) => '${m} मि',
			'home.format.duration.hours' => ({required Object h}) => '${h} घं',
			'home.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h} घं ${m} मि',
			'home.givenBack.overline' => 'इस हफ़्ते बचाया समय',
			'home.givenBack.none' => 'वस्तुनिष्ठ उत्तर आपके लिए आते ही जाँच लिए जाते हैं। बचा हुआ समय यहाँ जुड़ता जाता है।',
			'home.givenBack.evening' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'आपके लिए जाँचे गए ${n} उत्तर से पूरी एक शाम बची।', other: 'आपके लिए जाँचे गए ${n} उत्तरों से पूरी एक शाम बची।', ), 
			'home.givenBack.from' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'आपके लिए जाँचे गए ${n} उत्तर से।', other: 'आपके लिए जाँचे गए ${n} उत्तरों से।', ), 
			'home.givenBack.chart' => ({required Object summary}) => 'हर दिन आपके लिए जाँचे गए उत्तर: ${summary}',
			'home.givenBack.today' => 'आज',
			'home.givenBack.todayLower' => 'आज',
			'home.givenBack.tip' => ({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${day} · आपके लिए ${n} उत्तर जाँचा गया', other: '${day} · आपके लिए ${n} उत्तर जाँचे गए', ), 
			'home.givenBack.letters.0' => 'सो',
			'home.givenBack.letters.1' => 'मं',
			'home.givenBack.letters.2' => 'बु',
			'home.givenBack.letters.3' => 'गु',
			'home.givenBack.letters.4' => 'शु',
			'home.givenBack.letters.5' => 'श',
			'home.givenBack.letters.6' => 'र',
			'home.greeting.morning' => 'सुप्रभात',
			'home.greeting.afternoon' => 'नमस्कार',
			'home.greeting.evening' => 'शुभ संध्या',
			'home.greeting.named' => ({required Object part, required Object name}) => '${part}, ${name}।',
			'home.greeting.plain' => ({required Object part}) => '${part}।',
			'home.greeting.deskSetup.lead' => 'चलिए,',
			'home.greeting.deskSetup.marked' => 'आपका सेटअप कर लें।',
			'home.greeting.deskClear.lead' => 'आपका डेस्क',
			'home.greeting.deskClear.marked' => 'साफ़ है।',
			'home.greeting.deskBusy.lead' => 'चलिए,',
			'home.greeting.deskBusy.marked' => 'डेस्क साफ़ करें।',
			'home.nextUp.overline' => 'अगला काम',
			'home.nextUp.overlineAbout' => ({required Object about}) => 'अगला काम · ${about}',
			'home.nextUp.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} लिखित उत्तर जाँचें', other: '${n} लिखित उत्तर जाँचें', ), 
			'home.nextUp.markHandIns' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} जमा किया काम जाँचें', other: '${n} जमा किए काम जाँचें', ), 
			'home.nextUp.waiting' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} जमा किया काम आपकी जाँच का इंतज़ार कर रहा है।', other: '${n} जमा किए काम आपकी जाँच का इंतज़ार कर रहे हैं।', ), 
			'home.nextUp.start' => 'जाँचना शुरू करें',
			'home.nextUp.later' => 'बाद में',
			'home.nextUp.nothingTitle' => 'जाँचने को कुछ नहीं।',
			'home.nextUp.nothingBody' => 'जिन कामों की अंतिम तारीख आ चुकी है, वे सब जाँचे जा चुके हैं। नए काम अंतिम तारीख के बाद यहाँ दिखेंगे।',
			'home.nextUp.setNew' => 'नया काम दें',
			'home.page.loading' => 'आपका दिन तैयार हो रहा है…',
			'home.page.loadFailed' => 'आपका दिन लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'home.page.later' => 'बाद के लिए रख दिया। अगली बार आज का पेज खोलने पर यह फिर दिखेगा।',
			'home.progress.nothingTitle' => 'आज कुछ नहीं है',
			'home.progress.nothingLine' => 'जाँचने या पढ़ाने के लिए कुछ बाकी नहीं। शाम आपकी अपनी है।',
			'home.progress.doneToday' => ({required Object total, required Object done}) => 'आज ${total} में से ${done} पूरे हुए',
			'home.progress.allDone' => 'और कुछ बाकी नहीं। शाम आपकी अपनी है।',
			'home.progress.thenEvening' => ({required Object left}) => '${left} उसके बाद शाम आपकी अपनी है।',
			'home.progress.left.fewMinutes' => 'बस कुछ ही मिनट बचे हैं।',
			'home.progress.left.minutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'लगभग ${n} मिनट बचा है।', other: 'लगभग ${n} मिनट बचे हैं।', ), 
			'home.progress.left.hours' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'लगभग ${n} घंटा बचा है।', other: 'लगभग ${n} घंटे बचे हैं।', ), 
			'home.progress.left.hoursMinutes' => ({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट बचे हैं।',
			'home.tomorrow.overline' => ({required Object date}) => 'कल · ${date}',
			'home.tomorrow.empty' => 'टाइमटेबल में कुछ नहीं है। कोई सत्र तय करें तो उसे कक्षा से जोड़ें।',
			'home.tomorrow.openClasses' => 'कक्षाएँ खोलें',
			'home.tomorrow.more' => ({required Object n}) => 'कक्षाओं में ${n} और',
			'home.tomorrow.rowLabel' => ({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}। कक्षा खोलें',
			'home.tomorrow.rowLabelReady' => ({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} तैयार। कक्षा खोलें',
			'home.tomorrow.headline.none' => 'कल कोई कक्षा नहीं',
			'home.tomorrow.headline.allReady' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} कक्षा, तैयार', other: '${n} कक्षाएँ, सब तैयार', ), 
			'home.tomorrow.headline.toPrepare' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} कक्षा की तैयारी बाकी', other: '${n} कक्षाओं की तैयारी बाकी', ), 
			'home.tomorrow.headline.someReady' => ({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} कक्षा, ${ready} तैयार', other: '${n} कक्षाएँ, ${ready} तैयार', ), 
			'home.zuro.questionTonight' => 'आज रात हम क्या बनाएँ?',
			'home.zuro.questionToday' => 'आज हम क्या बनाएँ?',
			'home.zuro.open' => 'Zuro खोलें',
			'home.zuro.ask' => ({required Object label}) => 'Zuro से पूछें: ${label}',
			'home.zuro.hint' => 'पूछें, या कोई छात्र, पेपर या फ़ाइल जोड़ें',
			'home.zuro.send' => 'Zuro को भेजें',
			'home.zuro.suggest.recap' => ({required Object chapter}) => '${chapter} पर 10 मिनट का दोहराव',
			'home.zuro.suggest.recapFor' => ({required Object className, required Object chapter}) => '${className} के लिए ${chapter} पर 10 मिनट का दोहराव',
			'home.zuro.suggest.feedback' => ({required Object title}) => '${title} के लिए फ़ीडबैक के ड्राफ़्ट',
			'home.zuro.suggest.warmUp' => ({required Object title}) => '${title} के लिए वार्म-अप क्विज़',
			'home.zuro.suggest.reportCard' => ({required Object name}) => '${name} का रिपोर्ट कार्ड',
			'home.zuro.suggest.defaults.0' => '10 सवालों का अभ्यास सेट',
			'home.zuro.suggest.defaults.1' => 'मेरे बैंक से एक यूनिट टेस्ट',
			'home.zuro.suggest.defaults.2' => 'एक कक्षा के रिपोर्ट कार्ड',
			'landing.ais.overline' => 'दो AI, एक कक्षा',
			'landing.ais.title' => 'Zuro शिक्षक के साथ काम करता है। Pilo छात्र के साथ बैठता है।',
			'landing.ais.lede' => 'वे कभी एक-दूसरे की जगह नहीं लेते। Zuro ड्राफ़्ट बनाता है और फ़ैसला शिक्षक का होता है। Pilo संकेत देता है और छात्र खुद हल निकालता है।',
			'landing.ais.zuroTag' => 'स्टाफ़ रूम में आपका तेज़ सहकर्मी',
			'landing.ais.zuroPoints.0' => 'आपके प्रश्न बैंक से मिनटों में प्रश्न-पत्र बनाता है',
			'landing.ais.zuroPoints.1' => 'किसी भी प्रश्न के नए वेरिएंट बनाता है, बदलाव चिह्नित करके',
			'landing.ais.zuroPoints.2' => 'अंक और फ़ीडबैक का ड्राफ़्ट लिखता है। आप जाँचें, सुधारें और जारी करें',
			'landing.ais.zuroPoints.3' => 'सत्र के असली काम से रिपोर्ट कार्ड लिखता है',
			'landing.ais.piloTag' => 'एक धैर्यवान बड़ा साथी, कभी भी',
			'landing.ais.piloPoints.0' => 'उत्तर देने से पहले संकेत देता है',
			'landing.ais.piloPoints.1' => 'पूछता है कि आपने क्या कोशिश की, और जो सही था वहीं से शुरू करता है',
			'landing.ais.piloPoints.2' => 'एक-एक कदम, आपकी गति से',
			'landing.ais.piloPoints.3' => 'उसी भाषा में समझाता है जिसमें आप सोचते हैं',
			'landing.closing.title' => 'अपनी शामें वापस पाएँ।',
			'landing.closing.lede' => 'कुछ ही मिनटों में अपनी पहली कक्षा बनाएँ। अपने प्रश्न लाएँ, या Zuro से शुरू करें।',
			'landing.closing.getStarted' => 'शुरू करें',
			'landing.closing.signIn' => 'साइन इन',
			'landing.features.overline' => 'यह क्या करता है',
			'landing.features.title' => 'पाठ से रिपोर्ट कार्ड तक, बीच का सब कुछ।',
			'landing.footer.line' => 'पढ़ाना कागज़ी काम से कहीं बढ़कर है। Tarklo, यानी तर्क लो: सोचकर हल निकालो।',
			'landing.footer.madeFor' => 'शिक्षकों और छात्रों के लिए बना',
			'landing.footer.productTitle' => 'उत्पाद',
			'landing.footer.zuro' => 'शिक्षकों के लिए Zuro',
			'landing.footer.pilo' => 'छात्रों के लिए Pilo',
			'landing.footer.features' => 'यह क्या करता है',
			'landing.footer.how' => 'कैसे काम करता है',
			'landing.footer.comingSoon' => 'जल्द आ रहा है',
			'landing.footer.company.title' => 'कंपनी',
			'landing.footer.company.about' => 'हमारे बारे में',
			'landing.footer.company.contact' => 'संपर्क',
			'landing.footer.company.careers' => 'करियर',
			'landing.footer.help.title' => 'मदद',
			'landing.footer.help.helpCentre' => 'सहायता केंद्र',
			'landing.footer.help.privacy' => 'गोपनीयता नीति',
			'landing.footer.help.terms' => 'शर्तें',
			'landing.hero.badge' => 'Zuro और Pilo से मिलिए',
			'landing.hero.eyebrow' => 'शिक्षकों और छात्रों की एक ही कक्षा',
			'landing.hero.headlineLead' => 'पढ़ाना ',
			'landing.hero.headlineMark' => 'कागज़ी काम',
			'landing.hero.headlineTail' => ' से कहीं बढ़कर है।',
			'landing.hero.lede' => 'Tarklo प्रश्न-पत्र बनाता है, जाँच के ड्राफ़्ट तैयार करता है और रिपोर्ट लिखता है, ताकि शिक्षकों को उनकी शामें वापस मिलें। छात्रों को एक धैर्यवान ट्यूटर मिलता है जो एक-एक कदम पर सोचना सिखाता है।',
			'landing.hero.getStarted' => 'शुरू करें',
			'landing.hero.seeHow' => 'देखें कैसे काम करता है',
			'landing.hero.claims.0' => 'शुरू करना मुफ़्त',
			'landing.hero.claims.1' => 'English, हिन्दी, मराठी, தமிழ்',
			'landing.hero.claims.2' => 'वेब, Android और iOS',
			'landing.how.overline' => 'कैसे काम करता है',
			'landing.how.title' => 'बनाएँ। जाँचें। उन्हें आगे बढ़ते देखें।',
			'landing.how.steps.0.title' => 'बनाएँ',
			'landing.how.steps.0.body' => 'अपने बैंक से प्रश्न चुनें या Zuro से कहें। वेरिएंट हर छात्र को ईमानदार रखते हैं, बिना अतिरिक्त मेहनत के।',
			'landing.how.steps.1.title' => 'जाँचें',
			'landing.how.steps.1.body' => 'छात्र कागज़ पर या स्क्रीन पर जमा करते हैं। Zuro अंक और फ़ीडबैक का ड्राफ़्ट बनाता है; आप जाँचकर जारी करते हैं।',
			'landing.how.steps.2.title' => 'बढ़ें',
			'landing.how.steps.2.body' => 'जहाँ हर छात्र अटका, Pilo वहीं से आगे बढ़ाता है, और अगली कक्षा से पहले आप देख लेते हैं कि किसे आपकी ज़रूरत है।',
			'landing.marquee.jobs.0' => 'प्रश्न-पत्र',
			'landing.marquee.jobs.1' => 'नए वेरिएंट',
			'landing.marquee.jobs.2' => 'जाँच और फ़ीडबैक',
			'landing.marquee.jobs.3' => 'रिपोर्ट कार्ड',
			'landing.marquee.jobs.4' => 'उपस्थिति',
			'landing.marquee.jobs.5' => 'पाठ योजनाएँ',
			'landing.marquee.jobs.6' => 'प्रश्न बैंक',
			'landing.marquee.jobs.7' => 'व्यक्तिगत ट्यूशन',
			'landing.nav.sections.ais' => 'Zuro और Pilo',
			'landing.nav.sections.how' => 'कैसे काम करता है',
			'landing.nav.sections.features' => 'यह क्या करता है',
			'landing.nav.sections.students' => 'छात्रों के लिए',
			'landing.nav.getStarted' => 'शुरू करें',
			'landing.nav.signIn' => 'साइन इन',
			'landing.nav.openMenu' => 'मेनू खोलें',
			'landing.nav.closeMenu' => 'मेनू बंद करें',
			'landing.nav.home' => 'Tarklo होम',
			'landing.nav.language' => 'भाषा',
			'landing.students.overline' => 'छात्रों के लिए',
			'landing.students.title' => 'एक बार में एक सवाल। कोई लाल बैज नहीं।',
			'landing.students.lede' => 'छात्रों की स्क्रीन जानबूझकर शांत रखी गई हैं। कोई उत्तर चुनें और देखें कि Pilo कैसे जवाब देता है।',
			'landing.students.points.0' => 'हर स्क्रीन पर एक काम, और उसमें कितना समय लगेगा',
			'landing.students.points.1' => 'फ़ीडबैक की शुरुआत इससे कि क्या सही था',
			'landing.students.points.2' => '“गुरुवार तक”, कभी “देर हो गई” नहीं',
			'papers.common.tryAgain' => 'फिर से कोशिश करें',
			'papers.common.dismiss' => 'बंद करें',
			'papers.common.cancel' => 'रद्द करें',
			'papers.counts.papers' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} प्रश्नपत्र', other: '${value} प्रश्नपत्र', ), 
			'papers.counts.drafts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} ड्राफ़्ट', other: '${value} ड्राफ़्ट', ), 
			'papers.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} प्रश्न', other: '${value} प्रश्न', ), 
			'papers.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${value} अंक', other: '${value} अंक', ), 
			'papers.counts.parts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} भाग', other: '${n} भाग', ), 
			'papers.detail.pick' => 'यहाँ देखने के लिए कोई प्रश्नपत्र चुनें।',
			'papers.detail.opening' => 'प्रश्नपत्र खुल रहा है…',
			'papers.detail.give' => 'किसी कक्षा को दें',
			'papers.detail.delete' => 'प्रश्नपत्र हटाएँ',
			'papers.detail.options' => 'प्रश्नपत्र के विकल्प',
			'papers.detail.download' => 'PDF डाउनलोड करें',
			'papers.detail.preparing' => 'PDF तैयार हो रही है…',
			'papers.detail.downloaded' => 'डाउनलोड हो गया',
			'papers.drawer.title' => 'प्रश्न जोड़ें',
			'papers.drawer.banks' => 'प्रश्न बैंक',
			'papers.drawer.past' => 'पिछले असाइनमेंट',
			'papers.drawer.search' => 'प्रश्न खोजें',
			'papers.drawer.anyDifficulty' => 'कोई भी कठिनाई',
			'papers.drawer.addN' => ({required Object questions, required Object marks}) => '${questions} जोड़ें · ${marks}',
			'papers.drawer.loadingBanks' => 'आपके प्रश्न बैंक लोड हो रहे हैं…',
			'papers.drawer.bankEmptyTitle' => 'अभी कोई प्रश्न बैंक नहीं।',
			'papers.drawer.bankEmptyBody' => 'एक बैंक बनाएँ और उसमें प्रश्न जोड़ें, फिर उन्हें यहाँ चुनें।',
			'papers.drawer.openBanks' => 'प्रश्न बैंक खोलें',
			'papers.drawer.allBanks' => 'सभी बैंक',
			'papers.drawer.allAssignments' => 'सभी असाइनमेंट',
			'papers.drawer.allTypes' => 'सभी प्रकार',
			'papers.drawer.loadingPast' => 'पिछले असाइनमेंट लोड हो रहे हैं…',
			'papers.drawer.pastEmptyTitle' => 'अभी कोई पिछला असाइनमेंट नहीं।',
			'papers.drawer.pastEmptyBody' => 'असाइनमेंट की अंतिम तारीख बीतने के बाद वे यहाँ दिखते हैं, साथ में यह भी कि हर प्रश्न कितनों ने सही किया।',
			'papers.drawer.noMatch' => 'कोई प्रश्न मेल नहीं खाता।',
			'papers.drawer.noAnswers' => 'अभी कोई उत्तर नहीं',
			'papers.drawer.gotRight' => ({required Object pct}) => '${pct} ने सही किया',
			'papers.drawer.gone' => 'अब आपके प्रश्न बैंक में नहीं है',
			'papers.drawer.used' => 'पहले से इस प्रश्नपत्र में है',
			'papers.errors.checkConnection' => 'अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'papers.errors.loadPapers' => 'आपके प्रश्नपत्र लोड नहीं हो सके।',
			'papers.errors.openPaper' => 'यह प्रश्नपत्र खोला नहीं जा सका।',
			'papers.errors.createPaper' => 'प्रश्नपत्र बनाया नहीं जा सका।',
			'papers.errors.deletePaper' => 'प्रश्नपत्र हटाया नहीं जा सका।',
			'papers.errors.saveChange' => 'वह बदलाव सहेजा नहीं जा सका।',
			'papers.errors.makeSetB' => 'Set B नहीं बन सका।',
			'papers.errors.gone' => 'यह प्रश्नपत्र अब यहाँ नहीं है। शायद इसे हटा दिया गया है।',
			'papers.errors.pdf' => 'PDF नहीं बन सकी। फिर कोशिश करें।',
			'papers.errors.markReady' => 'PDF सहेज ली गई है, लेकिन प्रश्नपत्र को तैयार के रूप में चिह्नित नहीं किया जा सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'papers.errors.loadBanks' => 'आपके प्रश्न बैंक लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'papers.errors.loadPast' => 'पिछले असाइनमेंट लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'papers.form.title' => 'नया प्रश्नपत्र',
			'papers.form.lead' => 'मूल बातें तय करें। बाद में कुछ भी बदला जा सकता है।',
			'papers.form.titleLabel' => 'शीर्षक',
			'papers.form.titleHint' => 'मासिक टेस्ट · नवंबर',
			'papers.form.classLabel' => 'कक्षा',
			'papers.form.time' => 'समय (मिनट)',
			'papers.form.marks' => 'कुल अंक',
			'papers.form.zuroTitle' => 'Zuro से तैयार करवाएँ',
			'papers.form.zuroBody' => 'Zuro अंकों के हिसाब से आपके प्रश्न बैंक से प्रश्न चुनता है, आसान, मध्यम और कठिन के मेल के साथ।',
			'papers.form.create' => 'प्रश्नपत्र बनाएँ',
			'papers.form.creating' => 'बना रहे हैं…',
			'papers.form.titleMissing' => 'प्रश्नपत्र को एक शीर्षक दें।',
			'papers.form.minutesInvalid' => 'समय मिनट में लिखें, अधिकतम 600।',
			'papers.form.marksInvalid' => 'कुल अंक लिखें, अधिकतम 1000।',
			'papers.labels.type.mcq' => 'MCQ',
			'papers.labels.type.msq' => 'MSQ',
			'papers.labels.type.nat' => 'संख्यात्मक',
			'papers.labels.type.subjective' => 'लिखित',
			'papers.labels.type.fillBlank' => 'रिक्त स्थान',
			'papers.labels.type.match' => 'मिलान',
			'papers.labels.type.ordering' => 'क्रम',
			'papers.labels.type.group' => 'समूह',
			'papers.labels.difficulty.easy' => 'आसान',
			'papers.labels.difficulty.medium' => 'मध्यम',
			'papers.labels.difficulty.hard' => 'कठिन',
			'papers.list.all' => 'सभी',
			'papers.list.drafts' => 'ड्राफ़्ट',
			'papers.list.ready' => 'तैयार',
			'papers.list.empty' => 'यहाँ अभी कोई प्रश्नपत्र नहीं।',
			'papers.list.group' => 'प्रश्नपत्र',
			'papers.list.statusReady' => 'तैयार',
			'papers.list.statusDraft' => 'ड्राफ़्ट',
			'papers.meter.adds' => 'अंक ठीक जुड़ते हैं',
			'papers.meter.over' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} अंक ज़्यादा', other: '${n} अंक ज़्यादा', ), 
			'papers.meter.toGo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} अंक बाकी', other: '${n} अंक बाकी', ), 
			'papers.meter.ofTotal' => ({required Object target, required Object total}) => '${target} में से ${total} अंक',
			'papers.meter.semantic' => ({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target} में से ${total} अंक। ${easy} आसान, ${medium} मध्यम, ${hard} कठिन।',
			'papers.meter.easy' => ({required Object value}) => '${value} आसान',
			'papers.meter.medium' => ({required Object value}) => '${value} मध्यम',
			'papers.meter.hard' => ({required Object value}) => '${value} कठिन',
			'papers.meter.none' => 'अभी कोई प्रश्न नहीं',
			'papers.meter.toAnswer' => ({required Object about}) => 'हल करने में ${about}',
			'papers.page.overline' => 'पेपर',
			'papers.page.title' => 'प्रश्नपत्र',
			'papers.page.newPaper' => 'नया प्रश्नपत्र',
			'papers.page.loading' => 'आपके प्रश्नपत्र लोड हो रहे हैं…',
			'papers.page.emptyTitle' => 'अभी कोई प्रश्नपत्र नहीं।',
			'papers.page.emptyBody' => 'शीर्षक, कक्षा और अंक तय करें, फिर अपने प्रश्न बैंक या पिछले असाइनमेंट से प्रश्न जोड़ें।',
			'papers.page.created' => ({required Object title}) => '${title} बनाया गया',
			'papers.page.deleted' => 'प्रश्नपत्र हटाया गया',
			'papers.page.removed' => 'प्रश्न हटाया गया',
			'papers.page.saved' => ({required Object file}) => '${file} सहेजा गया',
			'papers.page.savedWithKey' => ({required Object file}) => '${file} उत्तर कुंजी के साथ सहेजा गया',
			'papers.page.added' => ({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${section} में ${n} प्रश्न जोड़ा गया', other: '${section} में ${n} प्रश्न जोड़े गए', ), 
			'papers.page.deleteTitle' => 'यह प्रश्नपत्र हटाएँ?',
			'papers.page.deleteBody' => ({required Object title}) => '${title} और उसके खंड हटा दिए जाएँगे। प्रश्न आपके प्रश्न बैंक में बने रहेंगे।',
			'papers.page.deleteConfirm' => 'प्रश्नपत्र हटाएँ',
			'papers.preview.setA' => 'Set A',
			'papers.preview.setB' => 'Set B',
			'papers.preview.label' => 'पूर्वावलोकन',
			'papers.preview.answerKey' => 'उत्तर कुंजी',
			'papers.preview.empty' => 'आप जो प्रश्न जोड़ेंगे वे यहाँ दिखेंगे।',
			'papers.sections.empty' => 'इस खंड में अभी कोई प्रश्न नहीं।',
			'papers.sections.add' => 'प्रश्न बैंक या पिछले असाइनमेंट से जोड़ें',
			'papers.sections.rename' => ({required Object name}) => '${name} का नाम बदलें',
			'papers.sections.nameMissing' => 'खंड को एक नाम दें।',
			'papers.sections.nameHint' => 'खंड A',
			'papers.sections.noteHint' => 'वस्तुनिष्ठ प्रश्न',
			'papers.sections.save' => 'खंड सहेजें',
			'papers.sections.up' => 'ऊपर ले जाएँ',
			'papers.sections.down' => 'नीचे ले जाएँ',
			'papers.sections.remove' => 'हटाएँ',
			'papers.time.min' => ({required Object n}) => '${n} मिनट',
			'papers.time.hours' => ({required Object h}) => '${h} घंटे',
			'papers.time.hoursMinutes' => ({required Object h, required Object m}) => '${h} घंटे ${m} मिनट',
			'papers.time.aboutMin' => ({required Object n}) => 'लगभग ${n} मिनट',
			'papers.time.aboutHours' => ({required Object h}) => 'लगभग ${h} घंटे',
			'papers.time.aboutHoursMinutes' => ({required Object h, required Object m}) => 'लगभग ${h} घंटे ${m} मिनट',
			'papers.time.ago.now' => 'अभी-अभी',
			_ => null,
		} ?? switch (path) {
			'papers.time.ago.minutes' => ({required Object n}) => '${n} मिनट पहले',
			'papers.time.ago.hours' => ({required Object n}) => '${n} घंटे पहले',
			'papers.time.ago.today' => 'आज',
			'papers.time.ago.tomorrow' => 'कल',
			'papers.time.ago.yesterday' => 'बीता कल',
			'papers.time.edited.now' => 'अभी-अभी बदला गया',
			'papers.time.edited.yesterday' => 'बीते कल बदला गया',
			'papers.time.edited.when' => ({required Object when}) => '${when} बदला गया',
			'papers.zuro.draftLine' => ({required Object marks}) => 'क्या मैं यह प्रश्नपत्र तैयार कर दूँ? मैं आपके प्रश्न बैंक से ${marks} अंक के हिसाब से प्रश्न चुनूँगा, आसान, मध्यम और कठिन के मेल के साथ।',
			'papers.zuro.draftNotConnected' => 'Zuro अभी जुड़ा नहीं है। Zuro सेवा चालू होने पर यह काम करेगा।',
			'papers.zuro.setBReady' => 'Set B तैयार है: वही प्रश्न और अंक, हर विकल्प सूची नए क्रम में। उत्तर कुंजी भी साथ बदलती है।',
			'papers.zuro.setBNotConnected' => 'Set B में संख्याएँ बदलने के लिए Zuro चाहिए, जो अभी जुड़ा नहीं है। Zuro सेवा चालू होने पर यह काम करेगा।',
			'papers.zuro.setBOffer' => 'क्या एक दूसरा सेट चाहिए ताकि पास बैठे छात्रों को अलग प्रश्नपत्र मिले? मैं विकल्प फेंट दूँगा और संख्याएँ बदल दूँगा।',
			'papers.zuro.draftButton' => 'Zuro से तैयार कराएँ',
			'papers.zuro.setBButton' => 'Set B बनाएँ',
			'papers.zuro.makingSetB' => 'Set B बन रहा है…',
			'reports.assignments.title' => 'असाइनमेंट',
			'reports.assignments.sub' => 'सबसे नए पहले',
			'reports.assignments.empty' => 'अभी कोई असाइनमेंट नहीं',
			'reports.assignments.colAssignment' => 'असाइनमेंट',
			'reports.assignments.colScore' => 'स्कोर',
			'reports.assignments.colAgainst' => 'कक्षा के मुकाबले',
			'reports.assignments.colHandedIn' => 'जमा किया',
			'reports.assignments.notMarked' => 'जाँचा नहीं गया',
			'reports.assignments.noScore' => 'स्कोर नहीं',
			'reports.assignments.classPct' => ({required Object pct}) => 'कक्षा ${pct}',
			'reports.chapters.title' => 'अध्याय के अनुसार',
			'reports.chapters.sub' => 'औसत अंक। किसी पर क्लिक करके Zuro से उसके बारे में पूछें।',
			'reports.chapters.emptyTitle' => 'अभी कोई अध्याय नहीं',
			'reports.chapters.emptyBody' => 'उत्तर जाँचे जाने के साथ अध्याय भरते जाते हैं।',
			'reports.chapters.ask' => ({required Object name}) => 'Zuro से ${name} के बारे में पूछें',
			'reports.chapters.paler' => 'हल्के रंग की पट्टियाँ 60% से नीचे हैं।',
			'reports.chapters.tip' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${name}: ${n} उत्तर पर ${pct}', other: '${name}: ${n} उत्तरों पर ${pct}', ), 
			'reports.chapters.rowLabel' => ({required Object name, required Object pct}) => '${name}, ${pct}। Zuro से इसके बारे में पूछें',
			'reports.chapters.studentSub' => ({required Object name}) => 'पट्टी: ${name}। रेखा: कक्षा।',
			'reports.chapters.studentTip' => ({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (कक्षा ${classPct})',
			'reports.csv.title' => 'Tarklo रिपोर्ट',
			'reports.csv.period' => 'अवधि',
			'reports.csv.range' => ({required Object from, required Object to}) => '${from} से ${to}',
			'reports.csv.summary' => 'सारांश',
			'reports.csv.measure' => 'माप',
			'reports.csv.value' => 'मान',
			'reports.csv.change' => 'पिछले महीने से बदलाव (अंक)',
			'reports.csv.average' => 'औसत (%)',
			'reports.csv.onTimeRate' => 'समय पर जमा (%)',
			'reports.csv.answersMarked' => 'जाँचे गए उत्तर',
			'reports.csv.autoMarked' => 'अपने आप जाँचे गए',
			'reports.csv.toWatch' => 'ध्यान देने वाले छात्र',
			'reports.csv.weekly' => 'साप्ताहिक औसत (%)',
			'reports.csv.weekStarting' => 'हफ़्ते की शुरुआत',
			'reports.csv.chapters' => 'अध्याय',
			'reports.csv.chapter' => 'अध्याय',
			'reports.csv.answers' => 'उत्तर',
			'reports.csv.byType' => 'सवाल के प्रकार के अनुसार औसत',
			'reports.csv.type' => 'प्रकार',
			'reports.csv.latestTest' => 'सबसे हाल का टेस्ट',
			'reports.csv.score' => 'स्कोर (%)',
			'reports.csv.needLook' => 'जिन छात्रों पर ध्यान चाहिए',
			'reports.csv.student' => 'छात्र',
			'reports.csv.className' => 'कक्षा',
			'reports.csv.pointsDown' => 'गिरे हुए अंक',
			'reports.csv.trend' => 'रुझान (%)',
			'reports.csv.weakestChapter' => 'सबसे कमज़ोर अध्याय',
			'reports.csv.rollNo' => 'रोल नं.',
			'reports.csv.classAverage' => 'कक्षा का औसत (%)',
			'reports.csv.handedIn' => 'जमा किया',
			'reports.csv.onTime' => 'समय पर',
			'reports.csv.late' => 'देर से',
			'reports.csv.missing' => 'जमा नहीं किया',
			'reports.csv.standing' => 'स्थान',
			'reports.csv.standingOf' => ({required Object total, required Object rank}) => '${total} में से ${rank}',
			'reports.csv.work' => 'काम',
			'reports.csv.assignment' => 'असाइनमेंट',
			'reports.csv.due' => 'अंतिम तारीख',
			'reports.csv.status' => 'स्थिति',
			'reports.csv.lostByType' => 'सवाल के प्रकार के अनुसार कटे अंक',
			'reports.csv.lost' => 'कटे',
			'reports.csv.possible' => 'कुल',
			'reports.empty.title' => 'अंक जारी होने पर रिपोर्ट भरती हैं',
			'reports.empty.body' => ({required Object period}) => '${period} कुछ भी जाँचा नहीं गया। किसी असाइनमेंट के अंक जारी करें, या और पीछे देखें।',
			'reports.empty.bodyIn' => ({required Object className, required Object period}) => '${className} में ${period} कुछ भी जाँचा नहीं गया। किसी असाइनमेंट के अंक जारी करें, या और पीछे देखें।',
			'reports.empty.showSixMonths' => 'पिछले 6 महीने दिखाएँ',
			'reports.errors.classes' => 'आपकी कक्षाएँ लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'reports.errors.overview' => 'रिपोर्ट लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'reports.errors.student' => 'इस छात्र की रिपोर्ट लोड नहीं हो सकी। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'reports.errors.rosters' => 'आपके छात्र लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'reports.errors.studentNotFound' => 'आपकी कक्षाओं में यह छात्र नहीं मिला।',
			'reports.errors.reportCards' => 'रिपोर्ट कार्ड नहीं बन सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।',
			'reports.errors.file' => 'फ़ाइल सेव नहीं हो सकी। थोड़ी देर में फिर कोशिश करें।',
			'reports.errors.noStudents' => ({required Object className}) => '${className} में अभी कोई छात्र नहीं है।',
			'reports.export.export' => 'एक्सपोर्ट',
			'reports.export.exporting' => 'एक्सपोर्ट हो रहा है…',
			'reports.export.reportAsPdf' => 'रिपोर्ट PDF में',
			'reports.export.marksSheet' => 'अंक स्प्रेडशीट में',
			'reports.export.cardAsPdf' => 'रिपोर्ट कार्ड PDF में',
			'reports.export.cardForEach' => 'हर छात्र का रिपोर्ट कार्ड',
			'reports.export.pickClass' => 'कक्षा चुनें',
			'reports.export.tryAgain' => 'फिर कोशिश करें',
			'reports.export.close' => 'बंद करें',
			'reports.export.cancel' => 'रद्द करें',
			'reports.export.whichClass' => 'किस कक्षा के रिपोर्ट कार्ड?',
			'reports.export.oneClassAtATime' => 'रिपोर्ट कार्ड एक बार में एक कक्षा के बनते हैं, हर छात्र का एक पेज।',
			'reports.export.making' => ({required Object className}) => '${className} के रिपोर्ट कार्ड बन रहे हैं',
			'reports.export.finding' => ({required Object className}) => '${className} के छात्र ढूँढे जा रहे हैं…',
			'reports.export.progress' => ({required Object total, required Object done}) => '${total} में से ${done}',
			'reports.export.savedCards' => ({required Object className, required Object file}) => '${className} के रिपोर्ट कार्ड ${file} नाम से सेव हुए',
			'reports.export.saved' => ({required Object file}) => '${file} सेव हुई',
			'reports.filters.classes' => 'कक्षाएँ',
			'reports.filters.oneStudent' => 'एक छात्र',
			'reports.filters.allClasses' => 'सभी कक्षाएँ',
			'reports.format.due.todayAt' => ({required Object time}) => 'आज ${time} तक जमा करना है',
			'reports.format.due.tomorrowAt' => ({required Object time}) => 'कल ${time} तक जमा करना है',
			'reports.format.due.closedYesterday' => 'कल बंद हुआ',
			'reports.format.due.closed' => ({required Object date}) => '${date} को बंद हुआ',
			'reports.format.due.on' => ({required Object date}) => '${date} तक जमा करना है',
			'reports.header.overline' => 'रिपोर्ट',
			'reports.header.titleClasses' => 'आपकी कक्षाओं का प्रदर्शन',
			'reports.header.titleStudent' => ({required Object name}) => '${name} का प्रदर्शन',
			'reports.header.thisStudent' => 'यह छात्र',
			'reports.header.roll' => ({required Object no}) => 'रोल नं. ${no}',
			'reports.header.summaryAll' => ({required Object classes, required Object students}) => '${classes}, ${students}',
			'reports.header.summaryOne' => ({required Object className, required Object students}) => '${className} · ${students}',
			'reports.header.classCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} कक्षा', other: '${n} कक्षाएँ', ), 
			'reports.header.studentCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र', other: '${n} छात्र', ), 
			'reports.kpi.average' => 'औसत',
			'reports.kpi.classAverage' => 'कक्षा का औसत',
			'reports.kpi.onTime' => 'समय पर जमा किया',
			'reports.kpi.answersMarked' => 'जाँचे गए उत्तर',
			'reports.kpi.toWatch' => 'ध्यान देने वाले छात्र',
			'reports.kpi.autoMarked' => ({required Object count}) => '${count} आपके लिए अपने आप जाँचे गए',
			'reports.kpi.keepingUp' => 'सब ठीक चल रहे हैं',
			'reports.kpi.watchRule' => 'कक्षा से 10+ अंक नीचे, या गिरावट में',
			'reports.kpi.noEarlier' => 'तुलना के लिए पहले के अंक नहीं हैं',
			'reports.kpi.noChange' => 'कोई बदलाव नहीं',
			'reports.kpi.noChangeNote' => ({required Object note}) => '${note} कोई बदलाव नहीं',
			'reports.kpi.vsLastMonth' => 'पिछले महीने की तुलना में',
			'reports.kpi.points' => ({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${sign}${n} अंक', other: '${sign}${n} अंक', ), 
			'reports.labels.status.onTime' => 'समय पर',
			'reports.labels.status.late' => 'देर से',
			'reports.labels.status.missing' => 'जमा नहीं किया',
			'reports.labels.status.none' => 'अभी देय नहीं',
			'reports.labels.type.mcq' => 'MCQ',
			'reports.labels.type.msq' => 'MSQ',
			'reports.labels.type.nat' => 'संख्यात्मक',
			'reports.labels.type.subjective' => 'लिखित',
			'reports.labels.type.fillBlank' => 'रिक्त स्थान भरें',
			'reports.labels.type.match' => 'मिलान करें',
			'reports.labels.type.ordering' => 'क्रम में लगाएँ',
			'reports.labels.standingTop' => ({required Object pct}) => 'शीर्ष ${pct}%',
			'reports.labels.standingLower' => ({required Object pct}) => 'निचले ${pct}%',
			'reports.labels.ordinal' => ({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('hi'))(n, one: '${n}', two: '${n}', few: '${n}', other: '${n}', ), 
			'reports.lost.title' => 'अंक कहाँ कटते हैं',
			'reports.lost.sub' => ({required Object period, required Object name}) => '${period} ${name} के जो अंक कटे, वे सवाल के प्रकार के अनुसार',
			'reports.lost.noAnswers' => 'अभी कोई जाँचा हुआ उत्तर नहीं।',
			'reports.lost.noneLost' => 'अब तक कोई अंक नहीं कटा।',
			'reports.lost.lost' => 'कटे',
			'reports.lost.ofMarks' => ({required Object possible, required Object lost}) => '${possible} में से ${lost}',
			'reports.lost.label' => ({required Object type, required Object possible, required Object lost}) => '${type}: ${possible} में से ${lost} अंक कटे',
			'reports.page.loading' => 'आपकी रिपोर्ट लोड हो रही हैं…',
			'reports.page.loadingReport' => 'रिपोर्ट लोड हो रही है…',
			'reports.page.emptyTitle' => 'अभी कोई कक्षा नहीं',
			'reports.page.emptyBody' => 'कक्षा और उसका जाँचा हुआ काम होने पर रिपोर्ट भरने लगती हैं। पहले एक कक्षा बनाएँ।',
			'reports.page.createClass' => 'कक्षा बनाएँ',
			'reports.period.label.w4' => 'पिछला महीना',
			'reports.period.label.w8' => 'पिछले 2 महीने',
			'reports.period.label.w12' => 'इस सत्र',
			'reports.period.label.w26' => 'पिछले 6 महीने',
			'reports.period.phrase.w4' => 'पिछला महीना',
			'reports.period.phrase.w8' => 'पिछले 2 महीने',
			'reports.period.phrase.w12' => 'इस सत्र',
			'reports.period.phrase.w26' => 'पिछले 6 महीने',
			'reports.period.lastWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'पिछला ${n} हफ़्ता', other: 'पिछले ${n} हफ़्ते', ), 
			'reports.period.weeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} हफ़्ता', other: '${n} हफ़्ते', ), 
			'reports.period.semantic' => ({required Object label}) => 'अवधि: ${label}',
			'reports.picker.pick' => 'छात्र चुनें',
			'reports.picker.label' => ({required Object name}) => 'छात्र चुनें। अभी ${name} दिख रहा है',
			'reports.picker.find' => 'छात्र ढूँढें',
			'reports.picker.toWatch' => 'ध्यान दें',
			'reports.picker.none' => 'अभी तक कोई छात्र आपकी कक्षाओं से नहीं जुड़ा।',
			'reports.picker.noMatch' => ({required Object query}) => '"${query}" से कोई मेल नहीं खाता।',
			'reports.picker.item' => ({required Object name, required Object className}) => '${name}, ${className}',
			'reports.spread.title' => 'अंकों का फैलाव',
			'reports.spread.subNone' => 'सबसे हाल का जाँचा हुआ टेस्ट यहाँ दिखेगा।',
			'reports.spread.sub' => ({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${title} · ${className} · ${n} छात्र · औसत ${pct} (गहरी पट्टी)', other: '${title} · ${className} · ${n} छात्र · औसत ${pct} (गहरी पट्टी)', ), 
			'reports.spread.emptyTitle' => 'अभी कोई जाँचा हुआ टेस्ट नहीं',
			'reports.spread.emptyBody' => 'टेस्ट जाँचे जाने पर उसके अंक यहाँ फैलकर दिखेंगे।',
			'reports.spread.byType' => 'सवाल के प्रकार के अनुसार',
			'reports.spread.noType' => 'अभी प्रकार के अनुसार कोई उत्तर जाँचा नहीं गया।',
			'reports.spread.band' => ({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} छात्र ने ${range} पाए', other: '${n} छात्रों ने ${range} पाए', ), 
			'reports.spread.typeValue' => ({required Object type, required Object pct}) => '${type}: ${pct}',
			'reports.student.noStudentsTitle' => 'अभी कोई छात्र नहीं',
			'reports.student.noStudentsBody' => 'छात्र जब आपकी किसी कक्षा के कोड से जुड़ेंगे, तब यहाँ दिखेंगे।',
			'reports.student.goClasses' => 'कक्षाओं में जाएँ',
			'reports.student.noWorkTitle' => ({required Object name}) => '${name} का अभी कोई काम नहीं',
			'reports.student.noWorkBody' => ({required Object className}) => '${className} का कोई असाइनमेंट जाँचे और जारी किए जाने पर अंक यहाँ दिखेंगे।',
			'reports.student.draftNote' => 'अभिभावकों के लिए नोट का ड्राफ़्ट',
			'reports.student.card' => 'रिपोर्ट कार्ड',
			'reports.student.making' => 'बन रहा है…',
			'reports.student.drafting' => ({required Object name}) => 'Zuro ${name} के बारे में नोट का ड्राफ़्ट बना रहा है',
			'reports.student.noteTitle' => 'अभिभावकों के लिए नोट',
			'reports.student.noteBody' => ({required Object name}) => 'Zuro ${name} की रिपोर्ट से नोट का ड्राफ़्ट बनाता है; आप उसे बदल सकते हैं, फिर वह ${name} की प्रोफ़ाइल में दिए अभिभावक के संपर्क पर जाता है।',
			'reports.student.onTimeOf' => ({required Object total, required Object done}) => '${total} में से ${done}',
			'reports.student.nothingDue' => 'अभी कुछ जमा करना बाकी नहीं',
			'reports.student.neverLate' => 'कभी देर नहीं हुई',
			'reports.student.late' => ({required Object n}) => '${n} देर से',
			'reports.student.missing' => ({required Object n}) => '${n} जमा नहीं हुए',
			'reports.student.classAverage' => ({required Object pct}) => 'कक्षा का औसत ${pct}',
			'reports.student.pilo' => 'Pilo के साथ अभ्यास',
			'reports.student.notTracked' => 'अभी ट्रैक नहीं होता',
			'reports.student.piloNote' => 'अभ्यास ट्रैक होने पर Pilo के साथ बिताए मिनट यहाँ दिखेंगे',
			'reports.student.standing' => 'कक्षा में स्थान',
			'reports.student.standingNone' => 'अभी पर्याप्त अंक नहीं',
			'reports.student.standingLine' => ({required Object className, required Object total, required Object rank}) => '${className} में औसत के आधार पर ${total} में से रैंक ${rank}',
			'reports.watchlist.title' => 'जिन छात्रों पर ध्यान चाहिए',
			'reports.watchlist.sub' => 'अपनी कक्षा से 10 या ज़्यादा अंक नीचे, या हाल के काम में गिरावट',
			'reports.watchlist.none' => 'अभी किसी पर ध्यान देने की ज़रूरत नहीं। कोई अपनी कक्षा से 10 अंक नीचे या गिरावट में नहीं है।',
			'reports.watchlist.student' => 'छात्र',
			'reports.watchlist.average' => 'औसत',
			'reports.watchlist.trend' => 'रुझान',
			'reports.watchlist.weakest' => 'सबसे कमज़ोर',
			'reports.watchlist.openReport' => ({required Object name}) => '${name} की रिपोर्ट खोलें',
			'reports.watchlist.avgLabel' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'औसत ${pct}, ${n} अंक नीचे', other: 'औसत ${pct}, ${n} अंक नीचे', ), 
			'reports.watchlist.trendLabel' => ({required Object values}) => 'रुझान ${values}',
			'reports.watchlist.practice' => 'अभ्यास सेट',
			'reports.watchlist.working' => 'Zuro कर रहा है',
			'reports.watchlist.makePractice' => 'अभ्यास सेट बनवाएँ',
			'reports.weekly.title' => 'समय के साथ औसत',
			'reports.weekly.sub' => 'जाँचे गए काम का साप्ताहिक औसत',
			'reports.weekly.all' => 'सभी',
			'reports.weekly.noMarks' => 'अंक नहीं',
			'reports.weekly.weekOf' => ({required Object date}) => '${date} वाला हफ़्ता',
			'reports.weekly.chart' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: 'साप्ताहिक औसत का चार्ट, ${n} हफ़्ता। आख़िरी हफ़्ता ${pct}। हर हफ़्ता पढ़ने के लिए बाएँ और दाएँ तीर वाली कुंजियाँ दबाएँ।', other: 'साप्ताहिक औसत का चार्ट, ${n} हफ़्ते। आख़िरी हफ़्ता ${pct}। हर हफ़्ता पढ़ने के लिए बाएँ और दाएँ तीर वाली कुंजियाँ दबाएँ।', ), 
			'reports.weekly.showNumbers' => 'आँकड़े दिखाएँ',
			'reports.weekly.hideNumbers' => 'आँकड़े छिपाएँ',
			'reports.weekly.emptyTitle' => 'दिखाने के लिए कोई हफ़्ता नहीं',
			'reports.weekly.emptyBody' => 'जाँचा गया काम यहाँ हफ़्ते-दर-हफ़्ते दिखेगा।',
			'reports.weekly.colWeek' => 'हफ़्ता',
			'reports.weekly.colAll' => 'सभी',
			'reports.weekly.showAll' => 'सभी कक्षाएँ दिखाएँ',
			'reports.weekly.show' => ({required Object className}) => '${className} दिखाएँ',
			'reports.work.title' => 'हर काम का स्कोर',
			'reports.work.sub' => 'हर असाइनमेंट का स्कोर, कक्षा के औसत के मुकाबले',
			'reports.work.classAverage' => 'कक्षा का औसत',
			'reports.work.missing' => 'जमा नहीं किया',
			'reports.work.emptyTitle' => 'अभी दिखाने को कुछ नहीं',
			'reports.work.emptyBody' => 'काम की अंतिम तारीख आने पर वह यहाँ दिखेगा।',
			'reports.work.notMarkedYet' => 'अभी जाँचा नहीं गया',
			'reports.work.classShort' => 'कक्षा',
			'reports.work.handedLate' => 'देर से जमा किया',
			'reports.work.chart' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${n} काम पर ${name} के स्कोर, कक्षा के औसत के मुकाबले। हर एक को पढ़ने के लिए तीर वाली कुंजियाँ दबाएँ।', other: '${n} कामों पर ${name} के स्कोर, कक्षा के औसत के मुकाबले। हर एक को पढ़ने के लिए तीर वाली कुंजियाँ दबाएँ।', ), 
			'reports.zuro.action' => 'अभ्यास सेट बनवाएँ',
			'reports.zuro.asking' => 'Zuro से पूछ रहे हैं…',
			'reports.zuro.weakest' => 'सबसे कमज़ोर अध्याय',
			'reports.zuro.focusOverline' => ({required Object name}) => 'Zuro · ${name}',
			'reports.zuro.focusAll' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${name} का औसत ${n} उत्तर पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।', other: '${name} का औसत ${n} उत्तरों पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।', ), 
			'reports.zuro.focusIn' => ({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(n, one: '${className} में ${name} का औसत ${n} उत्तर पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।', other: '${className} में ${name} का औसत ${n} उत्तरों पर ${pct} है। Zuro इस पर एक छोटा अभ्यास सेट बना सकता है, आसान सवाल पहले।', ), 
			'reports.zuro.weakAll' => ({required Object name, required Object pct}) => 'आपकी सभी कक्षाओं में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।',
			'reports.zuro.weakAllIn' => ({required Object name, required Object pct, required Object className}) => 'आपकी सभी कक्षाओं में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर (${className})। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।',
			'reports.zuro.weakIn' => ({required Object className, required Object name, required Object pct}) => '${className} में ${name} सबसे कमज़ोर अध्याय है, ${pct} पर। अगले टेस्ट से पहले Zuro इस पर एक छोटा अभ्यास सेट बना सकता है।',
			'reports.zuro.none' => 'अभी कोई अध्याय अलग से नहीं दिखता। जब और उत्तर जाँचे जाएँगे, तब दोबारा देखने लायक अध्याय यहाँ दिखेगा।',
			'reports.zuro.studentRead' => ({required Object name}) => '${name} पर Zuro की राय',
			'reports.zuro.studentBody' => ({required Object name}) => '${name} पर Zuro की राय यहाँ आएगी: क्या अच्छा चल रहा है, किस अध्याय पर काम करना है, और उसके हिसाब से एक अभ्यास सेट।',
			'teacherProfile.account.title' => 'साइन इन और डिवाइस',
			'teacherProfile.account.signedIn' => 'साइन इन खाता',
			'teacherProfile.account.password' => 'पासवर्ड',
			'teacherProfile.account.passwordHelp' => ({required Object email}) => 'ईमेल से सेट करें या बदलें। हम ${email} पर एक लिंक भेजते हैं।',
			'teacherProfile.account.passwordButton' => 'मुझे लिंक ईमेल करें',
			'teacherProfile.account.passwordSending' => 'भेजा जा रहा है…',
			'teacherProfile.account.passwordSent' => 'हमने आपको पासवर्ड सेट करने का लिंक ईमेल किया है',
			'teacherProfile.account.passwordError' => 'ईमेल नहीं भेजा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'teacherProfile.account.email' => 'ईमेल पता',
			'teacherProfile.account.emailHelp' => 'इसे बदलने पर नए पते पर पुष्टि भेजी जाती है। तब तक पुराना पता काम करता रहता है।',
			'teacherProfile.account.devices' => 'इन पर साइन इन',
			'teacherProfile.account.thisDevice' => 'यह ब्राउज़र',
			'teacherProfile.account.thisDevicePill' => 'यह डिवाइस',
			'teacherProfile.account.otherDevices' => 'दूसरे डिवाइस अभी सूची में नहीं दिखते।',
			'teacherProfile.account.signOut' => 'साइन आउट',
			'teacherProfile.account.changeEmail' => 'ईमेल बदलें',
			'teacherProfile.billing.title' => 'प्लान और बिलिंग',
			'teacherProfile.billing.sub' => 'छात्रों से कभी शुल्क नहीं लिया जाता और उनके जाँचे हुए काम तक उनकी पहुँच कभी नहीं जाती।',
			'teacherProfile.billing.soonTitle' => 'बिलिंग अभी शुरू नहीं हुई है',
			'teacherProfile.billing.soonBody' => 'अभी कोई शुल्क नहीं लिया जा रहा। जब प्लान शुरू होंगे, यहीं आपका प्लान, नवीनीकरण, इनवॉइस और भुगतान का तरीका दिखेगा।',
			'teacherProfile.billing.points.0' => 'आपका प्लान और उसका नवीनीकरण कब है',
			'teacherProfile.billing.points.1' => 'इस महीने Zuro की कितनी कार्रवाइयाँ हुईं',
			'teacherProfile.billing.points.2' => 'GST डाउनलोड वाले इनवॉइस',
			'teacherProfile.billing.points.3' => 'भुगतान का तरीका',
			'teacherProfile.data.title' => 'आपका डेटा',
			'teacherProfile.data.download' => 'मेरा डेटा डाउनलोड करें',
			'teacherProfile.data.downloadHelp' => 'आपकी प्रोफ़ाइल, सेटिंग्स, कक्षाएँ, असाइनमेंट और सवाल, एक ही फ़ाइल में।',
			'teacherProfile.data.downloadButton' => 'डाउनलोड',
			'teacherProfile.data.downloading' => 'तैयार हो रहा है…',
			'teacherProfile.data.downloaded' => 'डाउनलोड हो गया',
			'teacherProfile.data.downloadError' => 'आपका डेटा डाउनलोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'teacherProfile.data.delete' => 'मेरा खाता हटाएँ',
			'teacherProfile.data.deleteHelp' => 'खाता हटाना अभी ऐप में उपलब्ध नहीं है।',
			'teacherProfile.notify.title' => 'सूचनाएँ',
			'teacherProfile.notify.sub' => 'चुनें कि हर सूचना आप तक कहाँ पहुँचे। खाते और सुरक्षा के ईमेल हमेशा आते हैं, ताकि साइन इन अलर्ट या रसीद न छूटे।',
			'teacherProfile.notify.colWhat' => 'क्या',
			'teacherProfile.notify.colApp' => 'Tarklo में',
			'teacherProfile.notify.colEmail' => 'ईमेल',
			'teacherProfile.notify.required' => 'ज़रूरी',
			'teacherProfile.notify.inApp' => ({required Object what}) => '${what}, Tarklo में',
			'teacherProfile.notify.byEmail' => ({required Object what}) => '${what}, ईमेल से',
			'teacherProfile.notify.groups.classes' => 'कक्षाएँ',
			'teacherProfile.notify.groups.marking' => 'जाँच',
			'teacherProfile.notify.groups.doubts' => 'सवाल',
			'teacherProfile.notify.groups.summaries' => 'सारांश',
			'teacherProfile.notify.groups.alwaysOn' => 'हमेशा चालू',
			'teacherProfile.notify.events.homeworkHandedIn.title' => 'होमवर्क जमा हुआ',
			'teacherProfile.notify.events.homeworkHandedIn.detail' => 'जब छात्र जमा करते हैं, हर असाइनमेंट के हिसाब से इकट्ठा',
			'teacherProfile.notify.events.studentsJoined.title' => 'छात्र कक्षा से जुड़े',
			'teacherProfile.notify.events.studentsJoined.detail' => 'दिन में एक बार, अगर कोई कोड से जुड़ा हो',
			'teacherProfile.notify.events.classComments.title' => 'कक्षा की पोस्ट पर टिप्पणियाँ',
			'teacherProfile.notify.events.classComments.detail' => '',
			'teacherProfile.notify.events.zuroDraftedMarks.title' => 'Zuro ने अंकों का ड्राफ़्ट बनाया',
			'teacherProfile.notify.events.zuroDraftedMarks.detail' => 'लिखित उत्तर आपकी समीक्षा के लिए तैयार',
			'teacherProfile.notify.events.extensionRequests.title' => 'और समय माँगा',
			'teacherProfile.notify.events.extensionRequests.detail' => 'किसी छात्र ने समय बढ़ाने को कहा',
			'teacherProfile.notify.events.markQuestions.title' => 'अंक के बारे में पूछा',
			'teacherProfile.notify.events.markQuestions.detail' => 'किसी छात्र ने किसी अंक पर सवाल उठाया',
			'teacherProfile.notify.events.doubtsDigest.title' => 'सवालों का सारांश',
			'teacherProfile.notify.events.doubtsDigest.detail' => 'Zuro के बाँटे हुए खुले सवाल, दिन में एक बार',
			'teacherProfile.notify.events.urgentDoubts.title' => 'ज़रूरी सवाल',
			'teacherProfile.notify.events.urgentDoubts.detail' => 'टेस्ट से पहले कई छात्र अटके हैं',
			'teacherProfile.notify.events.weeklySummary.title' => 'साप्ताहिक सारांश',
			'teacherProfile.notify.events.weeklySummary.detail' => 'कितना समय बचा, और कक्षाएँ कहाँ अटकी हैं',
			'teacherProfile.notify.events.productNews.title' => 'प्रोडक्ट की खबरें',
			'teacherProfile.notify.events.productNews.detail' => 'नई सुविधाएँ। महीने में दो बार से ज़्यादा नहीं',
			'teacherProfile.notify.events.account.title' => 'खाता और सुरक्षा',
			'teacherProfile.notify.events.account.detail' => 'साइन इन अलर्ट, पासवर्ड और ईमेल में बदलाव',
			'teacherProfile.notify.events.billing.title' => 'बिलिंग',
			'teacherProfile.notify.events.billing.detail' => 'रसीदें, असफल भुगतान, ट्रायल का अंत',
			'teacherProfile.notify.digestBefore' => 'सवालों का सारांश भेजें',
			'teacherProfile.notify.digestLabel' => 'सारांश का समय',
			'teacherProfile.notify.weeklyBefore' => 'साप्ताहिक सारांश',
			'teacherProfile.notify.weeklyLabel' => 'साप्ताहिक सारांश का दिन',
			'teacherProfile.notify.weekly.sunday' => 'रविवार, शाम 6 बजे',
			'teacherProfile.notify.weekly.saturday' => 'शनिवार, शाम 6 बजे',
			'teacherProfile.notify.weekly.monday' => 'सोमवार, सुबह 7 बजे',
			'teacherProfile.notify.quiet' => 'शांत घंटे',
			'teacherProfile.notify.quietHelp' => ({required Object from, required Object to}) => '${from} से ${to} के बीच कोई सूचना या ईमेल नहीं।',
			'teacherProfile.page.title' => 'प्रोफ़ाइल और सेटिंग्स',
			'teacherProfile.page.sub' => 'आपके विवरण, Zuro आपके लिए कैसे काम करता है, हम आपको क्या ईमेल करते हैं, और आपका प्लान।',
			'teacherProfile.page.loading' => 'आपकी सेटिंग्स लोड हो रही हैं…',
			'teacherProfile.page.loadError' => 'सेटिंग्स लोड नहीं हो सकीं। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'teacherProfile.page.saveError' => 'यह सेव नहीं हो सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।',
			'teacherProfile.page.navLabel' => 'सेटिंग्स के हिस्से',
			'teacherProfile.page.soon' => 'जल्द',
			'teacherProfile.page.sections.profile' => 'प्रोफ़ाइल',
			'teacherProfile.page.sections.teaching' => 'पढ़ाना',
			'teacherProfile.page.sections.zuro' => 'Zuro',
			'teacherProfile.page.sections.notify' => 'सूचनाएँ',
			'teacherProfile.page.sections.billing' => 'प्लान और बिलिंग',
			'teacherProfile.page.sections.school' => 'स्कूल',
			'teacherProfile.page.sections.account' => 'साइन इन और डिवाइस',
			'teacherProfile.page.sections.data' => 'आपका डेटा',
			'teacherProfile.profile.teacher' => 'शिक्षक',
			'teacherProfile.profile.signedInAs' => ({required Object email}) => '${email} से साइन इन',
			'teacherProfile.profile.changePhoto' => 'फ़ोटो बदलें',
			'teacherProfile.profile.photoSoon' => 'फ़ोटो अभी उपलब्ध नहीं हैं',
			'teacherProfile.profile.displayName' => 'छात्रों को दिखने वाला नाम',
			'teacherProfile.profile.displayNameHelp' => 'कक्षा की पोस्ट और जवाबों में दिखता है। नीचे से चुनें या अपना लिखें।',
			'teacherProfile.profile.firstName' => 'पहला नाम',
			'teacherProfile.profile.lastName' => 'उपनाम',
			'teacherProfile.profile.phone' => 'फ़ोन',
			'teacherProfile.profile.email' => 'ईमेल',
			'teacherProfile.profile.emailHelp' => 'इसे बदलने के लिए साइन इन और डिवाइस देखें।',
			'teacherProfile.profile.language' => 'Tarklo की भाषा',
			'teacherProfile.profile.languageHelp' => 'बटन, मेनू और Pilo जो कहता है। Hinglish चुनने पर ऐप अंग्रेज़ी में रहता है।',
			'teacherProfile.profile.languageHinglish' => 'Hinglish',
			'teacherProfile.profile.bio' => 'छात्रों और अभिभावकों के लिए एक पंक्ति',
			'teacherProfile.profile.bioHint' => 'भौतिकी, कक्षा 9 और 10। अपने सवाल Pilo से पूछें; मैं अगली सुबह तक जवाब देता/देती हूँ।',
			'teacherProfile.profile.firstNameRequired' => 'अपना पहला नाम डालें।',
			'teacherProfile.profile.tooLong' => ({required Object max}) => '${max} अक्षरों से कम रखें।',
			'teacherProfile.profile.phoneChars' => 'सिर्फ़ अंक डालें; चाहें तो + और देश कोड भी।',
			'teacherProfile.profile.phoneLength' => 'यह नंबर सही नहीं लगता। जाँचकर फिर से कोशिश करें।',
			'teacherProfile.profile.suggest.full' => ({required Object first, required Object last}) => '${first} ${last}',
			'teacherProfile.profile.suggest.first' => ({required Object first}) => '${first}',
			'teacherProfile.profile.suggest.ms' => ({required Object last}) => '${last} मैम',
			'teacherProfile.profile.suggest.mr' => ({required Object last}) => '${last} सर',
			'teacherProfile.profile.suggest.maam' => ({required Object first}) => '${first} मैम',
			'teacherProfile.profile.suggest.sir' => ({required Object first}) => '${first} सर',
			'teacherProfile.school.title' => 'स्कूल',
			'teacherProfile.school.sub' => 'साझा बैंक और समय-सारणी आपके स्कूल से आती हैं। आपकी अपनी कक्षाएँ और बैंक आपके ही रहते हैं।',
			'teacherProfile.school.soonTitle' => 'स्कूल अभी जुड़े नहीं हैं',
			'teacherProfile.school.soonBody' => 'जब आपका स्कूल Tarklo से जुड़ेगा, वह यहाँ दिखेगा, साथ में वे बैंक और समय-सारणी जो वह आपसे साझा करता है। आपकी अपनी कक्षाएँ और बैंक हमेशा आपके ही रहते हैं।',
			'teacherProfile.teaching.title' => 'पढ़ाना',
			'teacherProfile.teaching.sub' => 'Zuro इसका इस्तेमाल प्रश्न चुनने, प्रश्न-पत्र बनाने और आपकी जाँच से मेल बिठाने में करता है।',
			'teacherProfile.teaching.subjects' => 'विषय',
			'teacherProfile.teaching.noSubjects' => 'अभी कोई विषय नहीं',
			'teacherProfile.teaching.addSubject' => 'विषय जोड़ें',
			'teacherProfile.teaching.removeSubject' => ({required Object subject}) => '${subject} हटाएँ',
			'teacherProfile.teaching.addTitle' => 'एक विषय जोड़ें',
			'teacherProfile.teaching.addBody' => 'Zuro इसका इस्तेमाल बैंक और प्रश्न-पत्र सुझाने में करता है।',
			'teacherProfile.teaching.addHint' => 'जैसे: रसायन (कक्षा 10)',
			'teacherProfile.teaching.add' => 'जोड़ें',
			'teacherProfile.teaching.cancel' => 'रद्द करें',
			'teacherProfile.teaching.board' => 'बोर्ड',
			'teacherProfile.teaching.boardOther' => 'राज्य बोर्ड, अन्य',
			'teacherProfile.teaching.paperFormat' => 'आम तौर पर प्रश्न-पत्र का रूप',
			'teacherProfile.teaching.formatSections' => 'खंड A, B, C (बोर्ड जैसा)',
			'teacherProfile.teaching.formatList' => 'प्रश्नों की एक सूची',
			'teacherProfile.teaching.roundMarks' => 'अंक राउंड करें',
			'teacherProfile.teaching.roundWhole' => 'पूरे अंक',
			'teacherProfile.teaching.roundHalf' => 'आधे अंक',
			'teacherProfile.teaching.lateWork' => 'देर से जमा काम',
			'teacherProfile.teaching.lateSeven' => '7 दिन तक लें, देर से जमा चिह्नित करके',
			'teacherProfile.teaching.lateUntil' => 'मेरे बंद करने तक लें',
			'teacherProfile.teaching.lateNone' => 'न लें',
			'teacherProfile.zuro.title' => 'Zuro',
			'teacherProfile.zuro.introTitle' => 'Zuro ड्राफ़्ट बनाता है; फ़ैसला आपका।',
			'teacherProfile.zuro.introBody' => 'जब तक आप न भेजें, कुछ भी छात्रों तक नहीं पहुँचता। ये सेटिंग्स तय करती हैं कि Zuro कैसे बोलता है और आपके लिए क्या तैयार रखता है।',
			'teacherProfile.zuro.language' => 'Zuro की भाषा',
			'teacherProfile.zuro.languageHelp' => 'जवाब और आवाज़ के लिए। आप फिर भी किसी भी भाषा में बोल सकते हैं।',
			'teacherProfile.zuro.langEn' => 'अंग्रेज़ी',
			'teacherProfile.zuro.langHinglish' => 'Hinglish',
			'teacherProfile.zuro.langHi' => 'हिन्दी',
			'teacherProfile.zuro.readBack' => 'हर बदलाव से पहले दोहराकर बताना',
			'teacherProfile.zuro.readBackHelp' => 'Zuro बताता है कि वह क्या बनाएगा, भेजेगा या जाँचेगा, और आपकी हाँ का इंतज़ार करता है। हमेशा चालू।',
			'teacherProfile.zuro.draftMarks' => 'लिखित उत्तर आते ही अंकों का ड्राफ़्ट बनाना',
			'teacherProfile.zuro.draftMarksHelp' => 'कक्षाओं में आपकी समीक्षा के लिए तैयार। आपके जारी करने तक छात्र कुछ नहीं देखते।',
			'teacherProfile.zuro.groupDoubts' => 'छात्रों के सवालों को विषयों में बाँटना',
			'teacherProfile.zuro.groupDoubtsHelp' => 'सवाल में दिखता है कि छात्र कहाँ अटकते हैं, और दोबारा पढ़ाने का सुझाव।',
			'teacherProfile.zuro.readDocs' => 'Zuro को मेरे अपलोड किए दस्तावेज़ पढ़ने दें',
			'teacherProfile.zuro.readDocsHelp' => 'आपका पाठ्यक्रम, नोट्स और NCERT के अध्याय, ताकि जवाब में पृष्ठ का हवाला हो।',
			'teacherProfile.zuro.voiceSpeed' => 'Zuro की आवाज़ की गति',
			'teacherProfile.zuro.voiceSpeedHelp' => 'Zuro से बात करने के लिए',
			'teacherProfile.zuro.slower' => 'धीमी',
			'teacherProfile.zuro.normal' => 'सामान्य',
			'teacherProfile.zuro.faster' => 'तेज़',
			_ => null,
		};
	}
}
