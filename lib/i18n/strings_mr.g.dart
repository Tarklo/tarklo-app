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
class TranslationsMr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsMr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.mr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <mr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsMr _root = this; // ignore: unused_field

	@override 
	TranslationsMr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$assignments$mr assignments = _Translations$assignments$mr._(_root);
	@override late final _Translations$auth$mr auth = _Translations$auth$mr._(_root);
	@override late final _Translations$banks$mr banks = _Translations$banks$mr._(_root);
	@override late final _Translations$classes$mr classes = _Translations$classes$mr._(_root);
	@override late final _Translations$doubts$mr doubts = _Translations$doubts$mr._(_root);
	@override late final _Translations$home$mr home = _Translations$home$mr._(_root);
	@override late final _Translations$landing$mr landing = _Translations$landing$mr._(_root);
	@override late final _Translations$papers$mr papers = _Translations$papers$mr._(_root);
	@override late final _Translations$reports$mr reports = _Translations$reports$mr._(_root);
	@override late final _Translations$teacherProfile$mr teacherProfile = _Translations$teacherProfile$mr._(_root);
}

// Path: assignments
class _Translations$assignments$mr extends Translations$assignments$en {
	_Translations$assignments$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$assigned$mr assigned = _Translations$assignments$assigned$mr._(_root);
	@override late final _Translations$assignments$basket$mr basket = _Translations$assignments$basket$mr._(_root);
	@override late final _Translations$assignments$classStep$mr classStep = _Translations$assignments$classStep$mr._(_root);
	@override late final _Translations$assignments$counts$mr counts = _Translations$assignments$counts$mr._(_root);
	@override late final _Translations$assignments$due$mr due = _Translations$assignments$due$mr._(_root);
	@override late final _Translations$assignments$errors$mr errors = _Translations$assignments$errors$mr._(_root);
	@override late final _Translations$assignments$footer$mr footer = _Translations$assignments$footer$mr._(_root);
	@override late final _Translations$assignments$kinds$mr kinds = _Translations$assignments$kinds$mr._(_root);
	@override late final _Translations$assignments$labels$mr labels = _Translations$assignments$labels$mr._(_root);
	@override late final _Translations$assignments$options$mr options = _Translations$assignments$options$mr._(_root);
	@override late final _Translations$assignments$page$mr page = _Translations$assignments$page$mr._(_root);
	@override late final _Translations$assignments$pick$mr pick = _Translations$assignments$pick$mr._(_root);
	@override late final _Translations$assignments$preview$mr preview = _Translations$assignments$preview$mr._(_root);
	@override late final _Translations$assignments$questions$mr questions = _Translations$assignments$questions$mr._(_root);
	@override late final _Translations$assignments$review$mr review = _Translations$assignments$review$mr._(_root);
	@override late final _Translations$assignments$settings$mr settings = _Translations$assignments$settings$mr._(_root);
	@override late final _Translations$assignments$sources$mr sources = _Translations$assignments$sources$mr._(_root);
	@override late final _Translations$assignments$steps$mr steps = _Translations$assignments$steps$mr._(_root);
	@override late final _Translations$assignments$summary$mr summary = _Translations$assignments$summary$mr._(_root);
	@override late final _Translations$assignments$zuro$mr zuro = _Translations$assignments$zuro$mr._(_root);
}

// Path: auth
class _Translations$auth$mr extends Translations$auth$en {
	_Translations$auth$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$auth$a11y$mr a11y = _Translations$auth$a11y$mr._(_root);
	@override late final _Translations$auth$errors$mr errors = _Translations$auth$errors$mr._(_root);
	@override late final _Translations$auth$forgot$mr forgot = _Translations$auth$forgot$mr._(_root);
	@override late final _Translations$auth$form$mr form = _Translations$auth$form$mr._(_root);
	@override late final _Translations$auth$hero$mr hero = _Translations$auth$hero$mr._(_root);
	@override late final _Translations$auth$legal$mr legal = _Translations$auth$legal$mr._(_root);
	@override late final _Translations$auth$toast$mr toast = _Translations$auth$toast$mr._(_root);
	@override late final _Translations$auth$verifyEmail$mr verifyEmail = _Translations$auth$verifyEmail$mr._(_root);
}

// Path: banks
class _Translations$banks$mr extends Translations$banks$en {
	_Translations$banks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$bankForm$mr bankForm = _Translations$banks$bankForm$mr._(_root);
	@override late final _Translations$banks$bulk$mr bulk = _Translations$banks$bulk$mr._(_root);
	@override late final _Translations$banks$card$mr card = _Translations$banks$card$mr._(_root);
	@override late final _Translations$banks$cardMenu$mr cardMenu = _Translations$banks$cardMenu$mr._(_root);
	@override late final _Translations$banks$common$mr common = _Translations$banks$common$mr._(_root);
	@override late final _Translations$banks$detail$mr detail = _Translations$banks$detail$mr._(_root);
	@override late final _Translations$banks$editor$mr editor = _Translations$banks$editor$mr._(_root);
	@override late final _Translations$banks$errors$mr errors = _Translations$banks$errors$mr._(_root);
	@override late final _Translations$banks$labels$mr labels = _Translations$banks$labels$mr._(_root);
	@override late final _Translations$banks$list$mr list = _Translations$banks$list$mr._(_root);
	@override late final _Translations$banks$more$mr more = _Translations$banks$more$mr._(_root);
	@override late final _Translations$banks$moreHow$mr moreHow = _Translations$banks$moreHow$mr._(_root);
	@override late final _Translations$banks$page$mr page = _Translations$banks$page$mr._(_root);
	@override late final _Translations$banks$scoring$mr scoring = _Translations$banks$scoring$mr._(_root);
	@override late final _Translations$banks$stats$mr stats = _Translations$banks$stats$mr._(_root);
	@override late final _Translations$banks$tags$mr tags = _Translations$banks$tags$mr._(_root);
	@override late final _Translations$banks$toasts$mr toasts = _Translations$banks$toasts$mr._(_root);
	@override late final _Translations$banks$types$mr types = _Translations$banks$types$mr._(_root);
	@override late final _Translations$banks$zuro$mr zuro = _Translations$banks$zuro$mr._(_root);
}

// Path: classes
class _Translations$classes$mr extends Translations$classes$en {
	_Translations$classes$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$mr assignment = _Translations$classes$assignment$mr._(_root);
	@override late final _Translations$classes$assignments$mr assignments = _Translations$classes$assignments$mr._(_root);
	@override late final _Translations$classes$attendance$mr attendance = _Translations$classes$attendance$mr._(_root);
	@override late final _Translations$classes$cards$mr cards = _Translations$classes$cards$mr._(_root);
	@override late final _Translations$classes$common$mr common = _Translations$classes$common$mr._(_root);
	@override late final _Translations$classes$counts$mr counts = _Translations$classes$counts$mr._(_root);
	@override late final _Translations$classes$csv$mr csv = _Translations$classes$csv$mr._(_root);
	@override late final _Translations$classes$errors$mr errors = _Translations$classes$errors$mr._(_root);
	@override late final _Translations$classes$form$mr form = _Translations$classes$form$mr._(_root);
	@override late final _Translations$classes$format$mr format = _Translations$classes$format$mr._(_root);
	@override late final _Translations$classes$header$mr header = _Translations$classes$header$mr._(_root);
	@override late final _Translations$classes$invite$mr invite = _Translations$classes$invite$mr._(_root);
	@override late final _Translations$classes$labels$mr labels = _Translations$classes$labels$mr._(_root);
	@override late final _Translations$classes$marking$mr marking = _Translations$classes$marking$mr._(_root);
	@override late final _Translations$classes$marks$mr marks = _Translations$classes$marks$mr._(_root);
	@override late final _Translations$classes$materials$mr materials = _Translations$classes$materials$mr._(_root);
	@override late final _Translations$classes$page$mr page = _Translations$classes$page$mr._(_root);
	@override late final _Translations$classes$post$mr post = _Translations$classes$post$mr._(_root);
	@override late final _Translations$classes$stream$mr stream = _Translations$classes$stream$mr._(_root);
	@override late final _Translations$classes$students$mr students = _Translations$classes$students$mr._(_root);
	@override late final _Translations$classes$typeMix$mr typeMix = _Translations$classes$typeMix$mr._(_root);
	@override late final _Translations$classes$zuro$mr zuro = _Translations$classes$zuro$mr._(_root);
}

// Path: doubts
class _Translations$doubts$mr extends Translations$doubts$en {
	_Translations$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$common$mr common = _Translations$doubts$common$mr._(_root);
	@override late final _Translations$doubts$detail$mr detail = _Translations$doubts$detail$mr._(_root);
	@override late final _Translations$doubts$errors$mr errors = _Translations$doubts$errors$mr._(_root);
	@override late final _Translations$doubts$format$mr format = _Translations$doubts$format$mr._(_root);
	@override late final _Translations$doubts$groups$mr groups = _Translations$doubts$groups$mr._(_root);
	@override late final _Translations$doubts$inbox$mr inbox = _Translations$doubts$inbox$mr._(_root);
	@override late final _Translations$doubts$labels$mr labels = _Translations$doubts$labels$mr._(_root);
	@override late final _Translations$doubts$page$mr page = _Translations$doubts$page$mr._(_root);
	@override late final _Translations$doubts$replyAll$mr replyAll = _Translations$doubts$replyAll$mr._(_root);
	@override late final _Translations$doubts$stats$mr stats = _Translations$doubts$stats$mr._(_root);
	@override late final _Translations$doubts$summary$mr summary = _Translations$doubts$summary$mr._(_root);
	@override late final _Translations$doubts$toasts$mr toasts = _Translations$doubts$toasts$mr._(_root);
}

// Path: home
class _Translations$home$mr extends Translations$home$en {
	_Translations$home$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$doubts$mr doubts = _Translations$home$doubts$mr._(_root);
	@override late final _Translations$home$firstClass$mr firstClass = _Translations$home$firstClass$mr._(_root);
	@override late final _Translations$home$format$mr format = _Translations$home$format$mr._(_root);
	@override late final _Translations$home$givenBack$mr givenBack = _Translations$home$givenBack$mr._(_root);
	@override late final _Translations$home$greeting$mr greeting = _Translations$home$greeting$mr._(_root);
	@override late final _Translations$home$nextUp$mr nextUp = _Translations$home$nextUp$mr._(_root);
	@override late final _Translations$home$page$mr page = _Translations$home$page$mr._(_root);
	@override late final _Translations$home$progress$mr progress = _Translations$home$progress$mr._(_root);
	@override late final _Translations$home$tomorrow$mr tomorrow = _Translations$home$tomorrow$mr._(_root);
	@override late final _Translations$home$zuro$mr zuro = _Translations$home$zuro$mr._(_root);
}

// Path: landing
class _Translations$landing$mr extends Translations$landing$en {
	_Translations$landing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$ais$mr ais = _Translations$landing$ais$mr._(_root);
	@override late final _Translations$landing$closing$mr closing = _Translations$landing$closing$mr._(_root);
	@override late final _Translations$landing$features$mr features = _Translations$landing$features$mr._(_root);
	@override late final _Translations$landing$footer$mr footer = _Translations$landing$footer$mr._(_root);
	@override late final _Translations$landing$hero$mr hero = _Translations$landing$hero$mr._(_root);
	@override late final _Translations$landing$how$mr how = _Translations$landing$how$mr._(_root);
	@override late final _Translations$landing$marquee$mr marquee = _Translations$landing$marquee$mr._(_root);
	@override late final _Translations$landing$nav$mr nav = _Translations$landing$nav$mr._(_root);
	@override late final _Translations$landing$students$mr students = _Translations$landing$students$mr._(_root);
}

// Path: papers
class _Translations$papers$mr extends Translations$papers$en {
	_Translations$papers$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$common$mr common = _Translations$papers$common$mr._(_root);
	@override late final _Translations$papers$counts$mr counts = _Translations$papers$counts$mr._(_root);
	@override late final _Translations$papers$detail$mr detail = _Translations$papers$detail$mr._(_root);
	@override late final _Translations$papers$drawer$mr drawer = _Translations$papers$drawer$mr._(_root);
	@override late final _Translations$papers$errors$mr errors = _Translations$papers$errors$mr._(_root);
	@override late final _Translations$papers$form$mr form = _Translations$papers$form$mr._(_root);
	@override late final _Translations$papers$labels$mr labels = _Translations$papers$labels$mr._(_root);
	@override late final _Translations$papers$list$mr list = _Translations$papers$list$mr._(_root);
	@override late final _Translations$papers$meter$mr meter = _Translations$papers$meter$mr._(_root);
	@override late final _Translations$papers$page$mr page = _Translations$papers$page$mr._(_root);
	@override late final _Translations$papers$preview$mr preview = _Translations$papers$preview$mr._(_root);
	@override late final _Translations$papers$sections$mr sections = _Translations$papers$sections$mr._(_root);
	@override late final _Translations$papers$time$mr time = _Translations$papers$time$mr._(_root);
	@override late final _Translations$papers$zuro$mr zuro = _Translations$papers$zuro$mr._(_root);
}

// Path: reports
class _Translations$reports$mr extends Translations$reports$en {
	_Translations$reports$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$assignments$mr assignments = _Translations$reports$assignments$mr._(_root);
	@override late final _Translations$reports$chapters$mr chapters = _Translations$reports$chapters$mr._(_root);
	@override late final _Translations$reports$csv$mr csv = _Translations$reports$csv$mr._(_root);
	@override late final _Translations$reports$empty$mr empty = _Translations$reports$empty$mr._(_root);
	@override late final _Translations$reports$errors$mr errors = _Translations$reports$errors$mr._(_root);
	@override late final _Translations$reports$export$mr export = _Translations$reports$export$mr._(_root);
	@override late final _Translations$reports$filters$mr filters = _Translations$reports$filters$mr._(_root);
	@override late final _Translations$reports$format$mr format = _Translations$reports$format$mr._(_root);
	@override late final _Translations$reports$header$mr header = _Translations$reports$header$mr._(_root);
	@override late final _Translations$reports$kpi$mr kpi = _Translations$reports$kpi$mr._(_root);
	@override late final _Translations$reports$labels$mr labels = _Translations$reports$labels$mr._(_root);
	@override late final _Translations$reports$lost$mr lost = _Translations$reports$lost$mr._(_root);
	@override late final _Translations$reports$page$mr page = _Translations$reports$page$mr._(_root);
	@override late final _Translations$reports$period$mr period = _Translations$reports$period$mr._(_root);
	@override late final _Translations$reports$picker$mr picker = _Translations$reports$picker$mr._(_root);
	@override late final _Translations$reports$spread$mr spread = _Translations$reports$spread$mr._(_root);
	@override late final _Translations$reports$student$mr student = _Translations$reports$student$mr._(_root);
	@override late final _Translations$reports$watchlist$mr watchlist = _Translations$reports$watchlist$mr._(_root);
	@override late final _Translations$reports$weekly$mr weekly = _Translations$reports$weekly$mr._(_root);
	@override late final _Translations$reports$work$mr work = _Translations$reports$work$mr._(_root);
	@override late final _Translations$reports$zuro$mr zuro = _Translations$reports$zuro$mr._(_root);
}

// Path: teacherProfile
class _Translations$teacherProfile$mr extends Translations$teacherProfile$en {
	_Translations$teacherProfile$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$account$mr account = _Translations$teacherProfile$account$mr._(_root);
	@override late final _Translations$teacherProfile$billing$mr billing = _Translations$teacherProfile$billing$mr._(_root);
	@override late final _Translations$teacherProfile$data$mr data = _Translations$teacherProfile$data$mr._(_root);
	@override late final _Translations$teacherProfile$notify$mr notify = _Translations$teacherProfile$notify$mr._(_root);
	@override late final _Translations$teacherProfile$page$mr page = _Translations$teacherProfile$page$mr._(_root);
	@override late final _Translations$teacherProfile$profile$mr profile = _Translations$teacherProfile$profile$mr._(_root);
	@override late final _Translations$teacherProfile$school$mr school = _Translations$teacherProfile$school$mr._(_root);
	@override late final _Translations$teacherProfile$teaching$mr teaching = _Translations$teacherProfile$teaching$mr._(_root);
	@override late final _Translations$teacherProfile$zuro$mr zuro = _Translations$teacherProfile$zuro$mr._(_root);
}

// Path: assignments.assigned
class _Translations$assignments$assigned$mr extends Translations$assignments$assigned$en {
	_Translations$assignments$assigned$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} ला असाइन केले';
	@override String body({required Object students, required Object title}) => '${students} आता ${title} पाहू शकतात. जमा केलेले काम वर्ग → असाइनमेंट मध्ये दिसेल.';
	@override String bodyDue({required Object students, required Object title, required Object due}) => '${students} आता ${title} पाहू शकतात. अंतिम तारीख ${due} आहे, आणि जमा केलेले काम वर्ग → असाइनमेंट मध्ये दिसेल.';
	@override String get open => 'वर्गांमध्ये उघडा';
	@override String get alsoSave => 'प्रश्नपत्रिका म्हणूनही जतन करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get savedToPapers => 'प्रश्नपत्रिकेत जतन केले';
	@override String get savedToast => 'प्रश्नपत्रिकेत जतन केले, म्हणजे तुम्ही ते प्रिंट करू शकता किंवा पुन्हा वापरू शकता';
	@override String get setAnother => 'आणखी एक बनवा';
	@override String openClass({required Object name}) => '${name} उघडा';
	@override String get done => 'झाले';
}

// Path: assignments.basket
class _Translations$assignments$basket$mr extends Translations$assignments$basket$en {
	_Translations$assignments$basket$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'या असाइनमेंटमध्ये';
	@override String get empty => 'तुम्ही निवडलेले प्रश्न इथे दिसतील.';
	@override String get drag => 'क्रम बदलण्यासाठी ओढा';
	@override String remove({required Object n}) => 'प्रश्न ${n} काढा';
	@override String up({required Object n}) => 'प्रश्न ${n} वर हलवा';
	@override String down({required Object n}) => 'प्रश्न ${n} खाली हलवा';
	@override String marksFor({required Object n}) => 'प्रश्न ${n} चे गुण';
	@override String less({required Object n}) => 'प्रश्न ${n} साठी एक गुण कमी';
	@override String more({required Object n}) => 'प्रश्न ${n} साठी एक गुण जास्त';
}

// Path: assignments.classStep
class _Translations$assignments$classStep$mr extends Translations$assignments$classStep$en {
	_Translations$assignments$classStep$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'हे कोणासाठी आहे?';
	@override String get lead => 'एक किंवा अनेक वर्ग निवडा. प्रत्येक वर्गाला स्वतंत्र प्रत मिळते, त्यामुळे गुण वेगळे राहतात.';
	@override String get loading => 'तुमचे वर्ग लोड होत आहेत…';
	@override String get emptyTitle => 'अजून वर्ग नाहीत.';
	@override String get emptyBody => 'आधी एक वर्ग तयार करा, मग त्यासाठी काम ठरवा.';
	@override String get goToClasses => 'वर्गांकडे जा';
	@override String get tip => 'वर्गाच्या पानावरून सुरू केले? तो वर्ग आधीच निवडलेला आहे.';
	@override String get nothingDue => 'अजून काहीही जमा करायचे नाही';
	@override String nextDue({required Object title}) => 'पुढे जमा करायचे: ${title}';
}

// Path: assignments.counts
class _Translations$assignments$counts$mr extends Translations$assignments$counts$en {
	_Translations$assignments$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} विद्यार्थी',
		other: '${value} विद्यार्थी',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} प्रश्न',
		other: '${value} प्रश्न',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} गुण',
		other: '${value} गुण',
	);
	@override String parts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} भाग',
		other: '${value} भाग',
	);
	@override String groups({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} गट',
		other: '${value} गट',
	);
	@override String markUnit({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'गुण',
		other: 'गुण',
	);
}

// Path: assignments.due
class _Translations$assignments$due$mr extends Translations$assignments$due$en {
	_Translations$assignments$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get label => 'अंतिम तारीख';
	@override String get pickDate => 'तारीख निवडा';
	@override String get pickDateSemantic => 'अंतिम तारीख निवडा';
	@override String semantic({required Object date, required Object time}) => 'अंतिम तारीख ${date}, ${time}. तारीख बदला';
	@override late final _Translations$assignments$due$presets$mr presets = _Translations$assignments$due$presets$mr._(_root);
	@override late final _Translations$assignments$due$times$mr times = _Translations$assignments$due$times$mr._(_root);
	@override late final _Translations$assignments$due$picker$mr picker = _Translations$assignments$due$picker$mr._(_root);
	@override late final _Translations$assignments$due$latePicker$mr latePicker = _Translations$assignments$due$latePicker$mr._(_root);
}

// Path: assignments.errors
class _Translations$assignments$errors$mr extends Translations$assignments$errors$en {
	_Translations$assignments$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'किमान एक वर्ग निवडा.';
	@override String get questions => 'किमान एक प्रश्न जोडा.';
	@override String get title => 'असाइनमेंटला शीर्षक द्या.';
	@override String get dueMissing => 'अंतिम तारीख निवडा.';
	@override String get duePassed => 'निघून न गेलेली अंतिम तारीख निवडा.';
	@override String get lateBeforeDue => 'उशिरा जमा केलेले काम अंतिम तारखेनंतरपर्यंत स्वीकारावे लागेल.';
	@override late final _Translations$assignments$errors$load$mr load = _Translations$assignments$errors$load$mr._(_root);
	@override String get assign => 'ते असाइन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get draft => 'मसुदा जतन करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get paperSave => 'ते प्रश्नपत्रिकेत जतन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: assignments.footer
class _Translations$assignments$footer$mr extends Translations$assignments$footer$en {
	_Translations$assignments$footer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get next => 'पुढे जा';
	@override String get back => 'मागे';
	@override String get assign => 'असाइन करा';
	@override String assignTo({required Object name}) => '${name} ला असाइन करा';
	@override String assignToMany({required Object count}) => '${count} वर्गांना असाइन करा';
	@override String get assigning => 'असाइन होत आहे…';
	@override String get assigned => 'असाइन केले';
	@override String get saveDraft => 'मसुदा म्हणून जतन करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get saved => 'जतन केले';
	@override String get noClass => 'अजून वर्ग नाही';
	@override String due({required Object date}) => 'अंतिम तारीख ${date}';
}

// Path: assignments.kinds
class _Translations$assignments$kinds$mr extends Translations$assignments$kinds$en {
	_Translations$assignments$kinds$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
	@override late final _Translations$assignments$kinds$help$mr help = _Translations$assignments$kinds$help$mr._(_root);
}

// Path: assignments.labels
class _Translations$assignments$labels$mr extends Translations$assignments$labels$en {
	_Translations$assignments$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$labels$type$mr type = _Translations$assignments$labels$type$mr._(_root);
	@override late final _Translations$assignments$labels$difficulty$mr difficulty = _Translations$assignments$labels$difficulty$mr._(_root);
}

// Path: assignments.options
class _Translations$assignments$options$mr extends Translations$assignments$options$en {
	_Translations$assignments$options$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get lateTitle => 'उशिरा जमा केलेले काम स्वीकारा';
	@override String get lateHelp => 'वर्गांमध्ये \'उशिरा\' म्हणून नोंदवले जाते; विद्यार्थी तरीही जमा करू शकतात.';
	@override String get lateUntil => 'उशिरा जमा केलेले काम या तारखेपर्यंत स्वीकारा';
	@override String get anyTime => 'कधीही';
	@override String get shuffleTitle => 'प्रत्येक विद्यार्थ्यासाठी प्रश्न आणि पर्याय फेरबदल करा';
	@override String get shuffleHelp => 'शेजारी बसलेल्यांना वेगळा क्रम मिळतो.';
	@override String get piloTitle => 'Pilo ला सूचना देऊ द्या';
	@override String get piloHelp => 'Pilo उत्तर न सांगता दिशा दाखवतो. वापरलेल्या सूचना रिपोर्टमध्ये दिसतात.';
	@override String get answersTitle => 'अंतिम तारखेनंतर उत्तरे दाखवा';
	@override String get answersHelp => 'बंद झाल्यावर विद्यार्थ्यांना बरोबर उत्तरे दिसतात.';
}

// Path: assignments.page
class _Translations$assignments$page$mr extends Translations$assignments$page$en {
	_Translations$assignments$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'नवीन असाइनमेंट';
	@override String get titleSent => 'असाइनमेंट पाठवले';
	@override String get classes => 'वर्ग';
	@override String get backToClasses => 'वर्गांकडे परत';
	@override String get gettingReady => 'सगळे तयार होत आहे…';
	@override String get draftSaved => 'वर्ग → असाइनमेंट मध्ये मसुदा म्हणून जतन केले';
	@override String get draftKept => 'वर्गांकडे परत. तुमचा मसुदा जतन केला आहे.';
	@override String get draftRestored => 'तुम्ही जिथे थांबला होतात तिथून तुमचा मसुदा उघडला.';
}

// Path: assignments.pick
class _Translations$assignments$pick$mr extends Translations$assignments$pick$en {
	_Translations$assignments$pick$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get inGroup => 'तुम्ही निवडलेल्या गटात';
	@override String groupLine({required Object parts, required Object marks}) => 'गट · ${parts} · ${marks}';
}

// Path: assignments.preview
class _Translations$assignments$preview$mr extends Translations$assignments$preview$en {
	_Translations$assignments$preview$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'विद्यार्थ्याला काय दिसेल';
	@override String get notStarted => 'सुरू केलेले नाही';
	@override String get hint => 'अडकलात? Pilo तुम्हाला सूचना देऊ शकतो.';
	@override String questionOf({required Object count}) => '${count} पैकी प्रश्न 1';
	@override String get partA => 'भाग (a)';
	@override String get typeAnswer => 'तुमचे उत्तर टाइप करा';
	@override String get writeAnswer => 'तुमचे उत्तर लिहा';
	@override String get choose => 'निवडा';
}

// Path: assignments.questions
class _Translations$assignments$questions$mr extends Translations$assignments$questions$en {
	_Translations$assignments$questions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कोणते प्रश्न?';
	@override String get lead => 'तुम्ही बनवलेल्या प्रश्नपत्रिकेपासून सुरुवात करा, प्रश्नसंचातून निवडा, किंवा आधीच्या असाइनमेंटमधील प्रश्न पुन्हा वापरा.';
	@override String get search => 'प्रश्न शोधा';
	@override late final _Translations$assignments$questions$tabs$mr tabs = _Translations$assignments$questions$tabs$mr._(_root);
}

// Path: assignments.review
class _Translations$assignments$review$mr extends Translations$assignments$review$en {
	_Translations$assignments$review$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तपासा आणि असाइन करा';
	@override String get lead => 'हेच पाठवले जाईल. काही बदलायचे असल्यास \'बदला\' दाबा.';
	@override String get edit => 'बदला';
	@override String get noDue => 'अंतिम तारीख नाही';
	@override late final _Translations$assignments$review$rows$mr rows = _Translations$assignments$review$rows$mr._(_root);
	@override late final _Translations$assignments$review$editRow$mr editRow = _Translations$assignments$review$editRow$mr._(_root);
}

// Path: assignments.settings
class _Translations$assignments$settings$mr extends Translations$assignments$settings$en {
	_Translations$assignments$settings$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कधी आणि कसे?';
	@override String get lead => 'विद्यार्थी शीर्षक, सूचना आणि अंतिम तारीख पाहतात.';
	@override String get titleLabel => 'शीर्षक';
	@override String get titleHint => 'भिंग सूत्राचा सराव';
	@override String get instructionsLabel => 'सूचना';
	@override String get instructionsHint => 'संख्यात्मक प्रश्नांमध्ये पूर्ण कृती लिहा.';
	@override String get kind => 'प्रकार';
	@override String get marks => 'गुण';
	@override String get marksHelp => 'निवडलेल्या प्रश्नांमधून आपोआप जमा होतात.';
	@override String get options => 'पर्याय';
}

// Path: assignments.sources
class _Translations$assignments$sources$mr extends Translations$assignments$sources$en {
	_Translations$assignments$sources$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$assignments$sources$bank$mr bank = _Translations$assignments$sources$bank$mr._(_root);
	@override late final _Translations$assignments$sources$paper$mr paper = _Translations$assignments$sources$paper$mr._(_root);
	@override late final _Translations$assignments$sources$past$mr past = _Translations$assignments$sources$past$mr._(_root);
}

// Path: assignments.steps
class _Translations$assignments$steps$mr extends Translations$assignments$steps$en {
	_Translations$assignments$steps$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get group => 'टप्पे';
	@override String get classes => 'वर्ग';
	@override String get questions => 'प्रश्न';
	@override String get settings => 'सेटिंग्ज';
	@override String get review => 'आढावा';
	@override String get assigned => 'असाइन केले';
	@override String plain({required Object n, required Object name}) => 'टप्पा ${n}, ${name}';
	@override String done({required Object n, required Object name}) => 'टप्पा ${n}, ${name}, पूर्ण';
	@override String current({required Object n, required Object name}) => 'टप्पा ${n}, ${name}, सध्याचा टप्पा';
}

// Path: assignments.summary
class _Translations$assignments$summary$mr extends Translations$assignments$summary$en {
	_Translations$assignments$summary$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get and => 'आणि';
	@override late final _Translations$assignments$summary$mix$mr mix = _Translations$assignments$summary$mix$mr._(_root);
	@override late final _Translations$assignments$summary$options$mr options = _Translations$assignments$summary$options$mr._(_root);
	@override late final _Translations$assignments$summary$due$mr due = _Translations$assignments$summary$due$mr._(_root);
}

// Path: assignments.zuro
class _Translations$assignments$zuro$mr extends Translations$assignments$zuro$en {
	_Translations$assignments$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro ची तपासणी';
	@override String get body => 'पाठवण्यापूर्वी Zuro हे पूर्ण वाचून पाहू शकतो: किती वेळ लागेल, कोणते हाताने तपासावे लागेल, आणि सोपे-कठीण प्रश्नांचा समतोल योग्य आहे का.';
	@override String get ask => 'Zuro ला तपासायला सांगा';
}

// Path: auth.a11y
class _Translations$auth$a11y$mr extends Translations$auth$a11y$en {
	_Translations$auth$a11y$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get language => 'भाषा';
	@override String get showPassword => 'पासवर्ड दाखवा';
	@override String get hidePassword => 'पासवर्ड लपवा';
	@override String get countryCode => 'देश कोड';
	@override String get codeLabel => '6 अंकी कोड';
}

// Path: auth.errors
class _Translations$auth$errors$mr extends Translations$auth$errors$en {
	_Translations$auth$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get email => 'वैध ईमेल पत्ता टाका.';
	@override String get password => 'किमान 8 अक्षरे वापरा.';
	@override String get passwordSignIn => 'तुमचा पासवर्ड टाका.';
	@override String get name => 'तुमचे नाव टाका.';
	@override String get phone => '10 अंकी फोन नंबर टाका.';
	@override String get code => 'सर्व 6 अंक टाका.';
	@override String get credentials => 'ईमेल आणि पासवर्ड जुळत नाहीत. पुन्हा प्रयत्न करा किंवा पासवर्ड रीसेट करा.';
	@override String get googleAccount => 'हा ईमेल Google ने साइन इन होतो. Google सह सुरू ठेवा निवडा.';
	@override String get emailTaken => 'या ईमेलने आधीच खाते आहे. साइन इन करा.';
	@override String get google => 'Google साइन इन पूर्ण झाले नाही. पुन्हा प्रयत्न करा.';
	@override String get offline => 'Tarklo पर्यंत पोहोचता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get generic => 'काहीतरी चुकले. थोड्या वेळाने पुन्हा प्रयत्न करा.';
	@override String get tooSoon => 'सध्या खूप ईमेल पाठवले गेले आहेत. थोड्या वेळाने पुन्हा प्रयत्न करा.';
	@override String get phoneUnavailable => 'फोनने साइन इन अजून उपलब्ध नाही. सध्या ईमेल किंवा Google वापरा.';
}

// Path: auth.forgot
class _Translations$auth$forgot$mr extends Translations$auth$forgot$en {
	_Translations$auth$forgot$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमचा पासवर्ड रीसेट करा';
	@override String get sub => 'नवीन पासवर्ड सेट करण्यासाठी आम्ही तुम्हाला लिंक ईमेल करू.';
	@override String get sendLink => 'रीसेट लिंक पाठवा';
	@override String get sentSub => 'नवीन पासवर्ड निवडण्यासाठी लिंक उघडा.';
	@override String sentBody({required Object email}) => '${email} वर रीसेट लिंक पाठवली आहे. ती 1 तास चालेल.';
}

// Path: auth.form
class _Translations$auth$form$mr extends Translations$auth$form$en {
	_Translations$auth$form$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'पुन्हा स्वागत आहे';
	@override String get welcomeUp => 'तुमच्या वर्गात सामील व्हा';
	@override String get sub => 'जिथे थांबलात तिथून सुरू करण्यासाठी साइन इन करा.';
	@override String get subUp => 'एका मिनिटात तुमचे खाते तयार करा.';
	@override String get tabSignIn => 'साइन इन';
	@override String get tabCreate => 'खाते तयार करा';
	@override String get google => 'Google सह सुरू ठेवा';
	@override String get or => 'किंवा';
	@override String get name => 'पूर्ण नाव';
	@override String get email => 'ईमेल';
	@override String get password => 'पासवर्ड';
	@override String get forgot => 'पासवर्ड विसरलात?';
	@override String get signIn => 'साइन इन करा';
	@override String get create => 'खाते तयार करा';
	@override String get usePhone => 'फोन नंबरने साइन इन करा';
	@override String get useEmail => 'ईमेलने साइन इन करा';
	@override String get phone => 'फोन नंबर';
	@override String get sendCode => 'कोड पाठवा';
	@override String codeSent({required Object number}) => '${number} वर पाठवलेला 6 अंकी कोड टाका.';
	@override String get verify => 'पडताळा आणि साइन इन करा';
	@override String get resend => 'नवीन कोड पाठवा';
	@override String get back => 'साइन इनकडे परत जा';
	@override String get changeNumber => 'नंबर बदला';
	@override late final _Translations$auth$form$busy$mr busy = _Translations$auth$form$busy$mr._(_root);
	@override String get done => 'तुम्ही आत आहात';
}

// Path: auth.hero
class _Translations$auth$hero$mr extends Translations$auth$hero$en {
	_Translations$auth$hero$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pre => 'शिकवणे म्हणजे फक्त ';
	@override String get mark => 'कागदपत्रे';
	@override String get post => ' नव्हे.';
	@override String get sub => 'शिक्षक आणि विद्यार्थ्यांसाठी एकच वर्ग. कागदपत्रे Tarklo सांभाळेल, तुम्ही शिकवण्यावर लक्ष द्या.';
	@override String get zuroCap => 'शिक्षकांसाठी. तपासणी, मसुदे आणि नियोजनात सोबत.';
	@override String get piloCap => 'विद्यार्थ्यांसाठी. संयमी शिक्षक, एक-एक पाऊल.';
}

// Path: auth.legal
class _Translations$auth$legal$mr extends Translations$auth$legal$en {
	_Translations$auth$legal$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pre => 'पुढे जाऊन तुम्ही आमच्या ';
	@override String get terms => 'अटी';
	@override String get mid => ' आणि ';
	@override String get privacy => 'गोपनीयता धोरणाशी';
	@override String get post => ' सहमत होता.';
}

// Path: auth.toast
class _Translations$auth$toast$mr extends Translations$auth$toast$en {
	_Translations$auth$toast$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get emailResent => 'ईमेल पुन्हा पाठवला';
	@override String get codeResent => 'नवीन कोड पाठवला';
}

// Path: auth.verifyEmail
class _Translations$auth$verifyEmail$mr extends Translations$auth$verifyEmail$en {
	_Translations$auth$verifyEmail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमचा इनबॉक्स पाहा';
	@override String get sub => 'फक्त एक पाऊल बाकी.';
	@override String body({required Object email}) => '${email} वर आम्ही एक लिंक पाठवली आहे. खाते तयार करणे पूर्ण करण्यासाठी ती उघडा.';
	@override String get openGmail => 'Gmail उघडा';
	@override String get verified => 'मी पडताळणी केली, पुढे चला';
	@override String get resend => 'ईमेल पुन्हा पाठवा';
	@override String resendIn({required Object time}) => '${time} नंतर पुन्हा पाठवा';
	@override String get otherEmail => 'दुसरा ईमेल वापरा';
	@override String get waiting => 'तुम्ही लिंक उघडण्याची वाट पाहत आहोत';
	@override String get spam => 'सापडला नाही? स्पॅम किंवा प्रमोशन फोल्डर पाहा.';
}

// Path: banks.bankForm
class _Translations$banks$bankForm$mr extends Translations$banks$bankForm$en {
	_Translations$banks$bankForm$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'नवीन प्रश्नसंच';
	@override String get editTitle => 'संच संपादित करा';
	@override String get newSub => 'एका संचात एका विषयाचे प्रश्न असतात. प्रश्न आता जोडा किंवा नंतर.';
	@override String get editSub => 'याचे नाव, विषय, इयत्ता किंवा टॅग बदला.';
	@override String get name => 'नाव';
	@override String get namePlaceholder => 'विद्युतधारा';
	@override String get nameRequired => 'संचाला एक नाव द्या.';
	@override String get nameTooLong => 'नाव 120 अक्षरांपेक्षा कमी ठेवा.';
	@override String get subject => 'विषय';
	@override String get subjectPlaceholder => 'भौतिकशास्त्र';
	@override String get grade => 'इयत्ता';
	@override String get saveChanges => 'बदल जतन करा';
	@override String get create => 'संच तयार करा';
	@override String get creating => 'तयार करत आहे…';
}

// Path: banks.bulk
class _Translations$banks$bulk$mr extends Translations$banks$bulk$en {
	_Translations$banks$bulk$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get selected => 'निवडले';
	@override String get ariaSelected => 'निवडलेले प्रश्न';
	@override String get move => 'हलवा';
	@override String get clearSelection => 'निवड काढा';
	@override String moveTitle({required Object n}) => '${n} इथे हलवा';
	@override String get noOtherBanks => 'अजून दुसरा संच नाही.';
	@override String get papersFailed => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत.';
	@override String get papersLoading => 'तुमच्या मसुदा प्रश्नपत्रिका लोड होत आहेत…';
	@override String get noPapers => 'अजून एकही मसुदा प्रश्नपत्रिका नाही.';
	@override String get openPapers => 'प्रश्नपत्रिका उघडा';
	@override String addTitle({required Object n}) => '${n} इथे जोडा';
	@override String get back => 'मागे';
}

// Path: banks.card
class _Translations$banks$card$mr extends Translations$banks$card$en {
	_Translations$banks$card$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get isNew => 'नवीन';
	@override String get open => 'प्रश्न उघडा';
	@override String get close => 'प्रश्न बंद करा';
	@override String get select => 'प्रश्न निवडा';
	@override String answer({required Object value}) => 'उत्तर ${value}';
	@override String get markedIdeal => 'आदर्श उत्तराच्या आधारे तपासले जाते';
	@override String markedPoints({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${count} गुणदान मुद्द्याच्या आधारे तपासले जाते',
		other: '${count} गुणदान मुद्द्यांच्या आधारे तपासले जाते',
	);
	@override String words({required Object range}) => '${range} शब्द';
	@override String get accepts => 'स्वीकारले जाते';
	@override String get matrixMatch => 'मॅट्रिक्स मॅच';
	@override String get key => 'उत्तरसूची';
	@override String scored({required Object how}) => 'गुणदान: ${how}';
	@override String orderingNote({required Object how}) => 'विद्यार्थ्यांना क्रम बदलून दाखवला जातो · गुणदान: ${how}';
	@override String get noParts => 'अजून भाग नाहीत. संपादित करा वरून जोडा.';
	@override String get working => 'कृती';
	@override String get workingRequired => 'कृती आवश्यक';
	@override String get workingOptional => 'कृती ऐच्छिक';
	@override String workingMarks({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${what} · ${n} गुण',
		other: '${what} · ${n} गुण',
	);
	@override String get rightAnswer => 'बरोबर उत्तर';
}

// Path: banks.cardMenu
class _Translations$banks$cardMenu$mr extends Translations$banks$cardMenu$en {
	_Translations$banks$cardMenu$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get makeVariants => 'नवे प्रकार तयार करा';
	@override String get split => 'भागांमध्ये विभागा';
	@override String get duplicate => 'प्रत बनवा';
	@override String get convert => 'MCQ मध्ये बदला';
	@override String get moveToBank => 'दुसऱ्या संचात हलवा';
	@override String get more => 'अधिक';
	@override String get noOtherTitle => 'दुसरा संच नाही';
	@override String get noOtherBody => 'प्रश्न हलवण्यासाठी आणखी एक संच तयार करा.';
	@override String get moveTo => 'इथे हलवा';
	@override String get papersFailedTitle => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत';
	@override String get papersFailedBody => 'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get papersLoading => 'तुमच्या मसुदा प्रश्नपत्रिका लोड होत आहेत…';
	@override String get noPapersTitle => 'अजून एकही मसुदा प्रश्नपत्रिका नाही';
	@override String get noPapersBody => 'प्रश्नपत्रिका विभागात एक सुरू करा, मग इथून प्रश्न जोडा.';
	@override String get openPapers => 'प्रश्नपत्रिका उघडा';
	@override String get addToDraft => 'मसुदा प्रश्नपत्रिकेत जोडा';
}

// Path: banks.common
class _Translations$banks$common$mr extends Translations$banks$common$en {
	_Translations$banks$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} गुण',
		other: '${value} गुण',
	);
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
	@override String classGrade({required Object grade}) => 'इयत्ता ${grade}';
	@override String get untitledPaper => 'शीर्षक नसलेली प्रश्नपत्रिका';
	@override String get notSavedYet => 'अजून जतन केलेले नाही';
	@override String get cancel => 'रद्द करा';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get dismiss => 'बंद करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get edit => 'संपादित करा';
	@override String get delete => 'हटवा';
	@override String get addToPaper => 'प्रश्नपत्रिकेत जोडा';
	@override String get listI => 'यादी I';
	@override String get listII => 'यादी II';
}

// Path: banks.detail
class _Translations$banks$detail$mr extends Translations$banks$detail$en {
	_Translations$banks$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String updated({required Object when}) => '${when} अपडेट केले';
	@override String get renameBank => 'संचाचे नाव बदला';
	@override String get editTags => 'टॅग संपादित करा';
	@override String get deleteBank => 'संच हटवा';
	@override String get bankOptions => 'संचाचे पर्याय';
	@override String get addQuestion => 'प्रश्न जोडा';
	@override String sort({required Object sort}) => 'क्रम: ${sort}';
	@override String get loading => 'प्रश्न लोड होत आहेत…';
	@override String get readyMade => 'तयार प्रारूप';
	@override String get labelImage => 'चित्रावर नावे लिहा';
	@override String get passageParts => 'उतारा + भाग';
	@override String get labelImageSoon => 'चित्रावर नावे लिहा लवकरच येत आहे: विद्यार्थी आकृतीच्या भागांना नावे देतील किंवा नकाशावर पिन लावतील.';
	@override String get emptyTitle => 'अजून एकही प्रश्न नाही';
	@override String get emptyBody => 'तुमचा पहिला प्रश्न जोडा, किंवा Zuro ला विषयावरून काही प्रश्नांचा मसुदा बनवायला सांगा.';
	@override String get askZuro => 'Zuro ला विचारा';
	@override String noMatchTitle({required Object query}) => '“${query}” शी काहीही जुळत नाही';
	@override String get noMatchBody => 'दुसरा शब्द वापरून पहा, किंवा शोध पुसा.';
	@override String get clearSearch => 'शोध पुसा';
	@override String get hereTitle => 'इथे अजून प्रश्न नाहीत';
	@override String get hereGroups => 'इथे अजून प्रश्न गट नाहीत';
	@override String hereType({required Object type}) => 'इथे अजून ${type} प्रश्न नाहीत';
	@override String get hereBody => 'सर्व वर जा, किंवा या प्रकारचा एक प्रश्न जोडा.';
	@override String get showAll => 'सर्व दाखवा';
	@override String addType({required Object type}) => '${type} जोडा';
}

// Path: banks.editor
class _Translations$banks$editor$mr extends Translations$banks$editor$en {
	_Translations$banks$editor$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$editor$assertion$mr assertion = _Translations$banks$editor$assertion$mr._(_root);
	@override late final _Translations$banks$editor$blanks$mr blanks = _Translations$banks$editor$blanks$mr._(_root);
	@override late final _Translations$banks$editor$choice$mr choice = _Translations$banks$editor$choice$mr._(_root);
	@override late final _Translations$banks$editor$fields$mr fields = _Translations$banks$editor$fields$mr._(_root);
	@override late final _Translations$banks$editor$group$mr group = _Translations$banks$editor$group$mr._(_root);
	@override late final _Translations$banks$editor$match$mr match = _Translations$banks$editor$match$mr._(_root);
	@override late final _Translations$banks$editor$nat$mr nat = _Translations$banks$editor$nat$mr._(_root);
	@override late final _Translations$banks$editor$ordering$mr ordering = _Translations$banks$editor$ordering$mr._(_root);
	@override late final _Translations$banks$editor$points$mr points = _Translations$banks$editor$points$mr._(_root);
	@override late final _Translations$banks$editor$shell$mr shell = _Translations$banks$editor$shell$mr._(_root);
	@override late final _Translations$banks$editor$trueFalse$mr trueFalse = _Translations$banks$editor$trueFalse$mr._(_root);
	@override late final _Translations$banks$editor$working$mr working = _Translations$banks$editor$working$mr._(_root);
	@override late final _Translations$banks$editor$written$mr written = _Translations$banks$editor$written$mr._(_root);
}

// Path: banks.errors
class _Translations$banks$errors$mr extends Translations$banks$errors$en {
	_Translations$banks$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loadBanks => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadQuestions => 'या संचातील प्रश्न लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadQuestion => 'प्रश्न लोड करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveBank => 'संच जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String deleteBank({required Object name}) => '${name} हटवता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String deleteQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'प्रश्न हटवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
		other: 'प्रश्न हटवता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
	);
	@override String moveQuestions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'प्रश्न हलवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
		other: 'प्रश्न हलवता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
	);
	@override String addToPaper({required Object paper}) => '${paper} मध्ये जोडता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get duplicate => 'प्रश्नाची प्रत करता आली नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String makeMcqReason({required Object reason}) => 'MCQ तयार करता आला नाही: ${reason}';
	@override String get makeMcq => 'MCQ तयार करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get removeMcq => 'MCQ हटवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveQuestion => 'प्रश्न जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveGroup => 'गट जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get reorderParts => 'भागांचा क्रम बदलता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get takePartOut => 'भाग बाहेर काढता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: banks.labels
class _Translations$banks$labels$mr extends Translations$banks$labels$en {
	_Translations$banks$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$labels$sort$mr sort = _Translations$banks$labels$sort$mr._(_root);
	@override late final _Translations$banks$labels$difficulty$mr difficulty = _Translations$banks$labels$difficulty$mr._(_root);
	@override String get essay => 'निबंध';
}

// Path: banks.list
class _Translations$banks$list$mr extends Translations$banks$list$en {
	_Translations$banks$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get ariaBanks => 'प्रश्नसंच';
	@override String get noMatch => 'या शोधाशी कोणताही संच जुळत नाही.';
	@override String count({required Object count}) => '${count} प्रश्न';
	@override String countOf({required Object count, required Object hits}) => '${count} पैकी ${hits} प्रश्न';
	@override String tileLabel({required Object name, required Object count}) => '${name}, ${count}';
}

// Path: banks.more
class _Translations$banks$more$mr extends Translations$banks$more$en {
	_Translations$banks$more$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get passage => 'उतारा';
	@override String get passageEmpty => 'एकदाच छापला जातो, मग भाग एकाच क्रमांकाखाली.';
	@override String passageParts({required Object parts}) => 'एकदाच छापला जातो, मग भाग ${parts} असे एकाच क्रमांकाखाली.';
	@override String get marks => 'गुण';
	@override String get marksEmpty => 'भागांच्या गुणांची बेरीज.';
	@override String marksSum({required Object sum, required Object total}) => '${sum} = ${total}, भागांच्या गुणांची बेरीज.';
	@override String get variables => 'चल';
	@override String get howVariants => 'नवे प्रकार कसे काम करतात';
	@override String get howVariantsBody => 'Zuro फक्त निळी मूल्ये बदलतो आणि नवे उत्तर काढतो, त्यामुळे पद्धत तीच राहते.';
	@override String get markingPoints => 'गुणदान मुद्दे';
	@override String get noMarkingPoints => 'अजून गुणदान मुद्दे नाहीत. संपादित करा वरून जोडा.';
	@override String get idealAnswer => 'आदर्श उत्तर';
	@override String get notWritten => 'अजून लिहिलेले नाही.';
	@override String get answer => 'उत्तर';
	@override String get noAnswer => 'उत्तर ठरवलेले नाही.';
	@override String get variants => 'नवे प्रकार';
	@override String get reshuffle => 'Zuro पर्यायांचा क्रम बदलतो, म्हणजे शेजारी बसलेल्या विद्यार्थ्यांची उत्तरे सारखी येत नाहीत.';
	@override String get noTags => 'अजून टॅग नाहीत.';
	@override String get blanks => 'रिकाम्या जागा';
	@override String get kindNumber => 'संख्या';
	@override String kindNumberTol({required Object tol}) => 'संख्या · ± ${tol}';
	@override String get kindTextCase => 'मजकूर · लहान-मोठी अक्षरे महत्त्वाची';
	@override String get kindTextNoCase => 'मजकूर · लहान-मोठी अक्षरे महत्त्वाची नाहीत';
	@override String get marking => 'गुणदान';
	@override String get blanksMarking => 'गुण सर्व रिकाम्या जागांमध्ये समान वाटले जातात. उत्तरांच्या आधी-नंतरची मोकळी जागा काढून, लहान-मोठ्या अक्षरांचा भेद न करता जुळणी होते.';
	@override String get loadFailed => 'चल लोड करता आली नाहीत.';
	@override String get loadingVars => 'चल लोड होत आहेत…';
	@override String get noVariables => 'चल नाहीत.';
}

// Path: banks.moreHow
class _Translations$banks$moreHow$mr extends Translations$banks$moreHow$en {
	_Translations$banks$moreHow$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get howMarked => 'गुणदान कसे होते';
	@override String get matchMany => 'प्रत्येक ओळ अनेक घटकांशी जुळू शकते.';
	@override String get matchOne => 'यादी II मधील प्रत्येक घटक एकदाच वापरला जातो.';
	@override String get onPaper => 'प्रश्नपत्रिकेवर';
	@override String get printedTable => 'यादी I / यादी II च्या तक्त्याच्या रूपात छापले जाते.';
	@override String get printedGrid => 'यादी I / यादी II च्या तक्त्यात, खूण करण्यासाठी चौकटींसह छापले जाते.';
	@override String get perPosition => 'प्रति स्थान: प्रत्येक घटक आपल्या अचूक जागी असल्यास त्याचा वाटा मिळतो.';
	@override String get allOrNothing => 'सर्व किंवा काहीच नाही: संपूर्ण क्रम बरोबर असेल तरच गुण मिळतात.';
	@override String get adjacent => 'लगतच्या जोड्या: बरोबर क्रमातील प्रत्येक जोडीचा वाटा मिळतो, त्यामुळे सुरुवातीच्या एका चुकीने सगळे जात नाही.';
	@override String get examStyle => 'परीक्षेची पद्धत';
	@override String get examStyleBody => 'MCQ मध्ये बदला केल्यावर निवडण्यासाठी चार क्रम तयार होतात.';
}

// Path: banks.page
class _Translations$banks$page$mr extends Translations$banks$page$en {
	_Translations$banks$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'प्रश्नसंच';
	@override String get title => 'तुम्ही तयार केलेला प्रत्येक प्रश्न';
	@override String banks({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${count} संच',
		other: '${count} संच',
	);
	@override String questions({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${count} प्रश्न',
		other: '${count} प्रश्न',
	);
	@override String get searchHint => 'संच आणि प्रश्न शोधा';
	@override String get newBank => 'नवीन संच';
	@override String get loading => 'तुमचे प्रश्नसंच लोड होत आहेत…';
	@override String get emptyTitle => 'अजून एकही प्रश्नसंच नाही';
	@override String get emptyBody => 'एका संचात एका विषयाचे प्रश्न असतात, जसे ओमचा नियम. एक तयार करा, मग प्रकारानुसार प्रश्न जोडा.';
}

// Path: banks.scoring
class _Translations$banks$scoring$mr extends Translations$banks$scoring$en {
	_Translations$banks$scoring$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$scoring$name$mr name = _Translations$banks$scoring$name$mr._(_root);
	@override late final _Translations$banks$scoring$matchRule$mr matchRule = _Translations$banks$scoring$matchRule$mr._(_root);
}

// Path: banks.stats
class _Translations$banks$stats$mr extends Translations$banks$stats$en {
	_Translations$banks$stats$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get questions => 'प्रश्न';
	@override String get totalMarks => 'एकूण गुण';
	@override String about({required Object value}) => 'सरासरी ${value} गुण प्रति प्रश्न';
	@override String get difficulty => 'काठिण्य';
	@override String get tip => 'कोणताही प्रश्न निवडा. मी त्याचे नवे प्रकार बनवू शकतो, किंवा मोठा लेखी प्रश्न भागांमध्ये विभागू शकतो.';
}

// Path: banks.tags
class _Translations$banks$tags$mr extends Translations$banks$tags$en {
	_Translations$banks$tags$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get label => 'टॅग';
	@override String tooMany({required Object max}) => 'तुम्ही जास्तीत जास्त ${max} टॅग जोडू शकता.';
	@override String get typeOne => 'टॅग लिहा आणि Enter दाबा';
	@override String get another => 'आणखी एक जोडा';
	@override String upTo({required Object max}) => 'जास्तीत जास्त ${max} टॅग.';
	@override String get bankHelp => 'जास्तीत जास्त 5 टॅग. त्यांमुळे तुम्हाला आणि Zuro ला नंतर प्रश्न शोधायला मदत होते.';
	@override String get editorHelp => 'टॅगमुळे तुम्हाला आणि Zuro ला नंतर प्रश्न शोधायला मदत होते.';
	@override String fewer({required Object what}) => '${what} कमी करा';
	@override String more({required Object what}) => '${what} वाढवा';
	@override String get marksNoun => 'गुण';
	@override String get methodNoun => 'पद्धतीचे गुण';
}

// Path: banks.toasts
class _Translations$banks$toasts$mr extends Translations$banks$toasts$en {
	_Translations$banks$toasts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String created({required Object name}) => '${name} तयार झाला';
	@override String get saved => 'संच जतन केला';
	@override String deleted({required Object name}) => '${name} हटवला';
	@override String get questionUpdated => 'प्रश्न अपडेट केला';
	@override String kindSaved({required Object kind}) => '${kind} जतन केला';
	@override String kindSavedTo({required Object kind, required Object bank}) => '${kind} ${bank} मध्ये जतन केला';
	@override String groupSaved({required Object bank}) => 'प्रश्न गट ${bank} मध्ये जतन केला';
	@override String get groupUpdated => 'प्रश्न गट अपडेट केला';
	@override String mcqMade({required Object bank}) => '${bank} मध्ये MCQ तयार झाला';
	@override String get theBank => 'संच';
	@override String then({required Object first, required Object second}) => '${first}. ${second}';
	@override String questionsDeleted({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'प्रश्न हटवला',
		other: '${n} प्रश्न हटवले',
	);
	@override String moved({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${bank} मध्ये हलवला',
		other: '${n} प्रश्न ${bank} मध्ये हलवले',
	);
	@override String get thePaper => 'प्रश्नपत्रिका';
	@override String alreadyIn({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'आधीच ${paper} मध्ये आहे',
		other: 'हे सर्व आधीच ${paper} मध्ये आहेत',
	);
	@override String added({required Object paper}) => '${paper} मध्ये जोडला';
	@override String addedSome({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${paper} मध्ये ${added} जोडले. ${n} आधीच तिथे होता.',
		other: '${paper} मध्ये ${added} जोडले. ${n} आधीच तिथे होते.',
	);
	@override String get duplicated => 'प्रश्नाची प्रत केली';
}

// Path: banks.types
class _Translations$banks$types$mr extends Translations$banks$types$en {
	_Translations$banks$types$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$banks$types$long$mr long = _Translations$banks$types$long$mr._(_root);
	@override late final _Translations$banks$types$short$mr short = _Translations$banks$types$short$mr._(_root);
	@override String get all => 'सर्व';
	@override String get groups => 'गट';
	@override late final _Translations$banks$types$kind$mr kind = _Translations$banks$types$kind$mr._(_root);
}

// Path: banks.zuro
class _Translations$banks$zuro$mr extends Translations$banks$zuro$en {
	_Translations$banks$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get original => 'मूळ';
	@override String get makingVariants => 'Zuro नवे प्रकार बनवत आहे';
	@override String get splitting => 'Zuro प्रश्न भागांमध्ये विभागत आहे';
	@override String get whenVariables => 'ते जोडले गेल्यावर, Zuro फक्त निळी मूल्ये बदलेल आणि प्रत्येक नवे उत्तर काढेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.';
	@override String get whenOptions => 'ते जोडले गेल्यावर, Zuro पर्यायांचा क्रम बदलेल आणि उत्तर त्यांच्यासोबत सरकेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.';
	@override String get whenSplit => 'ते जोडले गेल्यावर, Zuro याचे प्रत्येकी गुणांसह भाग करेल, आणि तुम्ही ठेवलेले भाग मूळ प्रश्नाखाली जतन करेल.';
	@override String get saveVariants => 'नवे प्रकार जतन करा';
	@override String get saveNew => 'नवीन प्रश्न म्हणून जतन करा';
}

// Path: classes.assignment
class _Translations$classes$assignment$mr extends Translations$classes$assignment$en {
	_Translations$classes$assignment$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$assignment$chip$mr chip = _Translations$classes$assignment$chip$mr._(_root);
	@override late final _Translations$classes$assignment$detail$mr detail = _Translations$classes$assignment$detail$mr._(_root);
	@override late final _Translations$classes$assignment$draft$mr draft = _Translations$classes$assignment$draft$mr._(_root);
}

// Path: classes.assignments
class _Translations$classes$assignments$mr extends Translations$classes$assignments$en {
	_Translations$classes$assignments$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'असाइनमेंट लोड होत आहेत…';
	@override String get noneTitle => 'अजून असाइनमेंट नाहीत';
	@override String get noneBody => 'एखाद्या पेपरमधून किंवा तुमच्या प्रश्नसंचातून काम द्या. जमा केलेले काम आणि गुण येथे दिसतील.';
	@override String marksSaved({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${title} मध्ये ${n} गुण जतन केला',
		other: '${title} मध्ये ${n} गुण जतन केले',
	);
	@override String rowLabel({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}';
	@override String get open => 'उघडा';
	@override String get close => 'बंद करा';
	@override String get draft => 'मसुदा';
	@override String get nothingIn => 'काहीही जमा नाही';
	@override String get released => 'जाहीर केले';
	@override String get markWithZuro => 'Zuro कडून तपासा';
	@override String get notAssigned => 'अजून असाइन केलेले नाही';
	@override String handedIn({required Object total, required Object count}) => '${total} पैकी ${count} जणांनी जमा केले';
	@override String late({required Object n}) => '${n} उशिरा';
	@override String missing({required Object n}) => '${n} राहिले';
}

// Path: classes.attendance
class _Translations$classes$attendance$mr extends Translations$classes$attendance$en {
	_Translations$classes$attendance$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get saved => 'हजेरी जतन केली';
	@override String allMarked({required Object total}) => 'सर्व ${total} जणांना हजर नोंदवले';
	@override String moreMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'आणखी ${n} विद्यार्थी हजर नोंदवला',
		other: 'आणखी ${n} विद्यार्थी हजर नोंदवले',
	);
	@override String get loading => 'हजेरी लोड होत आहे…';
	@override String get allPresent => 'सर्व हजर';
	@override String get saving => 'जतन करत आहे…';
	@override String get byVoice => 'बोलून हजेरी घ्या';
	@override String get noneTitle => 'अजून विद्यार्थी नाहीत';
	@override String noneBody({required Object name}) => 'विद्यार्थी ${name} मध्ये सामील झाल्यावर हजेरीपट भरेल.';
	@override String get voiceNote => 'बोलून हजेरी घेण्यासाठी Zuro लागतो, जो अजून जोडलेला नाही. सध्या खाली प्रत्येक विद्यार्थ्याची नोंद करा.';
	@override String get voiceLink => '‘Zuro शी बोला’ उघडा';
	@override late final _Translations$classes$attendance$cols$mr cols = _Translations$classes$attendance$cols$mr._(_root);
	@override String roll({required Object rollNo}) => 'रोल ${rollNo}';
	@override String lastDays({required Object n, required Object words}) => 'मागील ${n}: ${words}';
}

// Path: classes.cards
class _Translations$classes$cards$mr extends Translations$classes$cards$en {
	_Translations$classes$cards$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get noStudents => 'अजून विद्यार्थी नाहीत';
	@override String get allMarked => 'सर्व तपासले';
	@override String toMark({required Object n}) => '${n} तपासायचे';
	@override String nextDue({required Object next}) => 'पुढची अंतिम तारीख ${next}';
	@override String get newClass => 'नवीन वर्ग';
}

// Path: classes.common
class _Translations$classes$common$mr extends Translations$classes$common$en {
	_Translations$classes$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get dismiss => 'बंद करा';
	@override String joinCodeLabel({required Object code}) => 'जॉइन कोड ${code}';
	@override String get joinCodeCopied => 'जॉइन कोड कॉपी केला';
}

// Path: classes.counts
class _Translations$classes$counts$mr extends Translations$classes$counts$en {
	_Translations$classes$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String student({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थी',
		other: '${n} विद्यार्थी',
	);
	@override String answer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} उत्तर',
		other: '${n} उत्तरे',
	);
	@override String mark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण',
		other: '${n} गुण',
	);
	@override String comment({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} टिप्पणी',
		other: '${n} टिप्पण्या',
	);
	@override String methodMark({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} पद्धतीचा गुण',
		other: '${n} पद्धतीचे गुण',
	);
}

// Path: classes.csv
class _Translations$classes$csv$mr extends Translations$classes$csv$en {
	_Translations$classes$csv$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'तपासायचे';
	@override String get missing => 'जमा केले नाही';
	@override String get rollNo => 'रोल नं.';
	@override String get student => 'विद्यार्थी';
	@override String get average => 'सरासरी (%)';
	@override String classAverage({required Object unit}) => 'वर्गाची सरासरी (${unit})';
	@override String get unitMarks => 'गुण';
	@override String columnMarks({required Object title, required Object points}) => '${title} (${points} गुण)';
}

// Path: classes.errors
class _Translations$classes$errors$mr extends Translations$classes$errors$en {
	_Translations$classes$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loadClasses => 'तुमचे वर्ग लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String archive({required Object name}) => '${name} संग्रहित करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String restore({required Object name}) => '${name} परत आणता आले नाही. संग्रहित वर्गांमधून पुन्हा प्रयत्न करा.';
	@override String delete({required Object name}) => '${name} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get deleteUnnamed => 'वर्ग हटवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadAssignment => 'हे असाइनमेंट लोड होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadAssignments => 'असाइनमेंट लोड होऊ शकली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get remind => 'रिमाइंडर पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get release => 'गुण जाहीर करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get assign => 'ते असाइन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get deleteAssignment => 'असाइनमेंट हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveNote => 'नोंद जतन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveAttendance => 'हजेरी जतन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadAttendance => 'हजेरी लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadDay => 'या दिवसाची हजेरी लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadAnswers => 'उत्तरे लोड होऊ शकली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveMark => 'गुण जतन करता आले नाहीत. पुन्हा प्रयत्न करा.';
	@override String get loadMarks => 'गुण लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get pasteLink => 'लिंक पेस्ट करा.';
	@override String get fullLink => 'https:// ने सुरू होणारी पूर्ण लिंक पेस्ट करा';
	@override String get chooseFile => 'एखादी इमेज (PNG, JPEG, WebP किंवा HEIC) किंवा PDF निवडा.';
	@override String get tooBig => 'ती फाइल 8 MB पेक्षा मोठी आहे. लहान फाइल निवडा.';
	@override String get loadMaterials => 'साहित्य लोड होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get addMaterial => 'ते जोडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get uploadFile => 'फाइल अपलोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String deleteMaterial({required Object title}) => '${title} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadStream => 'स्ट्रीम लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get unpin => 'पोस्ट अनपिन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get pin => 'पोस्ट पिन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get deletePost => 'पोस्ट हटवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get sendComment => 'टिप्पणी पाठवता आली नाही. पुन्हा प्रयत्न करा.';
	@override String get deleteComment => 'टिप्पणी हटवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadStudents => 'विद्यार्थी लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get removeStudent => 'विद्यार्थ्याला काढता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: classes.form
class _Translations$classes$form$mr extends Translations$classes$form$en {
	_Translations$classes$form$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'नवीन वर्ग';
	@override String get editTitle => 'वर्ग संपादित करा';
	@override String readyBody({required Object name}) => '${name} तयार आहे. विद्यार्थी या कोडने जोडले जातील.';
	@override String get editBody => 'नाव, विषय किंवा टॅग बदला.';
	@override String get newBody => 'स्टाफ रूममध्ये जसे म्हणता तसे नाव द्या.';
	@override String get done => 'झाले';
	@override String get cancel => 'रद्द करा';
	@override String get saveChanges => 'बदल जतन करा';
	@override String get make => 'वर्ग बनवा';
	@override String get saving => 'जतन करत आहे…';
	@override String get making => 'बनवत आहे…';
	@override String get nameRequired => 'वर्गाला नाव द्या, जसे 10 B.';
	@override String get nameTooLong => 'नाव 120 अक्षरांपेक्षा लहान ठेवा.';
	@override String saved({required Object name}) => '${name} मधील बदल जतन केले';
	@override String get saveFailed => 'वर्ग जतन करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get makeFailed => 'वर्ग बनवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get name => 'नाव';
	@override String get subject => 'विषय';
	@override String get subjectHint => 'Physics';
	@override String get tags => 'टॅग';
	@override String get tagHint => 'टॅग जोडा आणि Enter दाबा';
	@override String get tagHelp => 'टॅगमुळे वर्ग ओळखणे सोपे होते: बोर्ड परीक्षा, तुकडी B.';
}

// Path: classes.format
class _Translations$classes$format$mr extends Translations$classes$format$en {
	_Translations$classes$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$format$relDay$mr relDay = _Translations$classes$format$relDay$mr._(_root);
	@override late final _Translations$classes$format$due$mr due = _Translations$classes$format$due$mr._(_root);
	@override late final _Translations$classes$format$ago$mr ago = _Translations$classes$format$ago$mr._(_root);
	@override late final _Translations$classes$format$preset$mr preset = _Translations$classes$format$preset$mr._(_root);
	@override String todayAt({required Object time}) => 'आज · ${time}';
	@override late final _Translations$classes$format$lateWork$mr lateWork = _Translations$classes$format$lateWork$mr._(_root);
}

// Path: classes.header
class _Translations$classes$header$mr extends Translations$classes$header$en {
	_Translations$classes$header$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get edit => 'वर्ग संपादित करा';
	@override String get archive => 'वर्ग संग्रहित करा';
	@override String get delete => 'वर्ग हटवा';
	@override String get options => 'वर्गाचे पर्याय';
	@override String get invite => 'विद्यार्थ्यांना आमंत्रित करा';
	@override String get newAssignment => 'नवीन असाइनमेंट';
	@override String get owner => 'मुख्य शिक्षक';
	@override String get coTeacher => 'सह-शिक्षक';
	@override String get joinCode => 'जॉइन कोड';
	@override String taughtBy({required Object names}) => 'शिकवणारे: ${names}';
	@override late final _Translations$classes$header$tabs$mr tabs = _Translations$classes$header$tabs$mr._(_root);
}

// Path: classes.invite
class _Translations$classes$invite$mr extends Translations$classes$invite$en {
	_Translations$classes$invite$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'विद्यार्थ्यांना आमंत्रित करा';
	@override String subtitle({required Object name}) => 'विद्यार्थी ${name} मध्ये जोडले जाण्यासाठी अ‍ॅपमध्ये हा कोड टाकतात.';
	@override String get done => 'झाले';
	@override String get copy => 'कोड कॉपी करा';
	@override String get copied => 'कॉपी केले';
	@override String get newCode => 'नवीन कोड';
	@override String get making => 'बनवत आहे…';
	@override String get newCodeMade => 'नवीन कोड तयार झाला. जुना कोड आता चालणार नाही.';
	@override String get newCodeFailed => 'नवीन कोड तयार करता आला नाही. पुन्हा प्रयत्न करा.';
	@override String noteNew({required Object name}) => 'नवीन कोड तयार केल्यावर जुना कोड चालत नाही. ${name} मध्ये आधीपासून असलेले विद्यार्थी तसेच राहतात.';
	@override String get noteFound => 'हा कोड तुम्हाला "विद्यार्थ्यांना आमंत्रित करा" मध्ये पुन्हा मिळेल.';
}

// Path: classes.labels
class _Translations$classes$labels$mr extends Translations$classes$labels$en {
	_Translations$classes$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$labels$attendance$mr attendance = _Translations$classes$labels$attendance$mr._(_root);
	@override late final _Translations$classes$labels$kind$mr kind = _Translations$classes$labels$kind$mr._(_root);
	@override late final _Translations$classes$labels$group$mr group = _Translations$classes$labels$group$mr._(_root);
	@override late final _Translations$classes$labels$type$mr type = _Translations$classes$labels$type$mr._(_root);
	@override late final _Translations$classes$labels$preset$mr preset = _Translations$classes$labels$preset$mr._(_root);
}

// Path: classes.marking
class _Translations$classes$marking$mr extends Translations$classes$marking$en {
	_Translations$classes$marking$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$classes$marking$answer$mr answer = _Translations$classes$marking$answer$mr._(_root);
	@override late final _Translations$classes$marking$card$mr card = _Translations$classes$marking$card$mr._(_root);
	@override late final _Translations$classes$marking$drawer$mr drawer = _Translations$classes$marking$drawer$mr._(_root);
	@override late final _Translations$classes$marking$handIn$mr handIn = _Translations$classes$marking$handIn$mr._(_root);
}

// Path: classes.marks
class _Translations$classes$marks$mr extends Translations$classes$marks$en {
	_Translations$classes$marks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String exported({required Object name}) => '${name} चे गुण स्प्रेडशीट म्हणून एक्सपोर्ट केले';
	@override String get exportFailed => 'गुण एक्सपोर्ट करता आले नाहीत. पुन्हा प्रयत्न करा.';
	@override String get loading => 'गुण लोड होत आहेत…';
	@override String get noneTitle => 'अजून गुण नाहीत';
	@override String noStudentsBody({required Object name}) => 'विद्यार्थी ${name} मध्ये सामील होऊन काम जमा करतील तेव्हा गुण येथे दिसतील.';
	@override String get noAssignmentsBody => 'तुम्ही असाइनमेंट द्याल आणि विद्यार्थी ते जमा करतील तेव्हा गुण येथे दिसतील.';
	@override String get percent => 'टक्के';
	@override String get marks => 'गुण';
	@override String get export => 'एक्सपोर्ट';
	@override String get exporting => 'एक्सपोर्ट होत आहे…';
	@override String get exportDone => 'एक्सपोर्ट झाले';
	@override String get legend => 'रंग मापन: फिकट म्हणजे कमी, गडद म्हणजे जास्त';
	@override String get low => 'कमी';
	@override String get high => 'जास्त';
	@override String get average => 'सरासरी';
	@override String get classAverage => 'वर्गाची सरासरी';
	@override late final _Translations$classes$marks$cell$mr cell = _Translations$classes$marks$cell$mr._(_root);
	@override late final _Translations$classes$marks$detail$mr detail = _Translations$classes$marks$detail$mr._(_root);
}

// Path: classes.materials
class _Translations$classes$materials$mr extends Translations$classes$materials$en {
	_Translations$classes$materials$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String deleteTitle({required Object title}) => '${title} हटवायचे?';
	@override String deleteBody({required Object name}) => '${name} मधील विद्यार्थ्यांना ते साहित्यात दिसणार नाही.';
	@override String get delete => 'हटवा';
	@override String get loading => 'साहित्य लोड होत आहे…';
	@override String get noneTitle => 'अजून साहित्य नाही';
	@override String noneBody({required Object name}) => 'नोट्स, वर्कशीट, व्हिडिओ किंवा लिंक जोडा. ${name} मधील विद्यार्थ्यांना ते त्यांच्या साहित्य टॅबमध्ये मिळतील.';
	@override String get add => 'साहित्य जोडा';
	@override String get seenIn => 'विद्यार्थी हे त्यांच्या साहित्य टॅबमध्ये पाहतात.';
	@override String downloaded({required Object file}) => '${file} डाउनलोड झाली';
	@override String get downloadFailed => 'डाउनलोड करता आले नाही. पुन्हा प्रयत्न करा.';
	@override String get openFailed => 'ती लिंक उघडता आली नाही.';
	@override String download({required Object title}) => '${title} डाउनलोड करा';
	@override String open({required Object title}) => '${title} उघडा';
	@override String options({required Object title}) => '${title} साठी पर्याय';
	@override String get pickTitle => 'वर्गासाठी फाइल निवडा';
	@override String get openFileFailed => 'ती फाइल उघडता आली नाही. दुसरी निवडा.';
	@override String get readFileFailed => 'ती फाइल वाचता आली नाही. दुसरी निवडा.';
	@override String get titleRequired => 'याला शीर्षक द्या.';
	@override String get fileRequired => 'अपलोड करण्यासाठी फाइल निवडा.';
	@override String added({required Object title}) => '${title} साहित्यात जोडले';
	@override String get tabLink => 'लिंक';
	@override String get tabVideo => 'व्हिडिओ';
	@override String get tabFile => 'फाइल';
	@override String get title => 'शीर्षक';
	@override String get titleHint => 'उदा. Lens formula notes';
	@override String get videoLink => 'व्हिडिओ लिंक';
	@override String get chooseFile => 'फाइल निवडा';
	@override String get chooseAnother => 'दुसरी निवडा';
	@override String get fileHelp => 'एखादी इमेज किंवा PDF, जास्तीत जास्त 8 MB.';
	@override String get cancel => 'रद्द करा';
	@override String get addBtn => 'जोडा';
	@override String get uploading => 'अपलोड होत आहे…';
	@override String get adding => 'जोडत आहे…';
}

// Path: classes.page
class _Translations$classes$page$mr extends Translations$classes$page$en {
	_Translations$classes$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'वर्ग';
	@override String get title => 'तुमचे वर्ग';
	@override String get loading => 'तुमचे वर्ग लोड होत आहेत…';
	@override String archived({required Object name}) => '${name} संग्रहित केले';
	@override String deleteTitle({required Object name}) => '${name} हटवायचे?';
	@override String get deleteBody => 'यामुळे वर्गाची स्ट्रीम, असाइनमेंट आणि गुण त्यातील सर्वांसाठी हटवले जातील. हे पूर्ववत करता येणार नाही. नोंदी ठेवायच्या असतील तर त्याऐवजी संग्रहित करा.';
	@override String get deleteConfirm => 'वर्ग हटवा';
	@override String deleted({required Object name}) => '${name} हटवले';
	@override String classWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'वर्ग',
		other: 'वर्ग',
	);
	@override String studentWord({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'विद्यार्थी',
		other: 'विद्यार्थी',
	);
	@override String get toMarkWord => 'तपासायचे';
	@override String get noneTitle => 'अजून वर्ग नाहीत';
	@override String get noneBody => 'तुमचा पहिला वर्ग बनवा, मग त्याचा जॉइन कोड शेअर करा म्हणजे विद्यार्थी जोडले जाऊ शकतील.';
	@override String get newClass => 'नवीन वर्ग';
}

// Path: classes.post
class _Translations$classes$post$mr extends Translations$classes$post$en {
	_Translations$classes$post$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pinToTop => 'वर पिन करा';
	@override String get unpin => 'अनपिन करा';
	@override String get delete => 'पोस्ट हटवा';
	@override String get options => 'पोस्टचे पर्याय';
	@override String get pinned => 'पिन केलेले';
	@override String get deleted => 'पोस्ट हटवली';
	@override String get commentDeleted => 'टिप्पणी हटवली';
	@override String get newAssignment => 'नवीन असाइनमेंट:';
	@override String postedAgo({required Object ago}) => '${ago} पोस्ट केले';
	@override String openIn({required Object title}) => '${title} असाइनमेंटमध्ये उघडा';
	@override String get comment => 'टिप्पणी';
	@override String get hideComments => 'टिप्पण्या लपवा';
	@override String get writeComment => 'टिप्पणी लिहा';
	@override String get send => 'पाठवा';
	@override String get sending => 'पाठवत आहे…';
	@override String get deleteComment => 'टिप्पणी हटवा';
}

// Path: classes.stream
class _Translations$classes$stream$mr extends Translations$classes$stream$en {
	_Translations$classes$stream$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'स्ट्रीम लोड होत आहे…';
	@override String get empty => 'अजून काही पोस्ट केलेले नाही. वर्ग सुरू करण्यासाठी एखादी नोंद शेअर करा.';
	@override String posted({required Object name}) => '${name} मध्ये पोस्ट केले';
	@override String get postFailed => 'पोस्ट करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get titleHint => 'शीर्षक (ऐच्छिक)';
	@override String get bodyHint => 'वर्गासोबत काहीतरी शेअर करा';
	@override String get attachHint => 'अटॅचमेंटचे नाव, उदा. Unit test syllabus.pdf';
	@override String get removeAttach => 'अटॅचमेंटचे नाव काढा';
	@override String get addAttach => 'अटॅचमेंटचे नाव जोडा';
	@override String get dontPin => 'पिन करू नका';
	@override String get pinnedToTop => 'वर पिन केले';
	@override String get cancel => 'रद्द करा';
	@override String get post => 'पोस्ट करा';
	@override String get posting => 'पोस्ट होत आहे…';
	@override String get comingUp => 'येणारे';
	@override String get loadDueFailed => 'देय असलेले काम लोड होऊ शकले नाही.';
	@override String get nothingDue => 'काहीही जमा करायचे नाही.';
	@override String get noDate => 'तारीख नाही';
	@override String get joinCode => 'जॉइन कोड';
	@override String get copyCode => 'कोड कॉपी करा';
	@override String get teachers => 'शिक्षक';
	@override String get owner => 'मुख्य शिक्षक';
	@override String get coTeacher => 'सह-शिक्षक';
}

// Path: classes.students
class _Translations$classes$students$mr extends Translations$classes$students$en {
	_Translations$classes$students$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String removed({required Object student, required Object name}) => '${student} यांना ${name} मधून काढले';
	@override String get loading => 'विद्यार्थी लोड होत आहेत…';
	@override String get noneTitle => 'अजून विद्यार्थी नाहीत';
	@override String noneBody({required Object name}) => 'विद्यार्थी Tarklo अ‍ॅपमध्ये या कोडने ${name} मध्ये सामील होतात.';
	@override String get searchHint => 'विद्यार्थी शोधा';
	@override String noMatch({required Object query}) => '“${query}” शी जुळणारा एकही विद्यार्थी नाही.';
	@override late final _Translations$classes$students$cols$mr cols = _Translations$classes$students$cols$mr._(_root);
	@override String get noMarks => 'अजून गुण नाहीत';
	@override String get notYet => 'अजून नाही';
	@override String get report => 'अहवाल';
	@override String get removeFromClass => 'वर्गातून काढा';
	@override String options({required Object name}) => '${name} साठी पर्याय';
	@override String get flagMissing => 'काम जमा नाही';
	@override String get flagLate => 'उशिरा';
	@override String get flagDropping => 'घसरण';
	@override String trendLabel({required Object values}) => 'प्रवृत्ती ${values}';
}

// Path: classes.typeMix
class _Translations$classes$typeMix$mr extends Translations$classes$typeMix$en {
	_Translations$classes$typeMix$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'प्रश्न नाहीत';
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} संख्यात्मक';
	@override String subjective({required Object n}) => '${n} लेखी';
	@override String fillBlank({required Object n}) => '${n} रिकाम्या जागा';
	@override String match({required Object n}) => '${n} जोड्या';
	@override String ordering({required Object n}) => '${n} क्रमवार';
	@override String group({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गट',
		other: '${n} गट',
	);
}

// Path: classes.zuro
class _Translations$classes$zuro$mr extends Translations$classes$zuro$en {
	_Translations$classes$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String ready({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याने ${title} जमा केले नाही (${due}). त्याला आठवण करून देणारा संदेश पाठवू का?',
		other: '${n} विद्यार्थ्यांनी ${title} जमा केले नाही (${due}). त्यांना आठवण करून देणारा संदेश पाठवू का?',
	);
	@override String working({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्यासाठी संदेश तयार करत आहे…',
		other: '${n} विद्यार्थ्यांसाठी संदेश तयार करत आहे…',
	);
	@override String reminded({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याला आठवण करून दिली',
		other: '${n} विद्यार्थ्यांना आठवण करून दिली',
	);
	@override String get sendNudge => 'आठवण पाठवा';
	@override String get notNow => 'आत्ता नको';
	@override String get sendReminder => 'त्याऐवजी रिमाइंडर पाठवा';
	@override String get sending => 'पाठवत आहे…';
}

// Path: doubts.common
class _Translations$doubts$common$mr extends Translations$doubts$common$en {
	_Translations$doubts$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get draft => 'Zuro कडून मसुदा बनवा';
	@override String get draftNotConnected => 'Zuro अजून जोडलेले नाही, त्यामुळे ते हे उत्तर लिहू शकत नाही. सध्या ते स्वतः लिहा.';
	@override String get sending => 'पाठवत आहे…';
	@override String get marking => 'चिन्हांकित करत आहे…';
	@override String get cancel => 'रद्द करा';
	@override String get dismiss => 'बंद करा';
}

// Path: doubts.detail
class _Translations$doubts$detail$mr extends Translations$doubts$detail$en {
	_Translations$doubts$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get opening => 'संभाषण उघडत आहे…';
	@override String replyHint({required Object name}) => '${name} ला उत्तर द्या. ते आपल्या शंकांमध्ये पाहतील.';
	@override String get reply => 'उत्तर द्या';
	@override String get inClass => 'वर्गात';
	@override String inClassNote({required Object name}) => '‘वर्गात’ मुळे तुम्ही हे वर्गात समजावून सांगाल हे ${name} ला कळते.';
	@override String piloChat({required Object name}) => 'Pilo चॅट · ${name} ने शेअर केले';
	@override String notShared({required Object name}) => '${name} ने Pilo चॅटमधून शंका विचारली, पण ते चॅट शेअर केले नाही.';
	@override String get thread => 'संभाषण';
	@override String get noReplies => 'अजून उत्तरे नाहीत. पहिले उत्तर तुमचे असेल.';
	@override String get pilo => 'PILO';
	@override String piloHint({required Object hint}) => 'PILO · सूचना ${hint}';
	@override String teacherTag({required Object name}) => '${name} · शिक्षक';
}

// Path: doubts.errors
class _Translations$doubts$errors$mr extends Translations$doubts$errors$en {
	_Translations$doubts$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमच्या शंका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get detail => 'ही शंका उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get send => 'तुमचे उत्तर पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get inClass => 'हे वर्गासाठी चिन्हांकित करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: doubts.format
class _Translations$doubts$format$mr extends Translations$doubts$format$en {
	_Translations$doubts$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$format$about$mr about = _Translations$doubts$format$about$mr._(_root);
	@override late final _Translations$doubts$format$ago$mr ago = _Translations$doubts$format$ago$mr._(_root);
}

// Path: doubts.groups
class _Translations$doubts$groups$mr extends Translations$doubts$groups$en {
	_Translations$doubts$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ते कुठे अडले आहेत';
	@override String get subtitle => 'खुल्या शंका, वर्ग आणि प्रश्नानुसार गटवलेल्या';
	@override String get none => 'इथे खुल्या शंका नाहीत. विद्यार्थी विचारतील तशा नवीन शंका वर्ग आणि प्रश्नानुसार इथे गटवल्या जातील.';
	@override String get noQuestion => 'असाइनमेंटच्या प्रश्नाशी न जोडलेल्या शंका';
	@override String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थी',
		other: '${n} विद्यार्थी',
	);
	@override String moreDoubts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '· ${n} शंका',
		other: '· ${n} शंका',
	);
	@override String practiceMany({required Object n}) => 'या ${n} जणांसाठी सराव संच बनवा';
	@override String practiceOne({required Object name}) => '${name} साठी सराव संच बनवा';
	@override String replyMany({required Object n}) => 'सर्व ${n} जणांना उत्तर द्या';
	@override String replyOne({required Object name}) => '${name} ला उत्तर द्या';
	@override String get teachInClass => 'वर्गात शिकवायचे आहे';
	@override String get showAll => 'सर्व शंका दाखवा';
	@override String get showTheirs => 'त्यांच्या शंका दाखवा';
	@override String get inClassNote => '‘वर्गात’ निवडल्यावर या शंका वर्गासाठी चिन्हांकित होतात, आणि तुम्ही त्या समजावून सांगणार असल्याची नोंद प्रत्येक विद्यार्थ्याला मिळते.';
	@override String get practiceNotConnected => 'Zuro अजून जोडलेले नाही, त्यामुळे ते सराव संच बनवू शकत नाही. Zuro सेवा सुरू झाल्यावर हे चालेल.';
}

// Path: doubts.inbox
class _Translations$doubts$inbox$mr extends Translations$doubts$inbox$en {
	_Translations$doubts$inbox$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'इनबॉक्स';
	@override String get open => 'खुल्या';
	@override String get answered => 'उत्तरे दिलेल्या';
	@override String answeredCount({required Object n}) => 'उत्तरे दिलेल्या · ${n}';
	@override String get emptyOpen => 'इथे काहीही खुले नाही.';
	@override String get emptyAnswered => 'अजून उत्तर दिलेल्या शंका नाहीत. तुमची उत्तरे इथे दिसतील.';
	@override String get showAll => 'सर्व शंका दाखवा';
	@override String get piloPrefix => 'Pilo:';
	@override String openDoubt({required Object name}) => '${name} ची शंका उघडा';
	@override String closeDoubt({required Object name}) => '${name} ची शंका बंद करा';
}

// Path: doubts.labels
class _Translations$doubts$labels$mr extends Translations$doubts$labels$en {
	_Translations$doubts$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get theStudent => 'विद्यार्थी';
	@override String get assignment => 'असाइनमेंट';
	@override String get noAssignment => 'कोणत्याही असाइनमेंटमध्ये नाही';
	@override String namesAnd({required Object names, required Object last}) => '${names} आणि ${last}';
	@override String namesMore({required Object names, required Object n}) => '${names} आणि आणखी ${n}';
	@override late final _Translations$doubts$labels$kind$mr kind = _Translations$doubts$labels$kind$mr._(_root);
	@override late final _Translations$doubts$labels$status$mr status = _Translations$doubts$labels$status$mr._(_root);
}

// Path: doubts.page
class _Translations$doubts$page$mr extends Translations$doubts$page$en {
	_Translations$doubts$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'शंका';
	@override String get subtitle => 'विद्यार्थ्यांनी काय विचारले आणि तुमच्याकडे पाठवले, ते कुठे अडले त्यानुसार गटवलेले.';
	@override String get allClasses => 'सर्व वर्ग';
	@override String get loading => 'शंका लोड होत आहेत…';
	@override String get emptyTitle => 'अजून वर्ग नाहीत';
	@override String get emptyBody => 'तुमच्या वर्गांतील विद्यार्थ्यांनी विचारले की शंका इथे येतील. आधी एक वर्ग बनवा.';
	@override String get createClass => 'वर्ग बनवा';
}

// Path: doubts.replyAll
class _Translations$doubts$replyAll$mr extends Translations$doubts$replyAll$en {
	_Translations$doubts$replyAll$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String title({required Object names}) => '${names} यांना एक उत्तर';
	@override String get hint => 'एकच उत्तर लिहा. प्रत्येक विद्यार्थी ते आपल्या शंकांमध्ये पाहील.';
	@override String get sendOne => 'पाठवा';
	@override String sendMany({required Object n}) => '${n} जणांना पाठवा';
}

// Path: doubts.stats
class _Translations$doubts$stats$mr extends Translations$doubts$stats$en {
	_Translations$doubts$stats$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get notTracked => 'अजून नोंदवले जात नाही';
	@override String get settled => 'या आठवड्यात Pilo ने स्वतः सोडवलेल्या शंका';
	@override String get passedOn => 'तुमच्याकडे आलेल्या, अजून खुल्या';
	@override String get noReplies => 'अजून उत्तरे नाहीत';
	@override String get median => 'तुमच्या उत्तराचा मध्यम वेळ';
}

// Path: doubts.summary
class _Translations$doubts$summary$mr extends Translations$doubts$summary$en {
	_Translations$doubts$summary$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get caughtUp => 'सगळे पाहून झाले. विद्यार्थ्यांच्या नवीन शंका इथे येतील.';
	@override String open({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} खुली शंका',
		other: '${n} खुल्या शंका',
	);
	@override String places({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} ठिकाणी',
		other: '${n} ठिकाणी',
	);
	@override String count({required Object doubts}) => '${doubts}.';
	@override String inPlaces({required Object doubts, required Object places}) => '${doubts}, ${places}.';
	@override String mostIn({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.',
		other: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.',
	);
	@override String get explainer => 'वर्ग आणि असाइनमेंटच्या प्रश्नानुसार गटवलेल्या. विद्यार्थी का थांबतात यावर Zuro चे मत Zuro जोडल्यावर येईल.';
	@override String get hear => 'ऐका';
	@override String get hearNotConnected => 'Zuro अजून जोडलेले नाही, त्यामुळे ते हे वाचून दाखवू शकत नाही. Zuro सेवा सुरू झाल्यावर ऐका चालेल.';
}

// Path: doubts.toasts
class _Translations$doubts$toasts$mr extends Translations$doubts$toasts$en {
	_Translations$doubts$toasts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String sent({required Object name}) => 'पाठवले. ${name} यांना ते त्यांच्या शंकांमध्ये दिसेल';
	@override String replied({required Object name}) => '${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल';
	@override String markedOne({required Object name}) => 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${name} यांना मिळेल';
	@override String markedMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्याला मिळेल',
		other: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्यांना मिळेल',
	);
	@override String groupSentOne({required Object name}) => 'पाठवले. ${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल';
	@override String groupSentMany({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'पाठवले. ${n} विद्यार्थ्याला तुमचे उत्तर त्याच्या शंकांमध्ये दिसेल',
		other: 'पाठवले. ${n} विद्यार्थ्यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल',
	);
}

// Path: home.doubts
class _Translations$home$doubts$mr extends Translations$home$doubts$en {
	_Translations$home$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'Pilo कडून आलेल्या शंका';
	@override String get empty => 'Pilo ला एखाद्या विद्यार्थ्याची शंका सूचनांनी सोडवता आली नाही, तर ती शंका इथे तुमच्याकडे येते.';
	@override String get open => 'शंका उघडा';
	@override String faceLabel({required Object name}) => '${name} च्या शंका उघडा';
	@override late final _Translations$home$doubts$headline$mr headline = _Translations$home$doubts$headline$mr._(_root);
	@override late final _Translations$home$doubts$meter$mr meter = _Translations$home$doubts$meter$mr._(_root);
}

// Path: home.firstClass
class _Translations$home$firstClass$mr extends Translations$home$firstClass$en {
	_Translations$home$firstClass$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'सुरुवात';
	@override String get title => 'तुमच्या पहिल्या वर्गाने सुरुवात करा.';
	@override String get body => 'एक वर्ग बनवा आणि त्याचा जॉइन कोड शेअर करा. विद्यार्थी काम जमा करू लागले की आजची तपासणी, उद्याचे वेळापत्रक आणि कोणाला मदत हवी आहे, सगळे इथे दिसेल.';
	@override String get button => 'वर्ग बनवा';
}

// Path: home.format
class _Translations$home$format$mr extends Translations$home$format$en {
	_Translations$home$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$format$about$mr about = _Translations$home$format$about$mr._(_root);
	@override late final _Translations$home$format$duration$mr duration = _Translations$home$format$duration$mr._(_root);
}

// Path: home.givenBack
class _Translations$home$givenBack$mr extends Translations$home$givenBack$en {
	_Translations$home$givenBack$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'या आठवड्यात वाचलेला वेळ';
	@override String get none => 'वस्तुनिष्ठ उत्तरे तुमच्यासाठी येताच तपासली जातात. वाचलेला वेळ इथे जमा होत जातो.';
	@override String evening({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरातून पूर्ण एक संध्याकाळ.',
		other: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरांतून पूर्ण एक संध्याकाळ.',
	);
	@override String from({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरातून.',
		other: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरांतून.',
	);
	@override String chart({required Object summary}) => 'रोज तुमच्यासाठी तपासलेली उत्तरे: ${summary}';
	@override String get today => 'आज';
	@override String get todayLower => 'आज';
	@override String tip({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${day} · तुमच्यासाठी ${n} उत्तर तपासले',
		other: '${day} · तुमच्यासाठी ${n} उत्तरे तपासली',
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
class _Translations$home$greeting$mr extends Translations$home$greeting$en {
	_Translations$home$greeting$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get morning => 'सुप्रभात';
	@override String get afternoon => 'नमस्कार';
	@override String get evening => 'शुभ संध्या';
	@override String named({required Object part, required Object name}) => '${part}, ${name}.';
	@override String plain({required Object part}) => '${part}.';
	@override late final _Translations$home$greeting$deskSetup$mr deskSetup = _Translations$home$greeting$deskSetup$mr._(_root);
	@override late final _Translations$home$greeting$deskClear$mr deskClear = _Translations$home$greeting$deskClear$mr._(_root);
	@override late final _Translations$home$greeting$deskBusy$mr deskBusy = _Translations$home$greeting$deskBusy$mr._(_root);
}

// Path: home.nextUp
class _Translations$home$nextUp$mr extends Translations$home$nextUp$en {
	_Translations$home$nextUp$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'पुढचे काम';
	@override String overlineAbout({required Object about}) => 'पुढचे काम · ${about}';
	@override String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} लिखित उत्तर तपासा',
		other: '${n} लिखित उत्तरे तपासा',
	);
	@override String markHandIns({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} जमा केलेले काम तपासा',
		other: '${n} जमा केलेली कामे तपासा',
	);
	@override String waiting({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} जमा केलेले काम तुमच्या तपासणीची वाट पाहत आहे.',
		other: '${n} जमा केलेली कामे तुमच्या तपासणीची वाट पाहत आहेत.',
	);
	@override String get start => 'तपासणी सुरू करा';
	@override String get later => 'नंतर';
	@override String get nothingTitle => 'तपासायला काही नाही.';
	@override String get nothingBody => 'मुदत संपलेली सर्व कामे तपासून झाली आहेत. नवीन कामे मुदत संपल्यावर इथे येतील.';
	@override String get setNew => 'नवीन काम द्या';
}

// Path: home.page
class _Translations$home$page$mr extends Translations$home$page$en {
	_Translations$home$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचा दिवस तयार होत आहे…';
	@override String get loadFailed => 'तुमचा दिवस लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get later => 'नंतरसाठी ठेवले. पुढच्या वेळी आजचे पेज उघडल्यावर हे पुन्हा दिसेल.';
}

// Path: home.progress
class _Translations$home$progress$mr extends Translations$home$progress$en {
	_Translations$home$progress$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get nothingTitle => 'आज काही नाही';
	@override String get nothingLine => 'तपासायला किंवा शिकवायला काही बाकी नाही. संध्याकाळ तुमची आहे.';
	@override String doneToday({required Object total, required Object done}) => 'आज ${total} पैकी ${done} पूर्ण';
	@override String get allDone => 'आणखी काही बाकी नाही. संध्याकाळ तुमची आहे.';
	@override String thenEvening({required Object left}) => '${left} त्यानंतर संध्याकाळ तुमची आहे.';
	@override late final _Translations$home$progress$left$mr left = _Translations$home$progress$left$mr._(_root);
}

// Path: home.tomorrow
class _Translations$home$tomorrow$mr extends Translations$home$tomorrow$en {
	_Translations$home$tomorrow$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String overline({required Object date}) => 'उद्या · ${date}';
	@override String get empty => 'वेळापत्रकात काही नाही. सत्र ठरवल्यावर ते वर्गातून जोडा.';
	@override String get openClasses => 'वर्ग उघडा';
	@override String more({required Object n}) => 'वर्गांमध्ये आणखी ${n}';
	@override String rowLabel({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. वर्ग उघडा';
	@override String rowLabelReady({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} तयार. वर्ग उघडा';
	@override late final _Translations$home$tomorrow$headline$mr headline = _Translations$home$tomorrow$headline$mr._(_root);
}

// Path: home.zuro
class _Translations$home$zuro$mr extends Translations$home$zuro$en {
	_Translations$home$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get questionTonight => 'आज रात्री आपण काय बनवू?';
	@override String get questionToday => 'आज आपण काय बनवू?';
	@override String get open => 'Zuro उघडा';
	@override String ask({required Object label}) => 'Zuro ला विचारा: ${label}';
	@override String get hint => 'विचारा, किंवा विद्यार्थी, पेपर किंवा फाइल जोडा';
	@override String get send => 'Zuro ला पाठवा';
	@override late final _Translations$home$zuro$suggest$mr suggest = _Translations$home$zuro$suggest$mr._(_root);
}

// Path: landing.ais
class _Translations$landing$ais$mr extends Translations$landing$ais$en {
	_Translations$landing$ais$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'दोन AI, एक वर्ग';
	@override String get title => 'Zuro शिक्षकासोबत काम करतो. Pilo विद्यार्थ्यासोबत बसतो.';
	@override String get lede => 'ते कधीच एकमेकांची जागा घेत नाहीत. Zuro मसुदे तयार करतो आणि निर्णय शिक्षकाचा असतो. Pilo सूचना देतो आणि विद्यार्थी स्वतः उत्तर शोधतो.';
	@override String get zuroTag => 'स्टाफ रूममधला तुमचा चुणचुणीत सहकारी';
	@override List<String> get zuroPoints => [
		'तुमच्या प्रश्नसंचातून काही मिनिटांत प्रश्नपत्रिका बनवतो',
		'कोणत्याही प्रश्नाचे नवे प्रकार बनवतो, बदल चिन्हांकित करून',
		'गुण आणि अभिप्रायाचे मसुदे लिहितो. तुम्ही तपासा, सुधारा आणि जाहीर करा',
		'सत्रातील प्रत्यक्ष कामावरून प्रगती पत्रके लिहितो',
	];
	@override String get piloTag => 'एक संयमी मोठा मित्र, केव्हाही';
	@override List<String> get piloPoints => [
		'उत्तर देण्याआधी सूचना देतो',
		'तुम्ही काय प्रयत्न केला ते विचारतो आणि जे बरोबर होते तिथून सुरुवात करतो',
		'एक-एक पाऊल, तुमच्या गतीने',
		'तुम्ही ज्या भाषेत विचार करता त्या भाषेत समजावतो',
	];
}

// Path: landing.closing
class _Translations$landing$closing$mr extends Translations$landing$closing$en {
	_Translations$landing$closing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमच्या संध्याकाळी परत मिळवा.';
	@override String get lede => 'काही मिनिटांत तुमचा पहिला वर्ग तयार करा. तुमचे स्वतःचे प्रश्न आणा, किंवा Zuro पासून सुरुवात करा.';
	@override String get getStarted => 'सुरू करा';
	@override String get signIn => 'साइन इन';
}

// Path: landing.features
class _Translations$landing$features$mr extends Translations$landing$features$en {
	_Translations$landing$features$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'हे काय करते';
	@override String get title => 'धड्यापासून प्रगती पत्रकापर्यंत, मधले सर्व काही.';
}

// Path: landing.footer
class _Translations$landing$footer$mr extends Translations$landing$footer$en {
	_Translations$landing$footer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get line => 'शिकवणे म्हणजे फक्त कागदपत्रे नव्हे. Tarklo, म्हणजे तर्क लो: विचार करून उत्तर शोधा.';
	@override String get madeFor => 'शिक्षक आणि विद्यार्थ्यांसाठी बनवले';
	@override String get productTitle => 'उत्पादन';
	@override String get zuro => 'शिक्षकांसाठी Zuro';
	@override String get pilo => 'विद्यार्थ्यांसाठी Pilo';
	@override String get features => 'हे काय करते';
	@override String get how => 'हे कसे काम करते';
	@override String get comingSoon => 'लवकरच येत आहे';
	@override late final _Translations$landing$footer$company$mr company = _Translations$landing$footer$company$mr._(_root);
	@override late final _Translations$landing$footer$help$mr help = _Translations$landing$footer$help$mr._(_root);
}

// Path: landing.hero
class _Translations$landing$hero$mr extends Translations$landing$hero$en {
	_Translations$landing$hero$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get badge => 'Zuro आणि Pilo यांना भेटा';
	@override String get eyebrow => 'शिक्षक आणि विद्यार्थ्यांसाठी एकच वर्ग';
	@override String get headlineLead => 'शिकवणे म्हणजे फक्त ';
	@override String get headlineMark => 'कागदपत्रे';
	@override String get headlineTail => ' नव्हे.';
	@override String get lede => 'Tarklo प्रश्नपत्रिका बनवते, तपासणीचे मसुदे तयार करते आणि अहवाल लिहिते, म्हणजे शिक्षकांना त्यांच्या संध्याकाळी परत मिळतात. विद्यार्थ्यांना एक संयमी शिक्षक मिळतो, जो एक-एक पाऊल टाकत विचार करायला मदत करतो.';
	@override String get getStarted => 'सुरू करा';
	@override String get seeHow => 'हे कसे चालते ते पहा';
	@override List<String> get claims => [
		'सुरू करणे मोफत',
		'English, हिन्दी, मराठी, தமிழ்',
		'वेब, Android आणि iOS',
	];
}

// Path: landing.how
class _Translations$landing$how$mr extends Translations$landing$how$en {
	_Translations$landing$how$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'हे कसे काम करते';
	@override String get title => 'बनवा. तपासा. त्यांना वाढताना पहा.';
	@override List<dynamic> get steps => [
		_Translations$landing$how$steps$0$mr._(_root),
		_Translations$landing$how$steps$1$mr._(_root),
		_Translations$landing$how$steps$2$mr._(_root),
	];
}

// Path: landing.marquee
class _Translations$landing$marquee$mr extends Translations$landing$marquee$en {
	_Translations$landing$marquee$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override List<String> get jobs => [
		'प्रश्नपत्रिका',
		'नवीन प्रकार',
		'तपासणी आणि अभिप्राय',
		'प्रगती पत्रक',
		'उपस्थिती',
		'धड्यांची योजना',
		'प्रश्नसंच',
		'वैयक्तिक शिकवणी',
	];
}

// Path: landing.nav
class _Translations$landing$nav$mr extends Translations$landing$nav$en {
	_Translations$landing$nav$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$nav$sections$mr sections = _Translations$landing$nav$sections$mr._(_root);
	@override String get getStarted => 'सुरू करा';
	@override String get signIn => 'साइन इन';
	@override String get openMenu => 'मेनू उघडा';
	@override String get closeMenu => 'मेनू बंद करा';
	@override String get home => 'Tarklo मुख्यपृष्ठ';
	@override String get language => 'भाषा';
}

// Path: landing.students
class _Translations$landing$students$mr extends Translations$landing$students$en {
	_Translations$landing$students$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'विद्यार्थ्यांसाठी';
	@override String get title => 'एका वेळी एक प्रश्न. लाल बॅज नाहीत.';
	@override String get lede => 'विद्यार्थ्यांच्या स्क्रीन जाणूनबुजून शांत ठेवल्या आहेत. एखादे उत्तर निवडा आणि Pilo कसा प्रतिसाद देतो ते पहा.';
	@override List<String> get points => [
		'प्रत्येक स्क्रीनवर एक काम, आणि त्याला किती वेळ लागेल ते',
		'अभिप्रायाची सुरुवात काय बरोबर होते त्यापासून',
		'“गुरुवारपर्यंत”, कधीही “उशीर झाला” नाही',
	];
}

// Path: papers.common
class _Translations$papers$common$mr extends Translations$papers$common$en {
	_Translations$papers$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get dismiss => 'बंद करा';
	@override String get cancel => 'रद्द करा';
}

// Path: papers.counts
class _Translations$papers$counts$mr extends Translations$papers$counts$en {
	_Translations$papers$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String papers({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} प्रश्नपत्रिका',
		other: '${value} प्रश्नपत्रिका',
	);
	@override String drafts({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} मसुदा',
		other: '${value} मसुदे',
	);
	@override String questions({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} प्रश्न',
		other: '${value} प्रश्न',
	);
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} गुण',
		other: '${value} गुण',
	);
	@override String parts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} भाग',
		other: '${n} भाग',
	);
}

// Path: papers.detail
class _Translations$papers$detail$mr extends Translations$papers$detail$en {
	_Translations$papers$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pick => 'इथे पाहण्यासाठी एक प्रश्नपत्रिका निवडा.';
	@override String get opening => 'प्रश्नपत्रिका उघडत आहे…';
	@override String get give => 'वर्गाला द्या';
	@override String get delete => 'प्रश्नपत्रिका हटवा';
	@override String get options => 'प्रश्नपत्रिकेचे पर्याय';
	@override String get download => 'PDF डाउनलोड करा';
	@override String get preparing => 'PDF तयार होत आहे…';
	@override String get downloaded => 'डाउनलोड झाले';
}

// Path: papers.drawer
class _Translations$papers$drawer$mr extends Translations$papers$drawer$en {
	_Translations$papers$drawer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रश्न जोडा';
	@override String get banks => 'प्रश्नसंच';
	@override String get past => 'आधीची असाइनमेंट';
	@override String get search => 'प्रश्न शोधा';
	@override String get anyDifficulty => 'कोणतीही काठिण्य पातळी';
	@override String addN({required Object questions, required Object marks}) => '${questions} जोडा · ${marks}';
	@override String get loadingBanks => 'तुमचे प्रश्नसंच लोड होत आहेत…';
	@override String get bankEmptyTitle => 'अजून प्रश्नसंच नाहीत.';
	@override String get bankEmptyBody => 'एक संच तयार करा आणि त्यात प्रश्न जोडा, मग ते इथे निवडा.';
	@override String get openBanks => 'प्रश्नसंच उघडा';
	@override String get allBanks => 'सर्व संच';
	@override String get allAssignments => 'सर्व असाइनमेंट';
	@override String get allTypes => 'सर्व प्रकार';
	@override String get loadingPast => 'आधीची असाइनमेंट लोड होत आहेत…';
	@override String get pastEmptyTitle => 'अजून आधीची असाइनमेंट नाहीत.';
	@override String get pastEmptyBody => 'असाइनमेंटची अंतिम तारीख उलटून गेल्यावर ती इथे दिसतात, आणि प्रत्येक प्रश्न किती जणांनी बरोबर सोडवला तेही.';
	@override String get noMatch => 'कोणताही प्रश्न जुळत नाही.';
	@override String get noAnswers => 'अजून उत्तरे नाहीत';
	@override String gotRight({required Object pct}) => '${pct} जणांनी बरोबर सोडवले';
	@override String get gone => 'आता तुमच्या प्रश्नसंचांत नाही';
	@override String get used => 'आधीच या प्रश्नपत्रिकेत आहे';
}

// Path: papers.errors
class _Translations$papers$errors$mr extends Translations$papers$errors$en {
	_Translations$papers$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get checkConnection => 'कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadPapers => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत.';
	@override String get openPaper => 'ही प्रश्नपत्रिका उघडता आली नाही.';
	@override String get createPaper => 'प्रश्नपत्रिका तयार करता आली नाही.';
	@override String get deletePaper => 'प्रश्नपत्रिका हटवता आली नाही.';
	@override String get saveChange => 'तो बदल जतन करता आला नाही.';
	@override String get makeSetB => 'Set B बनवता आला नाही.';
	@override String get gone => 'ही प्रश्नपत्रिका आता इथे नाही. कदाचित ती हटवली गेली असेल.';
	@override String get pdf => 'PDF तयार करता आली नाही. पुन्हा प्रयत्न करा.';
	@override String get markReady => 'PDF जतन केली आहे, पण प्रश्नपत्रिका तयार म्हणून नोंदवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadBanks => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get loadPast => 'आधीची असाइनमेंट लोड करता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: papers.form
class _Translations$papers$form$mr extends Translations$papers$form$en {
	_Translations$papers$form$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'नवीन प्रश्नपत्रिका';
	@override String get lead => 'मूलभूत गोष्टी ठरवा. नंतर काहीही बदलता येईल.';
	@override String get titleLabel => 'शीर्षक';
	@override String get titleHint => 'मासिक चाचणी · नोव्हेंबर';
	@override String get classLabel => 'वर्ग';
	@override String get time => 'वेळ (मिनिटे)';
	@override String get marks => 'एकूण गुण';
	@override String get zuroTitle => 'Zuro ला तयार करू द्या';
	@override String get zuroBody => 'Zuro गुणांनुसार तुमच्या प्रश्नसंचांतून प्रश्न निवडतो, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.';
	@override String get create => 'प्रश्नपत्रिका तयार करा';
	@override String get creating => 'तयार करत आहे…';
	@override String get titleMissing => 'प्रश्नपत्रिकेला शीर्षक द्या.';
	@override String get minutesInvalid => 'वेळ मिनिटांत लिहा, जास्तीत जास्त 600.';
	@override String get marksInvalid => 'एकूण गुण लिहा, जास्तीत जास्त 1000.';
}

// Path: papers.labels
class _Translations$papers$labels$mr extends Translations$papers$labels$en {
	_Translations$papers$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$papers$labels$type$mr type = _Translations$papers$labels$type$mr._(_root);
	@override late final _Translations$papers$labels$difficulty$mr difficulty = _Translations$papers$labels$difficulty$mr._(_root);
}

// Path: papers.list
class _Translations$papers$list$mr extends Translations$papers$list$en {
	_Translations$papers$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get all => 'सर्व';
	@override String get drafts => 'मसुदे';
	@override String get ready => 'तयार';
	@override String get empty => 'इथे अजून प्रश्नपत्रिका नाहीत.';
	@override String get group => 'प्रश्नपत्रिका';
	@override String get statusReady => 'तयार';
	@override String get statusDraft => 'मसुदा';
}

// Path: papers.meter
class _Translations$papers$meter$mr extends Translations$papers$meter$en {
	_Translations$papers$meter$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get adds => 'गुण बरोबर जुळतात';
	@override String over({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण जास्त',
		other: '${n} गुण जास्त',
	);
	@override String toGo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण बाकी',
		other: '${n} गुण बाकी',
	);
	@override String ofTotal({required Object target, required Object total}) => '${target} पैकी ${total} गुण';
	@override String semantic({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target} पैकी ${total} गुण. ${easy} सोपे, ${medium} मध्यम, ${hard} कठीण.';
	@override String easy({required Object value}) => '${value} सोपे';
	@override String medium({required Object value}) => '${value} मध्यम';
	@override String hard({required Object value}) => '${value} कठीण';
	@override String get none => 'अजून प्रश्न नाहीत';
	@override String toAnswer({required Object about}) => 'सोडवायला ${about}';
}

// Path: papers.page
class _Translations$papers$page$mr extends Translations$papers$page$en {
	_Translations$papers$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'पेपर';
	@override String get title => 'प्रश्नपत्रिका';
	@override String get newPaper => 'नवीन प्रश्नपत्रिका';
	@override String get loading => 'तुमच्या प्रश्नपत्रिका लोड होत आहेत…';
	@override String get emptyTitle => 'अजून प्रश्नपत्रिका नाहीत.';
	@override String get emptyBody => 'शीर्षक, वर्ग आणि गुण ठरवा, मग तुमच्या प्रश्नसंचांतून किंवा आधीच्या असाइनमेंटमधून प्रश्न जोडा.';
	@override String created({required Object title}) => '${title} तयार केले';
	@override String get deleted => 'प्रश्नपत्रिका हटवली';
	@override String get removed => 'प्रश्न काढला';
	@override String saved({required Object file}) => '${file} जतन केले';
	@override String savedWithKey({required Object file}) => '${file} उत्तरसूचीसह जतन केले';
	@override String added({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${section} मध्ये ${n} प्रश्न जोडला',
		other: '${section} मध्ये ${n} प्रश्न जोडले',
	);
	@override String get deleteTitle => 'ही प्रश्नपत्रिका हटवायची?';
	@override String deleteBody({required Object title}) => '${title} आणि त्याचे विभाग हटवले जातील. प्रश्न तुमच्या प्रश्नसंचांत राहतील.';
	@override String get deleteConfirm => 'प्रश्नपत्रिका हटवा';
}

// Path: papers.preview
class _Translations$papers$preview$mr extends Translations$papers$preview$en {
	_Translations$papers$preview$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get setA => 'Set A';
	@override String get setB => 'Set B';
	@override String get label => 'पूर्वावलोकन';
	@override String get answerKey => 'उत्तरसूची';
	@override String get empty => 'तुम्ही जोडलेले प्रश्न इथे दिसतील.';
}

// Path: papers.sections
class _Translations$papers$sections$mr extends Translations$papers$sections$en {
	_Translations$papers$sections$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'या विभागात अजून प्रश्न नाहीत.';
	@override String get add => 'प्रश्नसंच किंवा आधीच्या असाइनमेंटमधून जोडा';
	@override String rename({required Object name}) => '${name} चे नाव बदला';
	@override String get nameMissing => 'विभागाला नाव द्या.';
	@override String get nameHint => 'विभाग A';
	@override String get noteHint => 'वस्तुनिष्ठ प्रश्न';
	@override String get save => 'विभाग जतन करा';
	@override String get up => 'वर हलवा';
	@override String get down => 'खाली हलवा';
	@override String get remove => 'काढा';
}

// Path: papers.time
class _Translations$papers$time$mr extends Translations$papers$time$en {
	_Translations$papers$time$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String min({required Object n}) => '${n} मिनिटे';
	@override String hours({required Object h}) => '${h} तास';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} तास ${m} मिनिटे';
	@override String aboutMin({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String aboutHours({required Object h}) => 'सुमारे ${h} तास';
	@override String aboutHoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे';
	@override late final _Translations$papers$time$ago$mr ago = _Translations$papers$time$ago$mr._(_root);
	@override late final _Translations$papers$time$edited$mr edited = _Translations$papers$time$edited$mr._(_root);
}

// Path: papers.zuro
class _Translations$papers$zuro$mr extends Translations$papers$zuro$en {
	_Translations$papers$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String draftLine({required Object marks}) => 'मी ही प्रश्नपत्रिका तयार करू का? मी तुमच्या प्रश्नसंचांतून ${marks} गुणांनुसार प्रश्न निवडेन, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.';
	@override String get draftNotConnected => 'Zuro अजून जोडलेला नाही. Zuro सेवा सुरू झाल्यावर हे काम करेल.';
	@override String get setBReady => 'Set B तयार आहे: तेच प्रश्न आणि गुण, प्रत्येक पर्यायांची यादी नव्या क्रमाने. उत्तरसूची त्यानुसार बदलते.';
	@override String get setBNotConnected => 'Set B मधील संख्या बदलण्यासाठी Zuro लागतो, जो अजून जोडलेला नाही. Zuro सेवा सुरू झाल्यावर हे काम करेल.';
	@override String get setBOffer => 'दुसरा सेट हवा का, म्हणजे शेजारी बसलेल्यांना वेगळी प्रश्नपत्रिका मिळेल? मी पर्याय फेरबदल करेन आणि संख्या बदलेन.';
	@override String get draftButton => 'Zuro कडून तयार करून घ्या';
	@override String get setBButton => 'Set B बनवा';
	@override String get makingSetB => 'Set B बनत आहे…';
}

// Path: reports.assignments
class _Translations$reports$assignments$mr extends Translations$reports$assignments$en {
	_Translations$reports$assignments$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'असाइनमेंट';
	@override String get sub => 'सर्वात नवीन आधी';
	@override String get empty => 'अजून असाइनमेंट नाहीत';
	@override String get colAssignment => 'असाइनमेंट';
	@override String get colScore => 'स्कोअर';
	@override String get colAgainst => 'वर्गाच्या तुलनेत';
	@override String get colHandedIn => 'जमा केले';
	@override String get notMarked => 'तपासले नाही';
	@override String get noScore => 'स्कोअर नाही';
	@override String classPct({required Object pct}) => 'वर्ग ${pct}';
}

// Path: reports.chapters
class _Translations$reports$chapters$mr extends Translations$reports$chapters$en {
	_Translations$reports$chapters$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'धड्यानुसार';
	@override String get sub => 'सरासरी गुण. एखाद्यावर क्लिक करून Zuro ला त्याबद्दल विचारा.';
	@override String get emptyTitle => 'अजून धडे नाहीत';
	@override String get emptyBody => 'उत्तरे तपासली जातात तसे धडे भरत जातात.';
	@override String ask({required Object name}) => 'Zuro ला ${name} बद्दल विचारा';
	@override String get paler => 'फिकट पट्ट्या 60% पेक्षा कमी आहेत.';
	@override String tip({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${name}: ${n} उत्तरावर ${pct}',
		other: '${name}: ${n} उत्तरांवर ${pct}',
	);
	@override String rowLabel({required Object name, required Object pct}) => '${name}, ${pct}. Zuro ला याबद्दल विचारा';
	@override String studentSub({required Object name}) => 'पट्टी: ${name}. रेषा: वर्ग.';
	@override String studentTip({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (वर्ग ${classPct})';
}

// Path: reports.csv
class _Translations$reports$csv$mr extends Translations$reports$csv$en {
	_Translations$reports$csv$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarklo अहवाल';
	@override String get period => 'कालावधी';
	@override String range({required Object from, required Object to}) => '${from} ते ${to}';
	@override String get summary => 'सारांश';
	@override String get measure => 'मापदंड';
	@override String get value => 'मूल्य';
	@override String get change => 'मागील महिन्यापासून बदल (गुण)';
	@override String get average => 'सरासरी (%)';
	@override String get onTimeRate => 'वेळेवर जमा (%)';
	@override String get answersMarked => 'तपासलेली उत्तरे';
	@override String get autoMarked => 'आपोआप तपासलेली';
	@override String get toWatch => 'लक्ष द्यायचे विद्यार्थी';
	@override String get weekly => 'साप्ताहिक सरासरी (%)';
	@override String get weekStarting => 'आठवड्याची सुरुवात';
	@override String get chapters => 'धडे';
	@override String get chapter => 'धडा';
	@override String get answers => 'उत्तरे';
	@override String get byType => 'प्रश्नाच्या प्रकारानुसार सरासरी';
	@override String get type => 'प्रकार';
	@override String get latestTest => 'सर्वात अलीकडील चाचणी';
	@override String get score => 'स्कोअर (%)';
	@override String get needLook => 'ज्यांच्याकडे लक्ष हवे ते विद्यार्थी';
	@override String get student => 'विद्यार्थी';
	@override String get className => 'वर्ग';
	@override String get pointsDown => 'कमी झालेले गुण';
	@override String get trend => 'कल (%)';
	@override String get weakestChapter => 'सर्वात कमकुवत धडा';
	@override String get rollNo => 'रोल नं.';
	@override String get classAverage => 'वर्गाची सरासरी (%)';
	@override String get handedIn => 'जमा केले';
	@override String get onTime => 'वेळेवर';
	@override String get late => 'उशिरा';
	@override String get missing => 'जमा केले नाही';
	@override String get standing => 'स्थान';
	@override String standingOf({required Object total, required Object rank}) => '${total} पैकी ${rank}';
	@override String get work => 'काम';
	@override String get assignment => 'असाइनमेंट';
	@override String get due => 'मुदत';
	@override String get status => 'स्थिती';
	@override String get lostByType => 'प्रश्नाच्या प्रकारानुसार गेलेले गुण';
	@override String get lost => 'गेले';
	@override String get possible => 'एकूण';
}

// Path: reports.empty
class _Translations$reports$empty$mr extends Translations$reports$empty$en {
	_Translations$reports$empty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गुण जाहीर झाल्यावर अहवाल भरतात';
	@override String body({required Object period}) => '${period} काहीही तपासले गेले नाही. एखाद्या असाइनमेंटचे गुण जाहीर करा, किंवा आणखी मागे पाहा.';
	@override String bodyIn({required Object className, required Object period}) => '${className} मध्ये ${period} काहीही तपासले गेले नाही. एखाद्या असाइनमेंटचे गुण जाहीर करा, किंवा आणखी मागे पाहा.';
	@override String get showSixMonths => 'मागील 6 महिने दाखवा';
}

// Path: reports.errors
class _Translations$reports$errors$mr extends Translations$reports$errors$en {
	_Translations$reports$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get overview => 'अहवाल लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get student => 'या विद्यार्थ्याचा अहवाल लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get rosters => 'तुमचे विद्यार्थी लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get studentNotFound => 'तुमच्या वर्गांमध्ये हा विद्यार्थी सापडला नाही.';
	@override String get reportCards => 'रिपोर्ट कार्ड बनवता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get file => 'फाइल सेव्ह करता आली नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';
	@override String noStudents({required Object className}) => '${className} मध्ये अजून विद्यार्थी नाहीत.';
}

// Path: reports.export
class _Translations$reports$export$mr extends Translations$reports$export$en {
	_Translations$reports$export$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get export => 'एक्सपोर्ट';
	@override String get exporting => 'एक्सपोर्ट होत आहे…';
	@override String get reportAsPdf => 'अहवाल PDF मध्ये';
	@override String get marksSheet => 'गुण स्प्रेडशीटमध्ये';
	@override String get cardAsPdf => 'रिपोर्ट कार्ड PDF मध्ये';
	@override String get cardForEach => 'प्रत्येक विद्यार्थ्याचे रिपोर्ट कार्ड';
	@override String get pickClass => 'वर्ग निवडा';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get close => 'बंद करा';
	@override String get cancel => 'रद्द करा';
	@override String get whichClass => 'कोणत्या वर्गाची रिपोर्ट कार्डे?';
	@override String get oneClassAtATime => 'रिपोर्ट कार्डे एका वेळी एका वर्गाची बनतात, प्रत्येक विद्यार्थ्याचे एक पान.';
	@override String making({required Object className}) => '${className} ची रिपोर्ट कार्डे बनत आहेत';
	@override String finding({required Object className}) => '${className} मधील विद्यार्थी शोधत आहे…';
	@override String progress({required Object total, required Object done}) => '${total} पैकी ${done}';
	@override String savedCards({required Object className, required Object file}) => '${className} ची रिपोर्ट कार्डे ${file} म्हणून सेव्ह केली';
	@override String saved({required Object file}) => '${file} सेव्ह केली';
}

// Path: reports.filters
class _Translations$reports$filters$mr extends Translations$reports$filters$en {
	_Translations$reports$filters$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'वर्ग';
	@override String get oneStudent => 'एक विद्यार्थी';
	@override String get allClasses => 'सर्व वर्ग';
}

// Path: reports.format
class _Translations$reports$format$mr extends Translations$reports$format$en {
	_Translations$reports$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$format$due$mr due = _Translations$reports$format$due$mr._(_root);
}

// Path: reports.header
class _Translations$reports$header$mr extends Translations$reports$header$en {
	_Translations$reports$header$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'अहवाल';
	@override String get titleClasses => 'तुमच्या वर्गांची प्रगती';
	@override String titleStudent({required Object name}) => '${name} ची प्रगती';
	@override String get thisStudent => 'हा विद्यार्थी';
	@override String roll({required Object no}) => 'रोल नं. ${no}';
	@override String summaryAll({required Object classes, required Object students}) => '${classes}, ${students}';
	@override String summaryOne({required Object className, required Object students}) => '${className} · ${students}';
	@override String classCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} वर्ग',
		other: '${n} वर्ग',
	);
	@override String studentCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थी',
		other: '${n} विद्यार्थी',
	);
}

// Path: reports.kpi
class _Translations$reports$kpi$mr extends Translations$reports$kpi$en {
	_Translations$reports$kpi$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get average => 'सरासरी';
	@override String get classAverage => 'वर्गाची सरासरी';
	@override String get onTime => 'वेळेवर जमा केले';
	@override String get answersMarked => 'तपासलेली उत्तरे';
	@override String get toWatch => 'लक्ष द्यायचे विद्यार्थी';
	@override String autoMarked({required Object count}) => '${count} तुमच्यासाठी आपोआप तपासली';
	@override String get keepingUp => 'सगळे नीट चालले आहेत';
	@override String get watchRule => 'वर्गापेक्षा 10+ गुण कमी, किंवा घसरत आहेत';
	@override String get noEarlier => 'तुलनेसाठी आधीचे गुण नाहीत';
	@override String get noChange => 'बदल नाही';
	@override String noChangeNote({required Object note}) => '${note} बदल नाही';
	@override String get vsLastMonth => 'मागील महिन्याच्या तुलनेत';
	@override String points({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${sign}${n} गुण',
		other: '${sign}${n} गुण',
	);
}

// Path: reports.labels
class _Translations$reports$labels$mr extends Translations$reports$labels$en {
	_Translations$reports$labels$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$labels$status$mr status = _Translations$reports$labels$status$mr._(_root);
	@override late final _Translations$reports$labels$type$mr type = _Translations$reports$labels$type$mr._(_root);
	@override String standingTop({required Object pct}) => 'वरचे ${pct}%';
	@override String standingLower({required Object pct}) => 'खालचे ${pct}%';
	@override String ordinal({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('mr'))(n,
		one: '${n}',
		two: '${n}',
		few: '${n}',
		other: '${n}',
	);
}

// Path: reports.lost
class _Translations$reports$lost$mr extends Translations$reports$lost$en {
	_Translations$reports$lost$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गुण कुठे जातात';
	@override String sub({required Object period, required Object name}) => '${period} ${name} चे जे गुण गेले, ते प्रश्नाच्या प्रकारानुसार';
	@override String get noAnswers => 'अजून तपासलेली उत्तरे नाहीत.';
	@override String get noneLost => 'आतापर्यंत कोणतेही गुण गेले नाहीत.';
	@override String get lost => 'गेले';
	@override String ofMarks({required Object possible, required Object lost}) => '${possible} पैकी ${lost}';
	@override String label({required Object type, required Object possible, required Object lost}) => '${type}: ${possible} पैकी ${lost} गुण गेले';
}

// Path: reports.page
class _Translations$reports$page$mr extends Translations$reports$page$en {
	_Translations$reports$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचे अहवाल लोड होत आहेत…';
	@override String get loadingReport => 'अहवाल लोड होत आहे…';
	@override String get emptyTitle => 'अजून वर्ग नाहीत';
	@override String get emptyBody => 'वर्ग आणि त्याचे तपासलेले काम असले की अहवाल भरू लागतात. आधी एक वर्ग बनवा.';
	@override String get createClass => 'वर्ग बनवा';
}

// Path: reports.period
class _Translations$reports$period$mr extends Translations$reports$period$en {
	_Translations$reports$period$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$reports$period$label$mr label = _Translations$reports$period$label$mr._(_root);
	@override late final _Translations$reports$period$phrase$mr phrase = _Translations$reports$period$phrase$mr._(_root);
	@override String lastWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'मागील ${n} आठवडा',
		other: 'मागील ${n} आठवडे',
	);
	@override String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} आठवडा',
		other: '${n} आठवडे',
	);
	@override String semantic({required Object label}) => 'कालावधी: ${label}';
}

// Path: reports.picker
class _Translations$reports$picker$mr extends Translations$reports$picker$en {
	_Translations$reports$picker$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pick => 'विद्यार्थी निवडा';
	@override String label({required Object name}) => 'विद्यार्थी निवडा. सध्या ${name} दिसत आहे';
	@override String get find => 'विद्यार्थी शोधा';
	@override String get toWatch => 'लक्ष द्या';
	@override String get none => 'अजून कोणताही विद्यार्थी तुमच्या वर्गांत जोडला गेलेला नाही.';
	@override String noMatch({required Object query}) => '"${query}" शी जुळणारे कोणी नाही.';
	@override String item({required Object name, required Object className}) => '${name}, ${className}';
}

// Path: reports.spread
class _Translations$reports$spread$mr extends Translations$reports$spread$en {
	_Translations$reports$spread$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गुणांचा प्रसार';
	@override String get subNone => 'सर्वात अलीकडील तपासलेली चाचणी इथे दिसेल.';
	@override String sub({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${title} · ${className} · ${n} विद्यार्थी · सरासरी ${pct} (गडद पट्टी)',
		other: '${title} · ${className} · ${n} विद्यार्थी · सरासरी ${pct} (गडद पट्टी)',
	);
	@override String get emptyTitle => 'अजून तपासलेली चाचणी नाही';
	@override String get emptyBody => 'चाचणी तपासली की तिचे गुण इथे पसरलेले दिसतील.';
	@override String get byType => 'प्रश्नाच्या प्रकारानुसार';
	@override String get noType => 'अजून प्रकारानुसार कोणतीही उत्तरे तपासलेली नाहीत.';
	@override String band({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याला ${range} मिळाले',
		other: '${n} विद्यार्थ्यांना ${range} मिळाले',
	);
	@override String typeValue({required Object type, required Object pct}) => '${type}: ${pct}';
}

// Path: reports.student
class _Translations$reports$student$mr extends Translations$reports$student$en {
	_Translations$reports$student$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get noStudentsTitle => 'अजून विद्यार्थी नाहीत';
	@override String get noStudentsBody => 'विद्यार्थी तुमच्या एखाद्या वर्गात कोडने जोडले गेले की इथे दिसतील.';
	@override String get goClasses => 'वर्गांकडे जा';
	@override String noWorkTitle({required Object name}) => '${name} चे अजून काम नाही';
	@override String noWorkBody({required Object className}) => '${className} चे असाइनमेंट तपासून जाहीर केले की गुण इथे दिसतील.';
	@override String get draftNote => 'पालकांसाठी नोटचा मसुदा';
	@override String get card => 'रिपोर्ट कार्ड';
	@override String get making => 'बनवत आहे…';
	@override String drafting({required Object name}) => 'Zuro ${name} बद्दल नोटचा मसुदा बनवत आहे';
	@override String get noteTitle => 'पालकांसाठी नोट';
	@override String noteBody({required Object name}) => 'Zuro ${name} च्या अहवालावरून नोटचा मसुदा बनवते; तुम्ही त्यात बदल करता, मग ती ${name} च्या प्रोफाइलवरील पालकांच्या संपर्कावर जाते.';
	@override String onTimeOf({required Object total, required Object done}) => '${total} पैकी ${done}';
	@override String get nothingDue => 'अजून काही जमा करायचे नाही';
	@override String get neverLate => 'कधीही उशीर नाही';
	@override String late({required Object n}) => '${n} उशिरा';
	@override String missing({required Object n}) => '${n} जमा नाही';
	@override String classAverage({required Object pct}) => 'वर्गाची सरासरी ${pct}';
	@override String get pilo => 'Pilo सोबत सराव';
	@override String get notTracked => 'अजून नोंदवले जात नाही';
	@override String get piloNote => 'सराव नोंदवला जाऊ लागला की Pilo सोबतचे मिनिटे इथे दिसतील';
	@override String get standing => 'वर्गातील स्थान';
	@override String get standingNone => 'अजून पुरेसे गुण नाहीत';
	@override String standingLine({required Object className, required Object total, required Object rank}) => '${className} मध्ये सरासरीनुसार ${total} पैकी क्रमांक ${rank}';
}

// Path: reports.watchlist
class _Translations$reports$watchlist$mr extends Translations$reports$watchlist$en {
	_Translations$reports$watchlist$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ज्यांच्याकडे लक्ष हवे ते विद्यार्थी';
	@override String get sub => 'आपल्या वर्गापेक्षा 10 किंवा जास्त गुण कमी, किंवा अलीकडच्या कामात घसरण';
	@override String get none => 'सध्या कोणाकडे लक्ष देण्याची गरज नाही. कोणीही आपल्या वर्गापेक्षा 10 गुण कमी किंवा घसरत नाही.';
	@override String get student => 'विद्यार्थी';
	@override String get average => 'सरासरी';
	@override String get trend => 'कल';
	@override String get weakest => 'सर्वात कमकुवत';
	@override String openReport({required Object name}) => '${name} चा अहवाल उघडा';
	@override String avgLabel({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'सरासरी ${pct}, ${n} गुण खाली',
		other: 'सरासरी ${pct}, ${n} गुण खाली',
	);
	@override String trendLabel({required Object values}) => 'कल ${values}';
	@override String get practice => 'सराव संच';
	@override String get working => 'Zuro काम करत आहे';
	@override String get makePractice => 'सराव संच बनवा';
}

// Path: reports.weekly
class _Translations$reports$weekly$mr extends Translations$reports$weekly$en {
	_Translations$reports$weekly$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कालानुसार सरासरी';
	@override String get sub => 'तपासलेल्या कामाची साप्ताहिक सरासरी';
	@override String get all => 'सर्व';
	@override String get noMarks => 'गुण नाहीत';
	@override String weekOf({required Object date}) => '${date} चा आठवडा';
	@override String chart({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'साप्ताहिक सरासरीचा आलेख, ${n} आठवडा. शेवटचा आठवडा ${pct}. प्रत्येक आठवडा वाचण्यासाठी डावी आणि उजवी बाण कळ दाबा.',
		other: 'साप्ताहिक सरासरीचा आलेख, ${n} आठवडे. शेवटचा आठवडा ${pct}. प्रत्येक आठवडा वाचण्यासाठी डावी आणि उजवी बाण कळ दाबा.',
	);
	@override String get showNumbers => 'आकडे दाखवा';
	@override String get hideNumbers => 'आकडे लपवा';
	@override String get emptyTitle => 'दाखवायला आठवडे नाहीत';
	@override String get emptyBody => 'तपासलेले काम इथे आठवड्यानुसार दिसेल.';
	@override String get colWeek => 'आठवडा';
	@override String get colAll => 'सर्व';
	@override String get showAll => 'सर्व वर्ग दाखवा';
	@override String show({required Object className}) => '${className} दाखवा';
}

// Path: reports.work
class _Translations$reports$work$mr extends Translations$reports$work$en {
	_Translations$reports$work$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रत्येक कामाचा स्कोअर';
	@override String get sub => 'प्रत्येक असाइनमेंटचा स्कोअर, वर्गाच्या सरासरीच्या तुलनेत';
	@override String get classAverage => 'वर्गाची सरासरी';
	@override String get missing => 'जमा नाही';
	@override String get emptyTitle => 'अजून दाखवायला काही नाही';
	@override String get emptyBody => 'कामाची मुदत आली की ते इथे दिसेल.';
	@override String get notMarkedYet => 'अजून तपासले नाही';
	@override String get classShort => 'वर्ग';
	@override String get handedLate => 'उशिरा जमा केले';
	@override String chart({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} कामावरील ${name} चे स्कोअर, वर्गाच्या सरासरीच्या तुलनेत. प्रत्येक वाचण्यासाठी बाण कळा दाबा.',
		other: '${n} कामांवरील ${name} चे स्कोअर, वर्गाच्या सरासरीच्या तुलनेत. प्रत्येक वाचण्यासाठी बाण कळा दाबा.',
	);
}

// Path: reports.zuro
class _Translations$reports$zuro$mr extends Translations$reports$zuro$en {
	_Translations$reports$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get action => 'सराव संच बनवा';
	@override String get asking => 'Zuro ला विचारत आहे…';
	@override String get weakest => 'सर्वात कमकुवत धडा';
	@override String focusOverline({required Object name}) => 'Zuro · ${name}';
	@override String focusAll({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
		other: '${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
	);
	@override String focusIn({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
		other: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
	);
	@override String weakAll({required Object name, required Object pct}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String weakAllIn({required Object name, required Object pct, required Object className}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर (${className}). पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String weakIn({required Object className, required Object name, required Object pct}) => '${className} मध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String get none => 'अजून कोणताही धडा वेगळा दिसत नाही. आणखी उत्तरे तपासली की पुन्हा पाहण्यासारखा धडा इथे दिसेल.';
	@override String studentRead({required Object name}) => '${name} बद्दल Zuro चे मत';
	@override String studentBody({required Object name}) => '${name} बद्दल Zuro चे मत इथे येईल: काय चांगले चालले आहे, कोणत्या धड्यावर काम करायचे आणि त्याला जुळणारा सराव संच.';
}

// Path: teacherProfile.account
class _Translations$teacherProfile$account$mr extends Translations$teacherProfile$account$en {
	_Translations$teacherProfile$account$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'साइन इन आणि डिव्हाइस';
	@override String get signedIn => 'साइन इन खाते';
	@override String get password => 'पासवर्ड';
	@override String passwordHelp({required Object email}) => 'ईमेलने सेट करा किंवा बदला. आम्ही ${email} वर एक लिंक पाठवतो.';
	@override String get passwordButton => 'मला लिंक ईमेल करा';
	@override String get passwordSending => 'पाठवत आहे…';
	@override String get passwordSent => 'आम्ही तुम्हाला पासवर्ड सेट करण्याची लिंक ईमेल केली आहे';
	@override String get passwordError => 'ईमेल पाठवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get email => 'ईमेल पत्ता';
	@override String get emailHelp => 'तो बदलल्यावर नवीन पत्त्यावर पुष्टी पाठवली जाते. तोपर्यंत जुना पत्ता चालू राहतो.';
	@override String get devices => 'यावर साइन इन';
	@override String get thisDevice => 'हा ब्राउझर';
	@override String get thisDevicePill => 'हे डिव्हाइस';
	@override String get otherDevices => 'इतर डिव्हाइस अजून यादीत दिसत नाहीत.';
	@override String get signOut => 'साइन आउट';
	@override String get changeEmail => 'ईमेल बदला';
}

// Path: teacherProfile.billing
class _Translations$teacherProfile$billing$mr extends Translations$teacherProfile$billing$en {
	_Translations$teacherProfile$billing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्लॅन आणि बिलिंग';
	@override String get sub => 'विद्यार्थ्यांकडून कधीही शुल्क घेतले जात नाही आणि त्यांच्या तपासलेल्या कामावरचा त्यांचा प्रवेश कधी जात नाही.';
	@override String get soonTitle => 'बिलिंग अजून सुरू झालेली नाही';
	@override String get soonBody => 'सध्या कोणतेही शुल्क घेतले जात नाही. प्लॅन सुरू झाल्यावर इथे तुमचा प्लॅन, नूतनीकरण, इनव्हॉइस आणि पेमेंटची पद्धत दिसेल.';
	@override List<String> get points => [
		'तुमचा प्लॅन आणि तो कधी नूतनीकरण होतो',
		'या महिन्यात Zuro च्या किती कृती झाल्या',
		'GST डाउनलोडसह इनव्हॉइस',
		'पेमेंटची पद्धत',
	];
}

// Path: teacherProfile.data
class _Translations$teacherProfile$data$mr extends Translations$teacherProfile$data$en {
	_Translations$teacherProfile$data$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमचा डेटा';
	@override String get download => 'माझा डेटा डाउनलोड करा';
	@override String get downloadHelp => 'तुमची प्रोफाइल, सेटिंग्ज, वर्ग, असाइनमेंट आणि शंका, एकाच फाइलमध्ये.';
	@override String get downloadButton => 'डाउनलोड';
	@override String get downloading => 'तयार होत आहे…';
	@override String get downloaded => 'डाउनलोड झाले';
	@override String get downloadError => 'तुमचा डेटा डाउनलोड होऊ शकला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get delete => 'माझे खाते हटवा';
	@override String get deleteHelp => 'खाते हटवणे अजून अॅपमध्ये उपलब्ध नाही.';
}

// Path: teacherProfile.notify
class _Translations$teacherProfile$notify$mr extends Translations$teacherProfile$notify$en {
	_Translations$teacherProfile$notify$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'सूचना';
	@override String get sub => 'प्रत्येक सूचना तुमच्यापर्यंत कुठे पोहोचावी ते निवडा. खाते आणि सुरक्षेचे ईमेल नेहमी येतात, म्हणजे साइन इन अलर्ट किंवा पावती चुकत नाही.';
	@override String get colWhat => 'काय';
	@override String get colApp => 'Tarklo मध्ये';
	@override String get colEmail => 'ईमेल';
	@override String get required => 'आवश्यक';
	@override String inApp({required Object what}) => '${what}, Tarklo मध्ये';
	@override String byEmail({required Object what}) => '${what}, ईमेलने';
	@override late final _Translations$teacherProfile$notify$groups$mr groups = _Translations$teacherProfile$notify$groups$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$mr events = _Translations$teacherProfile$notify$events$mr._(_root);
	@override String get digestBefore => 'शंकांचा सारांश पाठवा';
	@override String get digestLabel => 'सारांशाची वेळ';
	@override String get weeklyBefore => 'साप्ताहिक सारांश';
	@override String get weeklyLabel => 'साप्ताहिक सारांशाचा दिवस';
	@override late final _Translations$teacherProfile$notify$weekly$mr weekly = _Translations$teacherProfile$notify$weekly$mr._(_root);
	@override String get quiet => 'शांत तास';
	@override String quietHelp({required Object from, required Object to}) => '${from} ते ${to} दरम्यान कोणत्याही सूचना किंवा ईमेल नाहीत.';
}

// Path: teacherProfile.page
class _Translations$teacherProfile$page$mr extends Translations$teacherProfile$page$en {
	_Translations$teacherProfile$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल आणि सेटिंग्ज';
	@override String get sub => 'तुमचे तपशील, Zuro तुमच्यासाठी कसे काम करतो, आम्ही तुम्हाला काय ईमेल करतो आणि तुमचा प्लॅन.';
	@override String get loading => 'तुमच्या सेटिंग्ज लोड होत आहेत…';
	@override String get loadError => 'सेटिंग्ज लोड होऊ शकल्या नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get saveError => 'हे सेव्ह होऊ शकले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get navLabel => 'सेटिंग्जचे भाग';
	@override String get soon => 'लवकरच';
	@override late final _Translations$teacherProfile$page$sections$mr sections = _Translations$teacherProfile$page$sections$mr._(_root);
}

// Path: teacherProfile.profile
class _Translations$teacherProfile$profile$mr extends Translations$teacherProfile$profile$en {
	_Translations$teacherProfile$profile$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get teacher => 'शिक्षक';
	@override String signedInAs({required Object email}) => '${email} ने साइन इन';
	@override String get changePhoto => 'फोटो बदला';
	@override String get photoSoon => 'फोटो अजून उपलब्ध नाहीत';
	@override String get displayName => 'विद्यार्थ्यांना दिसणारे नाव';
	@override String get displayNameHelp => 'वर्गाच्या पोस्ट आणि उत्तरांवर दिसते. खालून निवडा किंवा स्वतःचे लिहा.';
	@override String get firstName => 'पहिले नाव';
	@override String get lastName => 'आडनाव';
	@override String get phone => 'फोन';
	@override String get email => 'ईमेल';
	@override String get emailHelp => 'ते बदलण्यासाठी साइन इन आणि डिव्हाइस पहा.';
	@override String get language => 'Tarklo ची भाषा';
	@override String get languageHelp => 'बटणे, मेनू आणि Pilo काय म्हणतो ते. Hinglish निवडल्यास अॅप इंग्रजीतच राहते.';
	@override String get languageHinglish => 'Hinglish';
	@override String get bio => 'विद्यार्थी आणि पालकांसाठी एक ओळ';
	@override String get bioHint => 'भौतिकशास्त्र, इयत्ता 9 आणि 10. तुमच्या शंका Pilo कडे विचारा; मी दुसऱ्या सकाळपर्यंत उत्तर देतो/देते.';
	@override String get firstNameRequired => 'तुमचे पहिले नाव टाका.';
	@override String tooLong({required Object max}) => '${max} अक्षरांपेक्षा कमी ठेवा.';
	@override String get phoneChars => 'फक्त अंक टाका; हवे तर + आणि देश कोडही.';
	@override String get phoneLength => 'हा क्रमांक बरोबर वाटत नाही. तपासून पुन्हा प्रयत्न करा.';
	@override late final _Translations$teacherProfile$profile$suggest$mr suggest = _Translations$teacherProfile$profile$suggest$mr._(_root);
}

// Path: teacherProfile.school
class _Translations$teacherProfile$school$mr extends Translations$teacherProfile$school$en {
	_Translations$teacherProfile$school$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'शाळा';
	@override String get sub => 'शेअर केलेले प्रश्नसंच आणि वेळापत्रक तुमच्या शाळेकडून येतात. तुमचे स्वतःचे वर्ग आणि प्रश्नसंच तुमचेच राहतात.';
	@override String get soonTitle => 'शाळा अजून जोडलेल्या नाहीत';
	@override String get soonBody => 'तुमची शाळा Tarklo ला जोडली गेली की ती इथे दिसेल, तिने तुमच्यासोबत शेअर केलेल्या प्रश्नसंच आणि वेळापत्रकासह. तुमचे स्वतःचे वर्ग आणि प्रश्नसंच नेहमी तुमचेच राहतात.';
}

// Path: teacherProfile.teaching
class _Translations$teacherProfile$teaching$mr extends Translations$teacherProfile$teaching$en {
	_Translations$teacherProfile$teaching$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'शिकवणे';
	@override String get sub => 'Zuro याचा वापर प्रश्न निवडण्यासाठी, प्रश्नपत्रिका बनवण्यासाठी आणि तुमच्या तपासणीशी जुळवण्यासाठी करतो.';
	@override String get subjects => 'विषय';
	@override String get noSubjects => 'अजून कोणताही विषय नाही';
	@override String get addSubject => 'विषय जोडा';
	@override String removeSubject({required Object subject}) => '${subject} काढा';
	@override String get addTitle => 'एक विषय जोडा';
	@override String get addBody => 'Zuro याचा वापर प्रश्नसंच आणि प्रश्नपत्रिका सुचवण्यासाठी करतो.';
	@override String get addHint => 'उदाहरणार्थ: रसायनशास्त्र (इयत्ता 10)';
	@override String get add => 'जोडा';
	@override String get cancel => 'रद्द करा';
	@override String get board => 'बोर्ड';
	@override String get boardOther => 'राज्य बोर्ड, इतर';
	@override String get paperFormat => 'नेहमीचे प्रश्नपत्रिकेचे स्वरूप';
	@override String get formatSections => 'विभाग A, B, C (बोर्डसारखे)';
	@override String get formatList => 'प्रश्नांची एक यादी';
	@override String get roundMarks => 'गुण राउंड करा';
	@override String get roundWhole => 'पूर्ण गुण';
	@override String get roundHalf => 'अर्धे गुण';
	@override String get lateWork => 'उशिरा जमा केलेले काम';
	@override String get lateSeven => '7 दिवस घ्या, उशिरा जमा म्हणून चिन्हांकित';
	@override String get lateUntil => 'मी बंद करेपर्यंत घ्या';
	@override String get lateNone => 'घेऊ नका';
}

// Path: teacherProfile.zuro
class _Translations$teacherProfile$zuro$mr extends Translations$teacherProfile$zuro$en {
	_Translations$teacherProfile$zuro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro';
	@override String get introTitle => 'Zuro मसुदा बनवतो; निर्णय तुमचा.';
	@override String get introBody => 'तुम्ही पाठवत नाही तोपर्यंत काहीही विद्यार्थ्यांपर्यंत पोहोचत नाही. या सेटिंग्ज ठरवतात की Zuro कसा बोलतो आणि तुमच्यासाठी काय तयार ठेवतो.';
	@override String get language => 'Zuro ची भाषा';
	@override String get languageHelp => 'उत्तरे आणि आवाजासाठी. तुम्ही तरीही कोणत्याही भाषेत बोलू शकता.';
	@override String get langEn => 'इंग्रजी';
	@override String get langHinglish => 'Hinglish';
	@override String get langHi => 'हिन्दी';
	@override String get readBack => 'प्रत्येक बदलाआधी पुन्हा वाचून दाखवणे';
	@override String get readBackHelp => 'Zuro काय बनवेल, पाठवेल किंवा तपासेल ते सांगतो आणि तुमच्या होकाराची वाट पाहतो. नेहमी चालू.';
	@override String get draftMarks => 'लेखी उत्तरे येताच गुणांचा मसुदा बनवणे';
	@override String get draftMarksHelp => 'वर्गांमध्ये तुमच्या तपासणीसाठी तयार. तुम्ही जाहीर करेपर्यंत विद्यार्थ्यांना काही दिसत नाही.';
	@override String get groupDoubts => 'विद्यार्थ्यांच्या शंका विषयांमध्ये गटवणे';
	@override String get groupDoubtsHelp => 'शंका मध्ये विद्यार्थी कुठे अडतात ते दिसते, पुन्हा शिकवण्याच्या सूचनेसह.';
	@override String get readDocs => 'Zuro ला माझे अपलोड केलेले दस्तऐवज वाचू द्या';
	@override String get readDocsHelp => 'तुमचा अभ्यासक्रम, नोट्स आणि NCERT चे धडे, म्हणजे उत्तरांमध्ये पानाचा संदर्भ असतो.';
	@override String get voiceSpeed => 'Zuro च्या आवाजाचा वेग';
	@override String get voiceSpeedHelp => 'Zuro शी बोलण्यासाठी';
	@override String get slower => 'हळू';
	@override String get normal => 'सामान्य';
	@override String get faster => 'जलद';
}

// Path: assignments.due.presets
class _Translations$assignments$due$presets$mr extends Translations$assignments$due$presets$en {
	_Translations$assignments$due$presets$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'उद्या';
	@override String get monday => 'सोमवार';
	@override String get week => 'एका आठवड्यात';
	@override String get custom => 'तारीख निवडा';
}

// Path: assignments.due.times
class _Translations$assignments$due$times$mr extends Translations$assignments$due$times$en {
	_Translations$assignments$due$times$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get morning => 'सकाळी 9:00';
	@override String get afternoon => 'संध्याकाळी 5:00';
	@override String get night => 'रात्री 11:59';
}

// Path: assignments.due.picker
class _Translations$assignments$due$picker$mr extends Translations$assignments$due$picker$en {
	_Translations$assignments$due$picker$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get help => 'अंतिम तारीख';
	@override String get confirm => 'तारीख ठरवा';
}

// Path: assignments.due.latePicker
class _Translations$assignments$due$latePicker$mr extends Translations$assignments$due$latePicker$en {
	_Translations$assignments$due$latePicker$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get help => 'उशिरा जमा केलेले काम कोणत्या तारखेपर्यंत स्वीकारायचे';
	@override String get confirm => 'तारीख ठरवा';
}

// Path: assignments.errors.load
class _Translations$assignments$errors$load$mr extends Translations$assignments$errors$load$en {
	_Translations$assignments$errors$load$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get papers => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get paper => 'ती प्रश्नपत्रिका लोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get banks => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get questions => 'प्रश्न लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get past => 'आधीची असाइनमेंट लोड करता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: assignments.kinds.help
class _Translations$assignments$kinds$help$mr extends Translations$assignments$kinds$help$en {
	_Translations$assignments$kinds$help$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'कमी दडपणाचा, घरी सरावासाठी.';
	@override String get worksheet => 'वर्गातील काम किंवा गृहपाठ.';
	@override String get test => 'चाचणीत Pilo च्या सूचना सुरुवातीला बंद असतात.';
	@override String get quiz => 'एका विषयावर छोटी तपासणी.';
	@override String get practiceSet => 'एखाद्या विद्यार्थ्याने विचारलेल्या विषयावर अतिरिक्त सराव.';
}

// Path: assignments.labels.type
class _Translations$assignments$labels$type$mr extends Translations$assignments$labels$type$en {
	_Translations$assignments$labels$type$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी';
	@override String get fillBlank => 'रिकाम्या जागा';
	@override String get match => 'जोड्या';
	@override String get ordering => 'क्रम';
	@override String get group => 'गट';
}

// Path: assignments.labels.difficulty
class _Translations$assignments$labels$difficulty$mr extends Translations$assignments$labels$difficulty$en {
	_Translations$assignments$labels$difficulty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get easy => 'सोपे';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठीण';
}

// Path: assignments.questions.tabs
class _Translations$assignments$questions$tabs$mr extends Translations$assignments$questions$tabs$en {
	_Translations$assignments$questions$tabs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get paper => 'प्रश्नपत्रिका';
	@override String get bank => 'प्रश्नसंच';
	@override String get past => 'आधीची असाइनमेंट';
	@override String get paperShort => 'प्रश्नपत्रिका';
	@override String get bankShort => 'संच';
	@override String get pastShort => 'जुने काम';
}

// Path: assignments.review.rows
class _Translations$assignments$review$rows$mr extends Translations$assignments$review$rows$en {
	_Translations$assignments$review$rows$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'वर्ग';
	@override String get questions => 'प्रश्न';
	@override String get marks => 'गुण';
	@override String get title => 'शीर्षक';
	@override String get kind => 'प्रकार';
	@override String get instructions => 'सूचना';
	@override String get due => 'अंतिम तारीख';
	@override String get options => 'पर्याय';
}

// Path: assignments.review.editRow
class _Translations$assignments$review$editRow$mr extends Translations$assignments$review$editRow$en {
	_Translations$assignments$review$editRow$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'वर्ग बदला';
	@override String get questions => 'प्रश्न बदला';
	@override String get marks => 'गुण बदला';
	@override String get title => 'शीर्षक बदला';
	@override String get kind => 'प्रकार बदला';
	@override String get instructions => 'सूचना बदला';
	@override String get due => 'अंतिम तारीख बदला';
	@override String get options => 'पर्याय बदला';
}

// Path: assignments.sources.bank
class _Translations$assignments$sources$bank$mr extends Translations$assignments$sources$bank$en {
	_Translations$assignments$sources$bank$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचे प्रश्नसंच लोड होत आहेत…';
	@override String get emptyTitle => 'अजून प्रश्नसंच नाहीत.';
	@override String get emptyBody => 'एखाद्या संचात प्रश्न जोडा, मग ते इथे निवडा.';
	@override String get openBanks => 'प्रश्नसंच उघडा';
	@override String get allBanks => 'सर्व संच';
	@override String get allTypes => 'सर्व प्रकार';
	@override String get noMatch => 'कोणताही प्रश्न जुळत नाही.';
	@override String get noneInBank => 'या संचात अजून प्रश्न नाहीत.';
}

// Path: assignments.sources.paper
class _Translations$assignments$sources$paper$mr extends Translations$assignments$sources$paper$en {
	_Translations$assignments$sources$paper$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमच्या प्रश्नपत्रिका लोड होत आहेत…';
	@override String get emptyTitle => 'इथे अजून प्रश्नपत्रिका नाहीत.';
	@override String get emptyBody => 'प्रश्नपत्रिका विभागात एक तयार करा, किंवा तुमच्या प्रश्नसंचातून निवडा.';
	@override String get openPapers => 'प्रश्नपत्रिका उघडा';
	@override String get tip => 'प्रश्नपत्रिका वापरल्यावर तिचे सर्व प्रश्न जोडले जातात. तरीही तुम्ही एकेक प्रश्न काढू किंवा जोडू शकता.';
	@override String allIn({required Object title}) => '${title} मधील प्रत्येक प्रश्न आधीच जोडलेला आहे.';
	@override String added({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${title} मधून ${n} प्रश्न जोडला',
		other: '${title} मधून ${n} प्रश्न जोडले',
	);
	@override String get draft => 'मसुदा';
	@override String get addedButton => 'जोडले';
	@override String get use => 'ही प्रश्नपत्रिका वापरा';
	@override String get adding => 'जोडत आहे…';
	@override String open({required Object title, required Object meta}) => '${title} उघडा, ${meta}';
	@override String get loadingOne => 'प्रश्नपत्रिका लोड होत आहे…';
	@override String get allAdded => 'सर्व जोडले';
	@override String addAll({required Object count}) => 'सर्व ${count} जोडा';
	@override String get noQuestions => 'या प्रश्नपत्रिकेत अजून प्रश्न नाहीत.';
	@override String get allPapers => 'सर्व प्रश्नपत्रिका';
}

// Path: assignments.sources.past
class _Translations$assignments$sources$past$mr extends Translations$assignments$sources$past$en {
	_Translations$assignments$sources$past$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'आधीची असाइनमेंट लोड होत आहेत…';
	@override String get emptyTitle => 'अजून आधीची असाइनमेंट नाहीत.';
	@override String get emptyBody => 'असाइनमेंट बंद झाल्यावर त्यातील प्रश्न इथे दिसतील, आणि प्रत्येक प्रश्न किती जणांनी बरोबर सोडवला तेही.';
	@override String get noQuestions => 'या असाइनमेंटमध्ये प्रश्न नव्हते.';
	@override String get noMatch => 'कोणताही प्रश्न जुळत नाही.';
	@override String noAnswers({required Object name}) => '${name} कडून अजून उत्तरे आली नाहीत';
	@override String right({required Object name, required Object rate}) => '${name} मधील ${rate} जणांनी बरोबर सोडवले';
	@override String rightOn({required Object name, required Object rate, required Object date}) => '${name} मधील ${rate} जणांनी ${date} रोजी बरोबर सोडवले';
}

// Path: assignments.summary.mix
class _Translations$assignments$summary$mix$mr extends Translations$assignments$summary$mix$en {
	_Translations$assignments$summary$mix$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String mcq({required Object n}) => '${n} MCQ';
	@override String msq({required Object n}) => '${n} MSQ';
	@override String nat({required Object n}) => '${n} संख्यात्मक';
	@override String subjective({required Object n}) => '${n} लेखी';
	@override String fillBlank({required Object n}) => '${n} रिकाम्या जागा भरा';
	@override String match({required Object n}) => '${n} जोड्या लावा';
	@override String ordering({required Object n}) => '${n} क्रमाने लावा';
	@override String groups({required Object groups, required Object parts}) => '${groups}, एकूण ${parts}';
}

// Path: assignments.summary.options
class _Translations$assignments$summary$options$mr extends Translations$assignments$summary$options$en {
	_Translations$assignments$summary$options$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get late => 'उशिरा जमा केलेले काम स्वीकारले जाते';
	@override String lateUntil({required Object date}) => '${date} पर्यंत उशिरा जमा केलेले काम स्वीकारले जाते';
	@override String get shuffle => 'प्रत्येक विद्यार्थ्यासाठी फेरबदल केलेले';
	@override String get pilo => 'Pilo च्या सूचना चालू';
	@override String get answers => 'बंद झाल्यावर उत्तरे दिसतात';
	@override String get none => 'काहीही नाही';
}

// Path: assignments.summary.due
class _Translations$assignments$summary$due$mr extends Translations$assignments$summary$due$en {
	_Translations$assignments$summary$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज जमा करायचे आहे';
	@override String get tomorrow => 'उद्या जमा करायचे आहे';
	@override String day({required Object day}) => '${day} पर्यंत जमा करायचे आहे';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
}

// Path: auth.form.busy
class _Translations$auth$form$busy$mr extends Translations$auth$form$busy$en {
	_Translations$auth$form$busy$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get signIn => 'साइन इन होत आहे…';
	@override String get create => 'खाते तयार होत आहे…';
	@override String get send => 'पाठवत आहे…';
	@override String get verify => 'तपासत आहे…';
}

// Path: banks.editor.assertion
class _Translations$banks$editor$assertion$mr extends Translations$banks$editor$assertion$en {
	_Translations$banks$editor$assertion$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get assertion => 'विधान (A)';
	@override String get assertionHint => 'घरगुती वायरिंगसाठी तांब्याचा वापर होतो.';
	@override String get reason => 'कारण (R)';
	@override String get reasonHint => 'तांब्याची विशिष्ट रोधकता कमी असते.';
	@override String get correct => 'बरोबर पर्याय';
	@override String get help => 'चारही प्रमाणित पर्याय तुमच्यासाठी भरलेले आहेत. ते याच फॉर्ममध्ये बदलता येतात.';
	@override String get writeAssertion => 'विधान लिहा.';
	@override String get writeReason => 'कारण लिहा.';
	@override List<String> get options => [
		'A आणि R दोन्ही बरोबर आहेत, R हे A चे स्पष्टीकरण आहे',
		'A आणि R दोन्ही बरोबर आहेत, पण R हे A चे स्पष्टीकरण नाही',
		'A बरोबर आहे, R चूक आहे',
		'A चूक आहे, R बरोबर आहे',
	];
}

// Path: banks.editor.blanks
class _Translations$banks$editor$blanks$mr extends Translations$banks$editor$blanks$en {
	_Translations$banks$editor$blanks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get sentence => 'वाक्य';
	@override String hint({required Object blank}) => 'विद्युतभाराचे SI एकक ${blank} आहे.';
	@override String get insert => 'कर्सरच्या जागी रिकामी जागा घाला';
	@override String insertHelp({required Object a, required Object b}) => 'रिकाम्या जागा ${a}, ${b} अशा दिसतात. एक रिकामी जागा एका शब्दाच्या उत्तरासाठीही चालते.';
	@override String get accepted => 'मान्य उत्तरे';
	@override String get addFirst => 'उत्तरे ठरवण्यासाठी वाक्यात एक रिकामी जागा जोडा.';
	@override String get matchHelp => 'मजकुराची जुळणी लहान-मोठी अक्षरे आणि जास्तीच्या मोकळ्या जागा न पाहता होते. संख्यांसाठी तुम्ही त्रुटी मर्यादा ठरवू शकता.';
	@override String get preview => 'तुमचे वाक्य इथे दिसेल.';
	@override String get text => 'मजकूर';
	@override String get number => 'संख्या';
	@override String get separate => 'उत्तरे स्वल्पविरामाने वेगळी करा';
	@override String get tolerance => 'त्रुटी मर्यादा ±';
	@override String get writeSentence => 'वाक्य लिहा.';
	@override String addBlank({required Object button}) => '${button} वापरून किमान एक रिकामी जागा जोडा.';
	@override String gaps({required Object first, required Object last}) => 'रिकाम्या जागांना खंड न पडता ${first} ते ${last} असे क्रमांक द्या.';
	@override String get needAnswer => 'किमान एक मान्य उत्तर द्या.';
	@override String get numbersOnly => 'संख्येच्या रिकाम्या जागेत फक्त संख्या चालतात.';
	@override String get tolZero => '0 किंवा त्याहून जास्त त्रुटी मर्यादा वापरा.';
}

// Path: banks.editor.choice
class _Translations$banks$editor$choice$mr extends Translations$banks$editor$choice$en {
	_Translations$banks$editor$choice$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcqHint => 'मंडलातील विद्युतधारा कोणते उपकरण मोजते?';
	@override String get msqHint => 'यांपैकी कोणत्या गोष्टींवर रोध अवलंबून असतो? सर्व योग्य पर्याय निवडा.';
	@override String get options => 'पर्याय';
	@override String get tickMany => 'प्रत्येक बरोबर उत्तरावर खूण करा.';
	@override String get tickOne => 'बरोबर उत्तरावर खूण करा.';
	@override String option({required Object letter}) => 'पर्याय ${letter}';
	@override String optionRight({required Object letter}) => 'पर्याय ${letter} बरोबर आहे';
	@override String removeOption({required Object letter}) => 'पर्याय ${letter} काढा';
	@override String get addOption => 'पर्याय जोडा';
	@override String get rightAnswer => 'बरोबर उत्तर';
	@override String get markRight => 'बरोबर म्हणून खूण करा';
	@override String get needTwo => 'किमान 2 पर्याय जोडा.';
	@override String get pickRight => 'बरोबर उत्तर निवडा.';
	@override String get tickOneRight => 'किमान एक बरोबर उत्तरावर खूण करा.';
}

// Path: banks.editor.fields
class _Translations$banks$editor$fields$mr extends Translations$banks$editor$fields$en {
	_Translations$banks$editor$fields$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get question => 'प्रश्न';
	@override String get writeQuestion => 'प्रश्न लिहा.';
	@override String get answer => 'उत्तर';
	@override String get marking => 'गुणदान';
	@override String get studentsSee => 'विद्यार्थी हे पाहतील';
	@override String get fillEvery => 'प्रत्येक घटक भरा, किंवा रिकामे घटक काढून टाका.';
}

// Path: banks.editor.group
class _Translations$banks$editor$group$mr extends Translations$banks$editor$group$en {
	_Translations$banks$editor$group$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get needTitle => 'गटाला एक शीर्षक किंवा उतारा द्या.';
	@override String get title => 'शीर्षक';
	@override String get titleHint => 'मंडल वाचणे';
	@override String get passage => 'उतारा, माहिती किंवा आकृती';
	@override String get passageHint => 'एक विद्यार्थी 6 V ची बॅटरी आणि दोन रोधक अँमीटरसह श्रेणीत जोडतो…';
	@override String get passageHelp => 'भागांच्या वर, एकदाच छापला जातो.';
	@override String get parts => 'भाग';
	@override String get noParts => 'अजून भाग नाहीत. पहिला भाग त्याच्या प्रकारानुसार जोडा.';
	@override String get addPart => 'भाग जोडा';
	@override String get partsHelp => 'भाग एकाच क्रमांकाखाली (a), (b), (c) असे छापले जातात. गुण भागांच्या गुणांची बेरीज असतात. तुम्ही बाहेर काढलेला भाग संचात स्वतंत्र प्रश्न म्हणून राहतो.';
	@override String get save => 'गट जतन करा';
	@override String get untitledPart => 'शीर्षक नसलेला भाग';
	@override String editPart({required Object part}) => 'भाग ${part} संपादित करा';
	@override String moveUp({required Object part}) => 'भाग ${part} वर हलवा';
	@override String moveDown({required Object part}) => 'भाग ${part} खाली हलवा';
	@override String takeOut({required Object part}) => 'भाग ${part} गटातून बाहेर काढा';
}

// Path: banks.editor.match
class _Translations$banks$editor$match$mr extends Translations$banks$editor$match$en {
	_Translations$banks$editor$match$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'यादी I मधील प्रत्येक राशीची यादी II मधील तिच्या SI एककाशी जोडी लावा.';
	@override String get kind => 'प्रकार';
	@override String get oneToOne => 'एकास एक';
	@override String get matrix => 'मॅट्रिक्स मॅच';
	@override String get oneHelp => 'यादी II मधील प्रत्येक घटक एकदाच वापरला जातो, जसे बहुतेक बोर्डाच्या प्रश्नपत्रिकांमध्ये असते.';
	@override String get manyHelp => 'एक ओळ अनेक घटकांशी जुळू शकते, जसे JEE च्या मॅट्रिक्स मॅचमध्ये.';
	@override String get lengths => 'दोन्ही याद्या वेगवेगळ्या लांबीच्या असू शकतात.';
	@override String get key => 'उत्तरसूची';
	@override String get keyHelp => 'जिथे यादी I ची ओळ यादी II च्या घटकाशी जुळते तिथे खूण करा.';
	@override String get wrongTick => 'एक चुकीची जादा खूण एक बरोबर खूण रद्द करते.';
	@override String item({required Object label}) => 'घटक ${label}';
	@override String remove({required Object label}) => '${label} काढा';
	@override String get addToI => 'यादी I मध्ये जोडा';
	@override String get addToII => 'यादी II मध्ये जोडा';
	@override String matches({required Object a, required Object b}) => '${a} ची जुळणी ${b} शी';
	@override String get tickOne => 'उत्तरसूचीत किमान एक जुळणीवर खूण करा.';
}

// Path: banks.editor.nat
class _Translations$banks$editor$nat$mr extends Translations$banks$editor$nat$en {
	_Translations$banks$editor$nat$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => '12 Ω रोध असलेल्या तारेतून 0.5 A विद्युतधारा वाहते. तिच्या दोन टोकांमधील विभवांतर काढा.';
	@override String get tolerance => 'त्रुटी मर्यादा';
	@override String get toleranceHelp => '± दोन्ही बाजूंना मान्य';
	@override String get note => 'त्रुटी मर्यादेत येणाऱ्या कोणत्याही उत्तराला विद्यार्थ्यांना गुण मिळतात. गरज असल्यास एकक लिहा.';
	@override String get giveAnswer => 'उत्तर द्या.';
	@override String get numberZero => '0 किंवा त्याहून मोठी संख्या वापरा.';
}

// Path: banks.editor.ordering
class _Translations$banks$editor$ordering$mr extends Translations$banks$editor$ordering$en {
	_Translations$banks$editor$ordering$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'जलचक्रातील टप्पे योग्य क्रमाने लावा.';
	@override String get items => 'घटक, योग्य क्रमाने';
	@override String get addItem => 'घटक जोडा';
	@override String get help => 'तुम्ही लिहिलेला क्रम हेच उत्तर आहे. विद्यार्थ्यांना ते बदलून दिसतात. क्रम बदलण्यासाठी पकड ओढा, किंवा बाणांचा वापर करा.';
	@override String get adjacent => 'बरोबर क्रमातील प्रत्येक लगतच्या जोडीचा वाटा मिळतो, त्यामुळे सुरुवातीच्या एका चुकीने थोडेच नुकसान होते.';
	@override String get perPosition => 'आपल्या अचूक जागी असलेल्या प्रत्येक घटकाचा वाटा मिळतो.';
	@override String get allOrNothing => 'संपूर्ण क्रम बरोबर असेल तरच गुण मिळतात.';
	@override String get dontConvert => 'बदलू नका';
	@override String get convert => 'MCQ मध्ये बदला';
	@override String get drag => 'क्रम बदलण्यासाठी ओढा';
	@override String item({required Object n}) => 'घटक ${n}';
	@override String moveUp({required Object n}) => 'घटक ${n} वर हलवा';
	@override String moveDown({required Object n}) => 'घटक ${n} खाली हलवा';
	@override String remove({required Object n}) => 'घटक ${n} काढा';
	@override String get needThree => 'चार वेगळे क्रम बनवण्यासाठी MCQ ला किमान 3 घटक लागतात.';
	@override String get fillAll => 'चारही क्रम पाहण्यासाठी प्रत्येक घटक भरा.';
	@override String get savedNote => 'जतन केल्यावर हा याच संचात वेगळा MCQ म्हणून जतन होईल. बरोबर क्रम हिरव्या रंगात आहे.';
	@override String get needTwo => 'किमान 2 घटक जोडा.';
	@override String get convertNeed => 'MCQ ला किमान 3 घटक लागतात.';
}

// Path: banks.editor.points
class _Translations$banks$editor$points$mr extends Translations$banks$editor$points$en {
	_Translations$banks$editor$points$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गुणदान मुद्दे';
	@override String get help => 'पूर्ण उत्तरात काय सांगणे आवश्यक आहे, आणि प्रत्येकाचे गुण.';
	@override String get placeholder => 'अँमीटर श्रेणीत';
	@override String remove({required Object n}) => 'गुणदान मुद्दा ${n} काढा';
	@override String get add => 'गुणदान मुद्दा जोडा';
	@override String sum({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'मुद्द्यांची बेरीज ${total} गुणांपैकी ${sum} आहे.',
		other: 'मुद्द्यांची बेरीज ${total} गुणांपैकी ${sum} आहे.',
	);
}

// Path: banks.editor.shell
class _Translations$banks$editor$shell$mr extends Translations$banks$editor$shell$en {
	_Translations$banks$editor$shell$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String edit({required Object kind}) => 'संपादित करा · ${kind}';
	@override String create({required Object kind}) => 'नवीन · ${kind}';
	@override String partOf({required Object bank, required Object group}) => '${bank} मधील ${group}';
	@override String get loading => 'प्रश्न लोड होत आहे…';
	@override String get save => 'प्रश्न जतन करा';
	@override String get variables => 'चल';
	@override String get variablesNote => 'Zuro नवे प्रकार बनवताना हे बदलतो. त्यांची नावे कुरळ्या कंसात आहेत तशीच ठेवा.';
	@override String get marks => 'गुण';
	@override String get difficulty => 'काठिण्य पातळी';
}

// Path: banks.editor.trueFalse
class _Translations$banks$editor$trueFalse$mr extends Translations$banks$editor$trueFalse$en {
	_Translations$banks$editor$trueFalse$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get statement => 'विधान';
	@override String get hint => 'प्रकाश काचेत हवेपेक्षा वेगाने जातो.';
	@override String get isLabel => 'विधान आहे';
	@override String get trueLabel => 'बरोबर';
	@override String get falseLabel => 'चूक';
	@override String get help => 'दोन पर्यायांचा MCQ म्हणून जतन होतो, त्यामुळे तो MCQ सारखाच छापला आणि तपासला जातो.';
	@override String get write => 'विधान लिहा.';
}

// Path: banks.editor.working
class _Translations$banks$editor$working$mr extends Translations$banks$editor$working$en {
	_Translations$banks$editor$working$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'विद्यार्थ्याची कृती';
	@override String get help => 'विद्यार्थ्यांना त्यांच्या पद्धतीचा फोटो किंवा PDF अपलोड करायला सांगा. आपोआप तपासल्या जाणाऱ्या उत्तरावर याचा परिणाम होत नाही.';
	@override String get notNeeded => 'गरज नाही';
	@override String get optionalLabel => 'ऐच्छिक';
	@override String get requiredLabel => 'आवश्यक';
	@override String get marksFor => 'कृतीसाठी गुण';
	@override String ofPoints({required Object points}) => '${points} पैकी';
	@override String get files => 'चित्रे किंवा PDF · कमाल 3 फाइल · कृती तुम्ही तपासता';
}

// Path: banks.editor.written
class _Translations$banks$editor$written$mr extends Translations$banks$editor$written$en {
	_Translations$banks$editor$written$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'ओमचा नियम सांगा आणि तो पडताळण्याचा एक प्रयोग वर्णन करा.';
	@override String get essayHint => 'फ्यूज घरगुती मंडलाचे संरक्षण कसे करतो ते स्पष्ट करा.';
	@override String get fewest => 'किमान शब्द';
	@override String get most => 'कमाल शब्द';
	@override String get linesHelp => 'प्रश्नपत्रिकेत साधारण प्रत्येक 12 शब्दांसाठी एक ओळ सोडली जाते.';
	@override String get strong => 'चांगल्या उत्तरात काय असावे';
	@override String get ideal => 'आदर्श उत्तर';
	@override String get essayIdealHint => 'विद्युतधारा खूप जास्त झाल्यास फ्यूज वितळतो आणि तारा तापण्याआधी मंडल तुटते…';
	@override String get idealHint => 'एखाद्या वाहकातून जाणारी विद्युतधारा त्याच्या दोन टोकांमधील विभवांतराच्या समप्रमाणात असते…';
	@override String get sayStrong => 'चांगल्या उत्तरात काय असावे ते सांगा.';
	@override String get writeIdeal => 'आदर्श उत्तर लिहा.';
	@override String get wholeNumber => 'पूर्ण संख्या वापरा.';
	@override String get atLeastFewest => 'किमान शब्दसंख्येइतके तरी.';
}

// Path: banks.labels.sort
class _Translations$banks$labels$sort$mr extends Translations$banks$labels$sort$en {
	_Translations$banks$labels$sort$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get newest => 'सर्वात नवीन आधी';
	@override String get hardest => 'सर्वात कठीण आधी';
	@override String get mostMarks => 'सर्वाधिक गुण आधी';
	@override String get byType => 'प्रकारानुसार';
}

// Path: banks.labels.difficulty
class _Translations$banks$labels$difficulty$mr extends Translations$banks$labels$difficulty$en {
	_Translations$banks$labels$difficulty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get easy => 'सोपे';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठीण';
}

// Path: banks.scoring.name
class _Translations$banks$scoring$name$mr extends Translations$banks$scoring$name$en {
	_Translations$banks$scoring$name$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'प्रति जोडी';
	@override String get perRow => 'प्रति ओळ';
	@override String get adjacentPairs => 'लगतच्या जोड्या';
	@override String get perPosition => 'प्रति स्थान';
	@override String get allOrNothing => 'सर्व किंवा काहीच नाही';
}

// Path: banks.scoring.matchRule
class _Translations$banks$scoring$matchRule$mr extends Translations$banks$scoring$matchRule$en {
	_Translations$banks$scoring$matchRule$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get perPair => 'प्रत्येक बरोबर जोडीला तिचा वाटा मिळतो.';
	@override String get perRow => 'एका ओळीचे गुण तेव्हाच मिळतात जेव्हा तिच्यातील प्रत्येक जुळणी बरोबर असते.';
	@override String get allOrNothing => 'प्रत्येक जुळणी बरोबर असेल तरच गुण मिळतात.';
}

// Path: banks.types.long
class _Translations$banks$types$long$mr extends Translations$banks$types$long$en {
	_Translations$banks$types$long$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'बहुपर्यायी';
	@override String get msq => 'सर्व योग्य पर्याय निवडा';
	@override String get nat => 'संख्यात्मक उत्तर';
	@override String get subjective => 'लेखी उत्तर';
	@override String get fillBlank => 'रिकाम्या जागा भरा';
	@override String get match => 'जोड्या लावा';
	@override String get ordering => 'क्रमाने लावा';
	@override String get group => 'प्रश्न गट';
}

// Path: banks.types.short
class _Translations$banks$types$short$mr extends Translations$banks$types$short$en {
	_Translations$banks$types$short$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी';
	@override String get fillBlank => 'रिकाम्या जागा';
	@override String get match => 'जोड्या';
	@override String get ordering => 'क्रम';
	@override String get group => 'गट';
}

// Path: banks.types.kind
class _Translations$banks$types$kind$mr extends Translations$banks$types$kind$en {
	_Translations$banks$types$kind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'बरोबर की चूक';
	@override String get assertionReason => 'विधान आणि कारण';
	@override String get essay => 'निबंध किंवा दीर्घ उत्तर';
}

// Path: classes.assignment.chip
class _Translations$classes$assignment$chip$mr extends Translations$classes$assignment$chip$en {
	_Translations$classes$assignment$chip$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get missing => 'राहिले';
	@override String get notIn => 'जमा नाही';
	@override String get toMark => 'तपासायचे';
	@override String get handedIn => 'जमा केले';
	@override String get handedInLate => 'उशिरा जमा केले';
	@override String get notHandedIn => 'अजून जमा केले नाही';
	@override String scoreOf({required Object points, required Object score}) => '${points} पैकी ${score}';
	@override String get released => 'जाहीर';
	@override String get reminded => 'आठवण दिली';
	@override String openAnswers({required Object tip}) => '${tip}. त्यांची उत्तरे उघडा';
}

// Path: classes.assignment.detail
class _Translations$classes$assignment$detail$mr extends Translations$classes$assignment$detail$en {
	_Translations$classes$assignment$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get openName => 'त्यांची उत्तरे पाहण्यासाठी आणि नोंद लिहिण्यासाठी नाव उघडा.';
	@override String noStudents({required Object name}) => '${name} मध्ये अजून विद्यार्थी नाहीत.';
	@override String remind({required Object n}) => 'जमा न केलेल्या ${n} जणांना आठवण करा';
	@override String get reminding => 'आठवण करून देत आहे…';
	@override String release({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण जाहीर करा',
		other: '${n} गुण जाहीर करा',
	);
	@override String get releasing => 'जाहीर होत आहेत…';
	@override String get noNewMarks => 'जाहीर करण्यासाठी नवीन गुण नाहीत';
	@override String releasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याला गुण जाहीर केले',
		other: '${n} विद्यार्थ्यांना गुण जाहीर केले',
	);
	@override String marksReleasedTo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याला गुण जाहीर झाले आहेत',
		other: '${n} विद्यार्थ्यांना गुण जाहीर झाले आहेत',
	);
	@override String get review => 'गुण तपासा';
	@override String get delete => 'असाइनमेंट हटवा';
	@override String get options => 'असाइनमेंटचे पर्याय';
	@override String deleted({required Object title}) => '${title} हटवले';
}

// Path: classes.assignment.draft
class _Translations$classes$assignment$draft$mr extends Translations$classes$assignment$draft$en {
	_Translations$classes$assignment$draft$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get asSet => 'ठरवलेले';
	@override String assigned({required Object name, required Object date}) => '${name} ला असाइन केले, अंतिम तारीख ${date}';
	@override String get deleted => 'मसुदा हटवला';
	@override String hint({required Object name}) => 'अजून असाइन केलेले नाही. ${name} ला पाठवण्यासाठी अंतिम तारीख निवडा.';
	@override String assign({required Object name}) => '${name} ला असाइन करा';
	@override String get assigning => 'असाइन होत आहे…';
	@override String get delete => 'मसुदा हटवा';
	@override String get options => 'मसुद्याचे पर्याय';
}

// Path: classes.attendance.cols
class _Translations$classes$attendance$cols$mr extends Translations$classes$attendance$cols$en {
	_Translations$classes$attendance$cols$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get student => 'विद्यार्थी';
	@override String get session => 'हे सत्र';
	@override String get month => 'या महिन्यात';
	@override String get last5 => 'मागील 5';
}

// Path: classes.format.relDay
class _Translations$classes$format$relDay$mr extends Translations$classes$format$relDay$en {
	_Translations$classes$format$relDay$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: classes.format.due
class _Translations$classes$format$due$mr extends Translations$classes$format$due$en {
	_Translations$classes$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String get today => 'आज जमा करायचे आहे';
	@override String get tomorrow => 'उद्या जमा करायचे आहे';
	@override String inDays({required Object days}) => '${days} दिवसांत जमा करायचे आहे';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
}

// Path: classes.format.ago
class _Translations$classes$format$ago$mr extends Translations$classes$format$ago$en {
	_Translations$classes$format$ago$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच';
	@override String minutes({required Object n}) => '${n} मिनिटांपूर्वी';
	@override String hours({required Object n}) => '${n} तासांपूर्वी';
}

// Path: classes.format.preset
class _Translations$classes$format$preset$mr extends Translations$classes$format$preset$en {
	_Translations$classes$format$preset$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tomorrow => 'उद्या';
	@override String get in3Days => '3 दिवसांत';
	@override String get inAWeek => 'एका आठवड्यात';
}

// Path: classes.format.lateWork
class _Translations$classes$format$lateWork$mr extends Translations$classes$format$lateWork$en {
	_Translations$classes$format$lateWork$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get accepted => 'उशिरा जमा केलेले काम स्वीकारले जाते';
	@override String until({required Object date, required Object time}) => 'उशिरा जमा केलेले काम ${date}, ${time} पर्यंत स्वीकारले जाते';
}

// Path: classes.header.tabs
class _Translations$classes$header$tabs$mr extends Translations$classes$header$tabs$en {
	_Translations$classes$header$tabs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get stream => 'स्ट्रीम';
	@override String get assignments => 'असाइनमेंट';
	@override String get students => 'विद्यार्थी';
	@override String get attendance => 'हजेरी';
	@override String get marks => 'गुण';
	@override String get materials => 'साहित्य';
}

// Path: classes.labels.attendance
class _Translations$classes$labels$attendance$mr extends Translations$classes$labels$attendance$en {
	_Translations$classes$labels$attendance$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get present => 'हजर';
	@override String get late => 'उशिरा';
	@override String get absent => 'गैरहजर';
	@override String get notMarked => 'नोंद नाही';
}

// Path: classes.labels.kind
class _Translations$classes$labels$kind$mr extends Translations$classes$labels$kind$en {
	_Translations$classes$labels$kind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
}

// Path: classes.labels.group
class _Translations$classes$labels$group$mr extends Translations$classes$labels$group$en {
	_Translations$classes$labels$group$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'तपासायचे';
	@override String get comingUp => 'येणारे';
	@override String get done => 'पूर्ण';
	@override String get drafts => 'मसुदे';
}

// Path: classes.labels.type
class _Translations$classes$labels$type$mr extends Translations$classes$labels$type$en {
	_Translations$classes$labels$type$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी';
	@override String get fillBlank => 'रिकाम्या जागा भरा';
	@override String get match => 'जोड्या लावा';
	@override String get ordering => 'क्रमाने लावा';
	@override String get group => 'प्रश्न गट';
}

// Path: classes.labels.preset
class _Translations$classes$labels$preset$mr extends Translations$classes$labels$preset$en {
	_Translations$classes$labels$preset$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'बरोबर की चूक';
	@override String get assertionReason => 'विधान आणि कारण';
	@override String get essay => 'निबंध';
}

// Path: classes.marking.answer
class _Translations$classes$marking$answer$mr extends Translations$classes$marking$answer$en {
	_Translations$classes$marking$answer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get noAnswerWritten => 'उत्तर लिहिलेले नाही.';
	@override String get noAnswer => 'उत्तर नाही';
	@override String get tickRight => 'बरोबर';
	@override String get tickWrong => 'चूक';
	@override String get key => 'उत्तरसूची';
	@override String keyLine({required Object items}) => 'उत्तरसूची: ${items}';
	@override String get rightOrder => 'बरोबर क्रम';
	@override String rightOrderLine({required Object items}) => 'बरोबर क्रम: ${items}';
	@override String blank({required Object id, required Object answer, required Object verdict}) => 'रिकामी जागा ${id}: ${answer}, ${verdict}';
	@override String get leftEmpty => 'रिकामे सोडले';
	@override String get empty => 'रिकामे';
	@override String get notMatched => 'जोडी लावली नाही';
	@override String get shared => 'प्रत्येक भागासाठी समान';
	@override String get working => 'कृती';
	@override String get workingMissing => 'कृती आली नाही';
	@override String workingPhoto({required Object name}) => 'कृतीचा फोटो ${name}';
	@override String get close => 'बंद करा';
	@override String downloaded({required Object name}) => '${name} डाउनलोड झाली';
	@override String downloadFailed({required Object name}) => '${name} डाउनलोड करता आली नाही. पुन्हा प्रयत्न करा.';
	@override String download({required Object name}) => '${name} डाउनलोड करा';
}

// Path: classes.marking.card
class _Translations$classes$marking$card$mr extends Translations$classes$marking$card$en {
	_Translations$classes$marking$card$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get marked => 'तपासले';
	@override String get toMark => 'तपासायचे';
	@override String get setMark => 'जतन करण्यासाठी गुण द्या';
	@override String get feedbackHint => 'विद्यार्थ्यासाठी अभिप्राय (ऐच्छिक)';
	@override String get saveChanges => 'बदल जतन करा';
	@override String get saveMark => 'गुण जतन करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get saved => 'जतन केले';
	@override String get correct => 'बरोबर';
	@override String get partlyRight => 'अंशतः बरोबर';
	@override String get notCorrect => 'बरोबर नाही';
	@override String get autoMarked => 'आपोआप तपासले';
	@override String autoScore({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${total} पैकी ${auto} आपोआप तपासले — पद्धतीचा गुण तुमचा आहे',
		other: '${total} पैकी ${auto} आपोआप तपासले — पद्धतीचे ${n} गुण तुमचे आहेत',
	);
}

// Path: classes.marking.drawer
class _Translations$classes$marking$drawer$mr extends Translations$classes$marking$drawer$en {
	_Translations$classes$marking$drawer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro कडून तपासा';
	@override String get loading => 'उत्तरे लोड होत आहेत…';
	@override String get noneTitle => 'अजून काहीही जमा नाही';
	@override String get noneBody => 'विद्यार्थी जमा करतील तसे उत्तरे येथे दिसतील.';
	@override String toMarkSubtitle({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${title} · ${n} उत्तर तपासायचे',
		other: '${title} · ${n} उत्तरे तपासायची',
	);
	@override String markedOf({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} पैकी ${done} उत्तर तपासले',
		other: '${n} पैकी ${done} उत्तरे तपासली',
	);
	@override String get done => 'झाले';
	@override String get reviewLater => 'नंतर तपासा';
	@override String autoMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'उत्तर आपोआप तपासले जाते. प्रत्येक विद्यार्थ्याची कृती पाहा, पद्धतीचा गुण जोडा, मग जतन करा.',
		other: 'उत्तर आपोआप तपासले जाते. प्रत्येक विद्यार्थ्याची कृती पाहा, पद्धतीचे ${n} गुण जोडा, मग जतन करा.',
	);
	@override String get subjectiveNoPoints => 'स्टेपरने प्रत्येक गुण ठरवा, अभिप्रायाची एक ओळ जोडा, मग जतन करा.';
	@override String get subjectivePoints => 'प्रत्येक उत्तर जे गुणांकन मुद्दे पूर्ण करते त्यावर टिक करा. स्टेपरने बदलेपर्यंत गुण टिकनुसार राहतात.';
	@override String autoOnly({required Object type}) => '${type} उत्तरे विद्यार्थी जमा करताच आपोआप तपासली जातात.';
	@override String get noAnswers => 'या प्रश्नाची अजून उत्तरे नाहीत.';
	@override String chipPending({required Object type, required Object total, required Object pending}) => '${type} · ${total} पैकी ${pending} तपासायचे';
	@override String chipDone({required Object type}) => '${type} · सर्व तपासले';
	@override String get workingRequired => 'कृती दाखवणे आवश्यक';
	@override String get workingOptional => 'कृती दाखवणे ऐच्छिक';
	@override String get markingPoints => 'गुणांकन मुद्दे';
	@override String get modelAnswer => 'आदर्श उत्तर';
}

// Path: classes.marking.handIn
class _Translations$classes$marking$handIn$mr extends Translations$classes$marking$handIn$en {
	_Translations$classes$marking$handIn$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String handedInAt({required Object date, required Object time}) => '${date}, ${time} ला जमा केले';
	@override String get late => 'उशिरा';
	@override String noAnswers({required Object name}) => '${name} यांचे अजून उत्तर नाही.';
	@override String get theirAnswer => 'त्यांचे उत्तर';
	@override String score({required Object points, required Object score}) => '${points} पैकी ${score}';
	@override String scoreReleased({required Object points, required Object score}) => '${points} पैकी ${score} · जाहीर';
	@override String get close => 'बंद करा';
	@override String get noteTitle => 'विद्यार्थ्यासाठी नोंद';
	@override String noteReleased({required Object name}) => 'गुण जाहीर झाले आहेत, म्हणून ${name} यांना ही नोंद लगेच दिसेल.';
	@override String noteHeld({required Object name}) => 'तुम्ही गुण जाहीर कराल तेव्हा ${name} यांना ही नोंद दिसेल.';
	@override String get noteHint => 'काय चांगले झाले आणि पुढे कशावर काम करायचे';
	@override String get saveNote => 'नोंद जतन करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get saved => 'जतन केले';
}

// Path: classes.marks.cell
class _Translations$classes$marks$cell$mr extends Translations$classes$marks$cell$en {
	_Translations$classes$marks$cell$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get toMark => 'तपासायचे';
	@override String get missing => 'राहिले';
	@override String get notIn => 'जमा नाही';
}

// Path: classes.marks.detail
class _Translations$classes$marks$detail$mr extends Translations$classes$marks$detail$en {
	_Translations$classes$marks$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String score({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)';
	@override String scoreLate({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), उशिरा';
	@override String get toMark => 'जमा केले, तपासायचे';
	@override String get missing => 'राहिले';
	@override String get notIn => 'अजून जमा केले नाही';
}

// Path: classes.students.cols
class _Translations$classes$students$cols$mr extends Translations$classes$students$cols$en {
	_Translations$classes$students$cols$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get roll => 'रोल';
	@override String get student => 'विद्यार्थी';
	@override String get average => 'सरासरी';
	@override String get onTime => 'वेळेवर';
	@override String get trend => 'प्रवृत्ती';
	@override String get flags => 'इशारे';
	@override String get lastSeen => 'शेवटचे पाहिले';
}

// Path: doubts.format.about
class _Translations$doubts$format$about$mr extends Translations$doubts$format$about$en {
	_Translations$doubts$format$about$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String hours({required Object h}) => 'सुमारे ${h} तास';
	@override String hoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे';
}

// Path: doubts.format.ago
class _Translations$doubts$format$ago$mr extends Translations$doubts$format$ago$en {
	_Translations$doubts$format$ago$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच';
	@override String minutes({required Object n}) => '${n} मिनिटांपूर्वी';
	@override String hours({required Object n}) => '${n} तासांपूर्वी';
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: doubts.labels.kind
class _Translations$doubts$labels$kind$mr extends Translations$doubts$labels$kind$en {
	_Translations$doubts$labels$kind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get extension => 'आणखी वेळ मागितला';
	@override String get markQuery => 'गुणांबद्दल विचारले';
}

// Path: doubts.labels.status
class _Translations$doubts$labels$status$mr extends Translations$doubts$labels$status$en {
	_Translations$doubts$labels$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get answered => 'उत्तर दिले';
	@override String get inClass => 'वर्गात';
	@override String get solved => 'सुटले';
	@override String get withdrawn => 'मागे घेतले';
	@override String get open => 'खुले';
}

// Path: home.doubts.headline
class _Translations$home$doubts$headline$mr extends Translations$home$doubts$headline$en {
	_Translations$home$doubts$headline$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'खुल्या शंका नाहीत';
	@override String fromStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुमच्या विद्यार्थ्यांची ${n} खुली शंका',
		other: 'तुमच्या विद्यार्थ्यांच्या ${n} खुल्या शंका',
	);
	@override String whoName({required Object name}) => '${name} ने';
	@override String whoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थ्याने',
		other: '${n} विद्यार्थ्यांनी',
	);
	@override String inClass({required Object className, required Object who}) => '${className} मधील ${who}';
	@override String hasOne({required Object who}) => '${who} शंका विचारली आहे';
	@override String hasMany({required Object who}) => '${who} शंका विचारल्या आहेत';
	@override String askedQ({required Object who, required Object q}) => '${who} Q${q} बद्दल विचारले';
	@override String askedTitle({required Object who, required Object title}) => '${who} ${title} बद्दल विचारले';
	@override String get sameQuestion => 'त्याच प्रश्ना';
}

// Path: home.doubts.meter
class _Translations$home$doubts$meter$mr extends Translations$home$doubts$meter$en {
	_Translations$home$doubts$meter$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String total({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} खुली शंका',
		other: '${n} खुल्या शंका',
	);
	@override String onTitle({required Object total, required Object title}) => '${total}, ${title} वर';
	@override String fromClass({required Object total, required Object n, required Object className}) => '${total} पैकी ${n} ${className} मधील';
	@override String onPlace({required Object total, required Object n, required Object place}) => '${total} पैकी ${n} ${place} वर';
}

// Path: home.format.about
class _Translations$home$format$about$mr extends Translations$home$format$about$en {
	_Translations$home$format$about$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String hours({required Object h}) => 'सुमारे ${h} तास';
	@override String hoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे';
}

// Path: home.format.duration
class _Translations$home$format$duration$mr extends Translations$home$format$duration$en {
	_Translations$home$format$duration$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object m}) => '${m} मि';
	@override String hours({required Object h}) => '${h} ता';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} ता ${m} मि';
}

// Path: home.greeting.deskSetup
class _Translations$home$greeting$deskSetup$mr extends Translations$home$greeting$deskSetup$en {
	_Translations$home$greeting$deskSetup$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get lead => 'चला,';
	@override String get marked => 'तुमची सुरुवात करून देऊ.';
}

// Path: home.greeting.deskClear
class _Translations$home$greeting$deskClear$mr extends Translations$home$greeting$deskClear$en {
	_Translations$home$greeting$deskClear$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get lead => 'तुमचा डेस्क';
	@override String get marked => 'रिकामा आहे.';
}

// Path: home.greeting.deskBusy
class _Translations$home$greeting$deskBusy$mr extends Translations$home$greeting$deskBusy$en {
	_Translations$home$greeting$deskBusy$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get lead => 'चला,';
	@override String get marked => 'डेस्क रिकामा करू.';
}

// Path: home.progress.left
class _Translations$home$progress$left$mr extends Translations$home$progress$left$en {
	_Translations$home$progress$left$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get fewMinutes => 'फक्त काही मिनिटे उरली आहेत.';
	@override String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'सुमारे ${n} मिनिट उरले आहे.',
		other: 'सुमारे ${n} मिनिटे उरली आहेत.',
	);
	@override String hours({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'सुमारे ${n} तास उरला आहे.',
		other: 'सुमारे ${n} तास उरले आहेत.',
	);
	@override String hoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे उरली आहेत.';
}

// Path: home.tomorrow.headline
class _Translations$home$tomorrow$headline$mr extends Translations$home$tomorrow$headline$en {
	_Translations$home$tomorrow$headline$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'उद्या वर्ग नाही';
	@override String allReady({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} वर्ग, तयार',
		other: '${n} वर्ग, सर्व तयार',
	);
	@override String toPrepare({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} वर्गाची तयारी बाकी',
		other: '${n} वर्गांची तयारी बाकी',
	);
	@override String someReady({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} वर्ग, ${ready} तयार',
		other: '${n} वर्ग, ${ready} तयार',
	);
}

// Path: home.zuro.suggest
class _Translations$home$zuro$suggest$mr extends Translations$home$zuro$suggest$en {
	_Translations$home$zuro$suggest$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String recap({required Object chapter}) => '${chapter} वर 10 मिनिटांची उजळणी';
	@override String recapFor({required Object className, required Object chapter}) => '${className} साठी ${chapter} वर 10 मिनिटांची उजळणी';
	@override String feedback({required Object title}) => '${title} साठी फीडबॅकचे मसुदे';
	@override String warmUp({required Object title}) => '${title} साठी वॉर्म-अप क्विझ';
	@override String reportCard({required Object name}) => '${name} चे रिपोर्ट कार्ड';
	@override List<String> get defaults => [
		'10 प्रश्नांचा सराव संच',
		'माझ्या बँकमधून एक घटक चाचणी',
		'एका वर्गाची रिपोर्ट कार्डे',
	];
}

// Path: landing.footer.company
class _Translations$landing$footer$company$mr extends Translations$landing$footer$company$en {
	_Translations$landing$footer$company$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कंपनी';
	@override String get about => 'आमच्याबद्दल';
	@override String get contact => 'संपर्क';
	@override String get careers => 'करिअर';
}

// Path: landing.footer.help
class _Translations$landing$footer$help$mr extends Translations$landing$footer$help$en {
	_Translations$landing$footer$help$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'मदत';
	@override String get helpCentre => 'मदत केंद्र';
	@override String get privacy => 'गोपनीयता धोरण';
	@override String get terms => 'अटी';
}

// Path: landing.how.steps.0
class _Translations$landing$how$steps$0$mr extends Translations$landing$how$steps$0$en {
	_Translations$landing$how$steps$0$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'बनवा';
	@override String get body => 'तुमच्या प्रश्नसंचातून प्रश्न निवडा किंवा Zuro ला सांगा. प्रकारांमुळे प्रत्येक विद्यार्थी प्रामाणिक राहतो, अतिरिक्त कामाशिवाय.';
}

// Path: landing.how.steps.1
class _Translations$landing$how$steps$1$mr extends Translations$landing$how$steps$1$en {
	_Translations$landing$how$steps$1$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तपासा';
	@override String get body => 'विद्यार्थी कागदावर किंवा स्क्रीनवर जमा करतात. Zuro गुण आणि अभिप्रायाचा मसुदा बनवतो; तुम्ही तपासून जाहीर करता.';
}

// Path: landing.how.steps.2
class _Translations$landing$how$steps$2$mr extends Translations$landing$how$steps$2$en {
	_Translations$landing$how$steps$2$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'वाढा';
	@override String get body => 'प्रत्येक विद्यार्थी जिथे अडला तिथून Pilo पुढे नेतो, आणि पुढच्या वर्गाआधी तुम्हाला कळते की कोणाला तुमची गरज आहे.';
}

// Path: landing.nav.sections
class _Translations$landing$nav$sections$mr extends Translations$landing$nav$sections$en {
	_Translations$landing$nav$sections$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get ais => 'Zuro आणि Pilo';
	@override String get how => 'हे कसे काम करते';
	@override String get features => 'हे काय करते';
	@override String get students => 'विद्यार्थ्यांसाठी';
}

// Path: papers.labels.type
class _Translations$papers$labels$type$mr extends Translations$papers$labels$type$en {
	_Translations$papers$labels$type$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी';
	@override String get fillBlank => 'रिकाम्या जागा';
	@override String get match => 'जोड्या';
	@override String get ordering => 'क्रम';
	@override String get group => 'गट';
}

// Path: papers.labels.difficulty
class _Translations$papers$labels$difficulty$mr extends Translations$papers$labels$difficulty$en {
	_Translations$papers$labels$difficulty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get easy => 'सोपे';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठीण';
}

// Path: papers.time.ago
class _Translations$papers$time$ago$mr extends Translations$papers$time$ago$en {
	_Translations$papers$time$ago$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच';
	@override String minutes({required Object n}) => '${n} मिनिटांपूर्वी';
	@override String hours({required Object n}) => '${n} तासांपूर्वी';
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: papers.time.edited
class _Translations$papers$time$edited$mr extends Translations$papers$time$edited$en {
	_Translations$papers$time$edited$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच बदलले';
	@override String get yesterday => 'काल बदलले';
	@override String when({required Object when}) => '${when} बदलले';
}

// Path: reports.format.due
class _Translations$reports$format$due$mr extends Translations$reports$format$due$en {
	_Translations$reports$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
}

// Path: reports.labels.status
class _Translations$reports$labels$status$mr extends Translations$reports$labels$status$en {
	_Translations$reports$labels$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get onTime => 'वेळेवर';
	@override String get late => 'उशिरा';
	@override String get missing => 'जमा केले नाही';
	@override String get none => 'अजून मुदत नाही';
}

// Path: reports.labels.type
class _Translations$reports$labels$type$mr extends Translations$reports$labels$type$en {
	_Translations$reports$labels$type$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी';
	@override String get fillBlank => 'रिकाम्या जागा भरा';
	@override String get match => 'जोड्या लावा';
	@override String get ordering => 'क्रमाने लावा';
}

// Path: reports.period.label
class _Translations$reports$period$label$mr extends Translations$reports$period$label$en {
	_Translations$reports$period$label$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'मागील महिना';
	@override String get w8 => 'मागील 2 महिने';
	@override String get w12 => 'हे सत्र';
	@override String get w26 => 'मागील 6 महिने';
}

// Path: reports.period.phrase
class _Translations$reports$period$phrase$mr extends Translations$reports$period$phrase$en {
	_Translations$reports$period$phrase$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get w4 => 'मागील महिना';
	@override String get w8 => 'मागील 2 महिने';
	@override String get w12 => 'हे सत्र';
	@override String get w26 => 'मागील 6 महिने';
}

// Path: teacherProfile.notify.groups
class _Translations$teacherProfile$notify$groups$mr extends Translations$teacherProfile$notify$groups$en {
	_Translations$teacherProfile$notify$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get classes => 'वर्ग';
	@override String get marking => 'तपासणी';
	@override String get doubts => 'शंका';
	@override String get summaries => 'सारांश';
	@override String get alwaysOn => 'नेहमी चालू';
}

// Path: teacherProfile.notify.events
class _Translations$teacherProfile$notify$events$mr extends Translations$teacherProfile$notify$events$en {
	_Translations$teacherProfile$notify$events$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$notify$events$homeworkHandedIn$mr homeworkHandedIn = _Translations$teacherProfile$notify$events$homeworkHandedIn$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$studentsJoined$mr studentsJoined = _Translations$teacherProfile$notify$events$studentsJoined$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$classComments$mr classComments = _Translations$teacherProfile$notify$events$classComments$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$zuroDraftedMarks$mr zuroDraftedMarks = _Translations$teacherProfile$notify$events$zuroDraftedMarks$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$extensionRequests$mr extensionRequests = _Translations$teacherProfile$notify$events$extensionRequests$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$markQuestions$mr markQuestions = _Translations$teacherProfile$notify$events$markQuestions$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$doubtsDigest$mr doubtsDigest = _Translations$teacherProfile$notify$events$doubtsDigest$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$urgentDoubts$mr urgentDoubts = _Translations$teacherProfile$notify$events$urgentDoubts$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$weeklySummary$mr weeklySummary = _Translations$teacherProfile$notify$events$weeklySummary$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$productNews$mr productNews = _Translations$teacherProfile$notify$events$productNews$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$account$mr account = _Translations$teacherProfile$notify$events$account$mr._(_root);
	@override late final _Translations$teacherProfile$notify$events$billing$mr billing = _Translations$teacherProfile$notify$events$billing$mr._(_root);
}

// Path: teacherProfile.notify.weekly
class _Translations$teacherProfile$notify$weekly$mr extends Translations$teacherProfile$notify$weekly$en {
	_Translations$teacherProfile$notify$weekly$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'रविवार, संध्याकाळी 6';
	@override String get saturday => 'शनिवार, संध्याकाळी 6';
	@override String get monday => 'सोमवार, सकाळी 7';
}

// Path: teacherProfile.page.sections
class _Translations$teacherProfile$page$sections$mr extends Translations$teacherProfile$page$sections$en {
	_Translations$teacherProfile$page$sections$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get profile => 'प्रोफाइल';
	@override String get teaching => 'शिकवणे';
	@override String get zuro => 'Zuro';
	@override String get notify => 'सूचना';
	@override String get billing => 'प्लॅन आणि बिलिंग';
	@override String get school => 'शाळा';
	@override String get account => 'साइन इन आणि डिव्हाइस';
	@override String get data => 'तुमचा डेटा';
}

// Path: teacherProfile.profile.suggest
class _Translations$teacherProfile$profile$suggest$mr extends Translations$teacherProfile$profile$suggest$en {
	_Translations$teacherProfile$profile$suggest$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String full({required Object first, required Object last}) => '${first} ${last}';
	@override String first({required Object first}) => '${first}';
	@override String ms({required Object last}) => '${last} मॅडम';
	@override String mr({required Object last}) => '${last} सर';
	@override String maam({required Object first}) => '${first} मॅडम';
	@override String sir({required Object first}) => '${first} सर';
}

// Path: teacherProfile.notify.events.homeworkHandedIn
class _Translations$teacherProfile$notify$events$homeworkHandedIn$mr extends Translations$teacherProfile$notify$events$homeworkHandedIn$en {
	_Translations$teacherProfile$notify$events$homeworkHandedIn$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गृहपाठ जमा झाला';
	@override String get detail => 'विद्यार्थी जमा करतात तेव्हा, प्रत्येक असाइनमेंटनुसार एकत्र';
}

// Path: teacherProfile.notify.events.studentsJoined
class _Translations$teacherProfile$notify$events$studentsJoined$mr extends Translations$teacherProfile$notify$events$studentsJoined$en {
	_Translations$teacherProfile$notify$events$studentsJoined$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'विद्यार्थी वर्गात सामील झाले';
	@override String get detail => 'दिवसातून एकदा, कोणी कोडने सामील झाले असल्यास';
}

// Path: teacherProfile.notify.events.classComments
class _Translations$teacherProfile$notify$events$classComments$mr extends Translations$teacherProfile$notify$events$classComments$en {
	_Translations$teacherProfile$notify$events$classComments$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'वर्गाच्या पोस्टवर टिप्पण्या';
	@override String get detail => '';
}

// Path: teacherProfile.notify.events.zuroDraftedMarks
class _Translations$teacherProfile$notify$events$zuroDraftedMarks$mr extends Translations$teacherProfile$notify$events$zuroDraftedMarks$en {
	_Translations$teacherProfile$notify$events$zuroDraftedMarks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zuro ने गुणांचा मसुदा बनवला';
	@override String get detail => 'लेखी उत्तरे तुमच्या तपासणीसाठी तयार';
}

// Path: teacherProfile.notify.events.extensionRequests
class _Translations$teacherProfile$notify$events$extensionRequests$mr extends Translations$teacherProfile$notify$events$extensionRequests$en {
	_Translations$teacherProfile$notify$events$extensionRequests$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आणखी वेळ मागितला';
	@override String get detail => 'एका विद्यार्थ्याने मुदतवाढ मागितली';
}

// Path: teacherProfile.notify.events.markQuestions
class _Translations$teacherProfile$notify$events$markQuestions$mr extends Translations$teacherProfile$notify$events$markQuestions$en {
	_Translations$teacherProfile$notify$events$markQuestions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गुणाबद्दल विचारले';
	@override String get detail => 'एका विद्यार्थ्याने एखाद्या गुणावर प्रश्न विचारला';
}

// Path: teacherProfile.notify.events.doubtsDigest
class _Translations$teacherProfile$notify$events$doubtsDigest$mr extends Translations$teacherProfile$notify$events$doubtsDigest$en {
	_Translations$teacherProfile$notify$events$doubtsDigest$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'शंकांचा सारांश';
	@override String get detail => 'Zuro ने गटवलेल्या खुल्या शंका, दिवसातून एकदा';
}

// Path: teacherProfile.notify.events.urgentDoubts
class _Translations$teacherProfile$notify$events$urgentDoubts$mr extends Translations$teacherProfile$notify$events$urgentDoubts$en {
	_Translations$teacherProfile$notify$events$urgentDoubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तातडीच्या शंका';
	@override String get detail => 'चाचणीआधी अनेक विद्यार्थी अडले आहेत';
}

// Path: teacherProfile.notify.events.weeklySummary
class _Translations$teacherProfile$notify$events$weeklySummary$mr extends Translations$teacherProfile$notify$events$weeklySummary$en {
	_Translations$teacherProfile$notify$events$weeklySummary$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'साप्ताहिक सारांश';
	@override String get detail => 'किती वेळ वाचला, आणि वर्ग कुठे अडले आहेत';
}

// Path: teacherProfile.notify.events.productNews
class _Translations$teacherProfile$notify$events$productNews$mr extends Translations$teacherProfile$notify$events$productNews$en {
	_Translations$teacherProfile$notify$events$productNews$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रॉडक्टच्या बातम्या';
	@override String get detail => 'नवीन सुविधा. महिन्यात जास्तीत जास्त दोनदा';
}

// Path: teacherProfile.notify.events.account
class _Translations$teacherProfile$notify$events$account$mr extends Translations$teacherProfile$notify$events$account$en {
	_Translations$teacherProfile$notify$events$account$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाते आणि सुरक्षा';
	@override String get detail => 'साइन इन अलर्ट, पासवर्ड आणि ईमेलमधील बदल';
}

// Path: teacherProfile.notify.events.billing
class _Translations$teacherProfile$notify$events$billing$mr extends Translations$teacherProfile$notify$events$billing$en {
	_Translations$teacherProfile$notify$events$billing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'बिलिंग';
	@override String get detail => 'पावत्या, अयशस्वी पेमेंट, ट्रायलचा शेवट';
}

/// The flat map containing all translations for locale <mr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsMr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'assignments.assigned.title' => ({required Object names}) => '${names} ला असाइन केले',
			'assignments.assigned.body' => ({required Object students, required Object title}) => '${students} आता ${title} पाहू शकतात. जमा केलेले काम वर्ग → असाइनमेंट मध्ये दिसेल.',
			'assignments.assigned.bodyDue' => ({required Object students, required Object title, required Object due}) => '${students} आता ${title} पाहू शकतात. अंतिम तारीख ${due} आहे, आणि जमा केलेले काम वर्ग → असाइनमेंट मध्ये दिसेल.',
			'assignments.assigned.open' => 'वर्गांमध्ये उघडा',
			'assignments.assigned.alsoSave' => 'प्रश्नपत्रिका म्हणूनही जतन करा',
			'assignments.assigned.saving' => 'जतन करत आहे…',
			'assignments.assigned.savedToPapers' => 'प्रश्नपत्रिकेत जतन केले',
			'assignments.assigned.savedToast' => 'प्रश्नपत्रिकेत जतन केले, म्हणजे तुम्ही ते प्रिंट करू शकता किंवा पुन्हा वापरू शकता',
			'assignments.assigned.setAnother' => 'आणखी एक बनवा',
			'assignments.assigned.openClass' => ({required Object name}) => '${name} उघडा',
			'assignments.assigned.done' => 'झाले',
			'assignments.basket.title' => 'या असाइनमेंटमध्ये',
			'assignments.basket.empty' => 'तुम्ही निवडलेले प्रश्न इथे दिसतील.',
			'assignments.basket.drag' => 'क्रम बदलण्यासाठी ओढा',
			'assignments.basket.remove' => ({required Object n}) => 'प्रश्न ${n} काढा',
			'assignments.basket.up' => ({required Object n}) => 'प्रश्न ${n} वर हलवा',
			'assignments.basket.down' => ({required Object n}) => 'प्रश्न ${n} खाली हलवा',
			'assignments.basket.marksFor' => ({required Object n}) => 'प्रश्न ${n} चे गुण',
			'assignments.basket.less' => ({required Object n}) => 'प्रश्न ${n} साठी एक गुण कमी',
			'assignments.basket.more' => ({required Object n}) => 'प्रश्न ${n} साठी एक गुण जास्त',
			'assignments.classStep.title' => 'हे कोणासाठी आहे?',
			'assignments.classStep.lead' => 'एक किंवा अनेक वर्ग निवडा. प्रत्येक वर्गाला स्वतंत्र प्रत मिळते, त्यामुळे गुण वेगळे राहतात.',
			'assignments.classStep.loading' => 'तुमचे वर्ग लोड होत आहेत…',
			'assignments.classStep.emptyTitle' => 'अजून वर्ग नाहीत.',
			'assignments.classStep.emptyBody' => 'आधी एक वर्ग तयार करा, मग त्यासाठी काम ठरवा.',
			'assignments.classStep.goToClasses' => 'वर्गांकडे जा',
			'assignments.classStep.tip' => 'वर्गाच्या पानावरून सुरू केले? तो वर्ग आधीच निवडलेला आहे.',
			'assignments.classStep.nothingDue' => 'अजून काहीही जमा करायचे नाही',
			'assignments.classStep.nextDue' => ({required Object title}) => 'पुढे जमा करायचे: ${title}',
			'assignments.counts.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} विद्यार्थी', other: '${value} विद्यार्थी', ), 
			'assignments.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} प्रश्न', other: '${value} प्रश्न', ), 
			'assignments.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} गुण', other: '${value} गुण', ), 
			'assignments.counts.parts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} भाग', other: '${value} भाग', ), 
			'assignments.counts.groups' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} गट', other: '${value} गट', ), 
			'assignments.counts.markUnit' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'गुण', other: 'गुण', ), 
			'assignments.due.label' => 'अंतिम तारीख',
			'assignments.due.pickDate' => 'तारीख निवडा',
			'assignments.due.pickDateSemantic' => 'अंतिम तारीख निवडा',
			'assignments.due.semantic' => ({required Object date, required Object time}) => 'अंतिम तारीख ${date}, ${time}. तारीख बदला',
			'assignments.due.presets.tomorrow' => 'उद्या',
			'assignments.due.presets.monday' => 'सोमवार',
			'assignments.due.presets.week' => 'एका आठवड्यात',
			'assignments.due.presets.custom' => 'तारीख निवडा',
			'assignments.due.times.morning' => 'सकाळी 9:00',
			'assignments.due.times.afternoon' => 'संध्याकाळी 5:00',
			'assignments.due.times.night' => 'रात्री 11:59',
			'assignments.due.picker.help' => 'अंतिम तारीख',
			'assignments.due.picker.confirm' => 'तारीख ठरवा',
			'assignments.due.latePicker.help' => 'उशिरा जमा केलेले काम कोणत्या तारखेपर्यंत स्वीकारायचे',
			'assignments.due.latePicker.confirm' => 'तारीख ठरवा',
			'assignments.errors.classes' => 'किमान एक वर्ग निवडा.',
			'assignments.errors.questions' => 'किमान एक प्रश्न जोडा.',
			'assignments.errors.title' => 'असाइनमेंटला शीर्षक द्या.',
			'assignments.errors.dueMissing' => 'अंतिम तारीख निवडा.',
			'assignments.errors.duePassed' => 'निघून न गेलेली अंतिम तारीख निवडा.',
			'assignments.errors.lateBeforeDue' => 'उशिरा जमा केलेले काम अंतिम तारखेनंतरपर्यंत स्वीकारावे लागेल.',
			'assignments.errors.load.classes' => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.load.papers' => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.load.paper' => 'ती प्रश्नपत्रिका लोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.load.banks' => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.load.questions' => 'प्रश्न लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.load.past' => 'आधीची असाइनमेंट लोड करता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.assign' => 'ते असाइन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.draft' => 'मसुदा जतन करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.errors.paperSave' => 'ते प्रश्नपत्रिकेत जतन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'assignments.footer.next' => 'पुढे जा',
			'assignments.footer.back' => 'मागे',
			'assignments.footer.assign' => 'असाइन करा',
			'assignments.footer.assignTo' => ({required Object name}) => '${name} ला असाइन करा',
			'assignments.footer.assignToMany' => ({required Object count}) => '${count} वर्गांना असाइन करा',
			'assignments.footer.assigning' => 'असाइन होत आहे…',
			'assignments.footer.assigned' => 'असाइन केले',
			'assignments.footer.saveDraft' => 'मसुदा म्हणून जतन करा',
			'assignments.footer.saving' => 'जतन करत आहे…',
			'assignments.footer.saved' => 'जतन केले',
			'assignments.footer.noClass' => 'अजून वर्ग नाही',
			'assignments.footer.due' => ({required Object date}) => 'अंतिम तारीख ${date}',
			'assignments.kinds.practice' => 'सराव',
			'assignments.kinds.worksheet' => 'वर्कशीट',
			'assignments.kinds.test' => 'चाचणी',
			'assignments.kinds.quiz' => 'क्विझ',
			'assignments.kinds.practiceSet' => 'सराव संच',
			'assignments.kinds.help.practice' => 'कमी दडपणाचा, घरी सरावासाठी.',
			'assignments.kinds.help.worksheet' => 'वर्गातील काम किंवा गृहपाठ.',
			'assignments.kinds.help.test' => 'चाचणीत Pilo च्या सूचना सुरुवातीला बंद असतात.',
			'assignments.kinds.help.quiz' => 'एका विषयावर छोटी तपासणी.',
			'assignments.kinds.help.practiceSet' => 'एखाद्या विद्यार्थ्याने विचारलेल्या विषयावर अतिरिक्त सराव.',
			'assignments.labels.type.mcq' => 'MCQ',
			'assignments.labels.type.msq' => 'MSQ',
			'assignments.labels.type.nat' => 'संख्यात्मक',
			'assignments.labels.type.subjective' => 'लेखी',
			'assignments.labels.type.fillBlank' => 'रिकाम्या जागा',
			'assignments.labels.type.match' => 'जोड्या',
			'assignments.labels.type.ordering' => 'क्रम',
			'assignments.labels.type.group' => 'गट',
			'assignments.labels.difficulty.easy' => 'सोपे',
			'assignments.labels.difficulty.medium' => 'मध्यम',
			'assignments.labels.difficulty.hard' => 'कठीण',
			'assignments.options.lateTitle' => 'उशिरा जमा केलेले काम स्वीकारा',
			'assignments.options.lateHelp' => 'वर्गांमध्ये \'उशिरा\' म्हणून नोंदवले जाते; विद्यार्थी तरीही जमा करू शकतात.',
			'assignments.options.lateUntil' => 'उशिरा जमा केलेले काम या तारखेपर्यंत स्वीकारा',
			'assignments.options.anyTime' => 'कधीही',
			'assignments.options.shuffleTitle' => 'प्रत्येक विद्यार्थ्यासाठी प्रश्न आणि पर्याय फेरबदल करा',
			'assignments.options.shuffleHelp' => 'शेजारी बसलेल्यांना वेगळा क्रम मिळतो.',
			'assignments.options.piloTitle' => 'Pilo ला सूचना देऊ द्या',
			'assignments.options.piloHelp' => 'Pilo उत्तर न सांगता दिशा दाखवतो. वापरलेल्या सूचना रिपोर्टमध्ये दिसतात.',
			'assignments.options.answersTitle' => 'अंतिम तारखेनंतर उत्तरे दाखवा',
			'assignments.options.answersHelp' => 'बंद झाल्यावर विद्यार्थ्यांना बरोबर उत्तरे दिसतात.',
			'assignments.page.title' => 'नवीन असाइनमेंट',
			'assignments.page.titleSent' => 'असाइनमेंट पाठवले',
			'assignments.page.classes' => 'वर्ग',
			'assignments.page.backToClasses' => 'वर्गांकडे परत',
			'assignments.page.gettingReady' => 'सगळे तयार होत आहे…',
			'assignments.page.draftSaved' => 'वर्ग → असाइनमेंट मध्ये मसुदा म्हणून जतन केले',
			'assignments.page.draftKept' => 'वर्गांकडे परत. तुमचा मसुदा जतन केला आहे.',
			'assignments.page.draftRestored' => 'तुम्ही जिथे थांबला होतात तिथून तुमचा मसुदा उघडला.',
			'assignments.pick.inGroup' => 'तुम्ही निवडलेल्या गटात',
			'assignments.pick.groupLine' => ({required Object parts, required Object marks}) => 'गट · ${parts} · ${marks}',
			'assignments.preview.title' => 'विद्यार्थ्याला काय दिसेल',
			'assignments.preview.notStarted' => 'सुरू केलेले नाही',
			'assignments.preview.hint' => 'अडकलात? Pilo तुम्हाला सूचना देऊ शकतो.',
			'assignments.preview.questionOf' => ({required Object count}) => '${count} पैकी प्रश्न 1',
			'assignments.preview.partA' => 'भाग (a)',
			'assignments.preview.typeAnswer' => 'तुमचे उत्तर टाइप करा',
			'assignments.preview.writeAnswer' => 'तुमचे उत्तर लिहा',
			'assignments.preview.choose' => 'निवडा',
			'assignments.questions.title' => 'कोणते प्रश्न?',
			'assignments.questions.lead' => 'तुम्ही बनवलेल्या प्रश्नपत्रिकेपासून सुरुवात करा, प्रश्नसंचातून निवडा, किंवा आधीच्या असाइनमेंटमधील प्रश्न पुन्हा वापरा.',
			'assignments.questions.search' => 'प्रश्न शोधा',
			'assignments.questions.tabs.paper' => 'प्रश्नपत्रिका',
			'assignments.questions.tabs.bank' => 'प्रश्नसंच',
			'assignments.questions.tabs.past' => 'आधीची असाइनमेंट',
			'assignments.questions.tabs.paperShort' => 'प्रश्नपत्रिका',
			'assignments.questions.tabs.bankShort' => 'संच',
			'assignments.questions.tabs.pastShort' => 'जुने काम',
			'assignments.review.title' => 'तपासा आणि असाइन करा',
			'assignments.review.lead' => 'हेच पाठवले जाईल. काही बदलायचे असल्यास \'बदला\' दाबा.',
			'assignments.review.edit' => 'बदला',
			'assignments.review.noDue' => 'अंतिम तारीख नाही',
			'assignments.review.rows.classes' => 'वर्ग',
			'assignments.review.rows.questions' => 'प्रश्न',
			'assignments.review.rows.marks' => 'गुण',
			'assignments.review.rows.title' => 'शीर्षक',
			'assignments.review.rows.kind' => 'प्रकार',
			'assignments.review.rows.instructions' => 'सूचना',
			'assignments.review.rows.due' => 'अंतिम तारीख',
			'assignments.review.rows.options' => 'पर्याय',
			'assignments.review.editRow.classes' => 'वर्ग बदला',
			'assignments.review.editRow.questions' => 'प्रश्न बदला',
			'assignments.review.editRow.marks' => 'गुण बदला',
			'assignments.review.editRow.title' => 'शीर्षक बदला',
			'assignments.review.editRow.kind' => 'प्रकार बदला',
			'assignments.review.editRow.instructions' => 'सूचना बदला',
			'assignments.review.editRow.due' => 'अंतिम तारीख बदला',
			'assignments.review.editRow.options' => 'पर्याय बदला',
			'assignments.settings.title' => 'कधी आणि कसे?',
			'assignments.settings.lead' => 'विद्यार्थी शीर्षक, सूचना आणि अंतिम तारीख पाहतात.',
			'assignments.settings.titleLabel' => 'शीर्षक',
			'assignments.settings.titleHint' => 'भिंग सूत्राचा सराव',
			'assignments.settings.instructionsLabel' => 'सूचना',
			'assignments.settings.instructionsHint' => 'संख्यात्मक प्रश्नांमध्ये पूर्ण कृती लिहा.',
			'assignments.settings.kind' => 'प्रकार',
			'assignments.settings.marks' => 'गुण',
			'assignments.settings.marksHelp' => 'निवडलेल्या प्रश्नांमधून आपोआप जमा होतात.',
			'assignments.settings.options' => 'पर्याय',
			'assignments.sources.bank.loading' => 'तुमचे प्रश्नसंच लोड होत आहेत…',
			'assignments.sources.bank.emptyTitle' => 'अजून प्रश्नसंच नाहीत.',
			'assignments.sources.bank.emptyBody' => 'एखाद्या संचात प्रश्न जोडा, मग ते इथे निवडा.',
			'assignments.sources.bank.openBanks' => 'प्रश्नसंच उघडा',
			'assignments.sources.bank.allBanks' => 'सर्व संच',
			'assignments.sources.bank.allTypes' => 'सर्व प्रकार',
			'assignments.sources.bank.noMatch' => 'कोणताही प्रश्न जुळत नाही.',
			'assignments.sources.bank.noneInBank' => 'या संचात अजून प्रश्न नाहीत.',
			'assignments.sources.paper.loading' => 'तुमच्या प्रश्नपत्रिका लोड होत आहेत…',
			'assignments.sources.paper.emptyTitle' => 'इथे अजून प्रश्नपत्रिका नाहीत.',
			'assignments.sources.paper.emptyBody' => 'प्रश्नपत्रिका विभागात एक तयार करा, किंवा तुमच्या प्रश्नसंचातून निवडा.',
			'assignments.sources.paper.openPapers' => 'प्रश्नपत्रिका उघडा',
			'assignments.sources.paper.tip' => 'प्रश्नपत्रिका वापरल्यावर तिचे सर्व प्रश्न जोडले जातात. तरीही तुम्ही एकेक प्रश्न काढू किंवा जोडू शकता.',
			'assignments.sources.paper.allIn' => ({required Object title}) => '${title} मधील प्रत्येक प्रश्न आधीच जोडलेला आहे.',
			'assignments.sources.paper.added' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${title} मधून ${n} प्रश्न जोडला', other: '${title} मधून ${n} प्रश्न जोडले', ), 
			'assignments.sources.paper.draft' => 'मसुदा',
			'assignments.sources.paper.addedButton' => 'जोडले',
			'assignments.sources.paper.use' => 'ही प्रश्नपत्रिका वापरा',
			'assignments.sources.paper.adding' => 'जोडत आहे…',
			'assignments.sources.paper.open' => ({required Object title, required Object meta}) => '${title} उघडा, ${meta}',
			'assignments.sources.paper.loadingOne' => 'प्रश्नपत्रिका लोड होत आहे…',
			'assignments.sources.paper.allAdded' => 'सर्व जोडले',
			'assignments.sources.paper.addAll' => ({required Object count}) => 'सर्व ${count} जोडा',
			'assignments.sources.paper.noQuestions' => 'या प्रश्नपत्रिकेत अजून प्रश्न नाहीत.',
			'assignments.sources.paper.allPapers' => 'सर्व प्रश्नपत्रिका',
			'assignments.sources.past.loading' => 'आधीची असाइनमेंट लोड होत आहेत…',
			'assignments.sources.past.emptyTitle' => 'अजून आधीची असाइनमेंट नाहीत.',
			'assignments.sources.past.emptyBody' => 'असाइनमेंट बंद झाल्यावर त्यातील प्रश्न इथे दिसतील, आणि प्रत्येक प्रश्न किती जणांनी बरोबर सोडवला तेही.',
			'assignments.sources.past.noQuestions' => 'या असाइनमेंटमध्ये प्रश्न नव्हते.',
			'assignments.sources.past.noMatch' => 'कोणताही प्रश्न जुळत नाही.',
			'assignments.sources.past.noAnswers' => ({required Object name}) => '${name} कडून अजून उत्तरे आली नाहीत',
			'assignments.sources.past.right' => ({required Object name, required Object rate}) => '${name} मधील ${rate} जणांनी बरोबर सोडवले',
			'assignments.sources.past.rightOn' => ({required Object name, required Object rate, required Object date}) => '${name} मधील ${rate} जणांनी ${date} रोजी बरोबर सोडवले',
			'assignments.steps.group' => 'टप्पे',
			'assignments.steps.classes' => 'वर्ग',
			'assignments.steps.questions' => 'प्रश्न',
			'assignments.steps.settings' => 'सेटिंग्ज',
			'assignments.steps.review' => 'आढावा',
			'assignments.steps.assigned' => 'असाइन केले',
			'assignments.steps.plain' => ({required Object n, required Object name}) => 'टप्पा ${n}, ${name}',
			'assignments.steps.done' => ({required Object n, required Object name}) => 'टप्पा ${n}, ${name}, पूर्ण',
			'assignments.steps.current' => ({required Object n, required Object name}) => 'टप्पा ${n}, ${name}, सध्याचा टप्पा',
			'assignments.summary.and' => 'आणि',
			'assignments.summary.mix.mcq' => ({required Object n}) => '${n} MCQ',
			'assignments.summary.mix.msq' => ({required Object n}) => '${n} MSQ',
			'assignments.summary.mix.nat' => ({required Object n}) => '${n} संख्यात्मक',
			'assignments.summary.mix.subjective' => ({required Object n}) => '${n} लेखी',
			'assignments.summary.mix.fillBlank' => ({required Object n}) => '${n} रिकाम्या जागा भरा',
			'assignments.summary.mix.match' => ({required Object n}) => '${n} जोड्या लावा',
			'assignments.summary.mix.ordering' => ({required Object n}) => '${n} क्रमाने लावा',
			'assignments.summary.mix.groups' => ({required Object groups, required Object parts}) => '${groups}, एकूण ${parts}',
			'assignments.summary.options.late' => 'उशिरा जमा केलेले काम स्वीकारले जाते',
			'assignments.summary.options.lateUntil' => ({required Object date}) => '${date} पर्यंत उशिरा जमा केलेले काम स्वीकारले जाते',
			'assignments.summary.options.shuffle' => 'प्रत्येक विद्यार्थ्यासाठी फेरबदल केलेले',
			'assignments.summary.options.pilo' => 'Pilo च्या सूचना चालू',
			'assignments.summary.options.answers' => 'बंद झाल्यावर उत्तरे दिसतात',
			'assignments.summary.options.none' => 'काहीही नाही',
			'assignments.summary.due.today' => 'आज जमा करायचे आहे',
			'assignments.summary.due.tomorrow' => 'उद्या जमा करायचे आहे',
			'assignments.summary.due.day' => ({required Object day}) => '${day} पर्यंत जमा करायचे आहे',
			'assignments.summary.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'assignments.zuro.title' => 'Zuro ची तपासणी',
			'assignments.zuro.body' => 'पाठवण्यापूर्वी Zuro हे पूर्ण वाचून पाहू शकतो: किती वेळ लागेल, कोणते हाताने तपासावे लागेल, आणि सोपे-कठीण प्रश्नांचा समतोल योग्य आहे का.',
			'assignments.zuro.ask' => 'Zuro ला तपासायला सांगा',
			'auth.a11y.language' => 'भाषा',
			'auth.a11y.showPassword' => 'पासवर्ड दाखवा',
			'auth.a11y.hidePassword' => 'पासवर्ड लपवा',
			'auth.a11y.countryCode' => 'देश कोड',
			'auth.a11y.codeLabel' => '6 अंकी कोड',
			'auth.errors.email' => 'वैध ईमेल पत्ता टाका.',
			'auth.errors.password' => 'किमान 8 अक्षरे वापरा.',
			'auth.errors.passwordSignIn' => 'तुमचा पासवर्ड टाका.',
			'auth.errors.name' => 'तुमचे नाव टाका.',
			'auth.errors.phone' => '10 अंकी फोन नंबर टाका.',
			'auth.errors.code' => 'सर्व 6 अंक टाका.',
			'auth.errors.credentials' => 'ईमेल आणि पासवर्ड जुळत नाहीत. पुन्हा प्रयत्न करा किंवा पासवर्ड रीसेट करा.',
			'auth.errors.googleAccount' => 'हा ईमेल Google ने साइन इन होतो. Google सह सुरू ठेवा निवडा.',
			'auth.errors.emailTaken' => 'या ईमेलने आधीच खाते आहे. साइन इन करा.',
			'auth.errors.google' => 'Google साइन इन पूर्ण झाले नाही. पुन्हा प्रयत्न करा.',
			'auth.errors.offline' => 'Tarklo पर्यंत पोहोचता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'auth.errors.generic' => 'काहीतरी चुकले. थोड्या वेळाने पुन्हा प्रयत्न करा.',
			'auth.errors.tooSoon' => 'सध्या खूप ईमेल पाठवले गेले आहेत. थोड्या वेळाने पुन्हा प्रयत्न करा.',
			'auth.errors.phoneUnavailable' => 'फोनने साइन इन अजून उपलब्ध नाही. सध्या ईमेल किंवा Google वापरा.',
			'auth.forgot.title' => 'तुमचा पासवर्ड रीसेट करा',
			'auth.forgot.sub' => 'नवीन पासवर्ड सेट करण्यासाठी आम्ही तुम्हाला लिंक ईमेल करू.',
			'auth.forgot.sendLink' => 'रीसेट लिंक पाठवा',
			'auth.forgot.sentSub' => 'नवीन पासवर्ड निवडण्यासाठी लिंक उघडा.',
			'auth.forgot.sentBody' => ({required Object email}) => '${email} वर रीसेट लिंक पाठवली आहे. ती 1 तास चालेल.',
			'auth.form.welcome' => 'पुन्हा स्वागत आहे',
			'auth.form.welcomeUp' => 'तुमच्या वर्गात सामील व्हा',
			'auth.form.sub' => 'जिथे थांबलात तिथून सुरू करण्यासाठी साइन इन करा.',
			'auth.form.subUp' => 'एका मिनिटात तुमचे खाते तयार करा.',
			'auth.form.tabSignIn' => 'साइन इन',
			'auth.form.tabCreate' => 'खाते तयार करा',
			'auth.form.google' => 'Google सह सुरू ठेवा',
			'auth.form.or' => 'किंवा',
			'auth.form.name' => 'पूर्ण नाव',
			'auth.form.email' => 'ईमेल',
			'auth.form.password' => 'पासवर्ड',
			'auth.form.forgot' => 'पासवर्ड विसरलात?',
			'auth.form.signIn' => 'साइन इन करा',
			'auth.form.create' => 'खाते तयार करा',
			'auth.form.usePhone' => 'फोन नंबरने साइन इन करा',
			'auth.form.useEmail' => 'ईमेलने साइन इन करा',
			'auth.form.phone' => 'फोन नंबर',
			'auth.form.sendCode' => 'कोड पाठवा',
			'auth.form.codeSent' => ({required Object number}) => '${number} वर पाठवलेला 6 अंकी कोड टाका.',
			'auth.form.verify' => 'पडताळा आणि साइन इन करा',
			'auth.form.resend' => 'नवीन कोड पाठवा',
			'auth.form.back' => 'साइन इनकडे परत जा',
			'auth.form.changeNumber' => 'नंबर बदला',
			'auth.form.busy.signIn' => 'साइन इन होत आहे…',
			'auth.form.busy.create' => 'खाते तयार होत आहे…',
			'auth.form.busy.send' => 'पाठवत आहे…',
			'auth.form.busy.verify' => 'तपासत आहे…',
			'auth.form.done' => 'तुम्ही आत आहात',
			'auth.hero.pre' => 'शिकवणे म्हणजे फक्त ',
			'auth.hero.mark' => 'कागदपत्रे',
			'auth.hero.post' => ' नव्हे.',
			'auth.hero.sub' => 'शिक्षक आणि विद्यार्थ्यांसाठी एकच वर्ग. कागदपत्रे Tarklo सांभाळेल, तुम्ही शिकवण्यावर लक्ष द्या.',
			'auth.hero.zuroCap' => 'शिक्षकांसाठी. तपासणी, मसुदे आणि नियोजनात सोबत.',
			'auth.hero.piloCap' => 'विद्यार्थ्यांसाठी. संयमी शिक्षक, एक-एक पाऊल.',
			'auth.legal.pre' => 'पुढे जाऊन तुम्ही आमच्या ',
			'auth.legal.terms' => 'अटी',
			'auth.legal.mid' => ' आणि ',
			'auth.legal.privacy' => 'गोपनीयता धोरणाशी',
			'auth.legal.post' => ' सहमत होता.',
			'auth.toast.emailResent' => 'ईमेल पुन्हा पाठवला',
			'auth.toast.codeResent' => 'नवीन कोड पाठवला',
			'auth.verifyEmail.title' => 'तुमचा इनबॉक्स पाहा',
			'auth.verifyEmail.sub' => 'फक्त एक पाऊल बाकी.',
			'auth.verifyEmail.body' => ({required Object email}) => '${email} वर आम्ही एक लिंक पाठवली आहे. खाते तयार करणे पूर्ण करण्यासाठी ती उघडा.',
			'auth.verifyEmail.openGmail' => 'Gmail उघडा',
			'auth.verifyEmail.verified' => 'मी पडताळणी केली, पुढे चला',
			'auth.verifyEmail.resend' => 'ईमेल पुन्हा पाठवा',
			'auth.verifyEmail.resendIn' => ({required Object time}) => '${time} नंतर पुन्हा पाठवा',
			'auth.verifyEmail.otherEmail' => 'दुसरा ईमेल वापरा',
			'auth.verifyEmail.waiting' => 'तुम्ही लिंक उघडण्याची वाट पाहत आहोत',
			'auth.verifyEmail.spam' => 'सापडला नाही? स्पॅम किंवा प्रमोशन फोल्डर पाहा.',
			'banks.bankForm.newTitle' => 'नवीन प्रश्नसंच',
			'banks.bankForm.editTitle' => 'संच संपादित करा',
			'banks.bankForm.newSub' => 'एका संचात एका विषयाचे प्रश्न असतात. प्रश्न आता जोडा किंवा नंतर.',
			'banks.bankForm.editSub' => 'याचे नाव, विषय, इयत्ता किंवा टॅग बदला.',
			'banks.bankForm.name' => 'नाव',
			'banks.bankForm.namePlaceholder' => 'विद्युतधारा',
			'banks.bankForm.nameRequired' => 'संचाला एक नाव द्या.',
			'banks.bankForm.nameTooLong' => 'नाव 120 अक्षरांपेक्षा कमी ठेवा.',
			'banks.bankForm.subject' => 'विषय',
			'banks.bankForm.subjectPlaceholder' => 'भौतिकशास्त्र',
			'banks.bankForm.grade' => 'इयत्ता',
			'banks.bankForm.saveChanges' => 'बदल जतन करा',
			'banks.bankForm.create' => 'संच तयार करा',
			'banks.bankForm.creating' => 'तयार करत आहे…',
			'banks.bulk.selected' => 'निवडले',
			'banks.bulk.ariaSelected' => 'निवडलेले प्रश्न',
			'banks.bulk.move' => 'हलवा',
			'banks.bulk.clearSelection' => 'निवड काढा',
			'banks.bulk.moveTitle' => ({required Object n}) => '${n} इथे हलवा',
			'banks.bulk.noOtherBanks' => 'अजून दुसरा संच नाही.',
			'banks.bulk.papersFailed' => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत.',
			'banks.bulk.papersLoading' => 'तुमच्या मसुदा प्रश्नपत्रिका लोड होत आहेत…',
			'banks.bulk.noPapers' => 'अजून एकही मसुदा प्रश्नपत्रिका नाही.',
			'banks.bulk.openPapers' => 'प्रश्नपत्रिका उघडा',
			'banks.bulk.addTitle' => ({required Object n}) => '${n} इथे जोडा',
			'banks.bulk.back' => 'मागे',
			'banks.card.isNew' => 'नवीन',
			'banks.card.open' => 'प्रश्न उघडा',
			'banks.card.close' => 'प्रश्न बंद करा',
			'banks.card.select' => 'प्रश्न निवडा',
			'banks.card.answer' => ({required Object value}) => 'उत्तर ${value}',
			'banks.card.markedIdeal' => 'आदर्श उत्तराच्या आधारे तपासले जाते',
			'banks.card.markedPoints' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${count} गुणदान मुद्द्याच्या आधारे तपासले जाते', other: '${count} गुणदान मुद्द्यांच्या आधारे तपासले जाते', ), 
			'banks.card.words' => ({required Object range}) => '${range} शब्द',
			'banks.card.accepts' => 'स्वीकारले जाते',
			'banks.card.matrixMatch' => 'मॅट्रिक्स मॅच',
			'banks.card.key' => 'उत्तरसूची',
			'banks.card.scored' => ({required Object how}) => 'गुणदान: ${how}',
			'banks.card.orderingNote' => ({required Object how}) => 'विद्यार्थ्यांना क्रम बदलून दाखवला जातो · गुणदान: ${how}',
			'banks.card.noParts' => 'अजून भाग नाहीत. संपादित करा वरून जोडा.',
			'banks.card.working' => 'कृती',
			'banks.card.workingRequired' => 'कृती आवश्यक',
			'banks.card.workingOptional' => 'कृती ऐच्छिक',
			'banks.card.workingMarks' => ({required num n, required Object what}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${what} · ${n} गुण', other: '${what} · ${n} गुण', ), 
			'banks.card.rightAnswer' => 'बरोबर उत्तर',
			'banks.cardMenu.makeVariants' => 'नवे प्रकार तयार करा',
			'banks.cardMenu.split' => 'भागांमध्ये विभागा',
			'banks.cardMenu.duplicate' => 'प्रत बनवा',
			'banks.cardMenu.convert' => 'MCQ मध्ये बदला',
			'banks.cardMenu.moveToBank' => 'दुसऱ्या संचात हलवा',
			'banks.cardMenu.more' => 'अधिक',
			'banks.cardMenu.noOtherTitle' => 'दुसरा संच नाही',
			'banks.cardMenu.noOtherBody' => 'प्रश्न हलवण्यासाठी आणखी एक संच तयार करा.',
			'banks.cardMenu.moveTo' => 'इथे हलवा',
			'banks.cardMenu.papersFailedTitle' => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत',
			'banks.cardMenu.papersFailedBody' => 'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.cardMenu.papersLoading' => 'तुमच्या मसुदा प्रश्नपत्रिका लोड होत आहेत…',
			'banks.cardMenu.noPapersTitle' => 'अजून एकही मसुदा प्रश्नपत्रिका नाही',
			'banks.cardMenu.noPapersBody' => 'प्रश्नपत्रिका विभागात एक सुरू करा, मग इथून प्रश्न जोडा.',
			'banks.cardMenu.openPapers' => 'प्रश्नपत्रिका उघडा',
			'banks.cardMenu.addToDraft' => 'मसुदा प्रश्नपत्रिकेत जोडा',
			'banks.common.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} गुण', other: '${value} गुण', ), 
			'banks.common.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'banks.common.today' => 'आज',
			'banks.common.tomorrow' => 'उद्या',
			'banks.common.yesterday' => 'काल',
			'banks.common.classGrade' => ({required Object grade}) => 'इयत्ता ${grade}',
			'banks.common.untitledPaper' => 'शीर्षक नसलेली प्रश्नपत्रिका',
			'banks.common.notSavedYet' => 'अजून जतन केलेले नाही',
			'banks.common.cancel' => 'रद्द करा',
			'banks.common.tryAgain' => 'पुन्हा प्रयत्न करा',
			'banks.common.dismiss' => 'बंद करा',
			'banks.common.saving' => 'जतन करत आहे…',
			'banks.common.edit' => 'संपादित करा',
			'banks.common.delete' => 'हटवा',
			'banks.common.addToPaper' => 'प्रश्नपत्रिकेत जोडा',
			'banks.common.listI' => 'यादी I',
			'banks.common.listII' => 'यादी II',
			'banks.detail.updated' => ({required Object when}) => '${when} अपडेट केले',
			'banks.detail.renameBank' => 'संचाचे नाव बदला',
			'banks.detail.editTags' => 'टॅग संपादित करा',
			'banks.detail.deleteBank' => 'संच हटवा',
			'banks.detail.bankOptions' => 'संचाचे पर्याय',
			'banks.detail.addQuestion' => 'प्रश्न जोडा',
			'banks.detail.sort' => ({required Object sort}) => 'क्रम: ${sort}',
			'banks.detail.loading' => 'प्रश्न लोड होत आहेत…',
			'banks.detail.readyMade' => 'तयार प्रारूप',
			'banks.detail.labelImage' => 'चित्रावर नावे लिहा',
			'banks.detail.passageParts' => 'उतारा + भाग',
			'banks.detail.labelImageSoon' => 'चित्रावर नावे लिहा लवकरच येत आहे: विद्यार्थी आकृतीच्या भागांना नावे देतील किंवा नकाशावर पिन लावतील.',
			'banks.detail.emptyTitle' => 'अजून एकही प्रश्न नाही',
			'banks.detail.emptyBody' => 'तुमचा पहिला प्रश्न जोडा, किंवा Zuro ला विषयावरून काही प्रश्नांचा मसुदा बनवायला सांगा.',
			'banks.detail.askZuro' => 'Zuro ला विचारा',
			'banks.detail.noMatchTitle' => ({required Object query}) => '“${query}” शी काहीही जुळत नाही',
			'banks.detail.noMatchBody' => 'दुसरा शब्द वापरून पहा, किंवा शोध पुसा.',
			'banks.detail.clearSearch' => 'शोध पुसा',
			'banks.detail.hereTitle' => 'इथे अजून प्रश्न नाहीत',
			'banks.detail.hereGroups' => 'इथे अजून प्रश्न गट नाहीत',
			'banks.detail.hereType' => ({required Object type}) => 'इथे अजून ${type} प्रश्न नाहीत',
			'banks.detail.hereBody' => 'सर्व वर जा, किंवा या प्रकारचा एक प्रश्न जोडा.',
			'banks.detail.showAll' => 'सर्व दाखवा',
			'banks.detail.addType' => ({required Object type}) => '${type} जोडा',
			'banks.editor.assertion.assertion' => 'विधान (A)',
			'banks.editor.assertion.assertionHint' => 'घरगुती वायरिंगसाठी तांब्याचा वापर होतो.',
			'banks.editor.assertion.reason' => 'कारण (R)',
			'banks.editor.assertion.reasonHint' => 'तांब्याची विशिष्ट रोधकता कमी असते.',
			'banks.editor.assertion.correct' => 'बरोबर पर्याय',
			'banks.editor.assertion.help' => 'चारही प्रमाणित पर्याय तुमच्यासाठी भरलेले आहेत. ते याच फॉर्ममध्ये बदलता येतात.',
			'banks.editor.assertion.writeAssertion' => 'विधान लिहा.',
			'banks.editor.assertion.writeReason' => 'कारण लिहा.',
			'banks.editor.assertion.options.0' => 'A आणि R दोन्ही बरोबर आहेत, R हे A चे स्पष्टीकरण आहे',
			'banks.editor.assertion.options.1' => 'A आणि R दोन्ही बरोबर आहेत, पण R हे A चे स्पष्टीकरण नाही',
			'banks.editor.assertion.options.2' => 'A बरोबर आहे, R चूक आहे',
			'banks.editor.assertion.options.3' => 'A चूक आहे, R बरोबर आहे',
			'banks.editor.blanks.sentence' => 'वाक्य',
			'banks.editor.blanks.hint' => ({required Object blank}) => 'विद्युतभाराचे SI एकक ${blank} आहे.',
			'banks.editor.blanks.insert' => 'कर्सरच्या जागी रिकामी जागा घाला',
			'banks.editor.blanks.insertHelp' => ({required Object a, required Object b}) => 'रिकाम्या जागा ${a}, ${b} अशा दिसतात. एक रिकामी जागा एका शब्दाच्या उत्तरासाठीही चालते.',
			'banks.editor.blanks.accepted' => 'मान्य उत्तरे',
			'banks.editor.blanks.addFirst' => 'उत्तरे ठरवण्यासाठी वाक्यात एक रिकामी जागा जोडा.',
			'banks.editor.blanks.matchHelp' => 'मजकुराची जुळणी लहान-मोठी अक्षरे आणि जास्तीच्या मोकळ्या जागा न पाहता होते. संख्यांसाठी तुम्ही त्रुटी मर्यादा ठरवू शकता.',
			'banks.editor.blanks.preview' => 'तुमचे वाक्य इथे दिसेल.',
			'banks.editor.blanks.text' => 'मजकूर',
			'banks.editor.blanks.number' => 'संख्या',
			'banks.editor.blanks.separate' => 'उत्तरे स्वल्पविरामाने वेगळी करा',
			'banks.editor.blanks.tolerance' => 'त्रुटी मर्यादा ±',
			'banks.editor.blanks.writeSentence' => 'वाक्य लिहा.',
			'banks.editor.blanks.addBlank' => ({required Object button}) => '${button} वापरून किमान एक रिकामी जागा जोडा.',
			'banks.editor.blanks.gaps' => ({required Object first, required Object last}) => 'रिकाम्या जागांना खंड न पडता ${first} ते ${last} असे क्रमांक द्या.',
			'banks.editor.blanks.needAnswer' => 'किमान एक मान्य उत्तर द्या.',
			'banks.editor.blanks.numbersOnly' => 'संख्येच्या रिकाम्या जागेत फक्त संख्या चालतात.',
			'banks.editor.blanks.tolZero' => '0 किंवा त्याहून जास्त त्रुटी मर्यादा वापरा.',
			'banks.editor.choice.mcqHint' => 'मंडलातील विद्युतधारा कोणते उपकरण मोजते?',
			'banks.editor.choice.msqHint' => 'यांपैकी कोणत्या गोष्टींवर रोध अवलंबून असतो? सर्व योग्य पर्याय निवडा.',
			'banks.editor.choice.options' => 'पर्याय',
			'banks.editor.choice.tickMany' => 'प्रत्येक बरोबर उत्तरावर खूण करा.',
			'banks.editor.choice.tickOne' => 'बरोबर उत्तरावर खूण करा.',
			'banks.editor.choice.option' => ({required Object letter}) => 'पर्याय ${letter}',
			'banks.editor.choice.optionRight' => ({required Object letter}) => 'पर्याय ${letter} बरोबर आहे',
			'banks.editor.choice.removeOption' => ({required Object letter}) => 'पर्याय ${letter} काढा',
			'banks.editor.choice.addOption' => 'पर्याय जोडा',
			'banks.editor.choice.rightAnswer' => 'बरोबर उत्तर',
			'banks.editor.choice.markRight' => 'बरोबर म्हणून खूण करा',
			'banks.editor.choice.needTwo' => 'किमान 2 पर्याय जोडा.',
			'banks.editor.choice.pickRight' => 'बरोबर उत्तर निवडा.',
			'banks.editor.choice.tickOneRight' => 'किमान एक बरोबर उत्तरावर खूण करा.',
			'banks.editor.fields.question' => 'प्रश्न',
			'banks.editor.fields.writeQuestion' => 'प्रश्न लिहा.',
			'banks.editor.fields.answer' => 'उत्तर',
			'banks.editor.fields.marking' => 'गुणदान',
			'banks.editor.fields.studentsSee' => 'विद्यार्थी हे पाहतील',
			'banks.editor.fields.fillEvery' => 'प्रत्येक घटक भरा, किंवा रिकामे घटक काढून टाका.',
			'banks.editor.group.needTitle' => 'गटाला एक शीर्षक किंवा उतारा द्या.',
			'banks.editor.group.title' => 'शीर्षक',
			'banks.editor.group.titleHint' => 'मंडल वाचणे',
			'banks.editor.group.passage' => 'उतारा, माहिती किंवा आकृती',
			'banks.editor.group.passageHint' => 'एक विद्यार्थी 6 V ची बॅटरी आणि दोन रोधक अँमीटरसह श्रेणीत जोडतो…',
			'banks.editor.group.passageHelp' => 'भागांच्या वर, एकदाच छापला जातो.',
			'banks.editor.group.parts' => 'भाग',
			'banks.editor.group.noParts' => 'अजून भाग नाहीत. पहिला भाग त्याच्या प्रकारानुसार जोडा.',
			'banks.editor.group.addPart' => 'भाग जोडा',
			'banks.editor.group.partsHelp' => 'भाग एकाच क्रमांकाखाली (a), (b), (c) असे छापले जातात. गुण भागांच्या गुणांची बेरीज असतात. तुम्ही बाहेर काढलेला भाग संचात स्वतंत्र प्रश्न म्हणून राहतो.',
			'banks.editor.group.save' => 'गट जतन करा',
			'banks.editor.group.untitledPart' => 'शीर्षक नसलेला भाग',
			'banks.editor.group.editPart' => ({required Object part}) => 'भाग ${part} संपादित करा',
			'banks.editor.group.moveUp' => ({required Object part}) => 'भाग ${part} वर हलवा',
			'banks.editor.group.moveDown' => ({required Object part}) => 'भाग ${part} खाली हलवा',
			'banks.editor.group.takeOut' => ({required Object part}) => 'भाग ${part} गटातून बाहेर काढा',
			'banks.editor.match.hint' => 'यादी I मधील प्रत्येक राशीची यादी II मधील तिच्या SI एककाशी जोडी लावा.',
			'banks.editor.match.kind' => 'प्रकार',
			'banks.editor.match.oneToOne' => 'एकास एक',
			'banks.editor.match.matrix' => 'मॅट्रिक्स मॅच',
			'banks.editor.match.oneHelp' => 'यादी II मधील प्रत्येक घटक एकदाच वापरला जातो, जसे बहुतेक बोर्डाच्या प्रश्नपत्रिकांमध्ये असते.',
			'banks.editor.match.manyHelp' => 'एक ओळ अनेक घटकांशी जुळू शकते, जसे JEE च्या मॅट्रिक्स मॅचमध्ये.',
			'banks.editor.match.lengths' => 'दोन्ही याद्या वेगवेगळ्या लांबीच्या असू शकतात.',
			'banks.editor.match.key' => 'उत्तरसूची',
			'banks.editor.match.keyHelp' => 'जिथे यादी I ची ओळ यादी II च्या घटकाशी जुळते तिथे खूण करा.',
			'banks.editor.match.wrongTick' => 'एक चुकीची जादा खूण एक बरोबर खूण रद्द करते.',
			'banks.editor.match.item' => ({required Object label}) => 'घटक ${label}',
			'banks.editor.match.remove' => ({required Object label}) => '${label} काढा',
			'banks.editor.match.addToI' => 'यादी I मध्ये जोडा',
			'banks.editor.match.addToII' => 'यादी II मध्ये जोडा',
			'banks.editor.match.matches' => ({required Object a, required Object b}) => '${a} ची जुळणी ${b} शी',
			'banks.editor.match.tickOne' => 'उत्तरसूचीत किमान एक जुळणीवर खूण करा.',
			'banks.editor.nat.hint' => '12 Ω रोध असलेल्या तारेतून 0.5 A विद्युतधारा वाहते. तिच्या दोन टोकांमधील विभवांतर काढा.',
			'banks.editor.nat.tolerance' => 'त्रुटी मर्यादा',
			'banks.editor.nat.toleranceHelp' => '± दोन्ही बाजूंना मान्य',
			'banks.editor.nat.note' => 'त्रुटी मर्यादेत येणाऱ्या कोणत्याही उत्तराला विद्यार्थ्यांना गुण मिळतात. गरज असल्यास एकक लिहा.',
			'banks.editor.nat.giveAnswer' => 'उत्तर द्या.',
			'banks.editor.nat.numberZero' => '0 किंवा त्याहून मोठी संख्या वापरा.',
			'banks.editor.ordering.hint' => 'जलचक्रातील टप्पे योग्य क्रमाने लावा.',
			'banks.editor.ordering.items' => 'घटक, योग्य क्रमाने',
			'banks.editor.ordering.addItem' => 'घटक जोडा',
			'banks.editor.ordering.help' => 'तुम्ही लिहिलेला क्रम हेच उत्तर आहे. विद्यार्थ्यांना ते बदलून दिसतात. क्रम बदलण्यासाठी पकड ओढा, किंवा बाणांचा वापर करा.',
			'banks.editor.ordering.adjacent' => 'बरोबर क्रमातील प्रत्येक लगतच्या जोडीचा वाटा मिळतो, त्यामुळे सुरुवातीच्या एका चुकीने थोडेच नुकसान होते.',
			'banks.editor.ordering.perPosition' => 'आपल्या अचूक जागी असलेल्या प्रत्येक घटकाचा वाटा मिळतो.',
			'banks.editor.ordering.allOrNothing' => 'संपूर्ण क्रम बरोबर असेल तरच गुण मिळतात.',
			'banks.editor.ordering.dontConvert' => 'बदलू नका',
			'banks.editor.ordering.convert' => 'MCQ मध्ये बदला',
			'banks.editor.ordering.drag' => 'क्रम बदलण्यासाठी ओढा',
			'banks.editor.ordering.item' => ({required Object n}) => 'घटक ${n}',
			'banks.editor.ordering.moveUp' => ({required Object n}) => 'घटक ${n} वर हलवा',
			'banks.editor.ordering.moveDown' => ({required Object n}) => 'घटक ${n} खाली हलवा',
			'banks.editor.ordering.remove' => ({required Object n}) => 'घटक ${n} काढा',
			'banks.editor.ordering.needThree' => 'चार वेगळे क्रम बनवण्यासाठी MCQ ला किमान 3 घटक लागतात.',
			'banks.editor.ordering.fillAll' => 'चारही क्रम पाहण्यासाठी प्रत्येक घटक भरा.',
			'banks.editor.ordering.savedNote' => 'जतन केल्यावर हा याच संचात वेगळा MCQ म्हणून जतन होईल. बरोबर क्रम हिरव्या रंगात आहे.',
			'banks.editor.ordering.needTwo' => 'किमान 2 घटक जोडा.',
			_ => null,
		} ?? switch (path) {
			'banks.editor.ordering.convertNeed' => 'MCQ ला किमान 3 घटक लागतात.',
			'banks.editor.points.title' => 'गुणदान मुद्दे',
			'banks.editor.points.help' => 'पूर्ण उत्तरात काय सांगणे आवश्यक आहे, आणि प्रत्येकाचे गुण.',
			'banks.editor.points.placeholder' => 'अँमीटर श्रेणीत',
			'banks.editor.points.remove' => ({required Object n}) => 'गुणदान मुद्दा ${n} काढा',
			'banks.editor.points.add' => 'गुणदान मुद्दा जोडा',
			'banks.editor.points.sum' => ({required num n, required Object total, required Object sum}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'मुद्द्यांची बेरीज ${total} गुणांपैकी ${sum} आहे.', other: 'मुद्द्यांची बेरीज ${total} गुणांपैकी ${sum} आहे.', ), 
			'banks.editor.shell.edit' => ({required Object kind}) => 'संपादित करा · ${kind}',
			'banks.editor.shell.create' => ({required Object kind}) => 'नवीन · ${kind}',
			'banks.editor.shell.partOf' => ({required Object bank, required Object group}) => '${bank} मधील ${group}',
			'banks.editor.shell.loading' => 'प्रश्न लोड होत आहे…',
			'banks.editor.shell.save' => 'प्रश्न जतन करा',
			'banks.editor.shell.variables' => 'चल',
			'banks.editor.shell.variablesNote' => 'Zuro नवे प्रकार बनवताना हे बदलतो. त्यांची नावे कुरळ्या कंसात आहेत तशीच ठेवा.',
			'banks.editor.shell.marks' => 'गुण',
			'banks.editor.shell.difficulty' => 'काठिण्य पातळी',
			'banks.editor.trueFalse.statement' => 'विधान',
			'banks.editor.trueFalse.hint' => 'प्रकाश काचेत हवेपेक्षा वेगाने जातो.',
			'banks.editor.trueFalse.isLabel' => 'विधान आहे',
			'banks.editor.trueFalse.trueLabel' => 'बरोबर',
			'banks.editor.trueFalse.falseLabel' => 'चूक',
			'banks.editor.trueFalse.help' => 'दोन पर्यायांचा MCQ म्हणून जतन होतो, त्यामुळे तो MCQ सारखाच छापला आणि तपासला जातो.',
			'banks.editor.trueFalse.write' => 'विधान लिहा.',
			'banks.editor.working.title' => 'विद्यार्थ्याची कृती',
			'banks.editor.working.help' => 'विद्यार्थ्यांना त्यांच्या पद्धतीचा फोटो किंवा PDF अपलोड करायला सांगा. आपोआप तपासल्या जाणाऱ्या उत्तरावर याचा परिणाम होत नाही.',
			'banks.editor.working.notNeeded' => 'गरज नाही',
			'banks.editor.working.optionalLabel' => 'ऐच्छिक',
			'banks.editor.working.requiredLabel' => 'आवश्यक',
			'banks.editor.working.marksFor' => 'कृतीसाठी गुण',
			'banks.editor.working.ofPoints' => ({required Object points}) => '${points} पैकी',
			'banks.editor.working.files' => 'चित्रे किंवा PDF · कमाल 3 फाइल · कृती तुम्ही तपासता',
			'banks.editor.written.hint' => 'ओमचा नियम सांगा आणि तो पडताळण्याचा एक प्रयोग वर्णन करा.',
			'banks.editor.written.essayHint' => 'फ्यूज घरगुती मंडलाचे संरक्षण कसे करतो ते स्पष्ट करा.',
			'banks.editor.written.fewest' => 'किमान शब्द',
			'banks.editor.written.most' => 'कमाल शब्द',
			'banks.editor.written.linesHelp' => 'प्रश्नपत्रिकेत साधारण प्रत्येक 12 शब्दांसाठी एक ओळ सोडली जाते.',
			'banks.editor.written.strong' => 'चांगल्या उत्तरात काय असावे',
			'banks.editor.written.ideal' => 'आदर्श उत्तर',
			'banks.editor.written.essayIdealHint' => 'विद्युतधारा खूप जास्त झाल्यास फ्यूज वितळतो आणि तारा तापण्याआधी मंडल तुटते…',
			'banks.editor.written.idealHint' => 'एखाद्या वाहकातून जाणारी विद्युतधारा त्याच्या दोन टोकांमधील विभवांतराच्या समप्रमाणात असते…',
			'banks.editor.written.sayStrong' => 'चांगल्या उत्तरात काय असावे ते सांगा.',
			'banks.editor.written.writeIdeal' => 'आदर्श उत्तर लिहा.',
			'banks.editor.written.wholeNumber' => 'पूर्ण संख्या वापरा.',
			'banks.editor.written.atLeastFewest' => 'किमान शब्दसंख्येइतके तरी.',
			'banks.errors.loadBanks' => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.loadQuestions' => 'या संचातील प्रश्न लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.loadQuestion' => 'प्रश्न लोड करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.saveBank' => 'संच जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.deleteBank' => ({required Object name}) => '${name} हटवता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.deleteQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'प्रश्न हटवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.', other: 'प्रश्न हटवता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.', ), 
			'banks.errors.moveQuestions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'प्रश्न हलवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.', other: 'प्रश्न हलवता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.', ), 
			'banks.errors.addToPaper' => ({required Object paper}) => '${paper} मध्ये जोडता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.duplicate' => 'प्रश्नाची प्रत करता आली नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.makeMcqReason' => ({required Object reason}) => 'MCQ तयार करता आला नाही: ${reason}',
			'banks.errors.makeMcq' => 'MCQ तयार करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.removeMcq' => 'MCQ हटवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.saveQuestion' => 'प्रश्न जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.saveGroup' => 'गट जतन करता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.reorderParts' => 'भागांचा क्रम बदलता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.errors.takePartOut' => 'भाग बाहेर काढता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'banks.labels.sort.newest' => 'सर्वात नवीन आधी',
			'banks.labels.sort.hardest' => 'सर्वात कठीण आधी',
			'banks.labels.sort.mostMarks' => 'सर्वाधिक गुण आधी',
			'banks.labels.sort.byType' => 'प्रकारानुसार',
			'banks.labels.difficulty.easy' => 'सोपे',
			'banks.labels.difficulty.medium' => 'मध्यम',
			'banks.labels.difficulty.hard' => 'कठीण',
			'banks.labels.essay' => 'निबंध',
			'banks.list.ariaBanks' => 'प्रश्नसंच',
			'banks.list.noMatch' => 'या शोधाशी कोणताही संच जुळत नाही.',
			'banks.list.count' => ({required Object count}) => '${count} प्रश्न',
			'banks.list.countOf' => ({required Object count, required Object hits}) => '${count} पैकी ${hits} प्रश्न',
			'banks.list.tileLabel' => ({required Object name, required Object count}) => '${name}, ${count}',
			'banks.more.passage' => 'उतारा',
			'banks.more.passageEmpty' => 'एकदाच छापला जातो, मग भाग एकाच क्रमांकाखाली.',
			'banks.more.passageParts' => ({required Object parts}) => 'एकदाच छापला जातो, मग भाग ${parts} असे एकाच क्रमांकाखाली.',
			'banks.more.marks' => 'गुण',
			'banks.more.marksEmpty' => 'भागांच्या गुणांची बेरीज.',
			'banks.more.marksSum' => ({required Object sum, required Object total}) => '${sum} = ${total}, भागांच्या गुणांची बेरीज.',
			'banks.more.variables' => 'चल',
			'banks.more.howVariants' => 'नवे प्रकार कसे काम करतात',
			'banks.more.howVariantsBody' => 'Zuro फक्त निळी मूल्ये बदलतो आणि नवे उत्तर काढतो, त्यामुळे पद्धत तीच राहते.',
			'banks.more.markingPoints' => 'गुणदान मुद्दे',
			'banks.more.noMarkingPoints' => 'अजून गुणदान मुद्दे नाहीत. संपादित करा वरून जोडा.',
			'banks.more.idealAnswer' => 'आदर्श उत्तर',
			'banks.more.notWritten' => 'अजून लिहिलेले नाही.',
			'banks.more.answer' => 'उत्तर',
			'banks.more.noAnswer' => 'उत्तर ठरवलेले नाही.',
			'banks.more.variants' => 'नवे प्रकार',
			'banks.more.reshuffle' => 'Zuro पर्यायांचा क्रम बदलतो, म्हणजे शेजारी बसलेल्या विद्यार्थ्यांची उत्तरे सारखी येत नाहीत.',
			'banks.more.noTags' => 'अजून टॅग नाहीत.',
			'banks.more.blanks' => 'रिकाम्या जागा',
			'banks.more.kindNumber' => 'संख्या',
			'banks.more.kindNumberTol' => ({required Object tol}) => 'संख्या · ± ${tol}',
			'banks.more.kindTextCase' => 'मजकूर · लहान-मोठी अक्षरे महत्त्वाची',
			'banks.more.kindTextNoCase' => 'मजकूर · लहान-मोठी अक्षरे महत्त्वाची नाहीत',
			'banks.more.marking' => 'गुणदान',
			'banks.more.blanksMarking' => 'गुण सर्व रिकाम्या जागांमध्ये समान वाटले जातात. उत्तरांच्या आधी-नंतरची मोकळी जागा काढून, लहान-मोठ्या अक्षरांचा भेद न करता जुळणी होते.',
			'banks.more.loadFailed' => 'चल लोड करता आली नाहीत.',
			'banks.more.loadingVars' => 'चल लोड होत आहेत…',
			'banks.more.noVariables' => 'चल नाहीत.',
			'banks.moreHow.howMarked' => 'गुणदान कसे होते',
			'banks.moreHow.matchMany' => 'प्रत्येक ओळ अनेक घटकांशी जुळू शकते.',
			'banks.moreHow.matchOne' => 'यादी II मधील प्रत्येक घटक एकदाच वापरला जातो.',
			'banks.moreHow.onPaper' => 'प्रश्नपत्रिकेवर',
			'banks.moreHow.printedTable' => 'यादी I / यादी II च्या तक्त्याच्या रूपात छापले जाते.',
			'banks.moreHow.printedGrid' => 'यादी I / यादी II च्या तक्त्यात, खूण करण्यासाठी चौकटींसह छापले जाते.',
			'banks.moreHow.perPosition' => 'प्रति स्थान: प्रत्येक घटक आपल्या अचूक जागी असल्यास त्याचा वाटा मिळतो.',
			'banks.moreHow.allOrNothing' => 'सर्व किंवा काहीच नाही: संपूर्ण क्रम बरोबर असेल तरच गुण मिळतात.',
			'banks.moreHow.adjacent' => 'लगतच्या जोड्या: बरोबर क्रमातील प्रत्येक जोडीचा वाटा मिळतो, त्यामुळे सुरुवातीच्या एका चुकीने सगळे जात नाही.',
			'banks.moreHow.examStyle' => 'परीक्षेची पद्धत',
			'banks.moreHow.examStyleBody' => 'MCQ मध्ये बदला केल्यावर निवडण्यासाठी चार क्रम तयार होतात.',
			'banks.page.overline' => 'प्रश्नसंच',
			'banks.page.title' => 'तुम्ही तयार केलेला प्रत्येक प्रश्न',
			'banks.page.banks' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${count} संच', other: '${count} संच', ), 
			'banks.page.questions' => ({required num n, required Object count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${count} प्रश्न', other: '${count} प्रश्न', ), 
			'banks.page.searchHint' => 'संच आणि प्रश्न शोधा',
			'banks.page.newBank' => 'नवीन संच',
			'banks.page.loading' => 'तुमचे प्रश्नसंच लोड होत आहेत…',
			'banks.page.emptyTitle' => 'अजून एकही प्रश्नसंच नाही',
			'banks.page.emptyBody' => 'एका संचात एका विषयाचे प्रश्न असतात, जसे ओमचा नियम. एक तयार करा, मग प्रकारानुसार प्रश्न जोडा.',
			'banks.scoring.name.perPair' => 'प्रति जोडी',
			'banks.scoring.name.perRow' => 'प्रति ओळ',
			'banks.scoring.name.adjacentPairs' => 'लगतच्या जोड्या',
			'banks.scoring.name.perPosition' => 'प्रति स्थान',
			'banks.scoring.name.allOrNothing' => 'सर्व किंवा काहीच नाही',
			'banks.scoring.matchRule.perPair' => 'प्रत्येक बरोबर जोडीला तिचा वाटा मिळतो.',
			'banks.scoring.matchRule.perRow' => 'एका ओळीचे गुण तेव्हाच मिळतात जेव्हा तिच्यातील प्रत्येक जुळणी बरोबर असते.',
			'banks.scoring.matchRule.allOrNothing' => 'प्रत्येक जुळणी बरोबर असेल तरच गुण मिळतात.',
			'banks.stats.questions' => 'प्रश्न',
			'banks.stats.totalMarks' => 'एकूण गुण',
			'banks.stats.about' => ({required Object value}) => 'सरासरी ${value} गुण प्रति प्रश्न',
			'banks.stats.difficulty' => 'काठिण्य',
			'banks.stats.tip' => 'कोणताही प्रश्न निवडा. मी त्याचे नवे प्रकार बनवू शकतो, किंवा मोठा लेखी प्रश्न भागांमध्ये विभागू शकतो.',
			'banks.tags.label' => 'टॅग',
			'banks.tags.tooMany' => ({required Object max}) => 'तुम्ही जास्तीत जास्त ${max} टॅग जोडू शकता.',
			'banks.tags.typeOne' => 'टॅग लिहा आणि Enter दाबा',
			'banks.tags.another' => 'आणखी एक जोडा',
			'banks.tags.upTo' => ({required Object max}) => 'जास्तीत जास्त ${max} टॅग.',
			'banks.tags.bankHelp' => 'जास्तीत जास्त 5 टॅग. त्यांमुळे तुम्हाला आणि Zuro ला नंतर प्रश्न शोधायला मदत होते.',
			'banks.tags.editorHelp' => 'टॅगमुळे तुम्हाला आणि Zuro ला नंतर प्रश्न शोधायला मदत होते.',
			'banks.tags.fewer' => ({required Object what}) => '${what} कमी करा',
			'banks.tags.more' => ({required Object what}) => '${what} वाढवा',
			'banks.tags.marksNoun' => 'गुण',
			'banks.tags.methodNoun' => 'पद्धतीचे गुण',
			'banks.toasts.created' => ({required Object name}) => '${name} तयार झाला',
			'banks.toasts.saved' => 'संच जतन केला',
			'banks.toasts.deleted' => ({required Object name}) => '${name} हटवला',
			'banks.toasts.questionUpdated' => 'प्रश्न अपडेट केला',
			'banks.toasts.kindSaved' => ({required Object kind}) => '${kind} जतन केला',
			'banks.toasts.kindSavedTo' => ({required Object kind, required Object bank}) => '${kind} ${bank} मध्ये जतन केला',
			'banks.toasts.groupSaved' => ({required Object bank}) => 'प्रश्न गट ${bank} मध्ये जतन केला',
			'banks.toasts.groupUpdated' => 'प्रश्न गट अपडेट केला',
			'banks.toasts.mcqMade' => ({required Object bank}) => '${bank} मध्ये MCQ तयार झाला',
			'banks.toasts.theBank' => 'संच',
			'banks.toasts.then' => ({required Object first, required Object second}) => '${first}. ${second}',
			'banks.toasts.questionsDeleted' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'प्रश्न हटवला', other: '${n} प्रश्न हटवले', ), 
			'banks.toasts.moved' => ({required num n, required Object bank}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${bank} मध्ये हलवला', other: '${n} प्रश्न ${bank} मध्ये हलवले', ), 
			'banks.toasts.thePaper' => 'प्रश्नपत्रिका',
			'banks.toasts.alreadyIn' => ({required num n, required Object paper}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'आधीच ${paper} मध्ये आहे', other: 'हे सर्व आधीच ${paper} मध्ये आहेत', ), 
			'banks.toasts.added' => ({required Object paper}) => '${paper} मध्ये जोडला',
			'banks.toasts.addedSome' => ({required num n, required Object paper, required Object added}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${paper} मध्ये ${added} जोडले. ${n} आधीच तिथे होता.', other: '${paper} मध्ये ${added} जोडले. ${n} आधीच तिथे होते.', ), 
			'banks.toasts.duplicated' => 'प्रश्नाची प्रत केली',
			'banks.types.long.mcq' => 'बहुपर्यायी',
			'banks.types.long.msq' => 'सर्व योग्य पर्याय निवडा',
			'banks.types.long.nat' => 'संख्यात्मक उत्तर',
			'banks.types.long.subjective' => 'लेखी उत्तर',
			'banks.types.long.fillBlank' => 'रिकाम्या जागा भरा',
			'banks.types.long.match' => 'जोड्या लावा',
			'banks.types.long.ordering' => 'क्रमाने लावा',
			'banks.types.long.group' => 'प्रश्न गट',
			'banks.types.short.mcq' => 'MCQ',
			'banks.types.short.msq' => 'MSQ',
			'banks.types.short.nat' => 'संख्यात्मक',
			'banks.types.short.subjective' => 'लेखी',
			'banks.types.short.fillBlank' => 'रिकाम्या जागा',
			'banks.types.short.match' => 'जोड्या',
			'banks.types.short.ordering' => 'क्रम',
			'banks.types.short.group' => 'गट',
			'banks.types.all' => 'सर्व',
			'banks.types.groups' => 'गट',
			'banks.types.kind.trueFalse' => 'बरोबर की चूक',
			'banks.types.kind.assertionReason' => 'विधान आणि कारण',
			'banks.types.kind.essay' => 'निबंध किंवा दीर्घ उत्तर',
			'banks.zuro.original' => 'मूळ',
			'banks.zuro.makingVariants' => 'Zuro नवे प्रकार बनवत आहे',
			'banks.zuro.splitting' => 'Zuro प्रश्न भागांमध्ये विभागत आहे',
			'banks.zuro.whenVariables' => 'ते जोडले गेल्यावर, Zuro फक्त निळी मूल्ये बदलेल आणि प्रत्येक नवे उत्तर काढेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.',
			'banks.zuro.whenOptions' => 'ते जोडले गेल्यावर, Zuro पर्यायांचा क्रम बदलेल आणि उत्तर त्यांच्यासोबत सरकेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.',
			'banks.zuro.whenSplit' => 'ते जोडले गेल्यावर, Zuro याचे प्रत्येकी गुणांसह भाग करेल, आणि तुम्ही ठेवलेले भाग मूळ प्रश्नाखाली जतन करेल.',
			'banks.zuro.saveVariants' => 'नवे प्रकार जतन करा',
			'banks.zuro.saveNew' => 'नवीन प्रश्न म्हणून जतन करा',
			'classes.assignment.chip.missing' => 'राहिले',
			'classes.assignment.chip.notIn' => 'जमा नाही',
			'classes.assignment.chip.toMark' => 'तपासायचे',
			'classes.assignment.chip.handedIn' => 'जमा केले',
			'classes.assignment.chip.handedInLate' => 'उशिरा जमा केले',
			'classes.assignment.chip.notHandedIn' => 'अजून जमा केले नाही',
			'classes.assignment.chip.scoreOf' => ({required Object points, required Object score}) => '${points} पैकी ${score}',
			'classes.assignment.chip.released' => 'जाहीर',
			'classes.assignment.chip.reminded' => 'आठवण दिली',
			'classes.assignment.chip.openAnswers' => ({required Object tip}) => '${tip}. त्यांची उत्तरे उघडा',
			'classes.assignment.detail.tryAgain' => 'पुन्हा प्रयत्न करा',
			'classes.assignment.detail.openName' => 'त्यांची उत्तरे पाहण्यासाठी आणि नोंद लिहिण्यासाठी नाव उघडा.',
			'classes.assignment.detail.noStudents' => ({required Object name}) => '${name} मध्ये अजून विद्यार्थी नाहीत.',
			'classes.assignment.detail.remind' => ({required Object n}) => 'जमा न केलेल्या ${n} जणांना आठवण करा',
			'classes.assignment.detail.reminding' => 'आठवण करून देत आहे…',
			'classes.assignment.detail.release' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण जाहीर करा', other: '${n} गुण जाहीर करा', ), 
			'classes.assignment.detail.releasing' => 'जाहीर होत आहेत…',
			'classes.assignment.detail.noNewMarks' => 'जाहीर करण्यासाठी नवीन गुण नाहीत',
			'classes.assignment.detail.releasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याला गुण जाहीर केले', other: '${n} विद्यार्थ्यांना गुण जाहीर केले', ), 
			'classes.assignment.detail.marksReleasedTo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याला गुण जाहीर झाले आहेत', other: '${n} विद्यार्थ्यांना गुण जाहीर झाले आहेत', ), 
			'classes.assignment.detail.review' => 'गुण तपासा',
			'classes.assignment.detail.delete' => 'असाइनमेंट हटवा',
			'classes.assignment.detail.options' => 'असाइनमेंटचे पर्याय',
			'classes.assignment.detail.deleted' => ({required Object title}) => '${title} हटवले',
			'classes.assignment.draft.asSet' => 'ठरवलेले',
			'classes.assignment.draft.assigned' => ({required Object name, required Object date}) => '${name} ला असाइन केले, अंतिम तारीख ${date}',
			'classes.assignment.draft.deleted' => 'मसुदा हटवला',
			'classes.assignment.draft.hint' => ({required Object name}) => 'अजून असाइन केलेले नाही. ${name} ला पाठवण्यासाठी अंतिम तारीख निवडा.',
			'classes.assignment.draft.assign' => ({required Object name}) => '${name} ला असाइन करा',
			'classes.assignment.draft.assigning' => 'असाइन होत आहे…',
			'classes.assignment.draft.delete' => 'मसुदा हटवा',
			'classes.assignment.draft.options' => 'मसुद्याचे पर्याय',
			'classes.assignments.loading' => 'असाइनमेंट लोड होत आहेत…',
			'classes.assignments.noneTitle' => 'अजून असाइनमेंट नाहीत',
			'classes.assignments.noneBody' => 'एखाद्या पेपरमधून किंवा तुमच्या प्रश्नसंचातून काम द्या. जमा केलेले काम आणि गुण येथे दिसतील.',
			'classes.assignments.marksSaved' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${title} मध्ये ${n} गुण जतन केला', other: '${title} मध्ये ${n} गुण जतन केले', ), 
			'classes.assignments.rowLabel' => ({required Object title, required Object status, required Object action}) => '${title}. ${status}. ${action}',
			'classes.assignments.open' => 'उघडा',
			'classes.assignments.close' => 'बंद करा',
			'classes.assignments.draft' => 'मसुदा',
			'classes.assignments.nothingIn' => 'काहीही जमा नाही',
			'classes.assignments.released' => 'जाहीर केले',
			'classes.assignments.markWithZuro' => 'Zuro कडून तपासा',
			'classes.assignments.notAssigned' => 'अजून असाइन केलेले नाही',
			'classes.assignments.handedIn' => ({required Object total, required Object count}) => '${total} पैकी ${count} जणांनी जमा केले',
			'classes.assignments.late' => ({required Object n}) => '${n} उशिरा',
			'classes.assignments.missing' => ({required Object n}) => '${n} राहिले',
			'classes.attendance.saved' => 'हजेरी जतन केली',
			'classes.attendance.allMarked' => ({required Object total}) => 'सर्व ${total} जणांना हजर नोंदवले',
			'classes.attendance.moreMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'आणखी ${n} विद्यार्थी हजर नोंदवला', other: 'आणखी ${n} विद्यार्थी हजर नोंदवले', ), 
			'classes.attendance.loading' => 'हजेरी लोड होत आहे…',
			'classes.attendance.allPresent' => 'सर्व हजर',
			'classes.attendance.saving' => 'जतन करत आहे…',
			'classes.attendance.byVoice' => 'बोलून हजेरी घ्या',
			'classes.attendance.noneTitle' => 'अजून विद्यार्थी नाहीत',
			'classes.attendance.noneBody' => ({required Object name}) => 'विद्यार्थी ${name} मध्ये सामील झाल्यावर हजेरीपट भरेल.',
			'classes.attendance.voiceNote' => 'बोलून हजेरी घेण्यासाठी Zuro लागतो, जो अजून जोडलेला नाही. सध्या खाली प्रत्येक विद्यार्थ्याची नोंद करा.',
			'classes.attendance.voiceLink' => '‘Zuro शी बोला’ उघडा',
			'classes.attendance.cols.student' => 'विद्यार्थी',
			'classes.attendance.cols.session' => 'हे सत्र',
			'classes.attendance.cols.month' => 'या महिन्यात',
			'classes.attendance.cols.last5' => 'मागील 5',
			'classes.attendance.roll' => ({required Object rollNo}) => 'रोल ${rollNo}',
			'classes.attendance.lastDays' => ({required Object n, required Object words}) => 'मागील ${n}: ${words}',
			'classes.cards.noStudents' => 'अजून विद्यार्थी नाहीत',
			'classes.cards.allMarked' => 'सर्व तपासले',
			'classes.cards.toMark' => ({required Object n}) => '${n} तपासायचे',
			'classes.cards.nextDue' => ({required Object next}) => 'पुढची अंतिम तारीख ${next}',
			'classes.cards.newClass' => 'नवीन वर्ग',
			'classes.common.dismiss' => 'बंद करा',
			'classes.common.joinCodeLabel' => ({required Object code}) => 'जॉइन कोड ${code}',
			'classes.common.joinCodeCopied' => 'जॉइन कोड कॉपी केला',
			'classes.counts.student' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थी', other: '${n} विद्यार्थी', ), 
			'classes.counts.answer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} उत्तर', other: '${n} उत्तरे', ), 
			'classes.counts.mark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण', other: '${n} गुण', ), 
			'classes.counts.comment' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} टिप्पणी', other: '${n} टिप्पण्या', ), 
			'classes.counts.methodMark' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} पद्धतीचा गुण', other: '${n} पद्धतीचे गुण', ), 
			'classes.csv.toMark' => 'तपासायचे',
			'classes.csv.missing' => 'जमा केले नाही',
			'classes.csv.rollNo' => 'रोल नं.',
			'classes.csv.student' => 'विद्यार्थी',
			'classes.csv.average' => 'सरासरी (%)',
			'classes.csv.classAverage' => ({required Object unit}) => 'वर्गाची सरासरी (${unit})',
			'classes.csv.unitMarks' => 'गुण',
			'classes.csv.columnMarks' => ({required Object title, required Object points}) => '${title} (${points} गुण)',
			'classes.errors.loadClasses' => 'तुमचे वर्ग लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.archive' => ({required Object name}) => '${name} संग्रहित करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.restore' => ({required Object name}) => '${name} परत आणता आले नाही. संग्रहित वर्गांमधून पुन्हा प्रयत्न करा.',
			'classes.errors.delete' => ({required Object name}) => '${name} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.deleteUnnamed' => 'वर्ग हटवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadAssignment' => 'हे असाइनमेंट लोड होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadAssignments' => 'असाइनमेंट लोड होऊ शकली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.remind' => 'रिमाइंडर पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.release' => 'गुण जाहीर करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.assign' => 'ते असाइन करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.deleteAssignment' => 'असाइनमेंट हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.saveNote' => 'नोंद जतन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.saveAttendance' => 'हजेरी जतन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadAttendance' => 'हजेरी लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadDay' => 'या दिवसाची हजेरी लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadAnswers' => 'उत्तरे लोड होऊ शकली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.saveMark' => 'गुण जतन करता आले नाहीत. पुन्हा प्रयत्न करा.',
			'classes.errors.loadMarks' => 'गुण लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.pasteLink' => 'लिंक पेस्ट करा.',
			'classes.errors.fullLink' => 'https:// ने सुरू होणारी पूर्ण लिंक पेस्ट करा',
			'classes.errors.chooseFile' => 'एखादी इमेज (PNG, JPEG, WebP किंवा HEIC) किंवा PDF निवडा.',
			'classes.errors.tooBig' => 'ती फाइल 8 MB पेक्षा मोठी आहे. लहान फाइल निवडा.',
			'classes.errors.loadMaterials' => 'साहित्य लोड होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.addMaterial' => 'ते जोडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.uploadFile' => 'फाइल अपलोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.deleteMaterial' => ({required Object title}) => '${title} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadStream' => 'स्ट्रीम लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.unpin' => 'पोस्ट अनपिन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.pin' => 'पोस्ट पिन करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.deletePost' => 'पोस्ट हटवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.sendComment' => 'टिप्पणी पाठवता आली नाही. पुन्हा प्रयत्न करा.',
			'classes.errors.deleteComment' => 'टिप्पणी हटवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.loadStudents' => 'विद्यार्थी लोड होऊ शकले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.errors.removeStudent' => 'विद्यार्थ्याला काढता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.form.newTitle' => 'नवीन वर्ग',
			'classes.form.editTitle' => 'वर्ग संपादित करा',
			'classes.form.readyBody' => ({required Object name}) => '${name} तयार आहे. विद्यार्थी या कोडने जोडले जातील.',
			'classes.form.editBody' => 'नाव, विषय किंवा टॅग बदला.',
			'classes.form.newBody' => 'स्टाफ रूममध्ये जसे म्हणता तसे नाव द्या.',
			'classes.form.done' => 'झाले',
			'classes.form.cancel' => 'रद्द करा',
			'classes.form.saveChanges' => 'बदल जतन करा',
			'classes.form.make' => 'वर्ग बनवा',
			'classes.form.saving' => 'जतन करत आहे…',
			'classes.form.making' => 'बनवत आहे…',
			'classes.form.nameRequired' => 'वर्गाला नाव द्या, जसे 10 B.',
			'classes.form.nameTooLong' => 'नाव 120 अक्षरांपेक्षा लहान ठेवा.',
			'classes.form.saved' => ({required Object name}) => '${name} मधील बदल जतन केले',
			'classes.form.saveFailed' => 'वर्ग जतन करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.form.makeFailed' => 'वर्ग बनवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.form.name' => 'नाव',
			'classes.form.subject' => 'विषय',
			'classes.form.subjectHint' => 'Physics',
			'classes.form.tags' => 'टॅग',
			'classes.form.tagHint' => 'टॅग जोडा आणि Enter दाबा',
			'classes.form.tagHelp' => 'टॅगमुळे वर्ग ओळखणे सोपे होते: बोर्ड परीक्षा, तुकडी B.',
			'classes.format.relDay.today' => 'आज',
			'classes.format.relDay.tomorrow' => 'उद्या',
			'classes.format.relDay.yesterday' => 'काल',
			'classes.format.due.none' => 'अंतिम तारीख नाही',
			'classes.format.due.today' => 'आज जमा करायचे आहे',
			'classes.format.due.tomorrow' => 'उद्या जमा करायचे आहे',
			'classes.format.due.inDays' => ({required Object days}) => '${days} दिवसांत जमा करायचे आहे',
			'classes.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'classes.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'classes.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'classes.format.due.closedYesterday' => 'काल बंद झाले',
			'classes.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'classes.format.ago.now' => 'आत्ताच',
			'classes.format.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'classes.format.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'classes.format.preset.tomorrow' => 'उद्या',
			'classes.format.preset.in3Days' => '3 दिवसांत',
			'classes.format.preset.inAWeek' => 'एका आठवड्यात',
			'classes.format.todayAt' => ({required Object time}) => 'आज · ${time}',
			'classes.format.lateWork.accepted' => 'उशिरा जमा केलेले काम स्वीकारले जाते',
			'classes.format.lateWork.until' => ({required Object date, required Object time}) => 'उशिरा जमा केलेले काम ${date}, ${time} पर्यंत स्वीकारले जाते',
			'classes.header.edit' => 'वर्ग संपादित करा',
			'classes.header.archive' => 'वर्ग संग्रहित करा',
			'classes.header.delete' => 'वर्ग हटवा',
			'classes.header.options' => 'वर्गाचे पर्याय',
			'classes.header.invite' => 'विद्यार्थ्यांना आमंत्रित करा',
			'classes.header.newAssignment' => 'नवीन असाइनमेंट',
			'classes.header.owner' => 'मुख्य शिक्षक',
			'classes.header.coTeacher' => 'सह-शिक्षक',
			'classes.header.joinCode' => 'जॉइन कोड',
			'classes.header.taughtBy' => ({required Object names}) => 'शिकवणारे: ${names}',
			'classes.header.tabs.stream' => 'स्ट्रीम',
			'classes.header.tabs.assignments' => 'असाइनमेंट',
			'classes.header.tabs.students' => 'विद्यार्थी',
			'classes.header.tabs.attendance' => 'हजेरी',
			'classes.header.tabs.marks' => 'गुण',
			'classes.header.tabs.materials' => 'साहित्य',
			'classes.invite.title' => 'विद्यार्थ्यांना आमंत्रित करा',
			'classes.invite.subtitle' => ({required Object name}) => 'विद्यार्थी ${name} मध्ये जोडले जाण्यासाठी अ‍ॅपमध्ये हा कोड टाकतात.',
			'classes.invite.done' => 'झाले',
			'classes.invite.copy' => 'कोड कॉपी करा',
			'classes.invite.copied' => 'कॉपी केले',
			'classes.invite.newCode' => 'नवीन कोड',
			'classes.invite.making' => 'बनवत आहे…',
			'classes.invite.newCodeMade' => 'नवीन कोड तयार झाला. जुना कोड आता चालणार नाही.',
			'classes.invite.newCodeFailed' => 'नवीन कोड तयार करता आला नाही. पुन्हा प्रयत्न करा.',
			'classes.invite.noteNew' => ({required Object name}) => 'नवीन कोड तयार केल्यावर जुना कोड चालत नाही. ${name} मध्ये आधीपासून असलेले विद्यार्थी तसेच राहतात.',
			'classes.invite.noteFound' => 'हा कोड तुम्हाला "विद्यार्थ्यांना आमंत्रित करा" मध्ये पुन्हा मिळेल.',
			'classes.labels.attendance.present' => 'हजर',
			'classes.labels.attendance.late' => 'उशिरा',
			'classes.labels.attendance.absent' => 'गैरहजर',
			'classes.labels.attendance.notMarked' => 'नोंद नाही',
			'classes.labels.kind.practice' => 'सराव',
			'classes.labels.kind.worksheet' => 'वर्कशीट',
			'classes.labels.kind.test' => 'चाचणी',
			'classes.labels.kind.quiz' => 'क्विझ',
			'classes.labels.kind.practiceSet' => 'सराव संच',
			'classes.labels.group.toMark' => 'तपासायचे',
			'classes.labels.group.comingUp' => 'येणारे',
			'classes.labels.group.done' => 'पूर्ण',
			'classes.labels.group.drafts' => 'मसुदे',
			'classes.labels.type.mcq' => 'MCQ',
			'classes.labels.type.msq' => 'MSQ',
			'classes.labels.type.nat' => 'संख्यात्मक',
			'classes.labels.type.subjective' => 'लेखी',
			'classes.labels.type.fillBlank' => 'रिकाम्या जागा भरा',
			'classes.labels.type.match' => 'जोड्या लावा',
			'classes.labels.type.ordering' => 'क्रमाने लावा',
			'classes.labels.type.group' => 'प्रश्न गट',
			'classes.labels.preset.trueFalse' => 'बरोबर की चूक',
			'classes.labels.preset.assertionReason' => 'विधान आणि कारण',
			'classes.labels.preset.essay' => 'निबंध',
			'classes.marking.answer.noAnswerWritten' => 'उत्तर लिहिलेले नाही.',
			'classes.marking.answer.noAnswer' => 'उत्तर नाही',
			'classes.marking.answer.tickRight' => 'बरोबर',
			'classes.marking.answer.tickWrong' => 'चूक',
			'classes.marking.answer.key' => 'उत्तरसूची',
			'classes.marking.answer.keyLine' => ({required Object items}) => 'उत्तरसूची: ${items}',
			'classes.marking.answer.rightOrder' => 'बरोबर क्रम',
			'classes.marking.answer.rightOrderLine' => ({required Object items}) => 'बरोबर क्रम: ${items}',
			'classes.marking.answer.blank' => ({required Object id, required Object answer, required Object verdict}) => 'रिकामी जागा ${id}: ${answer}, ${verdict}',
			'classes.marking.answer.leftEmpty' => 'रिकामे सोडले',
			'classes.marking.answer.empty' => 'रिकामे',
			'classes.marking.answer.notMatched' => 'जोडी लावली नाही',
			'classes.marking.answer.shared' => 'प्रत्येक भागासाठी समान',
			'classes.marking.answer.working' => 'कृती',
			'classes.marking.answer.workingMissing' => 'कृती आली नाही',
			'classes.marking.answer.workingPhoto' => ({required Object name}) => 'कृतीचा फोटो ${name}',
			'classes.marking.answer.close' => 'बंद करा',
			'classes.marking.answer.downloaded' => ({required Object name}) => '${name} डाउनलोड झाली',
			'classes.marking.answer.downloadFailed' => ({required Object name}) => '${name} डाउनलोड करता आली नाही. पुन्हा प्रयत्न करा.',
			'classes.marking.answer.download' => ({required Object name}) => '${name} डाउनलोड करा',
			'classes.marking.card.marked' => 'तपासले',
			'classes.marking.card.toMark' => 'तपासायचे',
			'classes.marking.card.setMark' => 'जतन करण्यासाठी गुण द्या',
			'classes.marking.card.feedbackHint' => 'विद्यार्थ्यासाठी अभिप्राय (ऐच्छिक)',
			'classes.marking.card.saveChanges' => 'बदल जतन करा',
			'classes.marking.card.saveMark' => 'गुण जतन करा',
			'classes.marking.card.saving' => 'जतन करत आहे…',
			'classes.marking.card.saved' => 'जतन केले',
			'classes.marking.card.correct' => 'बरोबर',
			'classes.marking.card.partlyRight' => 'अंशतः बरोबर',
			'classes.marking.card.notCorrect' => 'बरोबर नाही',
			'classes.marking.card.autoMarked' => 'आपोआप तपासले',
			'classes.marking.card.autoScore' => ({required num n, required Object total, required Object auto}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${total} पैकी ${auto} आपोआप तपासले — पद्धतीचा गुण तुमचा आहे', other: '${total} पैकी ${auto} आपोआप तपासले — पद्धतीचे ${n} गुण तुमचे आहेत', ), 
			'classes.marking.drawer.title' => 'Zuro कडून तपासा',
			'classes.marking.drawer.loading' => 'उत्तरे लोड होत आहेत…',
			'classes.marking.drawer.noneTitle' => 'अजून काहीही जमा नाही',
			'classes.marking.drawer.noneBody' => 'विद्यार्थी जमा करतील तसे उत्तरे येथे दिसतील.',
			'classes.marking.drawer.toMarkSubtitle' => ({required num n, required Object title}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${title} · ${n} उत्तर तपासायचे', other: '${title} · ${n} उत्तरे तपासायची', ), 
			'classes.marking.drawer.markedOf' => ({required num n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} पैकी ${done} उत्तर तपासले', other: '${n} पैकी ${done} उत्तरे तपासली', ), 
			'classes.marking.drawer.done' => 'झाले',
			'classes.marking.drawer.reviewLater' => 'नंतर तपासा',
			'classes.marking.drawer.autoMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'उत्तर आपोआप तपासले जाते. प्रत्येक विद्यार्थ्याची कृती पाहा, पद्धतीचा गुण जोडा, मग जतन करा.', other: 'उत्तर आपोआप तपासले जाते. प्रत्येक विद्यार्थ्याची कृती पाहा, पद्धतीचे ${n} गुण जोडा, मग जतन करा.', ), 
			'classes.marking.drawer.subjectiveNoPoints' => 'स्टेपरने प्रत्येक गुण ठरवा, अभिप्रायाची एक ओळ जोडा, मग जतन करा.',
			'classes.marking.drawer.subjectivePoints' => 'प्रत्येक उत्तर जे गुणांकन मुद्दे पूर्ण करते त्यावर टिक करा. स्टेपरने बदलेपर्यंत गुण टिकनुसार राहतात.',
			'classes.marking.drawer.autoOnly' => ({required Object type}) => '${type} उत्तरे विद्यार्थी जमा करताच आपोआप तपासली जातात.',
			'classes.marking.drawer.noAnswers' => 'या प्रश्नाची अजून उत्तरे नाहीत.',
			'classes.marking.drawer.chipPending' => ({required Object type, required Object total, required Object pending}) => '${type} · ${total} पैकी ${pending} तपासायचे',
			'classes.marking.drawer.chipDone' => ({required Object type}) => '${type} · सर्व तपासले',
			'classes.marking.drawer.workingRequired' => 'कृती दाखवणे आवश्यक',
			'classes.marking.drawer.workingOptional' => 'कृती दाखवणे ऐच्छिक',
			'classes.marking.drawer.markingPoints' => 'गुणांकन मुद्दे',
			'classes.marking.drawer.modelAnswer' => 'आदर्श उत्तर',
			'classes.marking.handIn.handedInAt' => ({required Object date, required Object time}) => '${date}, ${time} ला जमा केले',
			'classes.marking.handIn.late' => 'उशिरा',
			'classes.marking.handIn.noAnswers' => ({required Object name}) => '${name} यांचे अजून उत्तर नाही.',
			'classes.marking.handIn.theirAnswer' => 'त्यांचे उत्तर',
			'classes.marking.handIn.score' => ({required Object points, required Object score}) => '${points} पैकी ${score}',
			'classes.marking.handIn.scoreReleased' => ({required Object points, required Object score}) => '${points} पैकी ${score} · जाहीर',
			'classes.marking.handIn.close' => 'बंद करा',
			'classes.marking.handIn.noteTitle' => 'विद्यार्थ्यासाठी नोंद',
			'classes.marking.handIn.noteReleased' => ({required Object name}) => 'गुण जाहीर झाले आहेत, म्हणून ${name} यांना ही नोंद लगेच दिसेल.',
			'classes.marking.handIn.noteHeld' => ({required Object name}) => 'तुम्ही गुण जाहीर कराल तेव्हा ${name} यांना ही नोंद दिसेल.',
			'classes.marking.handIn.noteHint' => 'काय चांगले झाले आणि पुढे कशावर काम करायचे',
			'classes.marking.handIn.saveNote' => 'नोंद जतन करा',
			'classes.marking.handIn.saving' => 'जतन करत आहे…',
			'classes.marking.handIn.saved' => 'जतन केले',
			'classes.marks.exported' => ({required Object name}) => '${name} चे गुण स्प्रेडशीट म्हणून एक्सपोर्ट केले',
			'classes.marks.exportFailed' => 'गुण एक्सपोर्ट करता आले नाहीत. पुन्हा प्रयत्न करा.',
			'classes.marks.loading' => 'गुण लोड होत आहेत…',
			'classes.marks.noneTitle' => 'अजून गुण नाहीत',
			'classes.marks.noStudentsBody' => ({required Object name}) => 'विद्यार्थी ${name} मध्ये सामील होऊन काम जमा करतील तेव्हा गुण येथे दिसतील.',
			'classes.marks.noAssignmentsBody' => 'तुम्ही असाइनमेंट द्याल आणि विद्यार्थी ते जमा करतील तेव्हा गुण येथे दिसतील.',
			'classes.marks.percent' => 'टक्के',
			'classes.marks.marks' => 'गुण',
			'classes.marks.export' => 'एक्सपोर्ट',
			'classes.marks.exporting' => 'एक्सपोर्ट होत आहे…',
			'classes.marks.exportDone' => 'एक्सपोर्ट झाले',
			'classes.marks.legend' => 'रंग मापन: फिकट म्हणजे कमी, गडद म्हणजे जास्त',
			'classes.marks.low' => 'कमी',
			'classes.marks.high' => 'जास्त',
			'classes.marks.average' => 'सरासरी',
			'classes.marks.classAverage' => 'वर्गाची सरासरी',
			'classes.marks.cell.toMark' => 'तपासायचे',
			'classes.marks.cell.missing' => 'राहिले',
			'classes.marks.cell.notIn' => 'जमा नाही',
			'classes.marks.detail.score' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%)',
			'classes.marks.detail.scoreLate' => ({required Object score, required Object points, required Object percent}) => '${score}/${points} (${percent}%), उशिरा',
			'classes.marks.detail.toMark' => 'जमा केले, तपासायचे',
			'classes.marks.detail.missing' => 'राहिले',
			'classes.marks.detail.notIn' => 'अजून जमा केले नाही',
			'classes.materials.deleteTitle' => ({required Object title}) => '${title} हटवायचे?',
			'classes.materials.deleteBody' => ({required Object name}) => '${name} मधील विद्यार्थ्यांना ते साहित्यात दिसणार नाही.',
			'classes.materials.delete' => 'हटवा',
			'classes.materials.loading' => 'साहित्य लोड होत आहे…',
			'classes.materials.noneTitle' => 'अजून साहित्य नाही',
			'classes.materials.noneBody' => ({required Object name}) => 'नोट्स, वर्कशीट, व्हिडिओ किंवा लिंक जोडा. ${name} मधील विद्यार्थ्यांना ते त्यांच्या साहित्य टॅबमध्ये मिळतील.',
			'classes.materials.add' => 'साहित्य जोडा',
			'classes.materials.seenIn' => 'विद्यार्थी हे त्यांच्या साहित्य टॅबमध्ये पाहतात.',
			'classes.materials.downloaded' => ({required Object file}) => '${file} डाउनलोड झाली',
			'classes.materials.downloadFailed' => 'डाउनलोड करता आले नाही. पुन्हा प्रयत्न करा.',
			'classes.materials.openFailed' => 'ती लिंक उघडता आली नाही.',
			'classes.materials.download' => ({required Object title}) => '${title} डाउनलोड करा',
			'classes.materials.open' => ({required Object title}) => '${title} उघडा',
			'classes.materials.options' => ({required Object title}) => '${title} साठी पर्याय',
			'classes.materials.pickTitle' => 'वर्गासाठी फाइल निवडा',
			'classes.materials.openFileFailed' => 'ती फाइल उघडता आली नाही. दुसरी निवडा.',
			'classes.materials.readFileFailed' => 'ती फाइल वाचता आली नाही. दुसरी निवडा.',
			_ => null,
		} ?? switch (path) {
			'classes.materials.titleRequired' => 'याला शीर्षक द्या.',
			'classes.materials.fileRequired' => 'अपलोड करण्यासाठी फाइल निवडा.',
			'classes.materials.added' => ({required Object title}) => '${title} साहित्यात जोडले',
			'classes.materials.tabLink' => 'लिंक',
			'classes.materials.tabVideo' => 'व्हिडिओ',
			'classes.materials.tabFile' => 'फाइल',
			'classes.materials.title' => 'शीर्षक',
			'classes.materials.titleHint' => 'उदा. Lens formula notes',
			'classes.materials.videoLink' => 'व्हिडिओ लिंक',
			'classes.materials.chooseFile' => 'फाइल निवडा',
			'classes.materials.chooseAnother' => 'दुसरी निवडा',
			'classes.materials.fileHelp' => 'एखादी इमेज किंवा PDF, जास्तीत जास्त 8 MB.',
			'classes.materials.cancel' => 'रद्द करा',
			'classes.materials.addBtn' => 'जोडा',
			'classes.materials.uploading' => 'अपलोड होत आहे…',
			'classes.materials.adding' => 'जोडत आहे…',
			'classes.page.overline' => 'वर्ग',
			'classes.page.title' => 'तुमचे वर्ग',
			'classes.page.loading' => 'तुमचे वर्ग लोड होत आहेत…',
			'classes.page.archived' => ({required Object name}) => '${name} संग्रहित केले',
			'classes.page.deleteTitle' => ({required Object name}) => '${name} हटवायचे?',
			'classes.page.deleteBody' => 'यामुळे वर्गाची स्ट्रीम, असाइनमेंट आणि गुण त्यातील सर्वांसाठी हटवले जातील. हे पूर्ववत करता येणार नाही. नोंदी ठेवायच्या असतील तर त्याऐवजी संग्रहित करा.',
			'classes.page.deleteConfirm' => 'वर्ग हटवा',
			'classes.page.deleted' => ({required Object name}) => '${name} हटवले',
			'classes.page.classWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'वर्ग', other: 'वर्ग', ), 
			'classes.page.studentWord' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'विद्यार्थी', other: 'विद्यार्थी', ), 
			'classes.page.toMarkWord' => 'तपासायचे',
			'classes.page.noneTitle' => 'अजून वर्ग नाहीत',
			'classes.page.noneBody' => 'तुमचा पहिला वर्ग बनवा, मग त्याचा जॉइन कोड शेअर करा म्हणजे विद्यार्थी जोडले जाऊ शकतील.',
			'classes.page.newClass' => 'नवीन वर्ग',
			'classes.post.pinToTop' => 'वर पिन करा',
			'classes.post.unpin' => 'अनपिन करा',
			'classes.post.delete' => 'पोस्ट हटवा',
			'classes.post.options' => 'पोस्टचे पर्याय',
			'classes.post.pinned' => 'पिन केलेले',
			'classes.post.deleted' => 'पोस्ट हटवली',
			'classes.post.commentDeleted' => 'टिप्पणी हटवली',
			'classes.post.newAssignment' => 'नवीन असाइनमेंट:',
			'classes.post.postedAgo' => ({required Object ago}) => '${ago} पोस्ट केले',
			'classes.post.openIn' => ({required Object title}) => '${title} असाइनमेंटमध्ये उघडा',
			'classes.post.comment' => 'टिप्पणी',
			'classes.post.hideComments' => 'टिप्पण्या लपवा',
			'classes.post.writeComment' => 'टिप्पणी लिहा',
			'classes.post.send' => 'पाठवा',
			'classes.post.sending' => 'पाठवत आहे…',
			'classes.post.deleteComment' => 'टिप्पणी हटवा',
			'classes.stream.loading' => 'स्ट्रीम लोड होत आहे…',
			'classes.stream.empty' => 'अजून काही पोस्ट केलेले नाही. वर्ग सुरू करण्यासाठी एखादी नोंद शेअर करा.',
			'classes.stream.posted' => ({required Object name}) => '${name} मध्ये पोस्ट केले',
			'classes.stream.postFailed' => 'पोस्ट करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'classes.stream.titleHint' => 'शीर्षक (ऐच्छिक)',
			'classes.stream.bodyHint' => 'वर्गासोबत काहीतरी शेअर करा',
			'classes.stream.attachHint' => 'अटॅचमेंटचे नाव, उदा. Unit test syllabus.pdf',
			'classes.stream.removeAttach' => 'अटॅचमेंटचे नाव काढा',
			'classes.stream.addAttach' => 'अटॅचमेंटचे नाव जोडा',
			'classes.stream.dontPin' => 'पिन करू नका',
			'classes.stream.pinnedToTop' => 'वर पिन केले',
			'classes.stream.cancel' => 'रद्द करा',
			'classes.stream.post' => 'पोस्ट करा',
			'classes.stream.posting' => 'पोस्ट होत आहे…',
			'classes.stream.comingUp' => 'येणारे',
			'classes.stream.loadDueFailed' => 'देय असलेले काम लोड होऊ शकले नाही.',
			'classes.stream.nothingDue' => 'काहीही जमा करायचे नाही.',
			'classes.stream.noDate' => 'तारीख नाही',
			'classes.stream.joinCode' => 'जॉइन कोड',
			'classes.stream.copyCode' => 'कोड कॉपी करा',
			'classes.stream.teachers' => 'शिक्षक',
			'classes.stream.owner' => 'मुख्य शिक्षक',
			'classes.stream.coTeacher' => 'सह-शिक्षक',
			'classes.students.removed' => ({required Object student, required Object name}) => '${student} यांना ${name} मधून काढले',
			'classes.students.loading' => 'विद्यार्थी लोड होत आहेत…',
			'classes.students.noneTitle' => 'अजून विद्यार्थी नाहीत',
			'classes.students.noneBody' => ({required Object name}) => 'विद्यार्थी Tarklo अ‍ॅपमध्ये या कोडने ${name} मध्ये सामील होतात.',
			'classes.students.searchHint' => 'विद्यार्थी शोधा',
			'classes.students.noMatch' => ({required Object query}) => '“${query}” शी जुळणारा एकही विद्यार्थी नाही.',
			'classes.students.cols.roll' => 'रोल',
			'classes.students.cols.student' => 'विद्यार्थी',
			'classes.students.cols.average' => 'सरासरी',
			'classes.students.cols.onTime' => 'वेळेवर',
			'classes.students.cols.trend' => 'प्रवृत्ती',
			'classes.students.cols.flags' => 'इशारे',
			'classes.students.cols.lastSeen' => 'शेवटचे पाहिले',
			'classes.students.noMarks' => 'अजून गुण नाहीत',
			'classes.students.notYet' => 'अजून नाही',
			'classes.students.report' => 'अहवाल',
			'classes.students.removeFromClass' => 'वर्गातून काढा',
			'classes.students.options' => ({required Object name}) => '${name} साठी पर्याय',
			'classes.students.flagMissing' => 'काम जमा नाही',
			'classes.students.flagLate' => 'उशिरा',
			'classes.students.flagDropping' => 'घसरण',
			'classes.students.trendLabel' => ({required Object values}) => 'प्रवृत्ती ${values}',
			'classes.typeMix.none' => 'प्रश्न नाहीत',
			'classes.typeMix.mcq' => ({required Object n}) => '${n} MCQ',
			'classes.typeMix.msq' => ({required Object n}) => '${n} MSQ',
			'classes.typeMix.nat' => ({required Object n}) => '${n} संख्यात्मक',
			'classes.typeMix.subjective' => ({required Object n}) => '${n} लेखी',
			'classes.typeMix.fillBlank' => ({required Object n}) => '${n} रिकाम्या जागा',
			'classes.typeMix.match' => ({required Object n}) => '${n} जोड्या',
			'classes.typeMix.ordering' => ({required Object n}) => '${n} क्रमवार',
			'classes.typeMix.group' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गट', other: '${n} गट', ), 
			'classes.zuro.ready' => ({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याने ${title} जमा केले नाही (${due}). त्याला आठवण करून देणारा संदेश पाठवू का?', other: '${n} विद्यार्थ्यांनी ${title} जमा केले नाही (${due}). त्यांना आठवण करून देणारा संदेश पाठवू का?', ), 
			'classes.zuro.working' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्यासाठी संदेश तयार करत आहे…', other: '${n} विद्यार्थ्यांसाठी संदेश तयार करत आहे…', ), 
			'classes.zuro.reminded' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याला आठवण करून दिली', other: '${n} विद्यार्थ्यांना आठवण करून दिली', ), 
			'classes.zuro.sendNudge' => 'आठवण पाठवा',
			'classes.zuro.notNow' => 'आत्ता नको',
			'classes.zuro.sendReminder' => 'त्याऐवजी रिमाइंडर पाठवा',
			'classes.zuro.sending' => 'पाठवत आहे…',
			'doubts.common.draft' => 'Zuro कडून मसुदा बनवा',
			'doubts.common.draftNotConnected' => 'Zuro अजून जोडलेले नाही, त्यामुळे ते हे उत्तर लिहू शकत नाही. सध्या ते स्वतः लिहा.',
			'doubts.common.sending' => 'पाठवत आहे…',
			'doubts.common.marking' => 'चिन्हांकित करत आहे…',
			'doubts.common.cancel' => 'रद्द करा',
			'doubts.common.dismiss' => 'बंद करा',
			'doubts.detail.opening' => 'संभाषण उघडत आहे…',
			'doubts.detail.replyHint' => ({required Object name}) => '${name} ला उत्तर द्या. ते आपल्या शंकांमध्ये पाहतील.',
			'doubts.detail.reply' => 'उत्तर द्या',
			'doubts.detail.inClass' => 'वर्गात',
			'doubts.detail.inClassNote' => ({required Object name}) => '‘वर्गात’ मुळे तुम्ही हे वर्गात समजावून सांगाल हे ${name} ला कळते.',
			'doubts.detail.piloChat' => ({required Object name}) => 'Pilo चॅट · ${name} ने शेअर केले',
			'doubts.detail.notShared' => ({required Object name}) => '${name} ने Pilo चॅटमधून शंका विचारली, पण ते चॅट शेअर केले नाही.',
			'doubts.detail.thread' => 'संभाषण',
			'doubts.detail.noReplies' => 'अजून उत्तरे नाहीत. पहिले उत्तर तुमचे असेल.',
			'doubts.detail.pilo' => 'PILO',
			'doubts.detail.piloHint' => ({required Object hint}) => 'PILO · सूचना ${hint}',
			'doubts.detail.teacherTag' => ({required Object name}) => '${name} · शिक्षक',
			'doubts.errors.load' => 'तुमच्या शंका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.detail' => 'ही शंका उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.send' => 'तुमचे उत्तर पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.inClass' => 'हे वर्गासाठी चिन्हांकित करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.format.about.minutes' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'doubts.format.about.hours' => ({required Object h}) => 'सुमारे ${h} तास',
			'doubts.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे',
			'doubts.format.ago.now' => 'आत्ताच',
			'doubts.format.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'doubts.format.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'doubts.format.ago.today' => 'आज',
			'doubts.format.ago.tomorrow' => 'उद्या',
			'doubts.format.ago.yesterday' => 'काल',
			'doubts.groups.title' => 'ते कुठे अडले आहेत',
			'doubts.groups.subtitle' => 'खुल्या शंका, वर्ग आणि प्रश्नानुसार गटवलेल्या',
			'doubts.groups.none' => 'इथे खुल्या शंका नाहीत. विद्यार्थी विचारतील तशा नवीन शंका वर्ग आणि प्रश्नानुसार इथे गटवल्या जातील.',
			'doubts.groups.noQuestion' => 'असाइनमेंटच्या प्रश्नाशी न जोडलेल्या शंका',
			'doubts.groups.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थी', other: '${n} विद्यार्थी', ), 
			'doubts.groups.moreDoubts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '· ${n} शंका', other: '· ${n} शंका', ), 
			'doubts.groups.practiceMany' => ({required Object n}) => 'या ${n} जणांसाठी सराव संच बनवा',
			'doubts.groups.practiceOne' => ({required Object name}) => '${name} साठी सराव संच बनवा',
			'doubts.groups.replyMany' => ({required Object n}) => 'सर्व ${n} जणांना उत्तर द्या',
			'doubts.groups.replyOne' => ({required Object name}) => '${name} ला उत्तर द्या',
			'doubts.groups.teachInClass' => 'वर्गात शिकवायचे आहे',
			'doubts.groups.showAll' => 'सर्व शंका दाखवा',
			'doubts.groups.showTheirs' => 'त्यांच्या शंका दाखवा',
			'doubts.groups.inClassNote' => '‘वर्गात’ निवडल्यावर या शंका वर्गासाठी चिन्हांकित होतात, आणि तुम्ही त्या समजावून सांगणार असल्याची नोंद प्रत्येक विद्यार्थ्याला मिळते.',
			'doubts.groups.practiceNotConnected' => 'Zuro अजून जोडलेले नाही, त्यामुळे ते सराव संच बनवू शकत नाही. Zuro सेवा सुरू झाल्यावर हे चालेल.',
			'doubts.inbox.title' => 'इनबॉक्स',
			'doubts.inbox.open' => 'खुल्या',
			'doubts.inbox.answered' => 'उत्तरे दिलेल्या',
			'doubts.inbox.answeredCount' => ({required Object n}) => 'उत्तरे दिलेल्या · ${n}',
			'doubts.inbox.emptyOpen' => 'इथे काहीही खुले नाही.',
			'doubts.inbox.emptyAnswered' => 'अजून उत्तर दिलेल्या शंका नाहीत. तुमची उत्तरे इथे दिसतील.',
			'doubts.inbox.showAll' => 'सर्व शंका दाखवा',
			'doubts.inbox.piloPrefix' => 'Pilo:',
			'doubts.inbox.openDoubt' => ({required Object name}) => '${name} ची शंका उघडा',
			'doubts.inbox.closeDoubt' => ({required Object name}) => '${name} ची शंका बंद करा',
			'doubts.labels.theStudent' => 'विद्यार्थी',
			'doubts.labels.assignment' => 'असाइनमेंट',
			'doubts.labels.noAssignment' => 'कोणत्याही असाइनमेंटमध्ये नाही',
			'doubts.labels.namesAnd' => ({required Object names, required Object last}) => '${names} आणि ${last}',
			'doubts.labels.namesMore' => ({required Object names, required Object n}) => '${names} आणि आणखी ${n}',
			'doubts.labels.kind.extension' => 'आणखी वेळ मागितला',
			'doubts.labels.kind.markQuery' => 'गुणांबद्दल विचारले',
			'doubts.labels.status.answered' => 'उत्तर दिले',
			'doubts.labels.status.inClass' => 'वर्गात',
			'doubts.labels.status.solved' => 'सुटले',
			'doubts.labels.status.withdrawn' => 'मागे घेतले',
			'doubts.labels.status.open' => 'खुले',
			'doubts.page.title' => 'शंका',
			'doubts.page.subtitle' => 'विद्यार्थ्यांनी काय विचारले आणि तुमच्याकडे पाठवले, ते कुठे अडले त्यानुसार गटवलेले.',
			'doubts.page.allClasses' => 'सर्व वर्ग',
			'doubts.page.loading' => 'शंका लोड होत आहेत…',
			'doubts.page.emptyTitle' => 'अजून वर्ग नाहीत',
			'doubts.page.emptyBody' => 'तुमच्या वर्गांतील विद्यार्थ्यांनी विचारले की शंका इथे येतील. आधी एक वर्ग बनवा.',
			'doubts.page.createClass' => 'वर्ग बनवा',
			'doubts.replyAll.title' => ({required Object names}) => '${names} यांना एक उत्तर',
			'doubts.replyAll.hint' => 'एकच उत्तर लिहा. प्रत्येक विद्यार्थी ते आपल्या शंकांमध्ये पाहील.',
			'doubts.replyAll.sendOne' => 'पाठवा',
			'doubts.replyAll.sendMany' => ({required Object n}) => '${n} जणांना पाठवा',
			'doubts.stats.notTracked' => 'अजून नोंदवले जात नाही',
			'doubts.stats.settled' => 'या आठवड्यात Pilo ने स्वतः सोडवलेल्या शंका',
			'doubts.stats.passedOn' => 'तुमच्याकडे आलेल्या, अजून खुल्या',
			'doubts.stats.noReplies' => 'अजून उत्तरे नाहीत',
			'doubts.stats.median' => 'तुमच्या उत्तराचा मध्यम वेळ',
			'doubts.summary.caughtUp' => 'सगळे पाहून झाले. विद्यार्थ्यांच्या नवीन शंका इथे येतील.',
			'doubts.summary.open' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} खुली शंका', other: '${n} खुल्या शंका', ), 
			'doubts.summary.places' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} ठिकाणी', other: '${n} ठिकाणी', ), 
			'doubts.summary.count' => ({required Object doubts}) => '${doubts}.',
			'doubts.summary.inPlaces' => ({required Object doubts, required Object places}) => '${doubts}, ${places}.',
			'doubts.summary.mostIn' => ({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.', other: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.', ), 
			'doubts.summary.explainer' => 'वर्ग आणि असाइनमेंटच्या प्रश्नानुसार गटवलेल्या. विद्यार्थी का थांबतात यावर Zuro चे मत Zuro जोडल्यावर येईल.',
			'doubts.summary.hear' => 'ऐका',
			'doubts.summary.hearNotConnected' => 'Zuro अजून जोडलेले नाही, त्यामुळे ते हे वाचून दाखवू शकत नाही. Zuro सेवा सुरू झाल्यावर ऐका चालेल.',
			'doubts.toasts.sent' => ({required Object name}) => 'पाठवले. ${name} यांना ते त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.replied' => ({required Object name}) => '${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.markedOne' => ({required Object name}) => 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${name} यांना मिळेल',
			'doubts.toasts.markedMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्याला मिळेल', other: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्यांना मिळेल', ), 
			'doubts.toasts.groupSentOne' => ({required Object name}) => 'पाठवले. ${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.groupSentMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'पाठवले. ${n} विद्यार्थ्याला तुमचे उत्तर त्याच्या शंकांमध्ये दिसेल', other: 'पाठवले. ${n} विद्यार्थ्यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल', ), 
			'home.doubts.overline' => 'Pilo कडून आलेल्या शंका',
			'home.doubts.empty' => 'Pilo ला एखाद्या विद्यार्थ्याची शंका सूचनांनी सोडवता आली नाही, तर ती शंका इथे तुमच्याकडे येते.',
			'home.doubts.open' => 'शंका उघडा',
			'home.doubts.faceLabel' => ({required Object name}) => '${name} च्या शंका उघडा',
			'home.doubts.headline.none' => 'खुल्या शंका नाहीत',
			'home.doubts.headline.fromStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुमच्या विद्यार्थ्यांची ${n} खुली शंका', other: 'तुमच्या विद्यार्थ्यांच्या ${n} खुल्या शंका', ), 
			'home.doubts.headline.whoName' => ({required Object name}) => '${name} ने',
			'home.doubts.headline.whoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याने', other: '${n} विद्यार्थ्यांनी', ), 
			'home.doubts.headline.inClass' => ({required Object className, required Object who}) => '${className} मधील ${who}',
			'home.doubts.headline.hasOne' => ({required Object who}) => '${who} शंका विचारली आहे',
			'home.doubts.headline.hasMany' => ({required Object who}) => '${who} शंका विचारल्या आहेत',
			'home.doubts.headline.askedQ' => ({required Object who, required Object q}) => '${who} Q${q} बद्दल विचारले',
			'home.doubts.headline.askedTitle' => ({required Object who, required Object title}) => '${who} ${title} बद्दल विचारले',
			'home.doubts.headline.sameQuestion' => 'त्याच प्रश्ना',
			'home.doubts.meter.total' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} खुली शंका', other: '${n} खुल्या शंका', ), 
			'home.doubts.meter.onTitle' => ({required Object total, required Object title}) => '${total}, ${title} वर',
			'home.doubts.meter.fromClass' => ({required Object total, required Object n, required Object className}) => '${total} पैकी ${n} ${className} मधील',
			'home.doubts.meter.onPlace' => ({required Object total, required Object n, required Object place}) => '${total} पैकी ${n} ${place} वर',
			'home.firstClass.overline' => 'सुरुवात',
			'home.firstClass.title' => 'तुमच्या पहिल्या वर्गाने सुरुवात करा.',
			'home.firstClass.body' => 'एक वर्ग बनवा आणि त्याचा जॉइन कोड शेअर करा. विद्यार्थी काम जमा करू लागले की आजची तपासणी, उद्याचे वेळापत्रक आणि कोणाला मदत हवी आहे, सगळे इथे दिसेल.',
			'home.firstClass.button' => 'वर्ग बनवा',
			'home.format.about.minutes' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'home.format.about.hours' => ({required Object h}) => 'सुमारे ${h} तास',
			'home.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे',
			'home.format.duration.minutes' => ({required Object m}) => '${m} मि',
			'home.format.duration.hours' => ({required Object h}) => '${h} ता',
			'home.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h} ता ${m} मि',
			'home.givenBack.overline' => 'या आठवड्यात वाचलेला वेळ',
			'home.givenBack.none' => 'वस्तुनिष्ठ उत्तरे तुमच्यासाठी येताच तपासली जातात. वाचलेला वेळ इथे जमा होत जातो.',
			'home.givenBack.evening' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरातून पूर्ण एक संध्याकाळ.', other: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरांतून पूर्ण एक संध्याकाळ.', ), 
			'home.givenBack.from' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरातून.', other: 'तुमच्यासाठी तपासलेल्या ${n} उत्तरांतून.', ), 
			'home.givenBack.chart' => ({required Object summary}) => 'रोज तुमच्यासाठी तपासलेली उत्तरे: ${summary}',
			'home.givenBack.today' => 'आज',
			'home.givenBack.todayLower' => 'आज',
			'home.givenBack.tip' => ({required num n, required Object day}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${day} · तुमच्यासाठी ${n} उत्तर तपासले', other: '${day} · तुमच्यासाठी ${n} उत्तरे तपासली', ), 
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
			'home.greeting.named' => ({required Object part, required Object name}) => '${part}, ${name}.',
			'home.greeting.plain' => ({required Object part}) => '${part}.',
			'home.greeting.deskSetup.lead' => 'चला,',
			'home.greeting.deskSetup.marked' => 'तुमची सुरुवात करून देऊ.',
			'home.greeting.deskClear.lead' => 'तुमचा डेस्क',
			'home.greeting.deskClear.marked' => 'रिकामा आहे.',
			'home.greeting.deskBusy.lead' => 'चला,',
			'home.greeting.deskBusy.marked' => 'डेस्क रिकामा करू.',
			'home.nextUp.overline' => 'पुढचे काम',
			'home.nextUp.overlineAbout' => ({required Object about}) => 'पुढचे काम · ${about}',
			'home.nextUp.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} लिखित उत्तर तपासा', other: '${n} लिखित उत्तरे तपासा', ), 
			'home.nextUp.markHandIns' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} जमा केलेले काम तपासा', other: '${n} जमा केलेली कामे तपासा', ), 
			'home.nextUp.waiting' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} जमा केलेले काम तुमच्या तपासणीची वाट पाहत आहे.', other: '${n} जमा केलेली कामे तुमच्या तपासणीची वाट पाहत आहेत.', ), 
			'home.nextUp.start' => 'तपासणी सुरू करा',
			'home.nextUp.later' => 'नंतर',
			'home.nextUp.nothingTitle' => 'तपासायला काही नाही.',
			'home.nextUp.nothingBody' => 'मुदत संपलेली सर्व कामे तपासून झाली आहेत. नवीन कामे मुदत संपल्यावर इथे येतील.',
			'home.nextUp.setNew' => 'नवीन काम द्या',
			'home.page.loading' => 'तुमचा दिवस तयार होत आहे…',
			'home.page.loadFailed' => 'तुमचा दिवस लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'home.page.later' => 'नंतरसाठी ठेवले. पुढच्या वेळी आजचे पेज उघडल्यावर हे पुन्हा दिसेल.',
			'home.progress.nothingTitle' => 'आज काही नाही',
			'home.progress.nothingLine' => 'तपासायला किंवा शिकवायला काही बाकी नाही. संध्याकाळ तुमची आहे.',
			'home.progress.doneToday' => ({required Object total, required Object done}) => 'आज ${total} पैकी ${done} पूर्ण',
			'home.progress.allDone' => 'आणखी काही बाकी नाही. संध्याकाळ तुमची आहे.',
			'home.progress.thenEvening' => ({required Object left}) => '${left} त्यानंतर संध्याकाळ तुमची आहे.',
			'home.progress.left.fewMinutes' => 'फक्त काही मिनिटे उरली आहेत.',
			'home.progress.left.minutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'सुमारे ${n} मिनिट उरले आहे.', other: 'सुमारे ${n} मिनिटे उरली आहेत.', ), 
			'home.progress.left.hours' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'सुमारे ${n} तास उरला आहे.', other: 'सुमारे ${n} तास उरले आहेत.', ), 
			'home.progress.left.hoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे उरली आहेत.',
			'home.tomorrow.overline' => ({required Object date}) => 'उद्या · ${date}',
			'home.tomorrow.empty' => 'वेळापत्रकात काही नाही. सत्र ठरवल्यावर ते वर्गातून जोडा.',
			'home.tomorrow.openClasses' => 'वर्ग उघडा',
			'home.tomorrow.more' => ({required Object n}) => 'वर्गांमध्ये आणखी ${n}',
			'home.tomorrow.rowLabel' => ({required Object time, required Object label, required Object title}) => '${time}, ${label}, ${title}. वर्ग उघडा',
			'home.tomorrow.rowLabelReady' => ({required Object time, required Object label, required Object title, required Object material}) => '${time}, ${label}, ${title}, ${material} तयार. वर्ग उघडा',
			'home.tomorrow.headline.none' => 'उद्या वर्ग नाही',
			'home.tomorrow.headline.allReady' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} वर्ग, तयार', other: '${n} वर्ग, सर्व तयार', ), 
			'home.tomorrow.headline.toPrepare' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} वर्गाची तयारी बाकी', other: '${n} वर्गांची तयारी बाकी', ), 
			'home.tomorrow.headline.someReady' => ({required num n, required Object ready}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} वर्ग, ${ready} तयार', other: '${n} वर्ग, ${ready} तयार', ), 
			'home.zuro.questionTonight' => 'आज रात्री आपण काय बनवू?',
			'home.zuro.questionToday' => 'आज आपण काय बनवू?',
			'home.zuro.open' => 'Zuro उघडा',
			'home.zuro.ask' => ({required Object label}) => 'Zuro ला विचारा: ${label}',
			'home.zuro.hint' => 'विचारा, किंवा विद्यार्थी, पेपर किंवा फाइल जोडा',
			'home.zuro.send' => 'Zuro ला पाठवा',
			'home.zuro.suggest.recap' => ({required Object chapter}) => '${chapter} वर 10 मिनिटांची उजळणी',
			'home.zuro.suggest.recapFor' => ({required Object className, required Object chapter}) => '${className} साठी ${chapter} वर 10 मिनिटांची उजळणी',
			'home.zuro.suggest.feedback' => ({required Object title}) => '${title} साठी फीडबॅकचे मसुदे',
			'home.zuro.suggest.warmUp' => ({required Object title}) => '${title} साठी वॉर्म-अप क्विझ',
			'home.zuro.suggest.reportCard' => ({required Object name}) => '${name} चे रिपोर्ट कार्ड',
			'home.zuro.suggest.defaults.0' => '10 प्रश्नांचा सराव संच',
			'home.zuro.suggest.defaults.1' => 'माझ्या बँकमधून एक घटक चाचणी',
			'home.zuro.suggest.defaults.2' => 'एका वर्गाची रिपोर्ट कार्डे',
			'landing.ais.overline' => 'दोन AI, एक वर्ग',
			'landing.ais.title' => 'Zuro शिक्षकासोबत काम करतो. Pilo विद्यार्थ्यासोबत बसतो.',
			'landing.ais.lede' => 'ते कधीच एकमेकांची जागा घेत नाहीत. Zuro मसुदे तयार करतो आणि निर्णय शिक्षकाचा असतो. Pilo सूचना देतो आणि विद्यार्थी स्वतः उत्तर शोधतो.',
			'landing.ais.zuroTag' => 'स्टाफ रूममधला तुमचा चुणचुणीत सहकारी',
			'landing.ais.zuroPoints.0' => 'तुमच्या प्रश्नसंचातून काही मिनिटांत प्रश्नपत्रिका बनवतो',
			'landing.ais.zuroPoints.1' => 'कोणत्याही प्रश्नाचे नवे प्रकार बनवतो, बदल चिन्हांकित करून',
			'landing.ais.zuroPoints.2' => 'गुण आणि अभिप्रायाचे मसुदे लिहितो. तुम्ही तपासा, सुधारा आणि जाहीर करा',
			'landing.ais.zuroPoints.3' => 'सत्रातील प्रत्यक्ष कामावरून प्रगती पत्रके लिहितो',
			'landing.ais.piloTag' => 'एक संयमी मोठा मित्र, केव्हाही',
			'landing.ais.piloPoints.0' => 'उत्तर देण्याआधी सूचना देतो',
			'landing.ais.piloPoints.1' => 'तुम्ही काय प्रयत्न केला ते विचारतो आणि जे बरोबर होते तिथून सुरुवात करतो',
			'landing.ais.piloPoints.2' => 'एक-एक पाऊल, तुमच्या गतीने',
			'landing.ais.piloPoints.3' => 'तुम्ही ज्या भाषेत विचार करता त्या भाषेत समजावतो',
			'landing.closing.title' => 'तुमच्या संध्याकाळी परत मिळवा.',
			'landing.closing.lede' => 'काही मिनिटांत तुमचा पहिला वर्ग तयार करा. तुमचे स्वतःचे प्रश्न आणा, किंवा Zuro पासून सुरुवात करा.',
			'landing.closing.getStarted' => 'सुरू करा',
			'landing.closing.signIn' => 'साइन इन',
			'landing.features.overline' => 'हे काय करते',
			'landing.features.title' => 'धड्यापासून प्रगती पत्रकापर्यंत, मधले सर्व काही.',
			'landing.footer.line' => 'शिकवणे म्हणजे फक्त कागदपत्रे नव्हे. Tarklo, म्हणजे तर्क लो: विचार करून उत्तर शोधा.',
			'landing.footer.madeFor' => 'शिक्षक आणि विद्यार्थ्यांसाठी बनवले',
			'landing.footer.productTitle' => 'उत्पादन',
			'landing.footer.zuro' => 'शिक्षकांसाठी Zuro',
			'landing.footer.pilo' => 'विद्यार्थ्यांसाठी Pilo',
			'landing.footer.features' => 'हे काय करते',
			'landing.footer.how' => 'हे कसे काम करते',
			'landing.footer.comingSoon' => 'लवकरच येत आहे',
			'landing.footer.company.title' => 'कंपनी',
			'landing.footer.company.about' => 'आमच्याबद्दल',
			'landing.footer.company.contact' => 'संपर्क',
			'landing.footer.company.careers' => 'करिअर',
			'landing.footer.help.title' => 'मदत',
			'landing.footer.help.helpCentre' => 'मदत केंद्र',
			'landing.footer.help.privacy' => 'गोपनीयता धोरण',
			'landing.footer.help.terms' => 'अटी',
			'landing.hero.badge' => 'Zuro आणि Pilo यांना भेटा',
			'landing.hero.eyebrow' => 'शिक्षक आणि विद्यार्थ्यांसाठी एकच वर्ग',
			'landing.hero.headlineLead' => 'शिकवणे म्हणजे फक्त ',
			'landing.hero.headlineMark' => 'कागदपत्रे',
			'landing.hero.headlineTail' => ' नव्हे.',
			'landing.hero.lede' => 'Tarklo प्रश्नपत्रिका बनवते, तपासणीचे मसुदे तयार करते आणि अहवाल लिहिते, म्हणजे शिक्षकांना त्यांच्या संध्याकाळी परत मिळतात. विद्यार्थ्यांना एक संयमी शिक्षक मिळतो, जो एक-एक पाऊल टाकत विचार करायला मदत करतो.',
			'landing.hero.getStarted' => 'सुरू करा',
			'landing.hero.seeHow' => 'हे कसे चालते ते पहा',
			'landing.hero.claims.0' => 'सुरू करणे मोफत',
			'landing.hero.claims.1' => 'English, हिन्दी, मराठी, தமிழ்',
			'landing.hero.claims.2' => 'वेब, Android आणि iOS',
			'landing.how.overline' => 'हे कसे काम करते',
			'landing.how.title' => 'बनवा. तपासा. त्यांना वाढताना पहा.',
			'landing.how.steps.0.title' => 'बनवा',
			'landing.how.steps.0.body' => 'तुमच्या प्रश्नसंचातून प्रश्न निवडा किंवा Zuro ला सांगा. प्रकारांमुळे प्रत्येक विद्यार्थी प्रामाणिक राहतो, अतिरिक्त कामाशिवाय.',
			'landing.how.steps.1.title' => 'तपासा',
			'landing.how.steps.1.body' => 'विद्यार्थी कागदावर किंवा स्क्रीनवर जमा करतात. Zuro गुण आणि अभिप्रायाचा मसुदा बनवतो; तुम्ही तपासून जाहीर करता.',
			'landing.how.steps.2.title' => 'वाढा',
			'landing.how.steps.2.body' => 'प्रत्येक विद्यार्थी जिथे अडला तिथून Pilo पुढे नेतो, आणि पुढच्या वर्गाआधी तुम्हाला कळते की कोणाला तुमची गरज आहे.',
			'landing.marquee.jobs.0' => 'प्रश्नपत्रिका',
			'landing.marquee.jobs.1' => 'नवीन प्रकार',
			'landing.marquee.jobs.2' => 'तपासणी आणि अभिप्राय',
			'landing.marquee.jobs.3' => 'प्रगती पत्रक',
			'landing.marquee.jobs.4' => 'उपस्थिती',
			'landing.marquee.jobs.5' => 'धड्यांची योजना',
			'landing.marquee.jobs.6' => 'प्रश्नसंच',
			'landing.marquee.jobs.7' => 'वैयक्तिक शिकवणी',
			'landing.nav.sections.ais' => 'Zuro आणि Pilo',
			'landing.nav.sections.how' => 'हे कसे काम करते',
			'landing.nav.sections.features' => 'हे काय करते',
			'landing.nav.sections.students' => 'विद्यार्थ्यांसाठी',
			'landing.nav.getStarted' => 'सुरू करा',
			'landing.nav.signIn' => 'साइन इन',
			'landing.nav.openMenu' => 'मेनू उघडा',
			'landing.nav.closeMenu' => 'मेनू बंद करा',
			'landing.nav.home' => 'Tarklo मुख्यपृष्ठ',
			'landing.nav.language' => 'भाषा',
			'landing.students.overline' => 'विद्यार्थ्यांसाठी',
			'landing.students.title' => 'एका वेळी एक प्रश्न. लाल बॅज नाहीत.',
			'landing.students.lede' => 'विद्यार्थ्यांच्या स्क्रीन जाणूनबुजून शांत ठेवल्या आहेत. एखादे उत्तर निवडा आणि Pilo कसा प्रतिसाद देतो ते पहा.',
			'landing.students.points.0' => 'प्रत्येक स्क्रीनवर एक काम, आणि त्याला किती वेळ लागेल ते',
			'landing.students.points.1' => 'अभिप्रायाची सुरुवात काय बरोबर होते त्यापासून',
			'landing.students.points.2' => '“गुरुवारपर्यंत”, कधीही “उशीर झाला” नाही',
			'papers.common.tryAgain' => 'पुन्हा प्रयत्न करा',
			'papers.common.dismiss' => 'बंद करा',
			'papers.common.cancel' => 'रद्द करा',
			'papers.counts.papers' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} प्रश्नपत्रिका', other: '${value} प्रश्नपत्रिका', ), 
			'papers.counts.drafts' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} मसुदा', other: '${value} मसुदे', ), 
			'papers.counts.questions' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} प्रश्न', other: '${value} प्रश्न', ), 
			'papers.counts.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} गुण', other: '${value} गुण', ), 
			'papers.counts.parts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} भाग', other: '${n} भाग', ), 
			'papers.detail.pick' => 'इथे पाहण्यासाठी एक प्रश्नपत्रिका निवडा.',
			'papers.detail.opening' => 'प्रश्नपत्रिका उघडत आहे…',
			'papers.detail.give' => 'वर्गाला द्या',
			'papers.detail.delete' => 'प्रश्नपत्रिका हटवा',
			'papers.detail.options' => 'प्रश्नपत्रिकेचे पर्याय',
			'papers.detail.download' => 'PDF डाउनलोड करा',
			'papers.detail.preparing' => 'PDF तयार होत आहे…',
			'papers.detail.downloaded' => 'डाउनलोड झाले',
			'papers.drawer.title' => 'प्रश्न जोडा',
			'papers.drawer.banks' => 'प्रश्नसंच',
			'papers.drawer.past' => 'आधीची असाइनमेंट',
			'papers.drawer.search' => 'प्रश्न शोधा',
			'papers.drawer.anyDifficulty' => 'कोणतीही काठिण्य पातळी',
			'papers.drawer.addN' => ({required Object questions, required Object marks}) => '${questions} जोडा · ${marks}',
			'papers.drawer.loadingBanks' => 'तुमचे प्रश्नसंच लोड होत आहेत…',
			'papers.drawer.bankEmptyTitle' => 'अजून प्रश्नसंच नाहीत.',
			'papers.drawer.bankEmptyBody' => 'एक संच तयार करा आणि त्यात प्रश्न जोडा, मग ते इथे निवडा.',
			'papers.drawer.openBanks' => 'प्रश्नसंच उघडा',
			'papers.drawer.allBanks' => 'सर्व संच',
			'papers.drawer.allAssignments' => 'सर्व असाइनमेंट',
			'papers.drawer.allTypes' => 'सर्व प्रकार',
			'papers.drawer.loadingPast' => 'आधीची असाइनमेंट लोड होत आहेत…',
			'papers.drawer.pastEmptyTitle' => 'अजून आधीची असाइनमेंट नाहीत.',
			'papers.drawer.pastEmptyBody' => 'असाइनमेंटची अंतिम तारीख उलटून गेल्यावर ती इथे दिसतात, आणि प्रत्येक प्रश्न किती जणांनी बरोबर सोडवला तेही.',
			'papers.drawer.noMatch' => 'कोणताही प्रश्न जुळत नाही.',
			'papers.drawer.noAnswers' => 'अजून उत्तरे नाहीत',
			'papers.drawer.gotRight' => ({required Object pct}) => '${pct} जणांनी बरोबर सोडवले',
			'papers.drawer.gone' => 'आता तुमच्या प्रश्नसंचांत नाही',
			'papers.drawer.used' => 'आधीच या प्रश्नपत्रिकेत आहे',
			'papers.errors.checkConnection' => 'कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'papers.errors.loadPapers' => 'तुमच्या प्रश्नपत्रिका लोड करता आल्या नाहीत.',
			'papers.errors.openPaper' => 'ही प्रश्नपत्रिका उघडता आली नाही.',
			'papers.errors.createPaper' => 'प्रश्नपत्रिका तयार करता आली नाही.',
			'papers.errors.deletePaper' => 'प्रश्नपत्रिका हटवता आली नाही.',
			'papers.errors.saveChange' => 'तो बदल जतन करता आला नाही.',
			'papers.errors.makeSetB' => 'Set B बनवता आला नाही.',
			'papers.errors.gone' => 'ही प्रश्नपत्रिका आता इथे नाही. कदाचित ती हटवली गेली असेल.',
			'papers.errors.pdf' => 'PDF तयार करता आली नाही. पुन्हा प्रयत्न करा.',
			'papers.errors.markReady' => 'PDF जतन केली आहे, पण प्रश्नपत्रिका तयार म्हणून नोंदवता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'papers.errors.loadBanks' => 'तुमचे प्रश्नसंच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'papers.errors.loadPast' => 'आधीची असाइनमेंट लोड करता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'papers.form.title' => 'नवीन प्रश्नपत्रिका',
			'papers.form.lead' => 'मूलभूत गोष्टी ठरवा. नंतर काहीही बदलता येईल.',
			'papers.form.titleLabel' => 'शीर्षक',
			'papers.form.titleHint' => 'मासिक चाचणी · नोव्हेंबर',
			'papers.form.classLabel' => 'वर्ग',
			'papers.form.time' => 'वेळ (मिनिटे)',
			'papers.form.marks' => 'एकूण गुण',
			'papers.form.zuroTitle' => 'Zuro ला तयार करू द्या',
			'papers.form.zuroBody' => 'Zuro गुणांनुसार तुमच्या प्रश्नसंचांतून प्रश्न निवडतो, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.',
			'papers.form.create' => 'प्रश्नपत्रिका तयार करा',
			'papers.form.creating' => 'तयार करत आहे…',
			'papers.form.titleMissing' => 'प्रश्नपत्रिकेला शीर्षक द्या.',
			'papers.form.minutesInvalid' => 'वेळ मिनिटांत लिहा, जास्तीत जास्त 600.',
			'papers.form.marksInvalid' => 'एकूण गुण लिहा, जास्तीत जास्त 1000.',
			'papers.labels.type.mcq' => 'MCQ',
			'papers.labels.type.msq' => 'MSQ',
			'papers.labels.type.nat' => 'संख्यात्मक',
			'papers.labels.type.subjective' => 'लेखी',
			'papers.labels.type.fillBlank' => 'रिकाम्या जागा',
			'papers.labels.type.match' => 'जोड्या',
			'papers.labels.type.ordering' => 'क्रम',
			'papers.labels.type.group' => 'गट',
			'papers.labels.difficulty.easy' => 'सोपे',
			'papers.labels.difficulty.medium' => 'मध्यम',
			'papers.labels.difficulty.hard' => 'कठीण',
			'papers.list.all' => 'सर्व',
			'papers.list.drafts' => 'मसुदे',
			'papers.list.ready' => 'तयार',
			'papers.list.empty' => 'इथे अजून प्रश्नपत्रिका नाहीत.',
			'papers.list.group' => 'प्रश्नपत्रिका',
			'papers.list.statusReady' => 'तयार',
			'papers.list.statusDraft' => 'मसुदा',
			'papers.meter.adds' => 'गुण बरोबर जुळतात',
			'papers.meter.over' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण जास्त', other: '${n} गुण जास्त', ), 
			'papers.meter.toGo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण बाकी', other: '${n} गुण बाकी', ), 
			'papers.meter.ofTotal' => ({required Object target, required Object total}) => '${target} पैकी ${total} गुण',
			'papers.meter.semantic' => ({required Object target, required Object total, required Object easy, required Object medium, required Object hard}) => '${target} पैकी ${total} गुण. ${easy} सोपे, ${medium} मध्यम, ${hard} कठीण.',
			'papers.meter.easy' => ({required Object value}) => '${value} सोपे',
			'papers.meter.medium' => ({required Object value}) => '${value} मध्यम',
			'papers.meter.hard' => ({required Object value}) => '${value} कठीण',
			'papers.meter.none' => 'अजून प्रश्न नाहीत',
			'papers.meter.toAnswer' => ({required Object about}) => 'सोडवायला ${about}',
			'papers.page.overline' => 'पेपर',
			'papers.page.title' => 'प्रश्नपत्रिका',
			'papers.page.newPaper' => 'नवीन प्रश्नपत्रिका',
			'papers.page.loading' => 'तुमच्या प्रश्नपत्रिका लोड होत आहेत…',
			'papers.page.emptyTitle' => 'अजून प्रश्नपत्रिका नाहीत.',
			'papers.page.emptyBody' => 'शीर्षक, वर्ग आणि गुण ठरवा, मग तुमच्या प्रश्नसंचांतून किंवा आधीच्या असाइनमेंटमधून प्रश्न जोडा.',
			'papers.page.created' => ({required Object title}) => '${title} तयार केले',
			'papers.page.deleted' => 'प्रश्नपत्रिका हटवली',
			'papers.page.removed' => 'प्रश्न काढला',
			'papers.page.saved' => ({required Object file}) => '${file} जतन केले',
			'papers.page.savedWithKey' => ({required Object file}) => '${file} उत्तरसूचीसह जतन केले',
			'papers.page.added' => ({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${section} मध्ये ${n} प्रश्न जोडला', other: '${section} मध्ये ${n} प्रश्न जोडले', ), 
			'papers.page.deleteTitle' => 'ही प्रश्नपत्रिका हटवायची?',
			'papers.page.deleteBody' => ({required Object title}) => '${title} आणि त्याचे विभाग हटवले जातील. प्रश्न तुमच्या प्रश्नसंचांत राहतील.',
			'papers.page.deleteConfirm' => 'प्रश्नपत्रिका हटवा',
			'papers.preview.setA' => 'Set A',
			'papers.preview.setB' => 'Set B',
			'papers.preview.label' => 'पूर्वावलोकन',
			'papers.preview.answerKey' => 'उत्तरसूची',
			'papers.preview.empty' => 'तुम्ही जोडलेले प्रश्न इथे दिसतील.',
			'papers.sections.empty' => 'या विभागात अजून प्रश्न नाहीत.',
			'papers.sections.add' => 'प्रश्नसंच किंवा आधीच्या असाइनमेंटमधून जोडा',
			'papers.sections.rename' => ({required Object name}) => '${name} चे नाव बदला',
			'papers.sections.nameMissing' => 'विभागाला नाव द्या.',
			'papers.sections.nameHint' => 'विभाग A',
			'papers.sections.noteHint' => 'वस्तुनिष्ठ प्रश्न',
			'papers.sections.save' => 'विभाग जतन करा',
			'papers.sections.up' => 'वर हलवा',
			'papers.sections.down' => 'खाली हलवा',
			'papers.sections.remove' => 'काढा',
			'papers.time.min' => ({required Object n}) => '${n} मिनिटे',
			'papers.time.hours' => ({required Object h}) => '${h} तास',
			'papers.time.hoursMinutes' => ({required Object h, required Object m}) => '${h} तास ${m} मिनिटे',
			'papers.time.aboutMin' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'papers.time.aboutHours' => ({required Object h}) => 'सुमारे ${h} तास',
			'papers.time.aboutHoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे',
			'papers.time.ago.now' => 'आत्ताच',
			_ => null,
		} ?? switch (path) {
			'papers.time.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'papers.time.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'papers.time.ago.today' => 'आज',
			'papers.time.ago.tomorrow' => 'उद्या',
			'papers.time.ago.yesterday' => 'काल',
			'papers.time.edited.now' => 'आत्ताच बदलले',
			'papers.time.edited.yesterday' => 'काल बदलले',
			'papers.time.edited.when' => ({required Object when}) => '${when} बदलले',
			'papers.zuro.draftLine' => ({required Object marks}) => 'मी ही प्रश्नपत्रिका तयार करू का? मी तुमच्या प्रश्नसंचांतून ${marks} गुणांनुसार प्रश्न निवडेन, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.',
			'papers.zuro.draftNotConnected' => 'Zuro अजून जोडलेला नाही. Zuro सेवा सुरू झाल्यावर हे काम करेल.',
			'papers.zuro.setBReady' => 'Set B तयार आहे: तेच प्रश्न आणि गुण, प्रत्येक पर्यायांची यादी नव्या क्रमाने. उत्तरसूची त्यानुसार बदलते.',
			'papers.zuro.setBNotConnected' => 'Set B मधील संख्या बदलण्यासाठी Zuro लागतो, जो अजून जोडलेला नाही. Zuro सेवा सुरू झाल्यावर हे काम करेल.',
			'papers.zuro.setBOffer' => 'दुसरा सेट हवा का, म्हणजे शेजारी बसलेल्यांना वेगळी प्रश्नपत्रिका मिळेल? मी पर्याय फेरबदल करेन आणि संख्या बदलेन.',
			'papers.zuro.draftButton' => 'Zuro कडून तयार करून घ्या',
			'papers.zuro.setBButton' => 'Set B बनवा',
			'papers.zuro.makingSetB' => 'Set B बनत आहे…',
			'reports.assignments.title' => 'असाइनमेंट',
			'reports.assignments.sub' => 'सर्वात नवीन आधी',
			'reports.assignments.empty' => 'अजून असाइनमेंट नाहीत',
			'reports.assignments.colAssignment' => 'असाइनमेंट',
			'reports.assignments.colScore' => 'स्कोअर',
			'reports.assignments.colAgainst' => 'वर्गाच्या तुलनेत',
			'reports.assignments.colHandedIn' => 'जमा केले',
			'reports.assignments.notMarked' => 'तपासले नाही',
			'reports.assignments.noScore' => 'स्कोअर नाही',
			'reports.assignments.classPct' => ({required Object pct}) => 'वर्ग ${pct}',
			'reports.chapters.title' => 'धड्यानुसार',
			'reports.chapters.sub' => 'सरासरी गुण. एखाद्यावर क्लिक करून Zuro ला त्याबद्दल विचारा.',
			'reports.chapters.emptyTitle' => 'अजून धडे नाहीत',
			'reports.chapters.emptyBody' => 'उत्तरे तपासली जातात तसे धडे भरत जातात.',
			'reports.chapters.ask' => ({required Object name}) => 'Zuro ला ${name} बद्दल विचारा',
			'reports.chapters.paler' => 'फिकट पट्ट्या 60% पेक्षा कमी आहेत.',
			'reports.chapters.tip' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${name}: ${n} उत्तरावर ${pct}', other: '${name}: ${n} उत्तरांवर ${pct}', ), 
			'reports.chapters.rowLabel' => ({required Object name, required Object pct}) => '${name}, ${pct}. Zuro ला याबद्दल विचारा',
			'reports.chapters.studentSub' => ({required Object name}) => 'पट्टी: ${name}. रेषा: वर्ग.',
			'reports.chapters.studentTip' => ({required Object name, required Object pct, required Object classPct}) => '${name}: ${pct} (वर्ग ${classPct})',
			'reports.csv.title' => 'Tarklo अहवाल',
			'reports.csv.period' => 'कालावधी',
			'reports.csv.range' => ({required Object from, required Object to}) => '${from} ते ${to}',
			'reports.csv.summary' => 'सारांश',
			'reports.csv.measure' => 'मापदंड',
			'reports.csv.value' => 'मूल्य',
			'reports.csv.change' => 'मागील महिन्यापासून बदल (गुण)',
			'reports.csv.average' => 'सरासरी (%)',
			'reports.csv.onTimeRate' => 'वेळेवर जमा (%)',
			'reports.csv.answersMarked' => 'तपासलेली उत्तरे',
			'reports.csv.autoMarked' => 'आपोआप तपासलेली',
			'reports.csv.toWatch' => 'लक्ष द्यायचे विद्यार्थी',
			'reports.csv.weekly' => 'साप्ताहिक सरासरी (%)',
			'reports.csv.weekStarting' => 'आठवड्याची सुरुवात',
			'reports.csv.chapters' => 'धडे',
			'reports.csv.chapter' => 'धडा',
			'reports.csv.answers' => 'उत्तरे',
			'reports.csv.byType' => 'प्रश्नाच्या प्रकारानुसार सरासरी',
			'reports.csv.type' => 'प्रकार',
			'reports.csv.latestTest' => 'सर्वात अलीकडील चाचणी',
			'reports.csv.score' => 'स्कोअर (%)',
			'reports.csv.needLook' => 'ज्यांच्याकडे लक्ष हवे ते विद्यार्थी',
			'reports.csv.student' => 'विद्यार्थी',
			'reports.csv.className' => 'वर्ग',
			'reports.csv.pointsDown' => 'कमी झालेले गुण',
			'reports.csv.trend' => 'कल (%)',
			'reports.csv.weakestChapter' => 'सर्वात कमकुवत धडा',
			'reports.csv.rollNo' => 'रोल नं.',
			'reports.csv.classAverage' => 'वर्गाची सरासरी (%)',
			'reports.csv.handedIn' => 'जमा केले',
			'reports.csv.onTime' => 'वेळेवर',
			'reports.csv.late' => 'उशिरा',
			'reports.csv.missing' => 'जमा केले नाही',
			'reports.csv.standing' => 'स्थान',
			'reports.csv.standingOf' => ({required Object total, required Object rank}) => '${total} पैकी ${rank}',
			'reports.csv.work' => 'काम',
			'reports.csv.assignment' => 'असाइनमेंट',
			'reports.csv.due' => 'मुदत',
			'reports.csv.status' => 'स्थिती',
			'reports.csv.lostByType' => 'प्रश्नाच्या प्रकारानुसार गेलेले गुण',
			'reports.csv.lost' => 'गेले',
			'reports.csv.possible' => 'एकूण',
			'reports.empty.title' => 'गुण जाहीर झाल्यावर अहवाल भरतात',
			'reports.empty.body' => ({required Object period}) => '${period} काहीही तपासले गेले नाही. एखाद्या असाइनमेंटचे गुण जाहीर करा, किंवा आणखी मागे पाहा.',
			'reports.empty.bodyIn' => ({required Object className, required Object period}) => '${className} मध्ये ${period} काहीही तपासले गेले नाही. एखाद्या असाइनमेंटचे गुण जाहीर करा, किंवा आणखी मागे पाहा.',
			'reports.empty.showSixMonths' => 'मागील 6 महिने दाखवा',
			'reports.errors.classes' => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'reports.errors.overview' => 'अहवाल लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'reports.errors.student' => 'या विद्यार्थ्याचा अहवाल लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'reports.errors.rosters' => 'तुमचे विद्यार्थी लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'reports.errors.studentNotFound' => 'तुमच्या वर्गांमध्ये हा विद्यार्थी सापडला नाही.',
			'reports.errors.reportCards' => 'रिपोर्ट कार्ड बनवता आली नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'reports.errors.file' => 'फाइल सेव्ह करता आली नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.',
			'reports.errors.noStudents' => ({required Object className}) => '${className} मध्ये अजून विद्यार्थी नाहीत.',
			'reports.export.export' => 'एक्सपोर्ट',
			'reports.export.exporting' => 'एक्सपोर्ट होत आहे…',
			'reports.export.reportAsPdf' => 'अहवाल PDF मध्ये',
			'reports.export.marksSheet' => 'गुण स्प्रेडशीटमध्ये',
			'reports.export.cardAsPdf' => 'रिपोर्ट कार्ड PDF मध्ये',
			'reports.export.cardForEach' => 'प्रत्येक विद्यार्थ्याचे रिपोर्ट कार्ड',
			'reports.export.pickClass' => 'वर्ग निवडा',
			'reports.export.tryAgain' => 'पुन्हा प्रयत्न करा',
			'reports.export.close' => 'बंद करा',
			'reports.export.cancel' => 'रद्द करा',
			'reports.export.whichClass' => 'कोणत्या वर्गाची रिपोर्ट कार्डे?',
			'reports.export.oneClassAtATime' => 'रिपोर्ट कार्डे एका वेळी एका वर्गाची बनतात, प्रत्येक विद्यार्थ्याचे एक पान.',
			'reports.export.making' => ({required Object className}) => '${className} ची रिपोर्ट कार्डे बनत आहेत',
			'reports.export.finding' => ({required Object className}) => '${className} मधील विद्यार्थी शोधत आहे…',
			'reports.export.progress' => ({required Object total, required Object done}) => '${total} पैकी ${done}',
			'reports.export.savedCards' => ({required Object className, required Object file}) => '${className} ची रिपोर्ट कार्डे ${file} म्हणून सेव्ह केली',
			'reports.export.saved' => ({required Object file}) => '${file} सेव्ह केली',
			'reports.filters.classes' => 'वर्ग',
			'reports.filters.oneStudent' => 'एक विद्यार्थी',
			'reports.filters.allClasses' => 'सर्व वर्ग',
			'reports.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'reports.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'reports.format.due.closedYesterday' => 'काल बंद झाले',
			'reports.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'reports.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'reports.header.overline' => 'अहवाल',
			'reports.header.titleClasses' => 'तुमच्या वर्गांची प्रगती',
			'reports.header.titleStudent' => ({required Object name}) => '${name} ची प्रगती',
			'reports.header.thisStudent' => 'हा विद्यार्थी',
			'reports.header.roll' => ({required Object no}) => 'रोल नं. ${no}',
			'reports.header.summaryAll' => ({required Object classes, required Object students}) => '${classes}, ${students}',
			'reports.header.summaryOne' => ({required Object className, required Object students}) => '${className} · ${students}',
			'reports.header.classCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} वर्ग', other: '${n} वर्ग', ), 
			'reports.header.studentCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थी', other: '${n} विद्यार्थी', ), 
			'reports.kpi.average' => 'सरासरी',
			'reports.kpi.classAverage' => 'वर्गाची सरासरी',
			'reports.kpi.onTime' => 'वेळेवर जमा केले',
			'reports.kpi.answersMarked' => 'तपासलेली उत्तरे',
			'reports.kpi.toWatch' => 'लक्ष द्यायचे विद्यार्थी',
			'reports.kpi.autoMarked' => ({required Object count}) => '${count} तुमच्यासाठी आपोआप तपासली',
			'reports.kpi.keepingUp' => 'सगळे नीट चालले आहेत',
			'reports.kpi.watchRule' => 'वर्गापेक्षा 10+ गुण कमी, किंवा घसरत आहेत',
			'reports.kpi.noEarlier' => 'तुलनेसाठी आधीचे गुण नाहीत',
			'reports.kpi.noChange' => 'बदल नाही',
			'reports.kpi.noChangeNote' => ({required Object note}) => '${note} बदल नाही',
			'reports.kpi.vsLastMonth' => 'मागील महिन्याच्या तुलनेत',
			'reports.kpi.points' => ({required num n, required Object sign}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${sign}${n} गुण', other: '${sign}${n} गुण', ), 
			'reports.labels.status.onTime' => 'वेळेवर',
			'reports.labels.status.late' => 'उशिरा',
			'reports.labels.status.missing' => 'जमा केले नाही',
			'reports.labels.status.none' => 'अजून मुदत नाही',
			'reports.labels.type.mcq' => 'MCQ',
			'reports.labels.type.msq' => 'MSQ',
			'reports.labels.type.nat' => 'संख्यात्मक',
			'reports.labels.type.subjective' => 'लेखी',
			'reports.labels.type.fillBlank' => 'रिकाम्या जागा भरा',
			'reports.labels.type.match' => 'जोड्या लावा',
			'reports.labels.type.ordering' => 'क्रमाने लावा',
			'reports.labels.standingTop' => ({required Object pct}) => 'वरचे ${pct}%',
			'reports.labels.standingLower' => ({required Object pct}) => 'खालचे ${pct}%',
			'reports.labels.ordinal' => ({required num n}) => (_root.$meta.ordinalResolver ?? PluralResolvers.ordinal('mr'))(n, one: '${n}', two: '${n}', few: '${n}', other: '${n}', ), 
			'reports.lost.title' => 'गुण कुठे जातात',
			'reports.lost.sub' => ({required Object period, required Object name}) => '${period} ${name} चे जे गुण गेले, ते प्रश्नाच्या प्रकारानुसार',
			'reports.lost.noAnswers' => 'अजून तपासलेली उत्तरे नाहीत.',
			'reports.lost.noneLost' => 'आतापर्यंत कोणतेही गुण गेले नाहीत.',
			'reports.lost.lost' => 'गेले',
			'reports.lost.ofMarks' => ({required Object possible, required Object lost}) => '${possible} पैकी ${lost}',
			'reports.lost.label' => ({required Object type, required Object possible, required Object lost}) => '${type}: ${possible} पैकी ${lost} गुण गेले',
			'reports.page.loading' => 'तुमचे अहवाल लोड होत आहेत…',
			'reports.page.loadingReport' => 'अहवाल लोड होत आहे…',
			'reports.page.emptyTitle' => 'अजून वर्ग नाहीत',
			'reports.page.emptyBody' => 'वर्ग आणि त्याचे तपासलेले काम असले की अहवाल भरू लागतात. आधी एक वर्ग बनवा.',
			'reports.page.createClass' => 'वर्ग बनवा',
			'reports.period.label.w4' => 'मागील महिना',
			'reports.period.label.w8' => 'मागील 2 महिने',
			'reports.period.label.w12' => 'हे सत्र',
			'reports.period.label.w26' => 'मागील 6 महिने',
			'reports.period.phrase.w4' => 'मागील महिना',
			'reports.period.phrase.w8' => 'मागील 2 महिने',
			'reports.period.phrase.w12' => 'हे सत्र',
			'reports.period.phrase.w26' => 'मागील 6 महिने',
			'reports.period.lastWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'मागील ${n} आठवडा', other: 'मागील ${n} आठवडे', ), 
			'reports.period.weeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} आठवडा', other: '${n} आठवडे', ), 
			'reports.period.semantic' => ({required Object label}) => 'कालावधी: ${label}',
			'reports.picker.pick' => 'विद्यार्थी निवडा',
			'reports.picker.label' => ({required Object name}) => 'विद्यार्थी निवडा. सध्या ${name} दिसत आहे',
			'reports.picker.find' => 'विद्यार्थी शोधा',
			'reports.picker.toWatch' => 'लक्ष द्या',
			'reports.picker.none' => 'अजून कोणताही विद्यार्थी तुमच्या वर्गांत जोडला गेलेला नाही.',
			'reports.picker.noMatch' => ({required Object query}) => '"${query}" शी जुळणारे कोणी नाही.',
			'reports.picker.item' => ({required Object name, required Object className}) => '${name}, ${className}',
			'reports.spread.title' => 'गुणांचा प्रसार',
			'reports.spread.subNone' => 'सर्वात अलीकडील तपासलेली चाचणी इथे दिसेल.',
			'reports.spread.sub' => ({required num n, required Object title, required Object className, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${title} · ${className} · ${n} विद्यार्थी · सरासरी ${pct} (गडद पट्टी)', other: '${title} · ${className} · ${n} विद्यार्थी · सरासरी ${pct} (गडद पट्टी)', ), 
			'reports.spread.emptyTitle' => 'अजून तपासलेली चाचणी नाही',
			'reports.spread.emptyBody' => 'चाचणी तपासली की तिचे गुण इथे पसरलेले दिसतील.',
			'reports.spread.byType' => 'प्रश्नाच्या प्रकारानुसार',
			'reports.spread.noType' => 'अजून प्रकारानुसार कोणतीही उत्तरे तपासलेली नाहीत.',
			'reports.spread.band' => ({required num n, required Object range}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याला ${range} मिळाले', other: '${n} विद्यार्थ्यांना ${range} मिळाले', ), 
			'reports.spread.typeValue' => ({required Object type, required Object pct}) => '${type}: ${pct}',
			'reports.student.noStudentsTitle' => 'अजून विद्यार्थी नाहीत',
			'reports.student.noStudentsBody' => 'विद्यार्थी तुमच्या एखाद्या वर्गात कोडने जोडले गेले की इथे दिसतील.',
			'reports.student.goClasses' => 'वर्गांकडे जा',
			'reports.student.noWorkTitle' => ({required Object name}) => '${name} चे अजून काम नाही',
			'reports.student.noWorkBody' => ({required Object className}) => '${className} चे असाइनमेंट तपासून जाहीर केले की गुण इथे दिसतील.',
			'reports.student.draftNote' => 'पालकांसाठी नोटचा मसुदा',
			'reports.student.card' => 'रिपोर्ट कार्ड',
			'reports.student.making' => 'बनवत आहे…',
			'reports.student.drafting' => ({required Object name}) => 'Zuro ${name} बद्दल नोटचा मसुदा बनवत आहे',
			'reports.student.noteTitle' => 'पालकांसाठी नोट',
			'reports.student.noteBody' => ({required Object name}) => 'Zuro ${name} च्या अहवालावरून नोटचा मसुदा बनवते; तुम्ही त्यात बदल करता, मग ती ${name} च्या प्रोफाइलवरील पालकांच्या संपर्कावर जाते.',
			'reports.student.onTimeOf' => ({required Object total, required Object done}) => '${total} पैकी ${done}',
			'reports.student.nothingDue' => 'अजून काही जमा करायचे नाही',
			'reports.student.neverLate' => 'कधीही उशीर नाही',
			'reports.student.late' => ({required Object n}) => '${n} उशिरा',
			'reports.student.missing' => ({required Object n}) => '${n} जमा नाही',
			'reports.student.classAverage' => ({required Object pct}) => 'वर्गाची सरासरी ${pct}',
			'reports.student.pilo' => 'Pilo सोबत सराव',
			'reports.student.notTracked' => 'अजून नोंदवले जात नाही',
			'reports.student.piloNote' => 'सराव नोंदवला जाऊ लागला की Pilo सोबतचे मिनिटे इथे दिसतील',
			'reports.student.standing' => 'वर्गातील स्थान',
			'reports.student.standingNone' => 'अजून पुरेसे गुण नाहीत',
			'reports.student.standingLine' => ({required Object className, required Object total, required Object rank}) => '${className} मध्ये सरासरीनुसार ${total} पैकी क्रमांक ${rank}',
			'reports.watchlist.title' => 'ज्यांच्याकडे लक्ष हवे ते विद्यार्थी',
			'reports.watchlist.sub' => 'आपल्या वर्गापेक्षा 10 किंवा जास्त गुण कमी, किंवा अलीकडच्या कामात घसरण',
			'reports.watchlist.none' => 'सध्या कोणाकडे लक्ष देण्याची गरज नाही. कोणीही आपल्या वर्गापेक्षा 10 गुण कमी किंवा घसरत नाही.',
			'reports.watchlist.student' => 'विद्यार्थी',
			'reports.watchlist.average' => 'सरासरी',
			'reports.watchlist.trend' => 'कल',
			'reports.watchlist.weakest' => 'सर्वात कमकुवत',
			'reports.watchlist.openReport' => ({required Object name}) => '${name} चा अहवाल उघडा',
			'reports.watchlist.avgLabel' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'सरासरी ${pct}, ${n} गुण खाली', other: 'सरासरी ${pct}, ${n} गुण खाली', ), 
			'reports.watchlist.trendLabel' => ({required Object values}) => 'कल ${values}',
			'reports.watchlist.practice' => 'सराव संच',
			'reports.watchlist.working' => 'Zuro काम करत आहे',
			'reports.watchlist.makePractice' => 'सराव संच बनवा',
			'reports.weekly.title' => 'कालानुसार सरासरी',
			'reports.weekly.sub' => 'तपासलेल्या कामाची साप्ताहिक सरासरी',
			'reports.weekly.all' => 'सर्व',
			'reports.weekly.noMarks' => 'गुण नाहीत',
			'reports.weekly.weekOf' => ({required Object date}) => '${date} चा आठवडा',
			'reports.weekly.chart' => ({required num n, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'साप्ताहिक सरासरीचा आलेख, ${n} आठवडा. शेवटचा आठवडा ${pct}. प्रत्येक आठवडा वाचण्यासाठी डावी आणि उजवी बाण कळ दाबा.', other: 'साप्ताहिक सरासरीचा आलेख, ${n} आठवडे. शेवटचा आठवडा ${pct}. प्रत्येक आठवडा वाचण्यासाठी डावी आणि उजवी बाण कळ दाबा.', ), 
			'reports.weekly.showNumbers' => 'आकडे दाखवा',
			'reports.weekly.hideNumbers' => 'आकडे लपवा',
			'reports.weekly.emptyTitle' => 'दाखवायला आठवडे नाहीत',
			'reports.weekly.emptyBody' => 'तपासलेले काम इथे आठवड्यानुसार दिसेल.',
			'reports.weekly.colWeek' => 'आठवडा',
			'reports.weekly.colAll' => 'सर्व',
			'reports.weekly.showAll' => 'सर्व वर्ग दाखवा',
			'reports.weekly.show' => ({required Object className}) => '${className} दाखवा',
			'reports.work.title' => 'प्रत्येक कामाचा स्कोअर',
			'reports.work.sub' => 'प्रत्येक असाइनमेंटचा स्कोअर, वर्गाच्या सरासरीच्या तुलनेत',
			'reports.work.classAverage' => 'वर्गाची सरासरी',
			'reports.work.missing' => 'जमा नाही',
			'reports.work.emptyTitle' => 'अजून दाखवायला काही नाही',
			'reports.work.emptyBody' => 'कामाची मुदत आली की ते इथे दिसेल.',
			'reports.work.notMarkedYet' => 'अजून तपासले नाही',
			'reports.work.classShort' => 'वर्ग',
			'reports.work.handedLate' => 'उशिरा जमा केले',
			'reports.work.chart' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} कामावरील ${name} चे स्कोअर, वर्गाच्या सरासरीच्या तुलनेत. प्रत्येक वाचण्यासाठी बाण कळा दाबा.', other: '${n} कामांवरील ${name} चे स्कोअर, वर्गाच्या सरासरीच्या तुलनेत. प्रत्येक वाचण्यासाठी बाण कळा दाबा.', ), 
			'reports.zuro.action' => 'सराव संच बनवा',
			'reports.zuro.asking' => 'Zuro ला विचारत आहे…',
			'reports.zuro.weakest' => 'सर्वात कमकुवत धडा',
			'reports.zuro.focusOverline' => ({required Object name}) => 'Zuro · ${name}',
			'reports.zuro.focusAll' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', other: '${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', ), 
			'reports.zuro.focusIn' => ({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', other: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Zuro त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', ), 
			'reports.zuro.weakAll' => ({required Object name, required Object pct}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.zuro.weakAllIn' => ({required Object name, required Object pct, required Object className}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर (${className}). पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.zuro.weakIn' => ({required Object className, required Object name, required Object pct}) => '${className} मध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Zuro त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.zuro.none' => 'अजून कोणताही धडा वेगळा दिसत नाही. आणखी उत्तरे तपासली की पुन्हा पाहण्यासारखा धडा इथे दिसेल.',
			'reports.zuro.studentRead' => ({required Object name}) => '${name} बद्दल Zuro चे मत',
			'reports.zuro.studentBody' => ({required Object name}) => '${name} बद्दल Zuro चे मत इथे येईल: काय चांगले चालले आहे, कोणत्या धड्यावर काम करायचे आणि त्याला जुळणारा सराव संच.',
			'teacherProfile.account.title' => 'साइन इन आणि डिव्हाइस',
			'teacherProfile.account.signedIn' => 'साइन इन खाते',
			'teacherProfile.account.password' => 'पासवर्ड',
			'teacherProfile.account.passwordHelp' => ({required Object email}) => 'ईमेलने सेट करा किंवा बदला. आम्ही ${email} वर एक लिंक पाठवतो.',
			'teacherProfile.account.passwordButton' => 'मला लिंक ईमेल करा',
			'teacherProfile.account.passwordSending' => 'पाठवत आहे…',
			'teacherProfile.account.passwordSent' => 'आम्ही तुम्हाला पासवर्ड सेट करण्याची लिंक ईमेल केली आहे',
			'teacherProfile.account.passwordError' => 'ईमेल पाठवता आला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.account.email' => 'ईमेल पत्ता',
			'teacherProfile.account.emailHelp' => 'तो बदलल्यावर नवीन पत्त्यावर पुष्टी पाठवली जाते. तोपर्यंत जुना पत्ता चालू राहतो.',
			'teacherProfile.account.devices' => 'यावर साइन इन',
			'teacherProfile.account.thisDevice' => 'हा ब्राउझर',
			'teacherProfile.account.thisDevicePill' => 'हे डिव्हाइस',
			'teacherProfile.account.otherDevices' => 'इतर डिव्हाइस अजून यादीत दिसत नाहीत.',
			'teacherProfile.account.signOut' => 'साइन आउट',
			'teacherProfile.account.changeEmail' => 'ईमेल बदला',
			'teacherProfile.billing.title' => 'प्लॅन आणि बिलिंग',
			'teacherProfile.billing.sub' => 'विद्यार्थ्यांकडून कधीही शुल्क घेतले जात नाही आणि त्यांच्या तपासलेल्या कामावरचा त्यांचा प्रवेश कधी जात नाही.',
			'teacherProfile.billing.soonTitle' => 'बिलिंग अजून सुरू झालेली नाही',
			'teacherProfile.billing.soonBody' => 'सध्या कोणतेही शुल्क घेतले जात नाही. प्लॅन सुरू झाल्यावर इथे तुमचा प्लॅन, नूतनीकरण, इनव्हॉइस आणि पेमेंटची पद्धत दिसेल.',
			'teacherProfile.billing.points.0' => 'तुमचा प्लॅन आणि तो कधी नूतनीकरण होतो',
			'teacherProfile.billing.points.1' => 'या महिन्यात Zuro च्या किती कृती झाल्या',
			'teacherProfile.billing.points.2' => 'GST डाउनलोडसह इनव्हॉइस',
			'teacherProfile.billing.points.3' => 'पेमेंटची पद्धत',
			'teacherProfile.data.title' => 'तुमचा डेटा',
			'teacherProfile.data.download' => 'माझा डेटा डाउनलोड करा',
			'teacherProfile.data.downloadHelp' => 'तुमची प्रोफाइल, सेटिंग्ज, वर्ग, असाइनमेंट आणि शंका, एकाच फाइलमध्ये.',
			'teacherProfile.data.downloadButton' => 'डाउनलोड',
			'teacherProfile.data.downloading' => 'तयार होत आहे…',
			'teacherProfile.data.downloaded' => 'डाउनलोड झाले',
			'teacherProfile.data.downloadError' => 'तुमचा डेटा डाउनलोड होऊ शकला नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.data.delete' => 'माझे खाते हटवा',
			'teacherProfile.data.deleteHelp' => 'खाते हटवणे अजून अॅपमध्ये उपलब्ध नाही.',
			'teacherProfile.notify.title' => 'सूचना',
			'teacherProfile.notify.sub' => 'प्रत्येक सूचना तुमच्यापर्यंत कुठे पोहोचावी ते निवडा. खाते आणि सुरक्षेचे ईमेल नेहमी येतात, म्हणजे साइन इन अलर्ट किंवा पावती चुकत नाही.',
			'teacherProfile.notify.colWhat' => 'काय',
			'teacherProfile.notify.colApp' => 'Tarklo मध्ये',
			'teacherProfile.notify.colEmail' => 'ईमेल',
			'teacherProfile.notify.required' => 'आवश्यक',
			'teacherProfile.notify.inApp' => ({required Object what}) => '${what}, Tarklo मध्ये',
			'teacherProfile.notify.byEmail' => ({required Object what}) => '${what}, ईमेलने',
			'teacherProfile.notify.groups.classes' => 'वर्ग',
			'teacherProfile.notify.groups.marking' => 'तपासणी',
			'teacherProfile.notify.groups.doubts' => 'शंका',
			'teacherProfile.notify.groups.summaries' => 'सारांश',
			'teacherProfile.notify.groups.alwaysOn' => 'नेहमी चालू',
			'teacherProfile.notify.events.homeworkHandedIn.title' => 'गृहपाठ जमा झाला',
			'teacherProfile.notify.events.homeworkHandedIn.detail' => 'विद्यार्थी जमा करतात तेव्हा, प्रत्येक असाइनमेंटनुसार एकत्र',
			'teacherProfile.notify.events.studentsJoined.title' => 'विद्यार्थी वर्गात सामील झाले',
			'teacherProfile.notify.events.studentsJoined.detail' => 'दिवसातून एकदा, कोणी कोडने सामील झाले असल्यास',
			'teacherProfile.notify.events.classComments.title' => 'वर्गाच्या पोस्टवर टिप्पण्या',
			'teacherProfile.notify.events.classComments.detail' => '',
			'teacherProfile.notify.events.zuroDraftedMarks.title' => 'Zuro ने गुणांचा मसुदा बनवला',
			'teacherProfile.notify.events.zuroDraftedMarks.detail' => 'लेखी उत्तरे तुमच्या तपासणीसाठी तयार',
			'teacherProfile.notify.events.extensionRequests.title' => 'आणखी वेळ मागितला',
			'teacherProfile.notify.events.extensionRequests.detail' => 'एका विद्यार्थ्याने मुदतवाढ मागितली',
			'teacherProfile.notify.events.markQuestions.title' => 'गुणाबद्दल विचारले',
			'teacherProfile.notify.events.markQuestions.detail' => 'एका विद्यार्थ्याने एखाद्या गुणावर प्रश्न विचारला',
			'teacherProfile.notify.events.doubtsDigest.title' => 'शंकांचा सारांश',
			'teacherProfile.notify.events.doubtsDigest.detail' => 'Zuro ने गटवलेल्या खुल्या शंका, दिवसातून एकदा',
			'teacherProfile.notify.events.urgentDoubts.title' => 'तातडीच्या शंका',
			'teacherProfile.notify.events.urgentDoubts.detail' => 'चाचणीआधी अनेक विद्यार्थी अडले आहेत',
			'teacherProfile.notify.events.weeklySummary.title' => 'साप्ताहिक सारांश',
			'teacherProfile.notify.events.weeklySummary.detail' => 'किती वेळ वाचला, आणि वर्ग कुठे अडले आहेत',
			'teacherProfile.notify.events.productNews.title' => 'प्रॉडक्टच्या बातम्या',
			'teacherProfile.notify.events.productNews.detail' => 'नवीन सुविधा. महिन्यात जास्तीत जास्त दोनदा',
			'teacherProfile.notify.events.account.title' => 'खाते आणि सुरक्षा',
			'teacherProfile.notify.events.account.detail' => 'साइन इन अलर्ट, पासवर्ड आणि ईमेलमधील बदल',
			'teacherProfile.notify.events.billing.title' => 'बिलिंग',
			'teacherProfile.notify.events.billing.detail' => 'पावत्या, अयशस्वी पेमेंट, ट्रायलचा शेवट',
			'teacherProfile.notify.digestBefore' => 'शंकांचा सारांश पाठवा',
			'teacherProfile.notify.digestLabel' => 'सारांशाची वेळ',
			'teacherProfile.notify.weeklyBefore' => 'साप्ताहिक सारांश',
			'teacherProfile.notify.weeklyLabel' => 'साप्ताहिक सारांशाचा दिवस',
			'teacherProfile.notify.weekly.sunday' => 'रविवार, संध्याकाळी 6',
			'teacherProfile.notify.weekly.saturday' => 'शनिवार, संध्याकाळी 6',
			'teacherProfile.notify.weekly.monday' => 'सोमवार, सकाळी 7',
			'teacherProfile.notify.quiet' => 'शांत तास',
			'teacherProfile.notify.quietHelp' => ({required Object from, required Object to}) => '${from} ते ${to} दरम्यान कोणत्याही सूचना किंवा ईमेल नाहीत.',
			'teacherProfile.page.title' => 'प्रोफाइल आणि सेटिंग्ज',
			'teacherProfile.page.sub' => 'तुमचे तपशील, Zuro तुमच्यासाठी कसे काम करतो, आम्ही तुम्हाला काय ईमेल करतो आणि तुमचा प्लॅन.',
			'teacherProfile.page.loading' => 'तुमच्या सेटिंग्ज लोड होत आहेत…',
			'teacherProfile.page.loadError' => 'सेटिंग्ज लोड होऊ शकल्या नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.page.saveError' => 'हे सेव्ह होऊ शकले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.page.navLabel' => 'सेटिंग्जचे भाग',
			'teacherProfile.page.soon' => 'लवकरच',
			'teacherProfile.page.sections.profile' => 'प्रोफाइल',
			'teacherProfile.page.sections.teaching' => 'शिकवणे',
			'teacherProfile.page.sections.zuro' => 'Zuro',
			'teacherProfile.page.sections.notify' => 'सूचना',
			'teacherProfile.page.sections.billing' => 'प्लॅन आणि बिलिंग',
			'teacherProfile.page.sections.school' => 'शाळा',
			'teacherProfile.page.sections.account' => 'साइन इन आणि डिव्हाइस',
			'teacherProfile.page.sections.data' => 'तुमचा डेटा',
			'teacherProfile.profile.teacher' => 'शिक्षक',
			'teacherProfile.profile.signedInAs' => ({required Object email}) => '${email} ने साइन इन',
			'teacherProfile.profile.changePhoto' => 'फोटो बदला',
			'teacherProfile.profile.photoSoon' => 'फोटो अजून उपलब्ध नाहीत',
			'teacherProfile.profile.displayName' => 'विद्यार्थ्यांना दिसणारे नाव',
			'teacherProfile.profile.displayNameHelp' => 'वर्गाच्या पोस्ट आणि उत्तरांवर दिसते. खालून निवडा किंवा स्वतःचे लिहा.',
			'teacherProfile.profile.firstName' => 'पहिले नाव',
			'teacherProfile.profile.lastName' => 'आडनाव',
			'teacherProfile.profile.phone' => 'फोन',
			'teacherProfile.profile.email' => 'ईमेल',
			'teacherProfile.profile.emailHelp' => 'ते बदलण्यासाठी साइन इन आणि डिव्हाइस पहा.',
			'teacherProfile.profile.language' => 'Tarklo ची भाषा',
			'teacherProfile.profile.languageHelp' => 'बटणे, मेनू आणि Pilo काय म्हणतो ते. Hinglish निवडल्यास अॅप इंग्रजीतच राहते.',
			'teacherProfile.profile.languageHinglish' => 'Hinglish',
			'teacherProfile.profile.bio' => 'विद्यार्थी आणि पालकांसाठी एक ओळ',
			'teacherProfile.profile.bioHint' => 'भौतिकशास्त्र, इयत्ता 9 आणि 10. तुमच्या शंका Pilo कडे विचारा; मी दुसऱ्या सकाळपर्यंत उत्तर देतो/देते.',
			'teacherProfile.profile.firstNameRequired' => 'तुमचे पहिले नाव टाका.',
			'teacherProfile.profile.tooLong' => ({required Object max}) => '${max} अक्षरांपेक्षा कमी ठेवा.',
			'teacherProfile.profile.phoneChars' => 'फक्त अंक टाका; हवे तर + आणि देश कोडही.',
			'teacherProfile.profile.phoneLength' => 'हा क्रमांक बरोबर वाटत नाही. तपासून पुन्हा प्रयत्न करा.',
			'teacherProfile.profile.suggest.full' => ({required Object first, required Object last}) => '${first} ${last}',
			'teacherProfile.profile.suggest.first' => ({required Object first}) => '${first}',
			'teacherProfile.profile.suggest.ms' => ({required Object last}) => '${last} मॅडम',
			'teacherProfile.profile.suggest.mr' => ({required Object last}) => '${last} सर',
			'teacherProfile.profile.suggest.maam' => ({required Object first}) => '${first} मॅडम',
			'teacherProfile.profile.suggest.sir' => ({required Object first}) => '${first} सर',
			'teacherProfile.school.title' => 'शाळा',
			'teacherProfile.school.sub' => 'शेअर केलेले प्रश्नसंच आणि वेळापत्रक तुमच्या शाळेकडून येतात. तुमचे स्वतःचे वर्ग आणि प्रश्नसंच तुमचेच राहतात.',
			'teacherProfile.school.soonTitle' => 'शाळा अजून जोडलेल्या नाहीत',
			'teacherProfile.school.soonBody' => 'तुमची शाळा Tarklo ला जोडली गेली की ती इथे दिसेल, तिने तुमच्यासोबत शेअर केलेल्या प्रश्नसंच आणि वेळापत्रकासह. तुमचे स्वतःचे वर्ग आणि प्रश्नसंच नेहमी तुमचेच राहतात.',
			'teacherProfile.teaching.title' => 'शिकवणे',
			'teacherProfile.teaching.sub' => 'Zuro याचा वापर प्रश्न निवडण्यासाठी, प्रश्नपत्रिका बनवण्यासाठी आणि तुमच्या तपासणीशी जुळवण्यासाठी करतो.',
			'teacherProfile.teaching.subjects' => 'विषय',
			'teacherProfile.teaching.noSubjects' => 'अजून कोणताही विषय नाही',
			'teacherProfile.teaching.addSubject' => 'विषय जोडा',
			'teacherProfile.teaching.removeSubject' => ({required Object subject}) => '${subject} काढा',
			'teacherProfile.teaching.addTitle' => 'एक विषय जोडा',
			'teacherProfile.teaching.addBody' => 'Zuro याचा वापर प्रश्नसंच आणि प्रश्नपत्रिका सुचवण्यासाठी करतो.',
			'teacherProfile.teaching.addHint' => 'उदाहरणार्थ: रसायनशास्त्र (इयत्ता 10)',
			'teacherProfile.teaching.add' => 'जोडा',
			'teacherProfile.teaching.cancel' => 'रद्द करा',
			'teacherProfile.teaching.board' => 'बोर्ड',
			'teacherProfile.teaching.boardOther' => 'राज्य बोर्ड, इतर',
			'teacherProfile.teaching.paperFormat' => 'नेहमीचे प्रश्नपत्रिकेचे स्वरूप',
			'teacherProfile.teaching.formatSections' => 'विभाग A, B, C (बोर्डसारखे)',
			'teacherProfile.teaching.formatList' => 'प्रश्नांची एक यादी',
			'teacherProfile.teaching.roundMarks' => 'गुण राउंड करा',
			'teacherProfile.teaching.roundWhole' => 'पूर्ण गुण',
			'teacherProfile.teaching.roundHalf' => 'अर्धे गुण',
			'teacherProfile.teaching.lateWork' => 'उशिरा जमा केलेले काम',
			'teacherProfile.teaching.lateSeven' => '7 दिवस घ्या, उशिरा जमा म्हणून चिन्हांकित',
			'teacherProfile.teaching.lateUntil' => 'मी बंद करेपर्यंत घ्या',
			'teacherProfile.teaching.lateNone' => 'घेऊ नका',
			'teacherProfile.zuro.title' => 'Zuro',
			'teacherProfile.zuro.introTitle' => 'Zuro मसुदा बनवतो; निर्णय तुमचा.',
			'teacherProfile.zuro.introBody' => 'तुम्ही पाठवत नाही तोपर्यंत काहीही विद्यार्थ्यांपर्यंत पोहोचत नाही. या सेटिंग्ज ठरवतात की Zuro कसा बोलतो आणि तुमच्यासाठी काय तयार ठेवतो.',
			'teacherProfile.zuro.language' => 'Zuro ची भाषा',
			'teacherProfile.zuro.languageHelp' => 'उत्तरे आणि आवाजासाठी. तुम्ही तरीही कोणत्याही भाषेत बोलू शकता.',
			'teacherProfile.zuro.langEn' => 'इंग्रजी',
			'teacherProfile.zuro.langHinglish' => 'Hinglish',
			'teacherProfile.zuro.langHi' => 'हिन्दी',
			'teacherProfile.zuro.readBack' => 'प्रत्येक बदलाआधी पुन्हा वाचून दाखवणे',
			'teacherProfile.zuro.readBackHelp' => 'Zuro काय बनवेल, पाठवेल किंवा तपासेल ते सांगतो आणि तुमच्या होकाराची वाट पाहतो. नेहमी चालू.',
			'teacherProfile.zuro.draftMarks' => 'लेखी उत्तरे येताच गुणांचा मसुदा बनवणे',
			'teacherProfile.zuro.draftMarksHelp' => 'वर्गांमध्ये तुमच्या तपासणीसाठी तयार. तुम्ही जाहीर करेपर्यंत विद्यार्थ्यांना काही दिसत नाही.',
			'teacherProfile.zuro.groupDoubts' => 'विद्यार्थ्यांच्या शंका विषयांमध्ये गटवणे',
			'teacherProfile.zuro.groupDoubtsHelp' => 'शंका मध्ये विद्यार्थी कुठे अडतात ते दिसते, पुन्हा शिकवण्याच्या सूचनेसह.',
			'teacherProfile.zuro.readDocs' => 'Zuro ला माझे अपलोड केलेले दस्तऐवज वाचू द्या',
			'teacherProfile.zuro.readDocsHelp' => 'तुमचा अभ्यासक्रम, नोट्स आणि NCERT चे धडे, म्हणजे उत्तरांमध्ये पानाचा संदर्भ असतो.',
			'teacherProfile.zuro.voiceSpeed' => 'Zuro च्या आवाजाचा वेग',
			'teacherProfile.zuro.voiceSpeedHelp' => 'Zuro शी बोलण्यासाठी',
			'teacherProfile.zuro.slower' => 'हळू',
			'teacherProfile.zuro.normal' => 'सामान्य',
			'teacherProfile.zuro.faster' => 'जलद',
			_ => null,
		};
	}
}
