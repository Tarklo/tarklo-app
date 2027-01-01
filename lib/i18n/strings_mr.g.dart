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
	@override late final _Translations$common$mr common = _Translations$common$mr._(_root);
	@override late final _Translations$doubts$mr doubts = _Translations$doubts$mr._(_root);
	@override late final _Translations$errors$mr errors = _Translations$errors$mr._(_root);
	@override late final _Translations$folio$mr folio = _Translations$folio$mr._(_root);
	@override late final _Translations$folioVoice$mr folioVoice = _Translations$folioVoice$mr._(_root);
	@override late final _Translations$home$mr home = _Translations$home$mr._(_root);
	@override late final _Translations$landing$mr landing = _Translations$landing$mr._(_root);
	@override late final _Translations$papers$mr papers = _Translations$papers$mr._(_root);
	@override late final _Translations$reports$mr reports = _Translations$reports$mr._(_root);
	@override late final _Translations$shell$mr shell = _Translations$shell$mr._(_root);
	@override late final _Translations$student$mr student = _Translations$student$mr._(_root);
	@override late final _Translations$system$mr system = _Translations$system$mr._(_root);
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
	@override late final _Translations$assignments$folio$mr folio = _Translations$assignments$folio$mr._(_root);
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
	@override late final _Translations$auth$judges$mr judges = _Translations$auth$judges$mr._(_root);
	@override late final _Translations$auth$legal$mr legal = _Translations$auth$legal$mr._(_root);
	@override late final _Translations$auth$reset$mr reset = _Translations$auth$reset$mr._(_root);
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
	@override late final _Translations$banks$folio$mr folio = _Translations$banks$folio$mr._(_root);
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
	@override late final _Translations$classes$folio$mr folio = _Translations$classes$folio$mr._(_root);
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
}

// Path: common
class _Translations$common$mr extends Translations$common$en {
	_Translations$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$enums$mr enums = _Translations$common$enums$mr._(_root);
	@override late final _Translations$common$format$mr format = _Translations$common$format$mr._(_root);
	@override late final _Translations$common$ui$mr ui = _Translations$common$ui$mr._(_root);
}

// Path: doubts
class _Translations$doubts$mr extends Translations$doubts$en {
	_Translations$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$doubts$common$mr common = _Translations$doubts$common$mr._(_root);
	@override late final _Translations$doubts$detail$mr detail = _Translations$doubts$detail$mr._(_root);
	@override late final _Translations$doubts$errors$mr errors = _Translations$doubts$errors$mr._(_root);
	@override late final _Translations$doubts$folio$mr folio = _Translations$doubts$folio$mr._(_root);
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

// Path: errors
class _Translations$errors$mr extends Translations$errors$en {
	_Translations$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$errors$api$mr api = _Translations$errors$api$mr._(_root);
	@override late final _Translations$errors$auth$mr auth = _Translations$errors$auth$mr._(_root);
}

// Path: folio
class _Translations$folio$mr extends Translations$folio$en {
	_Translations$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$folio$approval$mr approval = _Translations$folio$approval$mr._(_root);
	@override late final _Translations$folio$card$mr card = _Translations$folio$card$mr._(_root);
	@override late final _Translations$folio$chats$mr chats = _Translations$folio$chats$mr._(_root);
	@override late final _Translations$folio$composer$mr composer = _Translations$folio$composer$mr._(_root);
	@override late final _Translations$folio$context$mr context = _Translations$folio$context$mr._(_root);
	@override late final _Translations$folio$docs$mr docs = _Translations$folio$docs$mr._(_root);
	@override late final _Translations$folio$errors$mr errors = _Translations$folio$errors$mr._(_root);
	@override late final _Translations$folio$format$mr format = _Translations$folio$format$mr._(_root);
	@override late final _Translations$folio$greeting$mr greeting = _Translations$folio$greeting$mr._(_root);
	@override late final _Translations$folio$page$mr page = _Translations$folio$page$mr._(_root);
	@override late final _Translations$folio$picker$mr picker = _Translations$folio$picker$mr._(_root);
	@override late final _Translations$folio$status$mr status = _Translations$folio$status$mr._(_root);
	@override late final _Translations$folio$thread$mr thread = _Translations$folio$thread$mr._(_root);
}

// Path: folioVoice
class _Translations$folioVoice$mr extends Translations$folioVoice$en {
	_Translations$folioVoice$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$folioVoice$examples$mr examples = _Translations$folioVoice$examples$mr._(_root);
	@override late final _Translations$folioVoice$intro$mr intro = _Translations$folioVoice$intro$mr._(_root);
	@override late final _Translations$folioVoice$mic$mr mic = _Translations$folioVoice$mic$mr._(_root);
	@override late final _Translations$folioVoice$page$mr page = _Translations$folioVoice$page$mr._(_root);
	@override late final _Translations$folioVoice$readback$mr readback = _Translations$folioVoice$readback$mr._(_root);
	@override late final _Translations$folioVoice$side$mr side = _Translations$folioVoice$side$mr._(_root);
	@override late final _Translations$folioVoice$stage$mr stage = _Translations$folioVoice$stage$mr._(_root);
}

// Path: home
class _Translations$home$mr extends Translations$home$en {
	_Translations$home$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$home$doubts$mr doubts = _Translations$home$doubts$mr._(_root);
	@override late final _Translations$home$firstClass$mr firstClass = _Translations$home$firstClass$mr._(_root);
	@override late final _Translations$home$folio$mr folio = _Translations$home$folio$mr._(_root);
	@override late final _Translations$home$format$mr format = _Translations$home$format$mr._(_root);
	@override late final _Translations$home$givenBack$mr givenBack = _Translations$home$givenBack$mr._(_root);
	@override late final _Translations$home$greeting$mr greeting = _Translations$home$greeting$mr._(_root);
	@override late final _Translations$home$nextUp$mr nextUp = _Translations$home$nextUp$mr._(_root);
	@override late final _Translations$home$page$mr page = _Translations$home$page$mr._(_root);
	@override late final _Translations$home$progress$mr progress = _Translations$home$progress$mr._(_root);
	@override late final _Translations$home$tomorrow$mr tomorrow = _Translations$home$tomorrow$mr._(_root);
}

// Path: landing
class _Translations$landing$mr extends Translations$landing$en {
	_Translations$landing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$ais$mr ais = _Translations$landing$ais$mr._(_root);
	@override late final _Translations$landing$audience$mr audience = _Translations$landing$audience$mr._(_root);
	@override late final _Translations$landing$bento$mr bento = _Translations$landing$bento$mr._(_root);
	@override late final _Translations$landing$chats$mr chats = _Translations$landing$chats$mr._(_root);
	@override late final _Translations$landing$closing$mr closing = _Translations$landing$closing$mr._(_root);
	@override late final _Translations$landing$desk$mr desk = _Translations$landing$desk$mr._(_root);
	@override late final _Translations$landing$features$mr features = _Translations$landing$features$mr._(_root);
	@override late final _Translations$landing$footer$mr footer = _Translations$landing$footer$mr._(_root);
	@override late final _Translations$landing$hero$mr hero = _Translations$landing$hero$mr._(_root);
	@override late final _Translations$landing$how$mr how = _Translations$landing$how$mr._(_root);
	@override late final _Translations$landing$marquee$mr marquee = _Translations$landing$marquee$mr._(_root);
	@override late final _Translations$landing$nav$mr nav = _Translations$landing$nav$mr._(_root);
	@override late final _Translations$landing$studentDemo$mr studentDemo = _Translations$landing$studentDemo$mr._(_root);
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
	@override late final _Translations$papers$folio$mr folio = _Translations$papers$folio$mr._(_root);
	@override late final _Translations$papers$form$mr form = _Translations$papers$form$mr._(_root);
	@override late final _Translations$papers$labels$mr labels = _Translations$papers$labels$mr._(_root);
	@override late final _Translations$papers$list$mr list = _Translations$papers$list$mr._(_root);
	@override late final _Translations$papers$meter$mr meter = _Translations$papers$meter$mr._(_root);
	@override late final _Translations$papers$page$mr page = _Translations$papers$page$mr._(_root);
	@override late final _Translations$papers$preview$mr preview = _Translations$papers$preview$mr._(_root);
	@override late final _Translations$papers$sections$mr sections = _Translations$papers$sections$mr._(_root);
	@override late final _Translations$papers$time$mr time = _Translations$papers$time$mr._(_root);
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
	@override late final _Translations$reports$folio$mr folio = _Translations$reports$folio$mr._(_root);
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
}

// Path: shell
class _Translations$shell$mr extends Translations$shell$en {
	_Translations$shell$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$shell$account$mr account = _Translations$shell$account$mr._(_root);
	@override late final _Translations$shell$nav$mr nav = _Translations$shell$nav$mr._(_root);
	@override late final _Translations$shell$notifications$mr notifications = _Translations$shell$notifications$mr._(_root);
	@override late final _Translations$shell$notificationsHelp$mr notificationsHelp = _Translations$shell$notificationsHelp$mr._(_root);
	@override late final _Translations$shell$roles$mr roles = _Translations$shell$roles$mr._(_root);
}

// Path: student
class _Translations$student$mr extends Translations$student$en {
	_Translations$student$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$classes$mr classes = _Translations$student$classes$mr._(_root);
	@override late final _Translations$student$doodle$mr doodle = _Translations$student$doodle$mr._(_root);
	@override late final _Translations$student$doubts$mr doubts = _Translations$student$doubts$mr._(_root);
	@override late final _Translations$student$homework$mr homework = _Translations$student$homework$mr._(_root);
	@override late final _Translations$student$profile$mr profile = _Translations$student$profile$mr._(_root);
	@override late final _Translations$student$progress$mr progress = _Translations$student$progress$mr._(_root);
	@override late final _Translations$student$today$mr today = _Translations$student$today$mr._(_root);
	@override late final _Translations$student$work$mr work = _Translations$student$work$mr._(_root);
}

// Path: system
class _Translations$system$mr extends Translations$system$en {
	_Translations$system$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$system$banner$mr banner = _Translations$system$banner$mr._(_root);
	@override late final _Translations$system$soon$mr soon = _Translations$system$soon$mr._(_root);
	@override late final _Translations$system$status$mr status = _Translations$system$status$mr._(_root);
}

// Path: teacherProfile
class _Translations$teacherProfile$mr extends Translations$teacherProfile$en {
	_Translations$teacherProfile$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$teacherProfile$account$mr account = _Translations$teacherProfile$account$mr._(_root);
	@override late final _Translations$teacherProfile$billing$mr billing = _Translations$teacherProfile$billing$mr._(_root);
	@override late final _Translations$teacherProfile$data$mr data = _Translations$teacherProfile$data$mr._(_root);
	@override late final _Translations$teacherProfile$folio$mr folio = _Translations$teacherProfile$folio$mr._(_root);
	@override late final _Translations$teacherProfile$notify$mr notify = _Translations$teacherProfile$notify$mr._(_root);
	@override late final _Translations$teacherProfile$page$mr page = _Translations$teacherProfile$page$mr._(_root);
	@override late final _Translations$teacherProfile$profile$mr profile = _Translations$teacherProfile$profile$mr._(_root);
	@override late final _Translations$teacherProfile$school$mr school = _Translations$teacherProfile$school$mr._(_root);
	@override late final _Translations$teacherProfile$teaching$mr teaching = _Translations$teacherProfile$teaching$mr._(_root);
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

// Path: assignments.folio
class _Translations$assignments$folio$mr extends Translations$assignments$folio$en {
	_Translations$assignments$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio ची तपासणी';
	@override String get body => 'पाठवण्यापूर्वी Folio हे पूर्ण वाचून पाहू शकतो: किती वेळ लागेल, कोणते हाताने तपासावे लागेल, आणि सोपे-कठीण प्रश्नांचा समतोल योग्य आहे का.';
	@override String get ask => 'Folio ला तपासायला सांगा';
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
	@override String get doodleTitle => 'Doodle ला सूचना देऊ द्या';
	@override String get doodleHelp => 'Doodle उत्तर न सांगता दिशा दाखवतो. वापरलेल्या सूचना रिपोर्टमध्ये दिसतात.';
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
	@override String get hint => 'अडकलात? Doodle तुम्हाला सूचना देऊ शकतो.';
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
	@override String get folioCap => 'शिक्षकांसाठी. तपासणी, मसुदे आणि नियोजनात सोबत.';
	@override String get doodleCap => 'विद्यार्थ्यांसाठी. संयमी शिक्षक, एक-एक पाऊल.';
}

// Path: auth.judges
class _Translations$auth$judges$mr extends Translations$auth$judges$en {
	_Translations$auth$judges$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'परीक्षकांचे स्वागत आहे';
	@override String get body => 'तुमचा प्रवास सोपा व्हावा म्हणून आम्ही तयार खाती बनवली आहेत, ज्यांत आधीच एक वर्ग आहे. सुरुवातीपासून सुरू करायचे आहे? खाली खाते तयार करा किंवा साइन इन करा. तुमच्याकडे दोन्ही पर्याय आहेत.';
	@override String get signingIn => 'साइन इन होत आहे…';
	@override String get asMeera => 'मीरा म्हणून साइन इन करा';
	@override String get asAarav => 'आरव म्हणून साइन इन करा';
	@override String get note => 'मीरा शिक्षिका आहे (भौतिकशास्त्र). आरव तिच्या विद्यार्थ्यांपैकी एक आहे.';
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

// Path: auth.reset
class _Translations$auth$reset$mr extends Translations$auth$reset$en {
	_Translations$auth$reset$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get changedTitle => 'पासवर्ड बदलला';
	@override String get changedSub => 'आता तुम्ही त्याने साइन इन करू शकता.';
	@override String get chooseTitle => 'नवीन पासवर्ड निवडा';
	@override String get badLinkSub => 'रीसेट लिंक एकदाच चालतात, 1 तास.';
	@override String get chooseSub => 'किमान 8 अक्षरे वापरा. पुढच्या वेळी तुम्ही यानेच साइन इन कराल.';
	@override String get newPassword => 'नवीन पासवर्ड';
	@override String get confirmPassword => 'पासवर्डची खात्री करा';
	@override String get save => 'नवीन पासवर्ड जतन करा';
	@override String get saving => 'जतन करत आहे…';
	@override String get requestLink => 'नवीन लिंक मागवा';
	@override String get missingCode => 'या रीसेट लिंकमध्ये कोड नाही. नवीन लिंक मागवा आणि ती ईमेलमधून उघडा.';
	@override String get mismatch => 'दोन्ही पासवर्ड जुळत नाहीत.';
	@override String get expired => 'ही रीसेट लिंक कालबाह्य झाली आहे किंवा आधीच वापरली गेली आहे. नवीन लिंक मागवा.';
	@override String get failed => 'तुमचा पासवर्ड बदलता आला नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';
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
	@override String get emptyBody => 'तुमचा पहिला प्रश्न जोडा, किंवा Folio ला विषयावरून काही प्रश्नांचा मसुदा बनवायला सांगा.';
	@override String get askFolio => 'Folio ला विचारा';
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

// Path: banks.folio
class _Translations$banks$folio$mr extends Translations$banks$folio$en {
	_Translations$banks$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get original => 'मूळ';
	@override String get makingVariants => 'Folio नवे प्रकार बनवत आहे';
	@override String get splitting => 'Folio प्रश्न भागांमध्ये विभागत आहे';
	@override String get whenVariables => 'ते जोडले गेल्यावर, Folio फक्त निळी मूल्ये बदलेल आणि प्रत्येक नवे उत्तर काढेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.';
	@override String get whenOptions => 'ते जोडले गेल्यावर, Folio पर्यायांचा क्रम बदलेल आणि उत्तर त्यांच्यासोबत सरकेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.';
	@override String get whenSplit => 'ते जोडले गेल्यावर, Folio याचे प्रत्येकी गुणांसह भाग करेल, आणि तुम्ही ठेवलेले भाग मूळ प्रश्नाखाली जतन करेल.';
	@override String get saveVariants => 'नवे प्रकार जतन करा';
	@override String get saveNew => 'नवीन प्रश्न म्हणून जतन करा';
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
	@override String get howVariantsBody => 'Folio फक्त निळी मूल्ये बदलतो आणि नवे उत्तर काढतो, त्यामुळे पद्धत तीच राहते.';
	@override String get markingPoints => 'गुणदान मुद्दे';
	@override String get noMarkingPoints => 'अजून गुणदान मुद्दे नाहीत. संपादित करा वरून जोडा.';
	@override String get idealAnswer => 'आदर्श उत्तर';
	@override String get notWritten => 'अजून लिहिलेले नाही.';
	@override String get answer => 'उत्तर';
	@override String get noAnswer => 'उत्तर ठरवलेले नाही.';
	@override String get variants => 'नवे प्रकार';
	@override String get reshuffle => 'Folio पर्यायांचा क्रम बदलतो, म्हणजे शेजारी बसलेल्या विद्यार्थ्यांची उत्तरे सारखी येत नाहीत.';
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
	@override String get bankHelp => 'जास्तीत जास्त 5 टॅग. त्यांमुळे तुम्हाला आणि Folio ला नंतर प्रश्न शोधायला मदत होते.';
	@override String get editorHelp => 'टॅगमुळे तुम्हाला आणि Folio ला नंतर प्रश्न शोधायला मदत होते.';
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
	@override String get markWithFolio => 'Folio कडून तपासा';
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

// Path: classes.folio
class _Translations$classes$folio$mr extends Translations$classes$folio$en {
	_Translations$classes$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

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

// Path: common.enums
class _Translations$common$enums$mr extends Translations$common$enums$en {
	_Translations$common$enums$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$enums$questionType$mr questionType = _Translations$common$enums$questionType$mr._(_root);
	@override late final _Translations$common$enums$typeShort$mr typeShort = _Translations$common$enums$typeShort$mr._(_root);
	@override late final _Translations$common$enums$difficulty$mr difficulty = _Translations$common$enums$difficulty$mr._(_root);
	@override late final _Translations$common$enums$preset$mr preset = _Translations$common$enums$preset$mr._(_root);
	@override late final _Translations$common$enums$assignmentKind$mr assignmentKind = _Translations$common$enums$assignmentKind$mr._(_root);
	@override late final _Translations$common$enums$attendance$mr attendance = _Translations$common$enums$attendance$mr._(_root);
	@override late final _Translations$common$enums$doubtKind$mr doubtKind = _Translations$common$enums$doubtKind$mr._(_root);
}

// Path: common.format
class _Translations$common$format$mr extends Translations$common$format$en {
	_Translations$common$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$format$relDay$mr relDay = _Translations$common$format$relDay$mr._(_root);
	@override late final _Translations$common$format$due$mr due = _Translations$common$format$due$mr._(_root);
	@override late final _Translations$common$format$ago$mr ago = _Translations$common$format$ago$mr._(_root);
	@override late final _Translations$common$format$about$mr about = _Translations$common$format$about$mr._(_root);
	@override late final _Translations$common$format$duration$mr duration = _Translations$common$format$duration$mr._(_root);
	@override String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण',
		other: '${n} गुण',
	);
}

// Path: common.ui
class _Translations$common$ui$mr extends Translations$common$ui$en {
	_Translations$common$ui$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get cancel => 'रद्द करा';
	@override String get undo => 'पूर्ववत करा';
	@override String get close => 'बंद करा';
	@override String get soon => 'लवकरच';
	@override String get search => 'शोधा';
	@override String get stepLess => 'एक पायरी कमी';
	@override String get stepMore => 'एक पायरी जास्त';
	@override String remove({required Object label}) => '${label} काढा';
	@override String get folioNotConnected => 'Folio अजून जोडलेले नाही. Folio सेवा सुरू झाली की हे चालेल.';
	@override String get doodleNotConnected => 'Doodle अजून जोडलेले नाही. तुमचे शिक्षक तरीही मदत करू शकतात: शंका विभागातून त्यांना विचारा.';
	@override String people({required Object n}) => '${n} जण';
	@override String morePeople({required Object n}) => 'आणखी ${n} दाखवा';
	@override String get peopleFailed => 'यादी लोड करता आली नाही.';
}

// Path: doubts.common
class _Translations$doubts$common$mr extends Translations$doubts$common$en {
	_Translations$doubts$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get draft => 'Folio कडून मसुदा बनवा';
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
	@override String doodleChat({required Object name}) => 'Doodle चॅट · ${name} ने शेअर केले';
	@override String notShared({required Object name}) => '${name} ने Doodle चॅटमधून शंका विचारली, पण ते चॅट शेअर केले नाही.';
	@override String get thread => 'संभाषण';
	@override String get noReplies => 'अजून उत्तरे नाहीत. पहिले उत्तर तुमचे असेल.';
	@override String get doodle => 'DOODLE';
	@override String doodleHint({required Object hint}) => 'DOODLE · सूचना ${hint}';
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

// Path: doubts.folio
class _Translations$doubts$folio$mr extends Translations$doubts$folio$en {
	_Translations$doubts$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get reading => 'Folio त्यांच्या शंका वाचत आहे…';
	@override String reteach({required Object text}) => 'पुन्हा शिकवा: ${text}';
	@override String get drafting => 'Folio मसुदा लिहित आहे…';
	@override String get unavailable => 'Folio आत्ता उत्तर देऊ शकला नाही. एका मिनिटाने पुन्हा प्रयत्न करा.';
	@override String get failed => 'हे झाले नाही. पुन्हा प्रयत्न करा.';
	@override String get noVoice => 'हा ब्राउझर वाचून दाखवू शकत नाही.';
	@override String get stop => 'थांबवा';
	@override String get asking => 'Folio ला विचारत आहे…';
	@override String get retry => 'पुन्हा प्रयत्न करा';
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
	@override String get doodlePrefix => 'Doodle:';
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
	@override String get settled => 'या आठवड्यात Doodle ने स्वतः सोडवलेल्या शंका';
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
	@override String get explainer => 'वर्ग आणि असाइनमेंटच्या प्रश्नानुसार गटांत.';
	@override String get hear => 'ऐका';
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

// Path: errors.api
class _Translations$errors$api$mr extends Translations$errors$api$en {
	_Translations$errors$api$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get offline => 'Tarklo पर्यंत पोहोचता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get server => 'Tarklo मध्ये काहीतरी अडचण आली. कृपया थोड्या वेळाने पुन्हा प्रयत्न करा.';
	@override String get failed => 'काहीतरी चुकले. कृपया पुन्हा प्रयत्न करा.';
	@override String get cancelled => 'विनंती रद्द केली.';
	@override String get requestFailed => 'विनंती पूर्ण झाली नाही';
}

// Path: errors.auth
class _Translations$errors$auth$mr extends Translations$errors$auth$en {
	_Translations$errors$auth$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get register => 'नोंदणी होऊ शकली नाही.';
	@override String get signIn => 'साइन इन होऊ शकले नाही.';
	@override String get google => 'Google ने साइन इन होऊ शकले नाही.';
	@override String get googleToken => 'Google साइन-इनमधून ID टोकन मिळाले नाही.';
	@override String get refresh => 'सत्र नवे करता आले नाही.';
	@override String get noRefreshToken => 'रिफ्रेश टोकन सापडले नाही.';
	@override String get me => 'सध्याच्या वापरकर्त्याची माहिती मिळवता आली नाही.';
	@override String get createUser => 'वापरकर्ता तयार करता आला नाही.';
	@override String get getUser => 'वापरकर्त्याची माहिती मिळवता आली नाही.';
	@override String get deleteUser => 'वापरकर्ता हटवता आला नाही.';
	@override String get getUsers => 'वापरकर्त्यांची यादी मिळवता आली नाही.';
	@override String get updateUser => 'वापरकर्त्याची माहिती अपडेट करता आली नाही.';
	@override String get weakPassword => 'दिलेला पासवर्ड खूप कमकुवत आहे.';
	@override String get emailInUse => 'या ईमेलचे खाते आधीच अस्तित्वात आहे.';
	@override String get userNotFound => 'या ईमेलचा कोणताही वापरकर्ता सापडला नाही.';
	@override String get wrongPassword => 'या वापरकर्त्यासाठी चुकीचा पासवर्ड दिला.';
	@override String get invalidEmail => 'ईमेल पत्ता योग्य नाही.';
	@override String get userDisabled => 'हे वापरकर्ता खाते बंद केले आहे.';
	@override String get tooManyRequests => 'खूप विनंत्या झाल्या. नंतर पुन्हा प्रयत्न करा.';
	@override String get notEnabled => 'ईमेल आणि पासवर्डने साइन इन करणे सुरू केलेले नाही.';
	@override String get invalidCredential => 'दिलेली खात्याची माहिती चुकीची आहे किंवा कालबाह्य झाली आहे.';
	@override String get unknown => 'एक अज्ञात त्रुटी आली.';
	@override String get signUpUnexpected => 'साइन अप करताना अनपेक्षित त्रुटी आली';
	@override String get signInUnexpected => 'साइन इन करताना अनपेक्षित त्रुटी आली';
	@override String get resetUnexpected => 'पासवर्ड रीसेट ईमेल पाठवताना अनपेक्षित त्रुटी आली';
	@override String get signOutFailed => 'साइन आउट करताना त्रुटी आली';
}

// Path: folio.approval
class _Translations$folio$approval$mr extends Translations$folio$approval$en {
	_Translations$folio$approval$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get waiting => 'तुमच्या मंजुरीची वाट';
	@override String get afterCall => 'Folio ने अजून काहीही बदललेले नाही. कॉलनंतर इथे मंजूर करा.';
	@override String get approved => 'मंजूर';
	@override String get rejected => 'नामंजूर';
	@override String get approve => 'मंजूर करा';
	@override String get reject => 'नामंजूर करा';
	@override String get approving => 'करत आहे…';
	@override String get failed => 'हे झाले नाही. पुन्हा प्रयत्न करा.';
	@override String pendingTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'मंजुरीसाठी ${n} बदल',
		other: 'मंजुरीसाठी ${n} बदल',
	);
}

// Path: folio.card
class _Translations$folio$card$mr extends Translations$folio$card$en {
	_Translations$folio$card$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get saveToBank => 'संचात जतन करा';
	@override String get addToPaper => 'प्रश्नपत्रिकेत जोडा';
	@override String get edit => 'संपादित करा';
	@override String get report => 'अहवाल';
	@override String get practiceBoth => 'दोघांसाठी सराव संच बनवा';
	@override String get practice => 'सराव संच बनवा';
	@override String marks({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} गुण',
		other: '${value} गुण',
	);
	@override late final _Translations$folio$card$types$mr types = _Translations$folio$card$types$mr._(_root);
	@override late final _Translations$folio$card$difficulty$mr difficulty = _Translations$folio$card$difficulty$mr._(_root);
}

// Path: folio.chats
class _Translations$folio$chats$mr extends Translations$folio$chats$en {
	_Translations$folio$chats$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get newChat => 'नवीन चॅट';
	@override String get search => 'चॅट शोधा';
	@override String get loading => 'तुमचे चॅट लोड होत आहेत…';
	@override String noMatchTitle({required Object q}) => '“${q}” शी जुळणारे चॅट नाही.';
	@override String get noMatchBody => 'शीर्षक किंवा संदेशांमधले दुसरे शब्द वापरून पहा.';
	@override String get clearSearch => 'शोध पुसा';
	@override String get emptyTitle => 'अजून चॅट नाही.';
	@override String get emptyBody => 'Folio ला काहीतरी विचारा, चॅट इथे दिसेल.';
	@override String get deleted => 'चॅट हटवले';
	@override String get noMessages => 'अजून संदेश नाहीत';
	@override String get rename => 'नाव बदला';
	@override String get delete => 'हटवा';
	@override String moreFor({required Object title}) => '${title} साठी आणखी पर्याय';
	@override String rowOpen({required Object title}) => '${title}, उघडे आहे';
	@override String get titleHint => 'चॅटचे शीर्षक';
	@override late final _Translations$folio$chats$groups$mr groups = _Translations$folio$chats$groups$mr._(_root);
}

// Path: folio.composer
class _Translations$folio$composer$mr extends Translations$folio$composer$en {
	_Translations$folio$composer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get addContext => 'संदर्भ जोडा';
	@override String get hint => 'Folio ला विचारा, किंवा वर्ग, विद्यार्थी किंवा फाइल जोडा';
	@override String get disclaimer => 'Folio मसुदा बनवतो; निर्णय तुम्ही घेता. तुम्ही पाठवेपर्यंत विद्यार्थ्यांकडे काहीही जात नाही.';
	@override String get stop => 'थांबवा';
	@override String get send => 'पाठवा';
	@override String get stopTip => 'Folio ची वाट पाहणे थांबवा';
	@override String get sendTip => 'पाठवा (Enter)';
	@override String get talk => 'Folio शी बोला';
}

// Path: folio.context
class _Translations$folio$context$mr extends Translations$folio$context$en {
	_Translations$folio$context$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio काय वापरत आहे';
	@override String get sub => 'या चॅटचा संदर्भ. जे योग्य नाही ते काढून टाका.';
	@override String get empty => 'अजून काही नाही. वर्ग, विद्यार्थी, असाइनमेंट किंवा फाइल जोडण्यासाठी संदेश बॉक्समधील + वापरा.';
	@override String remove({required Object label}) => '${label} काढा';
	@override String removed({required Object label}) => '${label} या चॅटमधून काढले';
	@override String get onlySees => 'Folio फक्त तुमचे वर्ग, संच आणि इथले दस्तऐवज पाहू शकतो.';
	@override String added({required Object label}) => '${label}, जोडले आहे';
	@override String get dismiss => 'बंद करा';
}

// Path: folio.docs
class _Translations$folio$docs$mr extends Translations$folio$docs$en {
	_Translations$folio$docs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमचे दस्तऐवज';
	@override String get upload => 'अपलोड करा';
	@override String get uploading => 'अपलोड होत आहे…';
	@override String get sub => 'Folio हे वाचतो आणि वापरलेल्या पानाचा संदर्भ देतो.';
	@override String get emptyTitle => 'अजून दस्तऐवज नाहीत.';
	@override String get emptyBody => 'Folio ने वाचण्यासाठी अभ्यासक्रम, एखादा धडा किंवा वर्कशीट अपलोड करा.';
	@override String get deleteTitle => 'हा दस्तऐवज हटवायचा?';
	@override String deleteBody({required Object name}) => '${name} तुमच्या दस्तऐवजांमधून जाईल आणि Folio ते वापरणे थांबवेल. ज्या चॅटमध्ये त्याचा उल्लेख होता त्यांचा मजकूर तसाच राहील.';
	@override String get deleteConfirm => 'दस्तऐवज हटवा';
	@override String delete({required Object name}) => '${name} हटवा';
	@override String pages({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} पान',
		other: '${n} पाने',
	);
	@override late final _Translations$folio$docs$status$mr status = _Translations$folio$docs$status$mr._(_root);
}

// Path: folio.errors
class _Translations$folio$errors$mr extends Translations$folio$errors$en {
	_Translations$folio$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get chatsLoad => 'तुमचे चॅट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get threadLoad => 'हे चॅट उघडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get chatMissing => 'हे चॅट आता इथे नाही. कदाचित ते हटवले गेले असेल.';
	@override String get send => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get contextSave => 'Folio जे वापरत आहे ते अपडेट करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get rename => 'चॅटचे नाव बदलता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get delete => 'चॅट हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get docsLoad => 'तुमचे दस्तऐवज लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get classesLoad => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get studentsLoad => 'विद्यार्थी लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get assignmentsLoad => 'असाइनमेंट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String upload({required Object name}) => '${name} अपलोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String deleteDoc({required Object name}) => '${name} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: folio.format
class _Translations$folio$format$mr extends Translations$folio$format$en {
	_Translations$folio$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$folio$format$due$mr due = _Translations$folio$format$due$mr._(_root);
}

// Path: folio.greeting
class _Translations$folio$greeting$mr extends Translations$folio$greeting$en {
	_Translations$folio$greeting$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपण कशावर काम करूया?';
	@override String titleNamed({required Object name}) => '${name}, आपण कशावर काम करूया?';
	@override String get sub => 'तुमच्या वर्गांबद्दल काहीही विचारा, किंवा यापैकी एकाने सुरुवात करा.';
	@override late final _Translations$folio$greeting$suggest$mr suggest = _Translations$folio$greeting$suggest$mr._(_root);
}

// Path: folio.page
class _Translations$folio$page$mr extends Translations$folio$page$en {
	_Translations$folio$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get uploadDialog => 'Folio साठी दस्तऐवज अपलोड करा';
	@override String get openFailed => 'ती फाइल उघडता आली नाही. दुसरी फाइल वापरून पहा.';
	@override String uploaded({required Object name}) => '${name} अपलोड झाले';
	@override String uploadedToChat({required Object name}) => '${name} अपलोड झाले आणि या चॅटमध्ये जोडले';
	@override String get contextTitle => 'संदर्भ आणि दस्तऐवज';
	@override String get contextSub => 'या चॅटसाठी Folio काय वापरतो';
	@override String get contextLabel => 'संदर्भ आणि दस्तऐवज';
	@override String contextLabelUsed({required Object n}) => 'संदर्भ आणि दस्तऐवज, ${n} वापरात';
	@override String get contextButton => 'संदर्भ';
	@override String contextButtonUsed({required Object n}) => 'संदर्भ · ${n}';
	@override String get chats => 'चॅट';
	@override String get closeChats => 'चॅट बंद करा';
	@override String chatsTitle({required Object title}) => 'चॅट: ${title}';
}

// Path: folio.picker
class _Translations$folio$picker$mr extends Translations$folio$picker$en {
	_Translations$folio$picker$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get aClass => 'एक वर्ग';
	@override String get aStudent => 'एक विद्यार्थी';
	@override String get anAssignment => 'एक असाइनमेंट';
	@override String get aDocument => 'एक दस्तऐवज';
	@override String get pickClassForStudent => 'एक विद्यार्थी · त्याचा वर्ग निवडा';
	@override String get pickClassForAssignment => 'एक असाइनमेंट · वर्ग निवडा';
	@override String get pickClass => 'वर्ग निवडा';
	@override String get noClasses => 'अजून वर्ग नाहीत. वर्ग विभागात एक तयार करा.';
	@override String studentsIn({required Object name}) => '${name} मधील विद्यार्थी';
	@override String noStudents({required Object name}) => '${name} मध्ये अजून विद्यार्थी नाहीत.';
	@override String rollNo({required Object rollNo}) => 'रोल नं. ${rollNo}';
	@override String assignmentsIn({required Object name}) => '${name} मधील असाइनमेंट';
	@override String noAssignments({required Object name}) => '${name} मध्ये अजून असाइनमेंट नाहीत.';
	@override String get draft => 'मसुदा';
	@override String get documents => 'तुमचे दस्तऐवज';
	@override String get noDocuments => 'अजून दस्तऐवज नाहीत.';
	@override String get uploadFile => 'फाइल अपलोड करा';
	@override String get back => 'मागे';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} विद्यार्थी',
		other: '${n} विद्यार्थी',
	);
}

// Path: folio.status
class _Translations$folio$status$mr extends Translations$folio$status$en {
	_Translations$folio$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get ready => 'तयार';
	@override String get reading => 'तुमचा संदेश वाचत आहे';
	@override String get writing => 'लिहीत आहे';
	@override String get done => 'झाले';
	@override String get notConnected => 'अजून जोडलेले नाही';
}

// Path: folio.thread
class _Translations$folio$thread$mr extends Translations$folio$thread$en {
	_Translations$folio$thread$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get opening => 'चॅट उघडत आहे…';
	@override String get missingTitle => 'हे चॅट आता इथे नाही.';
	@override String get missingBody => 'कदाचित ते हटवले गेले असेल.';
	@override String get startNew => 'नवीन चॅट सुरू करा';
	@override String get emptyTitle => 'इथे अजून काही नाही.';
	@override String get emptyBody => 'खाली Folio ला काहीतरी विचारा. वर्ग, विद्यार्थी किंवा फाइल + ने जोडा, म्हणजे तुम्हाला काय म्हणायचे आहे ते त्याला कळेल.';
	@override String get sending => 'पाठवत आहे…';
	@override String get stoppedMine => 'थांबवले. Folio याला उत्तर देणार नाही.';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get copy => 'कॉपी करा';
	@override String get copied => 'कॉपी झाले';
	@override String source({required Object label}) => 'स्रोत: ${label}';
	@override String sourceOpen({required Object label}) => 'स्रोत: ${label}. दस्तऐवज दाखवा';
	@override String get hideSteps => 'Folio ने ते कसे केले ते लपवा';
	@override String get showSteps => 'Folio ने ते कसे केले ते दाखवा';
	@override String stepsHeader({required Object steps}) => 'Folio ने कसे केले · ${steps}';
	@override String steps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} पायरी',
		other: '${n} पायऱ्या',
	);
	@override String get readingNote => 'Folio तुमचा संदेश वाचत आहे';
	@override String get stoppedNote => 'थांबवले. Folio कदाचित हे पार्श्वभूमीत पूर्ण करेल; पाहण्यासाठी चॅट पुन्हा उघडा.';
	@override String get cutOffNote => 'Folio चे उत्तर पूर्ण होण्यापूर्वी कनेक्शन तुटले. पूर्ण उत्तर पाहण्यासाठी थोड्या वेळाने चॅट पुन्हा उघडा.';
	@override String get failed => 'Folio हे उत्तर पूर्ण करू शकले नाही. कृपया पुन्हा विचारा.';
}

// Path: folioVoice.examples
class _Translations$folioVoice$examples$mr extends Translations$folioVoice$examples$en {
	_Translations$folioVoice$examples$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$folioVoice$examples$test$mr test = _Translations$folioVoice$examples$test$mr._(_root);
	@override late final _Translations$folioVoice$examples$attendance$mr attendance = _Translations$folioVoice$examples$attendance$mr._(_root);
	@override late final _Translations$folioVoice$examples$remind$mr remind = _Translations$folioVoice$examples$remind$mr._(_root);
	@override late final _Translations$folioVoice$examples$report$mr report = _Translations$folioVoice$examples$report$mr._(_root);
	@override late final _Translations$folioVoice$examples$doubts$mr doubts = _Translations$folioVoice$examples$doubts$mr._(_root);
}

// Path: folioVoice.intro
class _Translations$folioVoice$intro$mr extends Translations$folioVoice$intro$en {
	_Translations$folioVoice$intro$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio शी हिंदी, हिंग्लिश किंवा इंग्रजीत बोला';
	@override String get body => 'तुम्हाला जे हवे ते बोला: चाचणी तयार करा, हजेरी घ्या, ज्यांनी जमा केले नाही त्या विद्यार्थ्यांना आठवण करून द्या, किंवा वर्ग कसा चालला आहे ते विचारा. तुमचे शब्द Folio ला जसे ऐकू येतात तसे इथे दिसतात, आणि त्यांच्या खाली Folio ची उत्तरे.';
	@override String get ifYouSay => 'तुम्ही म्हणालात तर';
	@override String get changes => 'काहीतरी बदलते';
	@override String get readOnly => 'फक्त वाचन';
	@override String get explains => 'हे Folio काय करेल ते सांगते. मायकवर टॅप करून हे बोला; अजून काहीही झालेले नाही.';
	@override String get trySaying => 'हे बोलून पहा';
}

// Path: folioVoice.mic
class _Translations$folioVoice$mic$mr extends Translations$folioVoice$mic$en {
	_Translations$folioVoice$mic$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get tipEnd => 'संपवा';
	@override String get tipTalk => 'बोला';
	@override String get labelEnd => 'Folio शी बातचीत संपवा';
	@override String get labelTalk => 'Folio शी बोला';
}

// Path: folioVoice.page
class _Translations$folioVoice$page$mr extends Translations$folioVoice$page$en {
	_Translations$folioVoice$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio शी बोला';
	@override String get back => 'Folio चॅटवर परत जा';
	@override String get typeInstead => 'टाइप करा';
	@override String languageToast({required Object language}) => 'तुम्ही ${language} बोललात तर Folio त्याच भाषेत उत्तर देईल. तुम्ही भाषा मिसळूही शकता.';
	@override String languageLabel({required Object language}) => 'Folio ${language} मध्ये उत्तर देतो. भाषा बदला';
	@override String get chatTitle => 'Folio शी बातचीत';
	@override String get mixed => 'मिश्र';
}

// Path: folioVoice.readback
class _Translations$folioVoice$readback$mr extends Translations$folioVoice$readback$en {
	_Translations$folioVoice$readback$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$folioVoice$readback$rows$mr rows = _Translations$folioVoice$readback$rows$mr._(_root);
	@override late final _Translations$folioVoice$readback$pill$mr pill = _Translations$folioVoice$readback$pill$mr._(_root);
	@override String get titleLive => 'तुम्ही “हो” म्हणाल तेव्हा Folio हे करेल';
	@override String get titleIdle => 'कोणताही बदल करण्यापूर्वी Folio तो वाचून दाखवतो';
	@override String get yes => 'हो, पुढे जा';
	@override String get cancel => 'रद्द करा';
	@override String get orSay => 'किंवा “हो” किंवा “नाही” म्हणा';
	@override String get note => 'तुम्ही “हो” म्हणेपर्यंत काहीही बदलत नाही. जे प्रश्न फक्त वाचतात, जसे वर्ग कसा चालला आहे, त्यांना उत्तर मिळते, कार्ड नाही.';
	@override String get view => 'Folio ने काय बनवले ते पहा';
	@override String get viewTitle => 'Folio ने काय बनवले';
	@override String get viewSub => 'नीट पाहून घ्या. तुमच्या होकाराशिवाय काहीही सेव्ह होणार नाही.';
}

// Path: folioVoice.side
class _Translations$folioVoice$side$mr extends Translations$folioVoice$side$en {
	_Translations$folioVoice$side$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get responseTitle => 'उत्तराची वेळ';
	@override String get responseSub => 'तुम्ही बोलणे थांबवल्यापासून Folio च्या पहिल्या शब्दापर्यंत.';
	@override String get lastTurn => 'मागची फेरी';
	@override String get median => 'मध्यक';
	@override String get bars => 'प्रत्येक फेरीसाठी एक पट्टी इथे दिसेल.';
	@override String get didTitle => 'Folio ने काय केले';
	@override String get didSub => 'Folio ने उचललेले प्रत्येक पाऊल, जसे घडले तसे.';
	@override String get stepsEmptyTitle => 'Folio काम करत असताना पायऱ्या इथे दिसतील.';
	@override String get stepsEmptyBody => 'प्रत्येक पायरीसोबत तिची वेळ दिसते. बदल तुमच्या “हो” ची वाट पाहतात.';
	@override String get foot => 'बदल तुमच्या “हो” ची वाट पाहतात. Folio फक्त तुमचे वर्ग आणि संच पाहतो.';
}

// Path: folioVoice.stage
class _Translations$folioVoice$stage$mr extends Translations$folioVoice$stage$en {
	_Translations$folioVoice$stage$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get unavailable => 'Folio ला आत्ता ऐकू येत नाही: Folio सेवेने उत्तर दिले नाही. थोड्या वेळाने पुन्हा प्रयत्न करा, किंवा चॅटमध्ये Folio ला टाइप करा.';
	@override String get noMic => 'Folio ला तुमचा मायक्रोफोन हवा आहे. ब्राउझरच्या अ‍ॅड्रेस बारमध्ये त्याला परवानगी द्या, मग मायकवर पुन्हा टॅप करा.';
	@override String get unsupported => 'Folio शी बोलणे सध्या संगणकावर Chrome मध्ये चालते. या डिव्हाइसवर चॅटमध्ये Folio ला टाइप करा.';
	@override late final _Translations$folioVoice$stage$hint$mr hint = _Translations$folioVoice$stage$hint$mr._(_root);
	@override late final _Translations$folioVoice$stage$head$mr head = _Translations$folioVoice$stage$head$mr._(_root);
	@override String get you => 'तुम्ही';
}

// Path: home.doubts
class _Translations$home$doubts$mr extends Translations$home$doubts$en {
	_Translations$home$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'Doodle कडून आलेल्या शंका';
	@override String get empty => 'Doodle ला एखाद्या विद्यार्थ्याची शंका सूचनांनी सोडवता आली नाही, तर ती शंका इथे तुमच्याकडे येते.';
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

// Path: home.folio
class _Translations$home$folio$mr extends Translations$home$folio$en {
	_Translations$home$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get questionTonight => 'आज रात्री आपण काय बनवू?';
	@override String get questionToday => 'आज आपण काय बनवू?';
	@override String get open => 'Folio उघडा';
	@override String ask({required Object label}) => 'Folio ला विचारा: ${label}';
	@override String get hint => 'विचारा, किंवा विद्यार्थी, पेपर किंवा फाइल जोडा';
	@override String get send => 'Folio ला पाठवा';
	@override late final _Translations$home$folio$suggest$mr suggest = _Translations$home$folio$suggest$mr._(_root);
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

// Path: landing.ais
class _Translations$landing$ais$mr extends Translations$landing$ais$en {
	_Translations$landing$ais$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'दोन AI, एक वर्ग';
	@override String get title => 'Folio शिक्षकासोबत काम करतो. Doodle विद्यार्थ्यासोबत बसतो.';
	@override String get lede => 'ते कधीच एकमेकांची जागा घेत नाहीत. Folio मसुदे तयार करतो आणि निर्णय शिक्षकाचा असतो. Doodle सूचना देतो आणि विद्यार्थी स्वतः उत्तर शोधतो.';
	@override String get folioTag => 'स्टाफ रूममधला तुमचा चुणचुणीत सहकारी';
	@override List<String> get folioPoints => [
		'तुमच्या प्रश्नसंचातून काही मिनिटांत प्रश्नपत्रिका बनवतो',
		'कोणत्याही प्रश्नाचे नवे प्रकार बनवतो, बदल चिन्हांकित करून',
		'गुण आणि अभिप्रायाचे मसुदे लिहितो. तुम्ही तपासा, सुधारा आणि जाहीर करा',
		'सत्रातील प्रत्यक्ष कामावरून प्रगती पत्रके लिहितो',
	];
	@override String get doodleTag => 'एक संयमी मोठा मित्र, केव्हाही';
	@override List<String> get doodlePoints => [
		'उत्तर देण्याआधी सूचना देतो',
		'तुम्ही काय प्रयत्न केला ते विचारतो आणि जे बरोबर होते तिथून सुरुवात करतो',
		'एक-एक पाऊल, तुमच्या गतीने',
		'तुम्ही ज्या भाषेत विचार करता त्या भाषेत समजावतो',
	];
}

// Path: landing.audience
class _Translations$landing$audience$mr extends Translations$landing$audience$en {
	_Translations$landing$audience$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get teacher => 'मी शिक्षक आहे';
	@override String get student => 'मी विद्यार्थी आहे';
}

// Path: landing.bento
class _Translations$landing$bento$mr extends Translations$landing$bento$en {
	_Translations$landing$bento$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$bento$banks$mr banks = _Translations$landing$bento$banks$mr._(_root);
	@override late final _Translations$landing$bento$variants$mr variants = _Translations$landing$bento$variants$mr._(_root);
	@override late final _Translations$landing$bento$marking$mr marking = _Translations$landing$bento$marking$mr._(_root);
	@override late final _Translations$landing$bento$reports$mr reports = _Translations$landing$bento$reports$mr._(_root);
	@override late final _Translations$landing$bento$plans$mr plans = _Translations$landing$bento$plans$mr._(_root);
}

// Path: landing.chats
class _Translations$landing$chats$mr extends Translations$landing$chats$en {
	_Translations$landing$chats$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$chats$folio$mr folio = _Translations$landing$chats$folio$mr._(_root);
	@override late final _Translations$landing$chats$doodle$mr doodle = _Translations$landing$chats$doodle$mr._(_root);
}

// Path: landing.closing
class _Translations$landing$closing$mr extends Translations$landing$closing$en {
	_Translations$landing$closing$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमच्या संध्याकाळी परत मिळवा.';
	@override String get lede => 'काही मिनिटांत तुमचा पहिला वर्ग तयार करा. तुमचे स्वतःचे प्रश्न आणा, किंवा Folio पासून सुरुवात करा.';
	@override String get getStarted => 'सुरू करा';
	@override String get signIn => 'साइन इन';
}

// Path: landing.desk
class _Translations$landing$desk$mr extends Translations$landing$desk$en {
	_Translations$landing$desk$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$landing$desk$sheet$mr sheet = _Translations$landing$desk$sheet$mr._(_root);
	@override late final _Translations$landing$desk$progress$mr progress = _Translations$landing$desk$progress$mr._(_root);
	@override late final _Translations$landing$desk$folio$mr folio = _Translations$landing$desk$folio$mr._(_root);
	@override late final _Translations$landing$desk$doodle$mr doodle = _Translations$landing$desk$doodle$mr._(_root);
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
	@override String get folio => 'शिक्षकांसाठी Folio';
	@override String get doodle => 'विद्यार्थ्यांसाठी Doodle';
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
	@override String get badge => 'Folio आणि Doodle यांना भेटा';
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

// Path: landing.studentDemo
class _Translations$landing$studentDemo$mr extends Translations$landing$studentDemo$en {
	_Translations$landing$studentDemo$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get place => 'भौतिकशास्त्र · 10 पैकी प्रश्न 4';
	@override String get time => 'सुमारे 3 मिनिटे';
	@override String question({required Object resistance, required Object current}) => 'एका तारेचा रोध ${resistance} आहे आणि त्यातून ${current} विद्युतधारा वाहते. त्याच्या दोन टोकांमधील व्होल्टेज किती?';
	@override late final _Translations$landing$studentDemo$reply$mr reply = _Translations$landing$studentDemo$reply$mr._(_root);
}

// Path: landing.students
class _Translations$landing$students$mr extends Translations$landing$students$en {
	_Translations$landing$students$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'विद्यार्थ्यांसाठी';
	@override String get title => 'एका वेळी एक प्रश्न. लाल बॅज नाहीत.';
	@override String get lede => 'विद्यार्थ्यांच्या स्क्रीन जाणूनबुजून शांत ठेवल्या आहेत. एखादे उत्तर निवडा आणि Doodle कसा प्रतिसाद देतो ते पहा.';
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

// Path: papers.folio
class _Translations$papers$folio$mr extends Translations$papers$folio$en {
	_Translations$papers$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String draftLine({required Object marks}) => 'मी ही प्रश्नपत्रिका तयार करू का? मी तुमच्या प्रश्नसंचांतून ${marks} गुणांनुसार प्रश्न निवडेन, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.';
	@override String get draftNotConnected => 'Folio अजून जोडलेला नाही. Folio सेवा सुरू झाल्यावर हे काम करेल.';
	@override String get setBReady => 'Set B तयार आहे: तेच प्रश्न आणि गुण, प्रत्येक पर्यायांची यादी नव्या क्रमाने. उत्तरसूची त्यानुसार बदलते.';
	@override String get setBNotConnected => 'Set B मधील संख्या बदलण्यासाठी Folio लागतो, जो अजून जोडलेला नाही. Folio सेवा सुरू झाल्यावर हे काम करेल.';
	@override String get setBOffer => 'दुसरा सेट हवा का, म्हणजे शेजारी बसलेल्यांना वेगळी प्रश्नपत्रिका मिळेल? मी पर्याय फेरबदल करेन आणि संख्या बदलेन.';
	@override String get draftButton => 'Folio कडून तयार करून घ्या';
	@override String get setBButton => 'Set B बनवा';
	@override String get makingSetB => 'Set B बनत आहे…';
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
	@override String get folioTitle => 'Folio ला तयार करू द्या';
	@override String get folioBody => 'Folio गुणांनुसार तुमच्या प्रश्नसंचांतून प्रश्न निवडतो, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.';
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
	@override String get sub => 'सरासरी गुण. एखाद्यावर क्लिक करून Folio ला त्याबद्दल विचारा.';
	@override String get emptyTitle => 'अजून धडे नाहीत';
	@override String get emptyBody => 'उत्तरे तपासली जातात तसे धडे भरत जातात.';
	@override String ask({required Object name}) => 'Folio ला ${name} बद्दल विचारा';
	@override String get paler => 'फिकट पट्ट्या 60% पेक्षा कमी आहेत.';
	@override String tip({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${name}: ${n} उत्तरावर ${pct}',
		other: '${name}: ${n} उत्तरांवर ${pct}',
	);
	@override String rowLabel({required Object name, required Object pct}) => '${name}, ${pct}. Folio ला याबद्दल विचारा';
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

// Path: reports.folio
class _Translations$reports$folio$mr extends Translations$reports$folio$en {
	_Translations$reports$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get action => 'सराव संच बनवा';
	@override String get asking => 'Folio ला विचारत आहे…';
	@override String get weakest => 'सर्वात कमकुवत धडा';
	@override String focusOverline({required Object name}) => 'Folio · ${name}';
	@override String focusAll({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
		other: '${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
	);
	@override String focusIn({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
		other: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.',
	);
	@override String weakAll({required Object name, required Object pct}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String weakAllIn({required Object name, required Object pct, required Object className}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर (${className}). पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String weakIn({required Object className, required Object name, required Object pct}) => '${className} मध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.';
	@override String get none => 'अजून कोणताही धडा वेगळा दिसत नाही. आणखी उत्तरे तपासली की पुन्हा पाहण्यासारखा धडा इथे दिसेल.';
	@override String studentRead({required Object name}) => '${name} बद्दल Folio चे मत';
	@override String studentBody({required Object name}) => '${name} बद्दल Folio चे मत इथे येईल: काय चांगले चालले आहे, कोणत्या धड्यावर काम करायचे आणि त्याला जुळणारा सराव संच.';
	@override String reading({required Object name}) => 'Folio ${name} चा अहवाल वाचत आहे…';
	@override String nextStep({required Object text}) => 'पुढे: ${text}';
	@override String get openChat => 'Folio मध्ये उघडा';
	@override String get unavailable => 'Folio आत्ता उत्तर देऊ शकला नाही. एका मिनिटाने पुन्हा प्रयत्न करा.';
	@override String get failed => 'हे झाले नाही. पुन्हा प्रयत्न करा.';
	@override String get retry => 'पुन्हा प्रयत्न करा';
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
	@override String drafting({required Object name}) => 'Folio ${name} बद्दल नोटचा मसुदा बनवत आहे';
	@override String get noteTitle => 'पालकांसाठी नोट';
	@override String noteBody({required Object name}) => 'Folio ${name} च्या अहवालावरून नोटचा मसुदा बनवते; तुम्ही त्यात बदल करता, मग ती ${name} च्या प्रोफाइलवरील पालकांच्या संपर्कावर जाते.';
	@override String onTimeOf({required Object total, required Object done}) => '${total} पैकी ${done}';
	@override String get nothingDue => 'अजून काही जमा करायचे नाही';
	@override String get neverLate => 'कधीही उशीर नाही';
	@override String late({required Object n}) => '${n} उशिरा';
	@override String missing({required Object n}) => '${n} जमा नाही';
	@override String classAverage({required Object pct}) => 'वर्गाची सरासरी ${pct}';
	@override String get doodle => 'Doodle सोबत सराव';
	@override String get notTracked => 'अजून नोंदवले जात नाही';
	@override String get doodleNote => 'सराव नोंदवला जाऊ लागला की Doodle सोबतचे मिनिटे इथे दिसतील';
	@override String get standing => 'वर्गातील स्थान';
	@override String get standingNone => 'अजून पुरेसे गुण नाहीत';
	@override String standingLine({required Object className, required Object total, required Object rank}) => '${className} मध्ये सरासरीनुसार ${total} पैकी क्रमांक ${rank}';
	@override String noteHint({required Object name}) => 'Folio ने हे ${name} च्या अहवालावरून लिहिले आहे. ते तपासा, मग पालकांना पाठवायच्या संदेशात कॉपी करा.';
	@override String get copy => 'कॉपी करा';
	@override String get copied => 'नोट कॉपी झाली';
	@override String get again => 'पुन्हा लिहा';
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
	@override String get working => 'Folio काम करत आहे';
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

// Path: shell.account
class _Translations$shell$account$mr extends Translations$shell$account$en {
	_Translations$shell$account$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get account => 'खाते';
	@override String get profile => 'प्रोफाइल आणि सेटिंग्ज';
	@override String get myProgress => 'माझी प्रगती';
	@override String get searchQuestions => 'प्रश्न शोधा';
	@override String language({required Object name}) => 'भाषा · ${name}';
	@override String get languageTitle => 'भाषा';
	@override String get dayTheme => 'दिवसाची थीम';
	@override String get eveningTheme => 'संध्याकाळची थीम';
	@override String get signOut => 'साइन आउट';
}

// Path: shell.nav
class _Translations$shell$nav$mr extends Translations$shell$nav$en {
	_Translations$shell$nav$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get classes => 'वर्ग';
	@override String get doubts => 'शंका';
	@override String get banks => 'प्रश्नसंच';
	@override String get banksShort => 'संच';
	@override String get papers => 'पेपर';
	@override String get reports => 'अहवाल';
	@override String get homework => 'गृहपाठ';
	@override String get progress => 'प्रगती';
	@override String get home => 'Tarklo, आजच्या पेजवर जा';
}

// Path: shell.notifications
class _Translations$shell$notifications$mr extends Translations$shell$notifications$en {
	_Translations$shell$notifications$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'सूचना';
	@override String unread({required Object n}) => 'सूचना, ${n} न वाचलेल्या';
	@override String get failedTitle => 'सूचना लोड होऊ शकल्या नाहीत.';
	@override String get failedBody => 'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get emptyTitle => 'सर्व पाहून झाले';
	@override String get open => 'उघडा';
	@override String newCount({required Object n}) => '${n} नवीन';
	@override String get markAll => 'सर्व वाचल्या म्हणून खूण करा';
	@override String get markedAll => 'सर्व वाचल्या म्हणून खूण केली';
	@override String get help => 'यांचा अर्थ';
	@override String get settings => 'सूचना सेटिंग्ज';
	@override late final _Translations$shell$notifications$tabs$mr tabs = _Translations$shell$notifications$tabs$mr._(_root);
	@override late final _Translations$shell$notifications$groups$mr groups = _Translations$shell$notifications$groups$mr._(_root);
	@override String get retry => 'पुन्हा प्रयत्न करा';
	@override String get emptyTeacher => 'आत्ता तुमची गरज नाही. गुण तयार झाले किंवा विद्यार्थी अडकले की Folio तुम्हाला सांगेल.';
	@override String get emptyStudent => 'काही नवीन नाही. शिक्षकांनी उत्तर दिले किंवा गुण आले की Doodle तुम्हाला सांगेल.';
	@override String get emptyTab => 'इथे काही नाही';
	@override String get emptyTabBody => 'या यादीत आत्ता काही नाही.';
	@override String get older => 'जुन्या पहा';
	@override String get quiet => 'सकाळी 7 पर्यंत शांत';
	@override String get quietOn => 'सकाळी 7 पर्यंत शांत · चालू';
	@override String get quietOnToast => 'सकाळी 7 पर्यंत पॉप-अप नाहीत. सगळे इथे येत राहील.';
	@override String get quietOffToast => 'पॉप-अप पुन्हा चालू';
	@override String get more => 'अधिक';
	@override String get markRead => 'वाचली म्हणून खूण करा';
	@override String get markUnread => 'न वाचलेली म्हणून खूण करा';
	@override String get remove => 'ही काढा';
	@override String get removed => 'काढली';
	@override String get actionFailed => 'हे झाले नाही. पुन्हा प्रयत्न करा.';
	@override String get dismiss => 'बाजूला करा';
	@override String get close => 'बंद करा';
	@override String get justNow => 'आत्ताच';
	@override late final _Translations$shell$notifications$actions$mr actions = _Translations$shell$notifications$actions$mr._(_root);
}

// Path: shell.notificationsHelp
class _Translations$shell$notificationsHelp$mr extends Translations$shell$notificationsHelp$en {
	_Translations$shell$notificationsHelp$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get back => 'सूचनांकडे परत';
	@override String get teacherIntro => 'प्रत्येक प्रकारच्या सूचनेचा स्वतःचा रंग आहे, त्यामुळे वाचण्याआधीच एका नजरेत ती कशाबद्दल आहे ते कळते.';
	@override String get studentIntro => 'प्रत्येक प्रकारच्या सूचनेचा स्वतःचा रंग आहे, त्यामुळे एका नजरेत कळते.';
	@override String get folio => 'Folio';
	@override String get folioBody => 'Folio ने पूर्ण केलेले practice set आणि मसुदे. पाहण्यासाठी उघडा; काहीही आपोआप लागू होत नाही.';
	@override String get needsYou => 'तुमची गरज';
	@override String get needsYouBody => 'विद्यार्थ्यांच्या शंका आणि त्यांचे पाठपुरावे. हे \'तुमची गरज\' मध्ये असतात.';
	@override String get workIn => 'जमा झालेले काम';
	@override String get workInBody => 'काम जमा होईल तसे.';
	@override String get schedule => 'वेळापत्रक';
	@override String get scheduleBody => 'आठवणी, अंतिम तारखा आणि पाठवलेले गुण.';
	@override String get activity => 'वर्गातील घडामोडी';
	@override String get activityBody => 'पोस्ट, नवीन सदस्य आणि बाकी सर्व.';
	@override String get doodle => 'Doodle';
	@override String get doodleBody => 'Doodle कडून सराव आणि मदत. कधीही टोकणे नाही.';
	@override String get teachers => 'शिक्षक';
	@override String get teachersBody => 'तुमच्या शंकांची उत्तरे आणि नवीन गृहपाठ.';
	@override String get goodNews => 'चांगली बातमी';
	@override String get goodNewsBody => 'गुण आले आणि जास्त वेळ मिळाला.';
	@override String get posts => 'वर्गाच्या पोस्ट';
	@override String get postsBody => 'तुमच्या वर्गांच्या घोषणा.';
	@override String get tipsTitle => 'उपयोगी गोष्टी';
	@override String get tipOpen => 'सूचना उघडल्यावर ती वाचलेली होते.';
	@override String get tipMenu => 'सूचनेवरील … ने ती न वाचलेली करा किंवा काढा.';
	@override String get tipQuiet => 'सकाळी 7 पर्यंत शांत पॉप-अप थांबवते. सगळे इथे येत राहते.';
	@override String tipSettings({required Object place}) => 'ईमेलवर काय यावे ते ${place} → सूचना मध्ये निवडा.';
	@override String get placeTeacher => 'प्रोफाइल आणि सेटिंग्ज';
	@override String get placeStudent => 'प्रोफाइल';
}

// Path: shell.roles
class _Translations$shell$roles$mr extends Translations$shell$roles$en {
	_Translations$shell$roles$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get teacher => 'शिक्षक';
	@override String get student => 'विद्यार्थी';
}

// Path: student.classes
class _Translations$student$classes$mr extends Translations$student$classes$en {
	_Translations$student$classes$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$classes$classwork$mr classwork = _Translations$student$classes$classwork$mr._(_root);
	@override late final _Translations$student$classes$counts$mr counts = _Translations$student$classes$counts$mr._(_root);
	@override late final _Translations$student$classes$errors$mr errors = _Translations$student$classes$errors$mr._(_root);
	@override late final _Translations$student$classes$format$mr format = _Translations$student$classes$format$mr._(_root);
	@override late final _Translations$student$classes$header$mr header = _Translations$student$classes$header$mr._(_root);
	@override late final _Translations$student$classes$join$mr join = _Translations$student$classes$join$mr._(_root);
	@override late final _Translations$student$classes$kinds$mr kinds = _Translations$student$classes$kinds$mr._(_root);
	@override late final _Translations$student$classes$leave$mr leave = _Translations$student$classes$leave$mr._(_root);
	@override late final _Translations$student$classes$list$mr list = _Translations$student$classes$list$mr._(_root);
	@override late final _Translations$student$classes$materials$mr materials = _Translations$student$classes$materials$mr._(_root);
	@override late final _Translations$student$classes$page$mr page = _Translations$student$classes$page$mr._(_root);
	@override late final _Translations$student$classes$people$mr people = _Translations$student$classes$people$mr._(_root);
	@override late final _Translations$student$classes$status$mr status = _Translations$student$classes$status$mr._(_root);
	@override late final _Translations$student$classes$stream$mr stream = _Translations$student$classes$stream$mr._(_root);
	@override late final _Translations$student$classes$tabs$mr tabs = _Translations$student$classes$tabs$mr._(_root);
	@override late final _Translations$student$classes$toasts$mr toasts = _Translations$student$classes$toasts$mr._(_root);
	@override late final _Translations$student$classes$waiting$mr waiting = _Translations$student$classes$waiting$mr._(_root);
}

// Path: student.doodle
class _Translations$student$doodle$mr extends Translations$student$doodle$en {
	_Translations$student$doodle$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$doodle$chats$mr chats = _Translations$student$doodle$chats$mr._(_root);
	@override late final _Translations$student$doodle$composer$mr composer = _Translations$student$doodle$composer$mr._(_root);
	@override late final _Translations$student$doodle$connection$mr connection = _Translations$student$doodle$connection$mr._(_root);
	@override late final _Translations$student$doodle$conversation$mr conversation = _Translations$student$doodle$conversation$mr._(_root);
	@override late final _Translations$student$doodle$errors$mr errors = _Translations$student$doodle$errors$mr._(_root);
	@override late final _Translations$student$doodle$escalation$mr escalation = _Translations$student$doodle$escalation$mr._(_root);
	@override late final _Translations$student$doodle$format$mr format = _Translations$student$doodle$format$mr._(_root);
	@override late final _Translations$student$doodle$page$mr page = _Translations$student$doodle$page$mr._(_root);
	@override late final _Translations$student$doodle$question$mr question = _Translations$student$doodle$question$mr._(_root);
	@override late final _Translations$student$doodle$side$mr side = _Translations$student$doodle$side$mr._(_root);
	@override late final _Translations$student$doodle$suggestions$mr suggestions = _Translations$student$doodle$suggestions$mr._(_root);
}

// Path: student.doubts
class _Translations$student$doubts$mr extends Translations$student$doubts$en {
	_Translations$student$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$doubts$actions$mr actions = _Translations$student$doubts$actions$mr._(_root);
	@override late final _Translations$student$doubts$errors$mr errors = _Translations$student$doubts$errors$mr._(_root);
	@override late final _Translations$student$doubts$list$mr list = _Translations$student$doubts$list$mr._(_root);
	@override late final _Translations$student$doubts$notes$mr notes = _Translations$student$doubts$notes$mr._(_root);
	@override late final _Translations$student$doubts$page$mr page = _Translations$student$doubts$page$mr._(_root);
	@override late final _Translations$student$doubts$status$mr status = _Translations$student$doubts$status$mr._(_root);
	@override late final _Translations$student$doubts$thread$mr thread = _Translations$student$doubts$thread$mr._(_root);
	@override late final _Translations$student$doubts$toasts$mr toasts = _Translations$student$doubts$toasts$mr._(_root);
	@override late final _Translations$student$doubts$where$mr where = _Translations$student$doubts$where$mr._(_root);
}

// Path: student.homework
class _Translations$student$homework$mr extends Translations$student$homework$en {
	_Translations$student$homework$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$homework$counts$mr counts = _Translations$student$homework$counts$mr._(_root);
	@override late final _Translations$student$homework$detail$mr detail = _Translations$student$homework$detail$mr._(_root);
	@override late final _Translations$student$homework$empty$mr empty = _Translations$student$homework$empty$mr._(_root);
	@override late final _Translations$student$homework$errors$mr errors = _Translations$student$homework$errors$mr._(_root);
	@override late final _Translations$student$homework$groups$mr groups = _Translations$student$homework$groups$mr._(_root);
	@override late final _Translations$student$homework$kinds$mr kinds = _Translations$student$homework$kinds$mr._(_root);
	@override late final _Translations$student$homework$page$mr page = _Translations$student$homework$page$mr._(_root);
	@override late final _Translations$student$homework$row$mr row = _Translations$student$homework$row$mr._(_root);
	@override late final _Translations$student$homework$status$mr status = _Translations$student$homework$status$mr._(_root);
	@override late final _Translations$student$homework$tabs$mr tabs = _Translations$student$homework$tabs$mr._(_root);
	@override late final _Translations$student$homework$week$mr week = _Translations$student$homework$week$mr._(_root);
}

// Path: student.profile
class _Translations$student$profile$mr extends Translations$student$profile$en {
	_Translations$student$profile$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$profile$account$mr account = _Translations$student$profile$account$mr._(_root);
	@override late final _Translations$student$profile$details$mr details = _Translations$student$profile$details$mr._(_root);
	@override late final _Translations$student$profile$errors$mr errors = _Translations$student$profile$errors$mr._(_root);
	@override late final _Translations$student$profile$family$mr family = _Translations$student$profile$family$mr._(_root);
	@override late final _Translations$student$profile$language$mr language = _Translations$student$profile$language$mr._(_root);
	@override late final _Translations$student$profile$notify$mr notify = _Translations$student$profile$notify$mr._(_root);
	@override late final _Translations$student$profile$page$mr page = _Translations$student$profile$page$mr._(_root);
	@override late final _Translations$student$profile$privacy$mr privacy = _Translations$student$profile$privacy$mr._(_root);
	@override late final _Translations$student$profile$sections$mr sections = _Translations$student$profile$sections$mr._(_root);
	@override late final _Translations$student$profile$sees$mr sees = _Translations$student$profile$sees$mr._(_root);
	@override late final _Translations$student$profile$shared$mr shared = _Translations$student$profile$shared$mr._(_root);
	@override late final _Translations$student$profile$validation$mr validation = _Translations$student$profile$validation$mr._(_root);
}

// Path: student.progress
class _Translations$student$progress$mr extends Translations$student$progress$en {
	_Translations$student$progress$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$progress$activity$mr activity = _Translations$student$progress$activity$mr._(_root);
	@override late final _Translations$student$progress$chapters$mr chapters = _Translations$student$progress$chapters$mr._(_root);
	@override late final _Translations$student$progress$errors$mr errors = _Translations$student$progress$errors$mr._(_root);
	@override late final _Translations$student$progress$family$mr family = _Translations$student$progress$family$mr._(_root);
	@override late final _Translations$student$progress$goal$mr goal = _Translations$student$progress$goal$mr._(_root);
	@override late final _Translations$student$progress$lost$mr lost = _Translations$student$progress$lost$mr._(_root);
	@override late final _Translations$student$progress$marks$mr marks = _Translations$student$progress$marks$mr._(_root);
	@override late final _Translations$student$progress$numbers$mr numbers = _Translations$student$progress$numbers$mr._(_root);
	@override late final _Translations$student$progress$page$mr page = _Translations$student$progress$page$mr._(_root);
	@override late final _Translations$student$progress$save$mr save = _Translations$student$progress$save$mr._(_root);
}

// Path: student.today
class _Translations$student$today$mr extends Translations$student$today$en {
	_Translations$student$today$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$today$counts$mr counts = _Translations$student$today$counts$mr._(_root);
	@override late final _Translations$student$today$doodle$mr doodle = _Translations$student$today$doodle$mr._(_root);
	@override late final _Translations$student$today$doubts$mr doubts = _Translations$student$today$doubts$mr._(_root);
	@override late final _Translations$student$today$errors$mr errors = _Translations$student$today$errors$mr._(_root);
	@override late final _Translations$student$today$format$mr format = _Translations$student$today$format$mr._(_root);
	@override late final _Translations$student$today$homework$mr homework = _Translations$student$today$homework$mr._(_root);
	@override late final _Translations$student$today$line$mr line = _Translations$student$today$line$mr._(_root);
	@override late final _Translations$student$today$marked$mr marked = _Translations$student$today$marked$mr._(_root);
	@override late final _Translations$student$today$page$mr page = _Translations$student$today$page$mr._(_root);
	@override late final _Translations$student$today$posts$mr posts = _Translations$student$today$posts$mr._(_root);
	@override late final _Translations$student$today$timetable$mr timetable = _Translations$student$today$timetable$mr._(_root);
	@override late final _Translations$student$today$week$mr week = _Translations$student$today$week$mr._(_root);
}

// Path: student.work
class _Translations$student$work$mr extends Translations$student$work$en {
	_Translations$student$work$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$work$answers$mr answers = _Translations$student$work$answers$mr._(_root);
	@override late final _Translations$student$work$attempt$mr attempt = _Translations$student$work$attempt$mr._(_root);
	@override late final _Translations$student$work$counts$mr counts = _Translations$student$work$counts$mr._(_root);
	@override late final _Translations$student$work$errors$mr errors = _Translations$student$work$errors$mr._(_root);
	@override late final _Translations$student$work$format$mr format = _Translations$student$work$format$mr._(_root);
	@override late final _Translations$student$work$handedIn$mr handedIn = _Translations$student$work$handedIn$mr._(_root);
	@override late final _Translations$student$work$kinds$mr kinds = _Translations$student$work$kinds$mr._(_root);
	@override late final _Translations$student$work$page$mr page = _Translations$student$work$page$mr._(_root);
	@override late final _Translations$student$work$question$mr question = _Translations$student$work$question$mr._(_root);
	@override late final _Translations$student$work$result$mr result = _Translations$student$work$result$mr._(_root);
	@override late final _Translations$student$work$review$mr review = _Translations$student$work$review$mr._(_root);
	@override late final _Translations$student$work$save$mr save = _Translations$student$work$save$mr._(_root);
	@override late final _Translations$student$work$teacher$mr teacher = _Translations$student$work$teacher$mr._(_root);
	@override late final _Translations$student$work$types$mr types = _Translations$student$work$types$mr._(_root);
}

// Path: system.banner
class _Translations$system$banner$mr extends Translations$system$banner$en {
	_Translations$system$banner$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get back => 'पुन्हा ऑनलाइन.';
	@override String get checking => 'तपासत आहे…';
	@override String get offline => 'तुम्ही ऑफलाइन आहात. आम्ही Tarklo पर्यंत पोहोचण्याचा प्रयत्न करत राहू.';
	@override String get tryNow => 'आता पाहा';
}

// Path: system.soon
class _Translations$system$soon$mr extends Translations$system$soon$en {
	_Translations$system$soon$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get badge => 'लवकरच येत आहे';
	@override String planned({required Object when}) => 'नियोजन: ${when}. योजना बदलू शकतात.';
	@override String get back => 'आजच्या पेजवर परत';
	@override late final _Translations$system$soon$liveClasses$mr liveClasses = _Translations$system$soon$liveClasses$mr._(_root);
}

// Path: system.status
class _Translations$system$status$mr extends Translations$system$status$en {
	_Translations$system$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get goToToday => 'आजच्या पेजवर जा';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
	@override String get trying => 'प्रयत्न सुरू आहे';
	@override String get goBack => 'मागे जा';
	@override String get continueButton => 'पुढे जा';
	@override String get copy => 'कॉपी करा';
	@override String get copyCode => 'एरर कोड कॉपी करा';
	@override String get codeCopied => 'एरर कोड कॉपी झाला';
	@override String errorId({required Object id}) => 'एरर ${id}';
	@override String typeAll({required Object n}) => 'सर्व ${n} अक्षरे टाइप करा';
	@override String get joinWithCode => 'कोडने सामील व्हा';
	@override late final _Translations$system$status$notFound$mr notFound = _Translations$system$status$notFound$mr._(_root);
	@override late final _Translations$system$status$serverError$mr serverError = _Translations$system$status$serverError$mr._(_root);
	@override late final _Translations$system$status$offline$mr offline = _Translations$system$status$offline$mr._(_root);
	@override late final _Translations$system$status$maintenance$mr maintenance = _Translations$system$status$maintenance$mr._(_root);
	@override late final _Translations$system$status$noAccess$mr noAccess = _Translations$system$status$noAccess$mr._(_root);
	@override late final _Translations$system$status$expiredLink$mr expiredLink = _Translations$system$status$expiredLink$mr._(_root);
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
		'या महिन्यात Folio च्या किती कृती झाल्या',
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

// Path: teacherProfile.folio
class _Translations$teacherProfile$folio$mr extends Translations$teacherProfile$folio$en {
	_Translations$teacherProfile$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio';
	@override String get introTitle => 'Folio मसुदा बनवतो; निर्णय तुमचा.';
	@override String get introBody => 'तुम्ही पाठवत नाही तोपर्यंत काहीही विद्यार्थ्यांपर्यंत पोहोचत नाही. या सेटिंग्ज ठरवतात की Folio कसा बोलतो आणि तुमच्यासाठी काय तयार ठेवतो.';
	@override String get language => 'Folio ची भाषा';
	@override String get languageHelp => 'उत्तरे आणि आवाजासाठी. तुम्ही तरीही कोणत्याही भाषेत बोलू शकता.';
	@override String get langEn => 'इंग्रजी';
	@override String get langHinglish => 'Hinglish';
	@override String get langHi => 'हिन्दी';
	@override String get readBack => 'प्रत्येक बदलाआधी पुन्हा वाचून दाखवणे';
	@override String get readBackHelp => 'Folio काय बनवेल, पाठवेल किंवा तपासेल ते सांगतो आणि तुमच्या होकाराची वाट पाहतो. नेहमी चालू.';
	@override String get draftMarks => 'लेखी उत्तरे येताच गुणांचा मसुदा बनवणे';
	@override String get draftMarksHelp => 'वर्गांमध्ये तुमच्या तपासणीसाठी तयार. तुम्ही जाहीर करेपर्यंत विद्यार्थ्यांना काही दिसत नाही.';
	@override String get groupDoubts => 'विद्यार्थ्यांच्या शंका विषयांमध्ये गटवणे';
	@override String get groupDoubtsHelp => 'शंका मध्ये विद्यार्थी कुठे अडतात ते दिसते, पुन्हा शिकवण्याच्या सूचनेसह.';
	@override String get readDocs => 'Folio ला माझे अपलोड केलेले दस्तऐवज वाचू द्या';
	@override String get readDocsHelp => 'तुमचा अभ्यासक्रम, नोट्स आणि NCERT चे धडे, म्हणजे उत्तरांमध्ये पानाचा संदर्भ असतो.';
	@override String get voiceSpeed => 'Folio च्या आवाजाचा वेग';
	@override String get voiceSpeedHelp => 'Folio शी बोलण्यासाठी';
	@override String get slower => 'हळू';
	@override String get normal => 'सामान्य';
	@override String get faster => 'जलद';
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
	@override String get sub => 'तुमचे तपशील, Folio तुमच्यासाठी कसे काम करतो, आम्ही तुम्हाला काय ईमेल करतो आणि तुमचा प्लॅन.';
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
	@override String get languageHelp => 'बटणे, मेनू आणि Doodle काय म्हणतो ते. Hinglish निवडल्यास अॅप इंग्रजीतच राहते.';
	@override String get languageHinglish => 'Hinglish';
	@override String get bio => 'विद्यार्थी आणि पालकांसाठी एक ओळ';
	@override String get bioHint => 'भौतिकशास्त्र, इयत्ता 9 आणि 10. तुमच्या शंका Doodle कडे विचारा; मी दुसऱ्या सकाळपर्यंत उत्तर देतो/देते.';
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
	@override String get sub => 'Folio याचा वापर प्रश्न निवडण्यासाठी, प्रश्नपत्रिका बनवण्यासाठी आणि तुमच्या तपासणीशी जुळवण्यासाठी करतो.';
	@override String get subjects => 'विषय';
	@override String get noSubjects => 'अजून कोणताही विषय नाही';
	@override String get addSubject => 'विषय जोडा';
	@override String removeSubject({required Object subject}) => '${subject} काढा';
	@override String get addTitle => 'एक विषय जोडा';
	@override String get addBody => 'Folio याचा वापर प्रश्नसंच आणि प्रश्नपत्रिका सुचवण्यासाठी करतो.';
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
	@override String get test => 'चाचणीत Doodle च्या सूचना सुरुवातीला बंद असतात.';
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
	@override String get doodle => 'Doodle च्या सूचना चालू';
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
	@override String get variablesNote => 'Folio नवे प्रकार बनवताना हे बदलतो. त्यांची नावे कुरळ्या कंसात आहेत तशीच ठेवा.';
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
	@override String get title => 'Folio कडून तपासा';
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

// Path: common.enums.questionType
class _Translations$common$enums$questionType$mr extends Translations$common$enums$questionType$en {
	_Translations$common$enums$questionType$mr._(TranslationsMr root) : this._root = root, super.internal(root);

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

// Path: common.enums.typeShort
class _Translations$common$enums$typeShort$mr extends Translations$common$enums$typeShort$en {
	_Translations$common$enums$typeShort$mr._(TranslationsMr root) : this._root = root, super.internal(root);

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

// Path: common.enums.difficulty
class _Translations$common$enums$difficulty$mr extends Translations$common$enums$difficulty$en {
	_Translations$common$enums$difficulty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get easy => 'सोपे';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठीण';
}

// Path: common.enums.preset
class _Translations$common$enums$preset$mr extends Translations$common$enums$preset$en {
	_Translations$common$enums$preset$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get trueFalse => 'बरोबर की चूक';
	@override String get assertionReason => 'विधान आणि कारण';
	@override String get essay => 'निबंध';
}

// Path: common.enums.assignmentKind
class _Translations$common$enums$assignmentKind$mr extends Translations$common$enums$assignmentKind$en {
	_Translations$common$enums$assignmentKind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
}

// Path: common.enums.attendance
class _Translations$common$enums$attendance$mr extends Translations$common$enums$attendance$en {
	_Translations$common$enums$attendance$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get present => 'हजर';
	@override String get late => 'उशिरा';
	@override String get absent => 'गैरहजर';
}

// Path: common.enums.doubtKind
class _Translations$common$enums$doubtKind$mr extends Translations$common$enums$doubtKind$en {
	_Translations$common$enums$doubtKind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get doubt => 'शंका';
	@override String get moreTime => 'जास्त वेळ';
	@override String get markQuery => 'गुणांबद्दल शंका';
}

// Path: common.format.relDay
class _Translations$common$format$relDay$mr extends Translations$common$format$relDay$en {
	_Translations$common$format$relDay$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: common.format.due
class _Translations$common$format$due$mr extends Translations$common$format$due$en {
	_Translations$common$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
}

// Path: common.format.ago
class _Translations$common$format$ago$mr extends Translations$common$format$ago$en {
	_Translations$common$format$ago$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच';
	@override String minutes({required Object n}) => '${n} मिनिटांपूर्वी';
	@override String hours({required Object n}) => '${n} तासांपूर्वी';
}

// Path: common.format.about
class _Translations$common$format$about$mr extends Translations$common$format$about$en {
	_Translations$common$format$about$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String hours({required Object h}) => 'सुमारे ${h} तास';
	@override String hoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे';
}

// Path: common.format.duration
class _Translations$common$format$duration$mr extends Translations$common$format$duration$en {
	_Translations$common$format$duration$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String minutes({required Object m}) => '${m} मि';
	@override String hours({required Object h}) => '${h} तास';
	@override String hoursMinutes({required Object h, required Object m}) => '${h} तास ${m} मि';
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

// Path: folio.card.types
class _Translations$folio$card$types$mr extends Translations$folio$card$types$en {
	_Translations$folio$card$types$mr._(TranslationsMr root) : this._root = root, super.internal(root);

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

// Path: folio.card.difficulty
class _Translations$folio$card$difficulty$mr extends Translations$folio$card$difficulty$en {
	_Translations$folio$card$difficulty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get easy => 'सोपे';
	@override String get medium => 'मध्यम';
	@override String get hard => 'कठीण';
}

// Path: folio.chats.groups
class _Translations$folio$chats$groups$mr extends Translations$folio$chats$groups$en {
	_Translations$folio$chats$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get yesterday => 'काल';
	@override String get thisWeek => 'या आठवड्यात';
	@override String get earlier => 'आधी';
}

// Path: folio.docs.status
class _Translations$folio$docs$status$mr extends Translations$folio$docs$status$en {
	_Translations$folio$docs$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get uploaded => 'अपलोड झाले · जोडले गेल्यावर Folio ते वाचेल';
	@override String get reading => 'Folio ते वाचत आहे';
	@override String get ready => 'तयार';
	@override String get failed => 'ही फाइल वाचता आली नाही. पुन्हा अपलोड करून पहा.';
}

// Path: folio.format.due
class _Translations$folio$format$due$mr extends Translations$folio$format$due$en {
	_Translations$folio$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
}

// Path: folio.greeting.suggest
class _Translations$folio$greeting$suggest$mr extends Translations$folio$greeting$suggest$en {
	_Translations$folio$greeting$suggest$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String testChapter({required Object className, required Object chapter}) => '${className} साठी ${chapter} वर 20 गुणांची चाचणी बनवा';
	@override String testClass({required Object name}) => '${name} साठी 20 गुणांची चाचणी बनवा';
	@override String get testAny => 'माझ्या संचांतून 20 गुणांची चाचणी बनवा';
	@override String get testSub => 'तुमच्या संचांतून प्रश्न निवडतो';
	@override String mark({required Object title}) => '${title} तपासायला मला मदत करा';
	@override String markWritten({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} लेखी उत्तर बाकी',
		other: '${n} लेखी उत्तरे बाकी',
	);
	@override String markCount({required Object className, required Object n}) => '${className} मध्ये ${n} तपासायचे';
	@override String get markScheme => 'गुणदान योजना लिहायला मला मदत करा';
	@override String get markSchemeSub => 'लेखी प्रश्नासाठी';
	@override String plan({required Object title}) => 'उद्याचा पाठ आखा: ${title}';
	@override String planMinutes({required Object minutes}) => '${minutes} मिनिटे, एक्झिट तिकिटासह';
	@override String get planAny => '40 मिनिटांचा पाठ आखा';
	@override String get planAnySub => 'एक्झिट तिकिटासह';
	@override String student({required Object name, required Object chapter}) => '${name} ला ${chapter} मध्ये अडचण का येत आहे?';
	@override String get studentSub => 'त्यांचे अलीकडचे काम पाहतो';
	@override String get studentAny => 'या आठवड्यात कोणाला मदतीची गरज आहे?';
	@override String get studentAnySub => 'तुमच्या सर्व वर्गांतील अलीकडचे गुण पाहतो';
}

// Path: folioVoice.examples.test
class _Translations$folioVoice$examples$test$mr extends Translations$folioVoice$examples$test$en {
	_Translations$folioVoice$examples$test$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get gloss => 'उद्यासाठी विजेवर चाचणी बनव';
	@override String get what => 'Folio तुमच्या संचांतून प्रश्न निवडतो, जमा करण्याची तारीख ठरवतो आणि चाचणी वाचून दाखवतो: वर्ग, प्रश्न, गुण, तारीख आणि कोणाला कळवले जाईल. तुम्ही “हो” म्हणाल तेव्हाच ती प्रसिद्ध होते.';
}

// Path: folioVoice.examples.attendance
class _Translations$folioVoice$examples$attendance$mr extends Translations$folioVoice$examples$attendance$en {
	_Translations$folioVoice$examples$attendance$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get gloss => 'हजेरी घ्या, सगळे हजर आहेत';
	@override String get what => 'Folio नावे तुमच्या वर्गयादीशी जुळवतो, कोण हजर आणि कोण गैरहजर ते वाचून दाखवतो, आणि तुम्ही “हो” म्हणालात तरच जतन करतो.';
}

// Path: folioVoice.examples.remind
class _Translations$folioVoice$examples$remind$mr extends Translations$folioVoice$examples$remind$en {
	_Translations$folioVoice$examples$remind$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get gloss => 'ज्यांनी जमा केले नाही त्या सर्वांना आठवण करून द्या';
	@override String get what => 'Folio ताजे असाइनमेंट कोणी जमा केले नाही ते शोधतो, नावे आणि संदेश वाचून दाखवतो, आणि तुम्ही “हो” म्हणालात तरच पाठवतो.';
}

// Path: folioVoice.examples.report
class _Translations$folioVoice$examples$report$mr extends Translations$folioVoice$examples$report$en {
	_Translations$folioVoice$examples$report$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get gloss => 'माझा वर्ग कसा चालला आहे?';
	@override String get what => 'फक्त वाचन. Folio अहवालातून सरासरी, सर्वात कमकुवत धडा आणि चुकलेले काम बोलून सांगतो. काहीही बदलत नाही, त्यामुळे पुष्टी करण्यासारखे काही नसते.';
}

// Path: folioVoice.examples.doubts
class _Translations$folioVoice$examples$doubts$mr extends Translations$folioVoice$examples$doubts$en {
	_Translations$folioVoice$examples$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get gloss => 'विद्यार्थी कुठे अडकत आहेत?';
	@override String get what => 'फक्त वाचन. Folio शंकांमधून विद्यार्थी कुठे अडकले आहेत ते बोलून सांगतो, आणि ते उघडण्यासाठी एक बटण देतो.';
}

// Path: folioVoice.readback.rows
class _Translations$folioVoice$readback$rows$mr extends Translations$folioVoice$readback$rows$en {
	_Translations$folioVoice$readback$rows$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get change => 'काय';
	@override String get changeHint => 'बदल, एका ओळीत: चाचणी, हजेरी, आठवण';
	@override String get classroom => 'वर्ग';
	@override String get classroomHint => 'कोणता वर्ग, आणि किती विद्यार्थी';
	@override String get due => 'केव्हा';
	@override String get dueHint => 'जमा करण्याची तारीख किंवा वेळ';
	@override String get told => 'कोणाला कळवले जाईल';
	@override String get toldHint => 'कोणत्या विद्यार्थ्यांना कळवले जाईल, कोणाला कळवायचे असल्यास';
}

// Path: folioVoice.readback.pill
class _Translations$folioVoice$readback$pill$mr extends Translations$folioVoice$readback$pill$en {
	_Translations$folioVoice$readback$pill$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'पुष्टी करण्यासारखे अजून काही नाही';
	@override String get waiting => 'तुमच्या “हो” ची वाट पाहत आहे';
	@override String get confirmed => 'पुष्टी झाली';
	@override String get cancelled => 'रद्द केले';
}

// Path: folioVoice.stage.hint
class _Translations$folioVoice$stage$hint$mr extends Translations$folioVoice$stage$hint$en {
	_Translations$folioVoice$stage$hint$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get interrupted => 'थांबले. Folio ऐकत आहे.';
	@override String get idle => 'बोलण्यासाठी टॅप करा. Folio ला थांबवण्यासाठी केव्हाही मधेच बोला.';
	@override String get connecting => 'Folio शी जोडत आहे…';
	@override String get listening => 'ऐकत आहे. संपवण्यासाठी मायकवर टॅप करा.';
	@override String get speaking => 'Folio उत्तर देत आहे. मधेच थांबवण्यासाठी बोला.';
	@override String get workingPractice => 'Folio तुमचा सराव संच बनवत आहे. साधारण अर्धा मिनिट लागतो; कॉल चालू ठेवा.';
	@override String get working => 'Folio यावर काम करत आहे. साधारण अर्धा मिनिट लागतो; कॉल चालू ठेवा.';
}

// Path: folioVoice.stage.head
class _Translations$folioVoice$stage$head$mr extends Translations$folioVoice$stage$head$en {
	_Translations$folioVoice$stage$head$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get waiting => 'Folio सेवेची वाट पाहत आहे';
	@override String get idle => 'बोलण्यासाठी मायकवर टॅप करा';
	@override String get connecting => 'जोडत आहे…';
	@override String get listening => 'ऐकत आहे';
	@override String get speaking => 'बोलत आहे';
	@override String get working => 'काम सुरू आहे…';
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

// Path: home.folio.suggest
class _Translations$home$folio$suggest$mr extends Translations$home$folio$suggest$en {
	_Translations$home$folio$suggest$mr._(TranslationsMr root) : this._root = root, super.internal(root);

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

// Path: landing.bento.banks
class _Translations$landing$bento$banks$mr extends Translations$landing$bento$banks$en {
	_Translations$landing$bento$banks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'प्रश्नसंच';
	@override String get title => 'तुम्ही तयार केलेला प्रत्येक प्रश्न, पुन्हा वापरण्यास तयार';
	@override String get body => 'वर्ग, धडा आणि काठिण्यानुसार लावलेले. त्यात शोधा, गाळणी लावा, किंवा Folio ला संतुलित संच निवडू द्या.';
	@override List<String> get tags => [
		'ओमचा नियम',
		'अपवर्तन',
		'भिंगाचे सूत्र',
		'विद्युत शक्ती',
		'चुंबकत्व',
		'इयत्ता 9',
		'इयत्ता 10',
	];
}

// Path: landing.bento.variants
class _Translations$landing$bento$variants$mr extends Translations$landing$bento$variants$en {
	_Translations$landing$bento$variants$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'प्रकार';
	@override String get title => 'तीच पद्धत, नव्या संख्या';
	@override String get body => 'फक्त मूल्ये बदलतात, आणि ती नेहमी दाखवली जातात, म्हणून तपासणी निष्पक्ष राहते.';
	@override String get resistance => 'रोध';
	@override String get current => 'विद्युतधारा';
}

// Path: landing.bento.marking
class _Translations$landing$bento$marking$mr extends Translations$landing$bento$marking$en {
	_Translations$landing$bento$marking$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'तपासणी';
	@override String get title => 'Folio मसुदा बनवतो. निर्णय तुमचा.';
	@override String get body => 'अभिप्राय जो काय बरोबर झाले त्यापासून सुरू होतो.';
}

// Path: landing.bento.reports
class _Translations$landing$bento$reports$mr extends Translations$landing$bento$reports$en {
	_Translations$landing$bento$reports$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'अहवाल';
	@override String get title => 'प्रत्यक्ष कामातून रिपोर्ट कार्ड';
	@override String get body => 'प्रत्येक गुण, प्रत्येक टिप्पणी, एका क्लिकमध्ये.';
}

// Path: landing.bento.plans
class _Translations$landing$bento$plans$mr extends Translations$landing$bento$plans$en {
	_Translations$landing$bento$plans$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get overline => 'हजेरी आणि नियोजन';
	@override String get title => 'उद्याची तयारी आधीच पूर्ण';
	@override List<String> get topics => [
		'अपवर्तन, भाग 2',
		'भिंगाचे सूत्र',
		'घटक चाचणीचा आढावा',
	];
}

// Path: landing.chats.folio
class _Translations$landing$chats$folio$mr extends Translations$landing$chats$folio$en {
	_Translations$landing$chats$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get context => 'इयत्ता 10 B · भौतिकशास्त्र';
	@override String get ask => 'उद्यासाठी Q4 चे 3 प्रकार बनव.';
	@override String get reply => 'झाले. मी फक्त संख्या बदलल्या आहेत, त्यामुळे पद्धत तीच राहते.';
	@override String get keep => 'तिन्ही ठेव.';
	@override String get added => 'उद्याच्या प्रश्नपत्रिकेत जोडले. 5 पैकी 3 पूर्ण.';
}

// Path: landing.chats.doodle
class _Translations$landing$chats$doodle$mr extends Translations$landing$chats$doodle$en {
	_Translations$landing$chats$doodle$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get context => 'भौतिकशास्त्र · ओमचा नियम';
	@override String get stuck => 'मला Q4 समजत नाही.';
	@override String get slow => 'हळूहळू करूया. प्रश्नात कोणती दोन मूल्ये दिली आहेत?';
	@override String get values => 'R = 12 Ω आणि I = 0.5 A';
	@override String get formula => 'बरोबर, दोन्ही. आता सांग, कोणते सूत्र V, I आणि R ला जोडते?';
}

// Path: landing.desk.sheet
class _Translations$landing$desk$sheet$mr extends Translations$landing$desk$sheet$en {
	_Translations$landing$desk$sheet$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get student => 'दिया एस. · इयत्ता 10 B';
	@override String get test => 'घटक चाचणी · ओमचा नियम';
	@override String get q4 => 'प्र4. ';
	@override String question({required Object resistance, required Object current}) => 'एका तारेचा रोध ${resistance} आहे आणि त्यातून ${current} विद्युतधारा वाहते. व्होल्टेज काढा.';
}

// Path: landing.desk.progress
class _Translations$landing$desk$progress$mr extends Translations$landing$desk$progress$en {
	_Translations$landing$desk$progress$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आज 5 पैकी 2 पूर्ण';
	@override String get line => 'मग संध्याकाळ तुमची';
}

// Path: landing.desk.folio
class _Translations$landing$desk$folio$mr extends Translations$landing$desk$folio$en {
	_Translations$landing$desk$folio$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get line => 'मी 10 B साठी Q4 चे 3 प्रकार बनवले आहेत. ठेवू, बदलू की काढून टाकू?';
	@override List<String> get chips => [
		'सर्व ठेवा',
		'संपादित करा',
		'काढा',
	];
}

// Path: landing.desk.doodle
class _Translations$landing$desk$doodle$mr extends Translations$landing$desk$doodle$en {
	_Translations$landing$desk$doodle$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get withStudent => 'कबीरसोबत · Q4';
	@override String get line => 'विद्युतधारेसाठी तुला काय मिळाले? I = V / R वापरून बघ.';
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
	@override String get body => 'तुमच्या प्रश्नसंचातून प्रश्न निवडा किंवा Folio ला सांगा. प्रकारांमुळे प्रत्येक विद्यार्थी प्रामाणिक राहतो, अतिरिक्त कामाशिवाय.';
}

// Path: landing.how.steps.1
class _Translations$landing$how$steps$1$mr extends Translations$landing$how$steps$1$en {
	_Translations$landing$how$steps$1$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तपासा';
	@override String get body => 'विद्यार्थी कागदावर किंवा स्क्रीनवर जमा करतात. Folio गुण आणि अभिप्रायाचा मसुदा बनवतो; तुम्ही तपासून जाहीर करता.';
}

// Path: landing.how.steps.2
class _Translations$landing$how$steps$2$mr extends Translations$landing$how$steps$2$en {
	_Translations$landing$how$steps$2$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'वाढा';
	@override String get body => 'प्रत्येक विद्यार्थी जिथे अडला तिथून Doodle पुढे नेतो, आणि पुढच्या वर्गाआधी तुम्हाला कळते की कोणाला तुमची गरज आहे.';
}

// Path: landing.nav.sections
class _Translations$landing$nav$sections$mr extends Translations$landing$nav$sections$en {
	_Translations$landing$nav$sections$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get ais => 'Folio आणि Doodle';
	@override String get how => 'हे कसे काम करते';
	@override String get features => 'हे काय करते';
	@override String get students => 'विद्यार्थ्यांसाठी';
}

// Path: landing.studentDemo.reply
class _Translations$landing$studentDemo$reply$mr extends Translations$landing$studentDemo$reply$en {
	_Translations$landing$studentDemo$reply$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get right => 'हो. 0.5 × 12 = 6, म्हणजे व्होल्टेज 6 V आहे. छान केलेस.';
	@override String get close => 'जवळपास. तू 12 ला 0.5 ने भागलेस. त्याऐवजी गुणून बघ: V = I × R.';
	@override String get miss => 'अगदी बरोबर नाही. कोणते सूत्र V, I आणि R ला जोडते?';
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

// Path: shell.notifications.tabs
class _Translations$shell$notifications$tabs$mr extends Translations$shell$notifications$tabs$en {
	_Translations$shell$notifications$tabs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get all => 'सर्व';
	@override String get needsYou => 'तुमची गरज';
	@override String get toDo => 'करायचे';
	@override String get fromFolio => 'Folio कडून';
	@override String get fromDoodle => 'Doodle कडून';
}

// Path: shell.notifications.groups
class _Translations$shell$notifications$groups$mr extends Translations$shell$notifications$groups$en {
	_Translations$shell$notifications$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get yesterday => 'काल';
	@override String get earlier => 'आधी';
}

// Path: shell.notifications.actions
class _Translations$shell$notifications$actions$mr extends Translations$shell$notifications$actions$en {
	_Translations$shell$notifications$actions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get review => 'पाहा';
	@override String get reply => 'उत्तर द्या';
	@override String get start => 'सुरू करा';
	@override String get seeMarks => 'गुण पाहा';
	@override String get openWork => 'उघडा';
}

// Path: student.classes.classwork
class _Translations$student$classes$classwork$mr extends Translations$student$classes$classwork$en {
	_Translations$student$classes$classwork$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get emptyTitle => 'अजून वर्गकार्य नाही';
	@override String get emptyBody => 'या वर्गाचा गृहपाठ, चाचण्या आणि सराव इथे दिसतील.';
}

// Path: student.classes.counts
class _Translations$student$classes$counts$mr extends Translations$student$classes$counts$en {
	_Translations$student$classes$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण',
		other: '${n} गुण',
	);
}

// Path: student.classes.errors
class _Translations$student$classes$errors$mr extends Translations$student$classes$errors$en {
	_Translations$student$classes$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loadClasses => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get noClassForCode => 'या कोडचा कोणताही वर्ग सापडला नाही. शिक्षकांकडून कोड तपासून घ्या.';
	@override String get codeTooShort => 'कोडची सर्व 6 अक्षरे टाका.';
	@override String get offline => 'Tarklo शी संपर्क होऊ शकला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String join({required Object name}) => '${name} मध्ये सामील होता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String mute({required Object title}) => '${title} च्या सूचना बंद करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String unmute({required Object title}) => '${title} च्या सूचना सुरू करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String leave({required Object title}) => '${title} सोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get stream => 'वर्गाची स्ट्रीम लोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get materials => 'साहित्य लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get people => 'या वर्गात कोण आहे ते लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get comment => 'तुमची टिप्पणी पोस्ट करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String openFile({required Object name}) => '${name} उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get openLink => 'ही लिंक उघडता आली नाही. शिक्षकांना ती तपासायला सांगा.';
	@override String get timetable => 'वेळापत्रक लोड करता आले नाही.';
}

// Path: student.classes.format
class _Translations$student$classes$format$mr extends Translations$student$classes$format$en {
	_Translations$student$classes$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$classes$format$relDay$mr relDay = _Translations$student$classes$format$relDay$mr._(_root);
	@override late final _Translations$student$classes$format$due$mr due = _Translations$student$classes$format$due$mr._(_root);
}

// Path: student.classes.header
class _Translations$student$classes$header$mr extends Translations$student$classes$header$en {
	_Translations$student$classes$header$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String code({required Object code}) => 'कोड ${code}';
	@override String get muted => 'सूचना बंद';
	@override String get mute => 'या वर्गाच्या सूचना बंद करा';
	@override String get unmute => 'या वर्गाच्या सूचना सुरू करा';
	@override String get leave => 'वर्ग सोडा';
	@override String more({required Object title}) => '${title} साठी आणखी पर्याय';
	@override String get dismiss => 'बंद करा';
}

// Path: student.classes.join
class _Translations$student$classes$join$mr extends Translations$student$classes$join$en {
	_Translations$student$classes$join$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'वर्गात सामील व्हा';
	@override String get codeHint => 'शिक्षकांचा 6 अक्षरी कोड टाका.';
	@override String get find => 'वर्ग शोधा';
	@override String get finding => 'शोधत आहे…';
	@override String get found => 'वर्ग सापडला';
	@override String sees({required Object name, required Object teacher}) => 'तुम्हाला ${name} वर्गाचा गृहपाठ दिसेल, आणि ${teacher} तुमचे काम आणि तुम्ही पाठवलेल्या शंका पाहू शकतात.';
	@override String students({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${value} विद्यार्थी',
		other: '${value} विद्यार्थी',
	);
	@override String get join => 'सामील व्हा';
	@override String get joining => 'सामील होत आहे…';
	@override String get notMine => 'हा माझा नाही';
	@override String youAreIn({required Object name}) => 'तुम्ही ${name} मध्ये आहात';
	@override String get startHomework => 'गृहपाठ सुरू करा';
	@override String get another => 'दुसऱ्या वर्गात सामील व्हा';
	@override String open({required Object title}) => '${title} उघडा';
	@override String codeLetter({required Object n}) => 'कोडचे अक्षर ${n}';
}

// Path: student.classes.kinds
class _Translations$student$classes$kinds$mr extends Translations$student$classes$kinds$en {
	_Translations$student$classes$kinds$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
}

// Path: student.classes.leave
class _Translations$student$classes$leave$mr extends Translations$student$classes$leave$en {
	_Translations$student$classes$leave$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String title({required Object title}) => '${title} सोडायचा?';
	@override String body({required Object teacher}) => 'तुम्हाला त्याचा गृहपाठ आणि पोस्ट दिसणे बंद होईल. तुमचे जुने गुण ${teacher} यांच्याकडेच राहतील. तुम्ही कोडने पुन्हा सामील होऊ शकता.';
	@override String get confirm => 'वर्ग सोडा';
	@override String get yourTeacher => 'तुमचे शिक्षक';
}

// Path: student.classes.list
class _Translations$student$classes$list$mr extends Translations$student$classes$list$en {
	_Translations$student$classes$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String toDo({required Object n}) => '${n} करायचे';
	@override String get allDone => 'सर्व पूर्ण';
	@override String get muted => 'सूचना बंद';
}

// Path: student.classes.materials
class _Translations$student$classes$materials$mr extends Translations$student$classes$materials$en {
	_Translations$student$classes$materials$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get emptyTitle => 'अजून साहित्य नाही';
	@override String get emptyBody => 'तुमच्या शिक्षकांच्या नोंदी, व्हिडिओ आणि लिंक इथे दिसतील.';
	@override String get open => 'उघडा';
	@override String get opening => 'उघडत आहे…';
	@override String get askDoodle => 'याबद्दल Doodle ला विचारा';
	@override String doodleOff({required Object title}) => 'Doodle अजून जोडलेला नाही, त्यामुळे तो ${title} समजावून सांगू शकत नाही. शिक्षक तरीही मदत करू शकतात: त्यांना शंका विभागातून विचारा.';
	@override String get kindFile => 'फाइल';
	@override String get kindPdf => 'PDF';
	@override String get kindImage => 'इमेज';
	@override String get kindVideo => 'व्हिडिओ';
	@override String get kindLink => 'लिंक';
}

// Path: student.classes.page
class _Translations$student$classes$page$mr extends Translations$student$classes$page$en {
	_Translations$student$classes$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'वर्ग';
	@override String get subtitle => 'तुमचे वर्ग, तुमच्या शिक्षकांच्या पोस्ट आणि त्यांनी शेअर केलेले साहित्य.';
	@override String get loading => 'तुमचे वर्ग लोड होत आहेत…';
	@override String get noClassesTitle => 'तुम्ही अजून कोणत्याही वर्गात नाही';
	@override String get noClassesBody => '‘वर्गात सामील व्हा’ मध्ये शिक्षकांचा 6 अक्षरी कोड टाका. त्यांचा गृहपाठ आणि पोस्ट इथे दिसतील.';
	@override String get you => 'तुम्ही';
	@override String get youInitial => 'तु';
}

// Path: student.classes.people
class _Translations$student$classes$people$mr extends Translations$student$classes$people$en {
	_Translations$student$classes$people$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get emptyTitle => 'इथे अजून कोणीही नाही';
	@override String get emptyBody => 'तुमचे शिक्षक आणि वर्गमित्र इथे दिसतील.';
	@override String get teacher => 'शिक्षक';
	@override String get teachers => 'शिक्षक';
	@override String get classmates => 'वर्गमित्र';
	@override String get noClassmates => 'अजून वर्गमित्र नाहीत.';
	@override String get you => '(तुम्ही)';
	@override String get privacy => 'वर्गमित्रांना तुमचे फक्त पहिले नाव दिसते. तुमचे गुण आणि Doodle चॅट खाजगी आहेत.';
}

// Path: student.classes.status
class _Translations$student$classes$status$mr extends Translations$student$classes$status$en {
	_Translations$student$classes$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get todo => 'करायचे';
	@override String get started => 'सुरू केले';
	@override String startedOf({required Object total, required Object done}) => 'सुरू केले · ${total} पैकी ${done}';
	@override String get waiting => 'गुणांची प्रतीक्षा';
	@override String get handedLate => 'उशिरा जमा केले';
	@override String get missed => 'राहिले';
	@override String get marked => 'तपासले';
	@override String canHandIn({required Object date}) => 'तुम्ही हे ${date} पर्यंत अजूनही जमा करू शकता.';
	@override String get noDueDate => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज, ${time}';
	@override String tomorrowAt({required Object time}) => 'उद्या, ${time}';
}

// Path: student.classes.stream
class _Translations$student$classes$stream$mr extends Translations$student$classes$stream$en {
	_Translations$student$classes$stream$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get emptyTitle => 'अजून पोस्ट नाहीत';
	@override String get emptyBody => 'तुमच्या शिक्षकांच्या नोंदी आणि गृहपाठ इथे दिसतील.';
	@override String get pinned => 'पिन केलेले';
	@override String get posting => 'पोस्ट होत आहे…';
	@override String get addComment => 'वर्गासाठी टिप्पणी लिहा';
	@override String get post => 'पोस्ट करा';
	@override String get comingUp => 'येणारे काम';
	@override String get nothingDue => 'काहीही जमा करायचे नाही.';
	@override String get timetable => 'वेळापत्रक';
	@override String get noTimetable => 'या आठवड्यात वेळापत्रकात कोणताही वर्ग नाही.';
	@override String open({required Object label}) => '${label} उघडा';
}

// Path: student.classes.tabs
class _Translations$student$classes$tabs$mr extends Translations$student$classes$tabs$en {
	_Translations$student$classes$tabs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get stream => 'स्ट्रीम';
	@override String get classwork => 'वर्गकार्य';
	@override String get materials => 'साहित्य';
	@override String get people => 'लोक';
}

// Path: student.classes.toasts
class _Translations$student$classes$toasts$mr extends Translations$student$classes$toasts$en {
	_Translations$student$classes$toasts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String muted({required Object title}) => 'सूचना बंद केल्या: ${title}';
	@override String unmuted({required Object title}) => 'सूचना पुन्हा सुरू: ${title}';
	@override String left({required Object title}) => 'तुम्ही वर्ग सोडला: ${title}';
	@override String joined({required Object title}) => 'सामील झालात: ${title}';
	@override String get commentPosted => 'वर्गात टिप्पणी पोस्ट केली';
}

// Path: student.classes.waiting
class _Translations$student$classes$waiting$mr extends Translations$student$classes$waiting$en {
	_Translations$student$classes$waiting$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अजून काहीही प्रतीक्षेत नाही. नवीन गृहपाठ इथे दिसेल.';
	@override String noneTeacher({required Object teacher}) => 'अजून काहीही प्रतीक्षेत नाही. ${teacher} यांचा गृहपाठ इथे दिसेल.';
	@override String one({required Object title}) => '${title} तुमची वाट पाहत आहे.';
	@override String oneDue({required Object title, required Object due}) => '${title} तुमची वाट पाहत आहे, ${due}.';
	@override String more({required Object n}) => 'त्यानंतर आणखी ${n}.';
}

// Path: student.doodle.chats
class _Translations$student$doodle$chats$mr extends Translations$student$doodle$chats$en {
	_Translations$student$doodle$chats$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'अजून चॅट नाहीत. तुम्ही Doodle ला जे विचारता ते इथे दिसेल.';
	@override String get newChat => 'नवीन चॅट';
	@override late final _Translations$student$doodle$chats$groups$mr groups = _Translations$student$doodle$chats$groups$mr._(_root);
	@override String get untitledVoice => 'Doodle शी संभाषण';
	@override String get untitledChat => 'Doodle शी चॅट';
	@override String talkWhen({required Object when}) => 'संभाषण · ${when}';
}

// Path: student.doodle.composer
class _Translations$student$doodle$composer$mr extends Translations$student$doodle$composer$en {
	_Translations$student$doodle$composer$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get close => 'बंद करा';
	@override String get addPhoto => 'फोटो जोडा';
	@override String get hint => 'Doodle ला विचारा, कोणत्याही भाषेत';
	@override String get talk => 'बोला';
	@override String get footer => 'Doodle सूचना देतो, उत्तरे नाही. तुमच्या शिक्षकांकडे काहीही पाठवण्यापूर्वी तो तुम्हाला विचारतो.';
	@override String get sendTip => 'पाठवा (Enter)';
	@override String get send => 'पाठवा';
}

// Path: student.doodle.connection
class _Translations$student$doodle$connection$mr extends Translations$student$doodle$connection$en {
	_Translations$student$doodle$connection$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get reply => 'Doodle अजून जोडलेले नाही, त्यामुळे ते उत्तर देऊ शकत नाही. तुमचा संदेश इथे सेव्ह आहे. आत्ता अडला असाल, तर शंका या भागातून तुमच्या शिक्षकांना विचारा.';
	@override String get photo => 'Doodle जोडले गेले की तुमच्या कृतीचे फोटो वाचेल. आत्ता तुम्ही कुठे अडलात ते लिहा, किंवा शंका या भागातून तुमच्या शिक्षकांना विचारा.';
	@override String get voice => 'Doodle जोडले गेले की त्याच्याशी बोलता येईल. आत्ता तुमचा प्रश्न लिहा, किंवा शंका या भागातून तुमच्या शिक्षकांना विचारा.';
	@override String get sets => 'Doodle जोडले गेले की तुमचे गेलेले गुण पाहून सराव संच बनवू शकेल.';
	@override String get question => 'Doodle अजून जोडलेले नाही, त्यामुळे ते उत्तर देऊ शकत नाही. तुमचा संदेश सेव्ह आहे. तुम्ही त्याऐवजी तुमच्या शिक्षकांना विचारू शकता.';
	@override String get voicePane => 'Doodle चा आवाज अजून जोडलेला नाही, त्यामुळे तो ऐकू किंवा बोलू शकत नाही. तुमचे प्रश्न सेव्ह करण्यासाठी चॅट वापरा, किंवा तुमच्या शिक्षकांना विचारा.';
}

// Path: student.doodle.conversation
class _Translations$student$doodle$conversation$mr extends Translations$student$doodle$conversation$en {
	_Translations$student$doodle$conversation$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get opening => 'तुमचे चॅट उघडत आहे…';
	@override String get hints => 'सूचना, उत्तरे नाही';
	@override String get goToQuestion => 'प्रश्नाकडे जा';
	@override String get talkInstead => 'बोलून विचारा';
	@override String get helloTitle => 'आज आपण काय शिकतोय?';
	@override String helloTitleName({required Object name}) => '${name}, आज आपण काय शिकतोय?';
	@override String get helloSub => 'तुमच्या गृहपाठाबद्दल, एखाद्या धड्याबद्दल किंवा जे चुकले त्याबद्दल विचारा.';
	@override String get empty => 'या चॅटमध्ये अजून काही नाही. खाली Doodle ला विचारा.';
	@override String hint({required Object hint}) => 'सूचना ${hint}';
	@override String get thinking => 'Doodle विचार करत आहे';
}

// Path: student.doodle.errors
class _Translations$student$doodle$errors$mr extends Translations$student$doodle$errors$en {
	_Translations$student$doodle$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get chats => 'तुमचे चॅट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get thread => 'हे चॅट उघडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get chatMissing => 'हे चॅट आता इथे नाही.';
	@override String get send => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get context => 'तुमचे सराव संच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get question => 'हा प्रश्न लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get questionMissing => 'हा प्रश्न आता इथे नाही.';
	@override String get sendFailed => 'ते पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get doubt => 'ते तुमच्या शिक्षकांना पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get photo => 'फोटो जोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get writeQuestion => 'तुम्हाला काय विचारायचे आहे ते लिहा.';
}

// Path: student.doodle.escalation
class _Translations$student$doodle$escalation$mr extends Translations$student$doodle$escalation$en {
	_Translations$student$doodle$escalation$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get sent => 'तुमच्या शिक्षकांना पाठवले';
	@override String get canHelp => 'तुमचे शिक्षक यात मदत करू शकतात';
	@override String get sending => 'पाठवत आहे…';
	@override String get sendMine => 'माझ्या शिक्षकांना पाठवा';
	@override String get askDoubts => 'शंकांमध्ये विचारा';
	@override String get notNow => 'आत्ता नाही';
	@override String get failed => 'पाठवता आले नाही. पुन्हा प्रयत्न करा.';
	@override String get openDoubts => 'माझ्या शंका उघडा';
}

// Path: student.doodle.format
class _Translations$student$doodle$format$mr extends Translations$student$doodle$format$en {
	_Translations$student$doodle$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String get afterDoubt => 'तुमच्या शंकेनंतर';
	@override String get handedIn => 'जमा केले';
}

// Path: student.doodle.page
class _Translations$student$doodle$page$mr extends Translations$student$doodle$page$en {
	_Translations$student$doodle$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get chatsTitle => 'तुमचे चॅट';
	@override String get chatsSub => 'लिहून आणि बोलून केलेले, आणि प्रत्येकाचा निकाल';
	@override String get sideTitle => 'सराव आणि Doodle';
	@override String get sideSub => 'सराव संच, आजचा तुमचा वेळ आणि Doodle कसे काम करतो';
	@override String get sideButton => 'सराव संच आणि Doodle कसे काम करतो';
}

// Path: student.doodle.question
class _Translations$student$doodle$question$mr extends Translations$student$doodle$question$en {
	_Translations$student$doodle$question$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$doodle$question$chat$mr chat = _Translations$student$doodle$question$chat$mr._(_root);
	@override late final _Translations$student$doodle$question$handoff$mr handoff = _Translations$student$doodle$question$handoff$mr._(_root);
	@override late final _Translations$student$doodle$question$note$mr note = _Translations$student$doodle$question$note$mr._(_root);
	@override late final _Translations$student$doodle$question$page$mr page = _Translations$student$doodle$question$page$mr._(_root);
	@override late final _Translations$student$doodle$question$side$mr side = _Translations$student$doodle$question$side$mr._(_root);
	@override late final _Translations$student$doodle$question$voice$mr voice = _Translations$student$doodle$question$voice$mr._(_root);
}

// Path: student.doodle.side
class _Translations$student$doodle$side$mr extends Translations$student$doodle$side$en {
	_Translations$student$doodle$side$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get setsTitle => 'सराव संच';
	@override String get setsSub => 'तुमच्या शिक्षकांकडून, तुमच्यासाठी पाठवलेले.';
	@override String get setsEmpty => 'सध्या तुमच्या शिक्षकांकडून कोणतेही सराव संच नाहीत.';
	@override String get today => 'आज';
	@override String get notTracked => 'अजून मोजले जात नाही';
	@override String get todayHelp => 'Doodle जोडले गेले की तुमच्या शाळेच्या रोजच्या मर्यादेच्या तुलनेत Doodle सोबतचे तुमचे मिनिटे इथे दिसतील.';
	@override String get how => 'Doodle कसे काम करतो';
	@override List<String> get rules => [
		'गृहपाठात Doodle सूचना देतो आणि प्रश्न विचारतो. तो उत्तरे देत नाही.',
		'चाचणीत शिक्षकांनी सांगितले तर Doodle बंद असतो.',
		'सूचना पुरेशा नसतील तर Doodle तुमची शंका तुमच्या शिक्षकांकडे पाठवण्याची तयारी दाखवतो. तुमच्या होकाराशिवाय काहीही जात नाही.',
		'तुमचे चॅट खाजगी आहेत. शिक्षक ते तेव्हाच पाहतात जेव्हा तुम्ही एखाद्या शंकेसोबत ते शेअर करता.',
	];
	@override String from({required Object teacher}) => '${teacher} यांच्याकडून';
	@override String get fromYours => 'तुमच्या शिक्षकांकडून';
	@override String get resume => 'सुरू ठेवा';
	@override String get start => 'सुरू करा';
}

// Path: student.doodle.suggestions
class _Translations$student$doodle$suggestions$mr extends Translations$student$doodle$suggestions$en {
	_Translations$student$doodle$suggestions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String lostTitle({required Object title}) => '${title} मध्ये जे गुण गेले ते पाहूया';
	@override String lostDetail({required Object total, required Object score}) => 'तुम्हाला ${total} पैकी ${score} मिळाले';
	@override String lostPrompt({required Object title}) => '${title} मध्ये जे गुण गेले ते समजायला मला मदत करा.';
	@override String reviseTitle({required Object title}) => '${title} ची उजळणी करा';
	@override String revisePrompt({required Object title}) => '${title} ची उजळणी करायला मला मदत करा.';
	@override String finishTitle({required Object title}) => '${title} पूर्ण करायला मदत करा';
	@override String startTitle({required Object title}) => '${title} सुरू करायला मदत करा';
	@override String finishPrompt({required Object title}) => '${title} पूर्ण करायला मला मदत करा. मला सूचना द्या, उत्तर नको.';
	@override String startPrompt({required Object title}) => '${title} सुरू करायला मला मदत करा. मला सूचना द्या, उत्तर नको.';
	@override String get explainTitle => 'वर्गातले काहीतरी समजावून सांगा';
	@override String get explainDetail => 'कोणताही धडा, तुमच्या भाषेत';
	@override String get explainPrompt => 'वर्गातले हे सोप्या शब्दांत समजावून सांगाल का: ';
}

// Path: student.doubts.actions
class _Translations$student$doubts$actions$mr extends Translations$student$doubts$actions$en {
	_Translations$student$doubts$actions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get thanks => 'धन्यवाद, समजले';
	@override String get saving => 'सेव्ह होत आहे…';
	@override String get stillConfused => 'अजूनही गोंधळ आहे';
	@override String get tryAgain => 'Doodle सोबत पुन्हा करून पहा';
	@override String addDetail({required Object teacher}) => '${teacher} यांच्यासाठी आणखी तपशील जोडा';
	@override String get addDetailYours => 'तुमच्या शिक्षकांसाठी आणखी तपशील जोडा';
	@override String reply({required Object teacher}) => '${teacher} यांना उत्तर द्या';
	@override String get replyYours => 'तुमच्या शिक्षकांना उत्तर द्या';
	@override String get send => 'पाठवा';
	@override String get sending => 'पाठवत आहे…';
	@override String get withdraw => 'मला समजले, ही शंका मागे घ्या';
	@override String get withdrawing => 'मागे घेत आहे…';
	@override String get stillConfusedStart => 'मला अजूनही समजत नाही की ';
}

// Path: student.doubts.errors
class _Translations$student$doubts$errors$mr extends Translations$student$doubts$errors$en {
	_Translations$student$doubts$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमच्या शंका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get open => 'ही शंका उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get missing => 'ही शंका आता इथे नाही.';
	@override String get solve => 'सुटले म्हणून खूण करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get withdraw => 'शंका मागे घेता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get reply => 'तुमचे उत्तर पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: student.doubts.list
class _Translations$student$doubts$list$mr extends Translations$student$doubts$list$en {
	_Translations$student$doubts$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get openTab => 'खुले';
	@override String get solvedTab => 'सुटलेले';
	@override String get loading => 'तुमच्या शंका लोड होत आहेत…';
	@override String get openTitle => 'काहीही खुले नाही';
	@override String get openBody => 'Doodle ने एखादी शंका तुमच्या शिक्षकांकडे पाठवली की ती त्यांच्या उत्तरासह इथे दिसते.';
	@override String get solvedTitle => 'अजून काही सुटलेले नाही';
	@override String get solvedBody => 'तुम्ही सुटले म्हणून खूण केलेल्या शंका इथे येतील.';
	@override String get foot => 'आधी Doodle ला विचारा. सूचना पुरेशा नसतील तर Doodle तुमची शंका पुढे पाठवण्याची तयारी दाखवतो, तुम्ही कुठे अडलात त्यासह. ती फक्त त्या शिक्षकांनाच दिसते.';
}

// Path: student.doubts.notes
class _Translations$student$doubts$notes$mr extends Translations$student$doubts$notes$en {
	_Translations$student$doubts$notes$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String waiting({required Object teacher}) => '${teacher} यांच्या उत्तराची वाट पाहत आहोत. उत्तर आले की तुम्हाला सूचना मिळेल.';
	@override String get waitingYours => 'तुमच्या शिक्षकांच्या उत्तराची वाट पाहत आहोत. उत्तर आले की तुम्हाला सूचना मिळेल.';
	@override String sent({required Object teacher}) => '${teacher} यांना पाठवले. उत्तर आले की तुम्हाला सूचना मिळेल.';
	@override String get sentYours => 'तुमच्या शिक्षकांना पाठवले. उत्तर आले की तुम्हाला सूचना मिळेल.';
	@override String inClass({required Object teacher}) => '${teacher} हे वर्गात समजावून सांगतील.';
	@override String get inClassYours => 'तुमचे शिक्षक हे वर्गात समजावून सांगतील.';
}

// Path: student.doubts.page
class _Translations$student$doubts$page$mr extends Translations$student$doubts$page$en {
	_Translations$student$doubts$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझ्या शंका';
	@override String get subtitle => 'Doodle ने तुमच्या शिक्षकांना पाठवलेल्या शंका आणि त्यांची उत्तरे.';
	@override String get askDoodle => 'आधी Doodle ला विचारा';
}

// Path: student.doubts.status
class _Translations$student$doubts$status$mr extends Translations$student$doubts$status$en {
	_Translations$student$doubts$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get waiting => 'प्रतीक्षेत';
	@override String get answered => 'उत्तर मिळाले';
	@override String get inClass => 'वर्गात';
	@override String get solved => 'सुटले';
	@override String get withdrawn => 'मागे घेतले';
}

// Path: student.doubts.thread
class _Translations$student$doubts$thread$mr extends Translations$student$doubts$thread$en {
	_Translations$student$doubts$thread$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get you => 'तुम्ही';
	@override String get me => 'मी';
	@override String get yourTeacher => 'तुमचे शिक्षक';
	@override String get theQuestion => 'प्रश्न';
	@override String get opening => 'शंका उघडत आहे…';
	@override String get noneTitle => 'कोणतीही शंका उघडलेली नाही';
	@override String get noneBody => 'कुठे अडलात का? आधी Doodle ला विचारा. सूचना पुरेशा नसतील तर Doodle ती शंका तुमच्या शिक्षकांकडे पाठवू शकतो.';
	@override String get nonePick => 'उत्तरे पाहण्यासाठी यादीतून एक निवडा.';
	@override String get openChat => 'Doodle सोबतचे तुमचे चॅट उघडा';
	@override String get sending => 'पाठवत आहे…';
	@override String doodleAdded({required Object teacher}) => ' ने ${teacher} यांच्यासाठी जोडले';
	@override String get doodleAddedYours => ' ने तुमच्या शिक्षकांसाठी जोडले';
}

// Path: student.doubts.toasts
class _Translations$student$doubts$toasts$mr extends Translations$student$doubts$toasts$en {
	_Translations$student$doubts$toasts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String sent({required Object teacher}) => '${teacher} यांना पाठवले';
	@override String get sentYours => 'तुमच्या शिक्षकांना पाठवले';
	@override String get solved => 'सुटले म्हणून खूण केली';
	@override String get withdrawn => 'शंका मागे घेतली';
}

// Path: student.doubts.where
class _Translations$student$doubts$where$mr extends Translations$student$doubts$where$en {
	_Translations$student$doubts$where$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get aboutMark => 'एका गुणाबद्दल';
	@override String aboutMarkOf({required Object base}) => '${base} · गुणाबद्दल';
	@override String get moreTime => 'आणखी वेळ मागितला';
	@override String moreTimeFor({required Object title}) => '${title} साठी आणखी वेळ';
	@override String get fromDoodle => 'Doodle सोबतच्या चॅटमधून';
	@override String get notHomework => 'गृहपाठातून नाही';
	@override String todayAt({required Object time}) => 'आज, ${time}';
	@override String get yesterday => 'काल';
}

// Path: student.homework.counts
class _Translations$student$homework$counts$mr extends Translations$student$homework$counts$en {
	_Translations$student$homework$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण',
		other: '${n} गुण',
	);
	@override String things({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} काम',
		other: '${n} कामे',
	);
	@override String aboutMinutes({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String aboutHours({required Object h}) => 'सुमारे ${h} तास';
	@override String aboutHoursMinutes({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे';
}

// Path: student.homework.detail
class _Translations$student$homework$detail$mr extends Translations$student$homework$detail$en {
	_Translations$student$homework$detail$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$homework$detail$actions$mr actions = _Translations$student$homework$detail$actions$mr._(_root);
	@override late final _Translations$student$homework$detail$ask$mr ask = _Translations$student$homework$detail$ask$mr._(_root);
	@override late final _Translations$student$homework$detail$facts$mr facts = _Translations$student$homework$detail$facts$mr._(_root);
	@override late final _Translations$student$homework$detail$notes$mr notes = _Translations$student$homework$detail$notes$mr._(_root);
}

// Path: student.homework.empty
class _Translations$student$homework$empty$mr extends Translations$student$homework$empty$en {
	_Translations$student$homework$empty$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get todoTitle => 'सध्या करण्यासारखे काही नाही.';
	@override String get todoBody => 'तुमच्या शिक्षकांचा नवीन गृहपाठ इथे दिसेल.';
	@override String get doneTitle => 'अजून काहीही जमा केलेले नाही.';
	@override String get doneBody => 'तुम्ही जमा केलेले काम इथे दिसेल, आणि गुण जाहीर झाले की गुणही.';
	@override String get missedTitle => 'काहीही राहिलेले नाही.';
	@override String get missedBody => 'जे जमा करायचे होते ते सर्व जमा झाले आहे.';
}

// Path: student.homework.errors
class _Translations$student$homework$errors$mr extends Translations$student$homework$errors$en {
	_Translations$student$homework$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमचा गृहपाठ लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get ask => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get writeFirst => 'आधी एक छोटा संदेश लिहा.';
	@override String get instructions => 'शिक्षकांच्या सूचना लोड करता आल्या नाहीत.';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
}

// Path: student.homework.groups
class _Translations$student$homework$groups$mr extends Translations$student$homework$groups$en {
	_Translations$student$homework$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get thisWeek => 'या आठवड्यात';
	@override String get later => 'नंतर';
}

// Path: student.homework.kinds
class _Translations$student$homework$kinds$mr extends Translations$student$homework$kinds$en {
	_Translations$student$homework$kinds$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
}

// Path: student.homework.page
class _Translations$student$homework$page$mr extends Translations$student$homework$page$en {
	_Translations$student$homework$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचा गृहपाठ लोड होत आहे…';
	@override String get title => 'गृहपाठ';
	@override String get subtitle => 'तुमच्या शिक्षकांनी दिलेले सर्व काम, जमा करण्याच्या तारखेनुसार.';
}

// Path: student.homework.row
class _Translations$student$homework$row$mr extends Translations$student$homework$row$en {
	_Translations$student$homework$row$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get due => 'अंतिम तारीख';
	@override String get wasDue => 'अंतिम तारीख होती';
	@override String get noDueDate => 'अंतिम तारीख नाही';
}

// Path: student.homework.status
class _Translations$student$homework$status$mr extends Translations$student$homework$status$en {
	_Translations$student$homework$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String started({required Object total, required Object done}) => '${total} पैकी ${done} पूर्ण';
	@override String get notStarted => 'सुरू झाले नाही';
	@override String get marked => 'तपासले';
	@override String get waiting => 'गुणांची प्रतीक्षा';
	@override String get missed => 'राहिले';
}

// Path: student.homework.tabs
class _Translations$student$homework$tabs$mr extends Translations$student$homework$tabs$en {
	_Translations$student$homework$tabs$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get todo => 'करायचे';
	@override String get done => 'पूर्ण';
	@override String get missed => 'राहिलेले';
	@override String get allClasses => 'सर्व वर्ग';
}

// Path: student.homework.week
class _Translations$student$homework$week$mr extends Translations$student$homework$week$en {
	_Translations$student$homework$week$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String todayTag({required Object day}) => '${day} · आज';
	@override String get nothingDue => 'काही जमा करायचे नाही';
	@override late final _Translations$student$homework$week$label$mr label = _Translations$student$homework$week$label$mr._(_root);
}

// Path: student.profile.account
class _Translations$student$profile$account$mr extends Translations$student$profile$account$en {
	_Translations$student$profile$account$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाते';
	@override String get thisDevice => 'या डिव्हाइसवर साइन इन';
	@override String get deviceHelp => 'साइन इन केलेल्या डिव्हाइसची यादी अजून उपलब्ध नाही.';
	@override String deviceHelpEmail({required Object email}) => '${email}. साइन इन केलेल्या डिव्हाइसची यादी अजून उपलब्ध नाही.';
	@override String get signOut => 'साइन आउट';
	@override String get download => 'माझा डेटा डाउनलोड करा';
	@override String get downloadHelp => 'तुमचे प्रोफाइल, सेटिंग्ज, वर्ग, उत्तरे, शंका आणि Doodle चॅट, एका JSON फाइलमध्ये.';
	@override String savedTo({required Object where}) => '${where} मध्ये सेव्ह केले.';
	@override String get preparing => 'तयार होत आहे…';
	@override String get downloaded => 'डाउनलोड झाले';
	@override String get downloads => 'डाउनलोड';
}

// Path: student.profile.details
class _Translations$student$profile$details$mr extends Translations$student$profile$details$en {
	_Translations$student$profile$details$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get yourName => 'तुमचे नाव';
	@override String signedInAs({required Object email}) => '${email} ने साइन इन';
	@override String get firstName => 'पहिले नाव';
	@override String get lastName => 'आडनाव';
	@override String get lastNameHelp => 'तुमचे शिक्षक तुमचे पहिले नाव आणि आडनाव पाहतात.';
	@override String get classmateName => 'वर्गमित्रांना दिसणारे नाव';
	@override String get phone => 'फोन';
	@override String get board => 'बोर्ड';
	@override String get stateBoard => 'राज्य मंडळ';
}

// Path: student.profile.errors
class _Translations$student$profile$errors$mr extends Translations$student$profile$errors$en {
	_Translations$student$profile$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमच्या सेटिंग्ज लोड होऊ शकल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get save => 'ते सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get guardians => 'तुमचे कुटुंबीय लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get add => 'त्यांना जोडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get remove => 'त्यांना काढता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get export => 'तुमचा डेटा डाउनलोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: student.profile.family
class _Translations$student$profile$family$mr extends Translations$student$profile$family$en {
	_Translations$student$profile$family$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$profile$family$code$mr code = _Translations$student$profile$family$code$mr._(_root);
	@override late final _Translations$student$profile$family$form$mr form = _Translations$student$profile$family$form$mr._(_root);
	@override late final _Translations$student$profile$family$list$mr list = _Translations$student$profile$family$list$mr._(_root);
	@override late final _Translations$student$profile$family$removal$mr removal = _Translations$student$profile$family$removal$mr._(_root);
}

// Path: student.profile.language
class _Translations$student$profile$language$mr extends Translations$student$profile$language$en {
	_Translations$student$profile$language$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'भाषा आणि आवाज';
	@override String get sub => 'Doodle ज्या भाषेत उत्तर देतो ती भाषा. तुम्ही कोणतीही भाषा बोलला तरी Doodle समजतो.';
	@override String get speed => 'Doodle च्या बोलण्याचा वेग';
	@override String get englishLines => 'Doodle च्या उत्तरांखाली इंग्रजी दाखवा';
	@override String get englishHelp => 'विषयातील शब्द इंग्रजीत असतात तेव्हा मदत होते';
	@override late final _Translations$student$profile$language$speeds$mr speeds = _Translations$student$profile$language$speeds$mr._(_root);
}

// Path: student.profile.notify
class _Translations$student$profile$notify$mr extends Translations$student$profile$notify$en {
	_Translations$student$profile$notify$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'सूचना';
	@override String get newHomework => 'नवीन गृहपाठ';
	@override String get newHomeworkHelp => 'शिक्षकांनी काही दिले की';
	@override String get dueTomorrow => 'उद्या जमा करायचे आहे';
	@override String get dueTomorrowHelp => 'आदल्या दिवशी आठवण';
	@override String get marks => 'गुण आणि अभिप्राय';
	@override String get marksHelp => 'तपासलेले काम परत आले की';
	@override String get doubtReplies => 'माझ्या शंकांची उत्तरे';
	@override String get doubtRepliesHelp => 'तुमच्या शिक्षकांकडून';
	@override String get quiet => 'शांत वेळ';
	@override String get quietHelp => 'या वेळांदरम्यान कोणत्याही सूचना येणार नाहीत.';
	@override String get from => 'सुरू';
	@override String get to => 'संपते';
	@override String get quietFrom => 'शांत वेळ सुरू';
	@override String get quietUntil => 'शांत वेळ संपते';
}

// Path: student.profile.page
class _Translations$student$profile$page$mr extends Translations$student$profile$page$en {
	_Translations$student$profile$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल आणि सेटिंग्ज';
	@override String get sub => 'तुमचे तपशील, तुमची भाषा आणि कोण काय पाहतो.';
	@override String get loading => 'तुमच्या सेटिंग्ज लोड होत आहेत…';
	@override String get navLabel => 'सेटिंग्जचे भाग';
}

// Path: student.profile.privacy
class _Translations$student$profile$privacy$mr extends Translations$student$profile$privacy$en {
	_Translations$student$profile$privacy$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कोण काय पाहतो';
	@override String get teacherChats => 'शिक्षक माझे Doodle चॅट वाचू शकतात';
	@override String get teacherChatsOn => 'तुमचे शिक्षक Doodle सोबतचे तुमचे चॅट उघडू शकतात.';
	@override String get teacherChatsOff => 'बंद: ते Doodle सोबत घालवलेला वेळ पाहतात, चॅट नाही.';
	@override String get classmateFull => 'वर्गमित्र माझे पूर्ण नाव पाहतात';
	@override String seeName({required Object name}) => 'त्यांना ${name} दिसते.';
	@override String get seeFull => 'त्यांना तुमचे पूर्ण नाव दिसते.';
	@override String offName({required Object name}) => 'बंद: त्यांना ${name} दिसते.';
	@override String get offChosen => 'बंद: तुम्ही निवडलेले नाव त्यांना दिसते.';
}

// Path: student.profile.sections
class _Translations$student$profile$sections$mr extends Translations$student$profile$sections$en {
	_Translations$student$profile$sections$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get profile => 'प्रोफाइल';
	@override String get language => 'भाषा आणि आवाज';
	@override String get notify => 'सूचना';
	@override String get family => 'कुटुंब';
	@override String get privacy => 'कोण काय पाहतो';
	@override String get account => 'खाते';
}

// Path: student.profile.sees
class _Translations$student$profile$sees$mr extends Translations$student$profile$sees$en {
	_Translations$student$profile$sees$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get teachers => 'तुमचे शिक्षक पाहतात';
	@override String get answers => 'तुमची उत्तरे, गुण आणि सोडवण्याची पद्धत';
	@override String get doubts => 'तुम्ही त्यांना पाठवलेल्या शंका';
	@override String get chats => 'तुमचे Doodle चॅट';
	@override String get time => 'Doodle सोबत घालवलेला वेळ, चॅट नाही';
	@override String get attendance => 'उपस्थिती';
	@override String get you => 'फक्त तुम्ही पाहता';
	@override String get yourChats => 'तुमचे Doodle चॅट, एखाद्या शंकेसोबत शेअर केले नाही तर';
	@override String get yourData => 'तुमच्या सेटिंग्ज आणि तुम्ही डाउनलोड केलेला डेटा';
	@override String get classmates => 'वर्गमित्र पाहतात';
	@override String get fullName => 'वर्गाच्या याद्या आणि टिप्पण्यांमध्ये तुमचे पूर्ण नाव';
	@override String get chosenName => 'वर्गाच्या याद्या आणि टिप्पण्यांमध्ये तुम्ही निवडलेले नाव';
}

// Path: student.profile.shared
class _Translations$student$profile$shared$mr extends Translations$student$profile$shared$en {
	_Translations$student$profile$shared$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get saving => 'सेव्ह होत आहे…';
	@override String get saved => 'सेव्ह झाले';
	@override String get choose => 'निवडा';
	@override String get notSet => 'ठरवलेले नाही';
	@override String selectLabel({required Object label, required Object value}) => '${label}: ${value}';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
}

// Path: student.profile.validation
class _Translations$student$profile$validation$mr extends Translations$student$profile$validation$en {
	_Translations$student$profile$validation$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get firstNameRequired => 'तुमचे पहिले नाव टाका. तुमचे शिक्षक ते तुमच्या कामावर पाहतात.';
	@override String tooLong({required Object max}) => '${max} अक्षरांपेक्षा कमी ठेवा.';
	@override String get classmateRequired => 'वर्गमित्रांना दिसणारे नाव टाका, जसे की तुमचे पहिले नाव.';
	@override String get phoneChars => 'फक्त अंक टाका; हवे तर + आणि देश कोडही.';
	@override String get phoneShort => 'हा क्रमांक खूप लहान वाटतो. तपासून पुन्हा प्रयत्न करा.';
	@override String get phoneLong => 'हा क्रमांक खूप मोठा वाटतो. तपासून पुन्हा प्रयत्न करा.';
}

// Path: student.progress.activity
class _Translations$student$progress$activity$mr extends Translations$student$progress$activity$en {
	_Translations$student$progress$activity$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गेले 8 आठवडे';
	@override String get sub => 'गृहपाठ आणि उत्तरे';
	@override String get none => 'गेल्या 8 आठवड्यांत कोणतीही हालचाल नाही.';
	@override String some({required Object days, required Object total}) => 'गेल्या 56 दिवसांपैकी ${days} दिवस सक्रिय, एकूण ${total} कामे पूर्ण.';
	@override String get less => 'कमी';
	@override String get more => 'जास्त';
	@override List<String> get weekdays => [
		'सो',
		'',
		'बु',
		'',
		'शु',
		'',
		'',
	];
	@override String get nothing => 'त्या दिवशी काही नाही';
	@override String things({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} काम पूर्ण',
		other: '${n} कामे पूर्ण',
	);
}

// Path: student.progress.chapters
class _Translations$student$progress$chapters$mr extends Translations$student$progress$chapters$en {
	_Translations$student$progress$chapters$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'धडे';
	@override String get sub => 'आधी ते, ज्यांच्यात अजून सराव हवा';
	@override String get empty => 'तुमचे काही काम तपासले गेले की धडे इथे दिसतील.';
	@override String get practise => 'Doodle सोबत सराव करा';
	@override String notConnected({required Object chapter}) => 'Doodle अजून जोडलेले नाही, त्यामुळे ते ${chapter} वर सराव संच बनवू शकत नाही. तुमचे शिक्षक तरीही मदत करू शकतात: शंका या भागातून त्यांना विचारा.';
}

// Path: student.progress.errors
class _Translations$student$progress$errors$mr extends Translations$student$progress$errors$en {
	_Translations$student$progress$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमची प्रगती लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get goal => 'तुमचे ध्येय सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get family => 'ते सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: student.progress.family
class _Translations$student$progress$family$mr extends Translations$student$progress$family$en {
	_Translations$student$progress$family$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कुटुंबासोबत शेअर करा';
	@override String get loadError => 'तुमच्या शेअरिंग सेटिंग्ज लोड होऊ शकल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get weekly => 'साप्ताहिक सारांश';
	@override String get help => 'तुमचे गुण आणि जमा केलेले काम, आठवड्यातून एकदा. तुमचे Doodle चॅट कधीच नाहीत.';
	@override String helpWho({required Object who}) => '${who} तुमचे Doodle चॅट कधीच नाहीत.';
	@override String get none => 'अजून कोणालाही जोडलेले नाही.';
	@override String waiting({required Object names}) => '${names} यांनी त्यांचा कोड टाकण्याची वाट पाहत आहोत.';
	@override String goesTo({required Object names}) => '${names} यांना जाते.';
	@override String get link => 'प्रोफाइलमध्ये कुटुंबीय जोडा किंवा काढा';
}

// Path: student.progress.goal
class _Translations$student$progress$goal$mr extends Translations$student$progress$goal$en {
	_Translations$student$progress$goal$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझे ध्येय';
	@override String get loadError => 'तुमचे ध्येय लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get remove => 'काढा';
	@override String get pick => 'तुमच्या स्वतःच्या गुणांनुसार गाठण्यासाठी एक सरासरी निवडा.';
	@override String get set => 'ध्येय ठरवा';
	@override String get aiming => 'मला गाठायची सरासरी';
	@override String get lower => 'ध्येय 5 ने कमी करा';
	@override String get raise => 'ध्येय 5 ने वाढवा';
	@override String current({required Object value}) => 'ध्येय ${value}%';
	@override String get marksLater => 'काही काम तपासले की तुमचे गुण त्याच्या तुलनेत दिसतील.';
	@override String reached({required Object at}) => 'तुम्ही ${at}% वर आहात. हे तुमच्या ध्येयाइतके किंवा त्याहून जास्त आहे.';
	@override String reachedIn({required Object subject, required Object at}) => 'तुम्ही ${subject} मध्ये ${at}% वर आहात. हे तुमच्या ध्येयाइतके किंवा त्याहून जास्त आहे.';
	@override String toGo({required num n, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुम्ही ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.',
		other: 'तुम्ही ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.',
	);
	@override String toGoIn({required num n, required Object subject, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुम्ही ${subject} मध्ये ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.',
		other: 'तुम्ही ${subject} मध्ये ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.',
	);
}

// Path: student.progress.lost
class _Translations$student$progress$lost$mr extends Translations$student$progress$lost$en {
	_Translations$student$progress$lost$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझे गुण कुठे जातात';
	@override String get empty => 'तुमच्या तपासलेल्या कामात आतापर्यंत काहीही गेलेले नाही.';
	@override String get points => 'जे मुद्दे अनेकदा राहून जातात';
	@override String get source => 'या सत्रातील तुमच्या शिक्षकांच्या गुणदान मुद्द्यांवरून.';
	@override String label({required Object type, required Object share, required Object possible, required Object lost}) => '${type}: तुमचे गेलेले ${share}% गुण, ${possible} पैकी ${lost}';
	@override String tip({required Object possible, required Object lost}) => '${possible} पैकी ${lost} गुण गेले';
	@override String times({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'एकदा',
		other: '${n} वेळा',
	);
	@override late final _Translations$student$progress$lost$types$mr types = _Translations$student$progress$lost$types$mr._(_root);
}

// Path: student.progress.marks
class _Translations$student$progress$marks$mr extends Translations$student$progress$marks$en {
	_Translations$student$progress$marks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझे गुण';
	@override String last({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'तुमचे मागील काम',
		other: 'मागील ${n} कामे',
	);
	@override String get empty => 'अजून तपासलेले काम नाही. शिक्षकांनी गुण जाहीर केले की ते इथे दिसतील.';
	@override String get tipFallback => 'तपासलेले काम';
	@override String summary({required num n, required Object parts}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'माझे मागील काम, गुणांसह: ${parts}.',
		other: 'माझी मागील ${n} कामे, सर्वात जुने आधी: ${parts}.',
	);
	@override String summaryAverage({required Object pct}) => ' तुमची सरासरी ${pct} आहे.';
	@override String myAverage({required Object pct}) => 'माझी सरासरी ${pct}';
}

// Path: student.progress.numbers
class _Translations$student$progress$numbers$mr extends Translations$student$progress$numbers$en {
	_Translations$student$progress$numbers$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get average => 'माझी सरासरी';
	@override String subjectAverage({required Object subject}) => '${subject} मधील सरासरी';
	@override String get onTime => 'वेळेवर जमा केले';
	@override String get notTracked => 'अजून मोजले जात नाही';
	@override String get withDoodle => 'या आठवड्यात Doodle सोबत';
	@override String withDoodleOn({required Object subject}) => '${subject} वर Doodle सोबत';
	@override String get connectedNote => 'Doodle जोडले गेले की दिसेल';
	@override String get inARow => 'सलग';
	@override String get changeSame => 'मागील 3 महिन्यांसारखेच';
	@override String changeUp({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'मागील 3 महिन्यांपेक्षा ${n} गुण जास्त',
		other: 'मागील 3 महिन्यांपेक्षा ${n} गुण जास्त',
	);
	@override String changeDown({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'मागील 3 महिन्यांपेक्षा ${n} गुण कमी',
		other: 'मागील 3 महिन्यांपेक्षा ${n} गुण कमी',
	);
	@override String days({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} दिवस',
		other: '${n} दिवस',
	);
	@override String get onTimeNone => 'अजून काहीही जमा करायचे नाही';
	@override String onTimeMissed({required Object n}) => '${n} राहिले';
	@override String get onTimeAll => 'आतापर्यंत सगळे';
	@override String onTimeLate({required Object n}) => '${n} उशिरा जमा झाले';
	@override String get streakNone => 'सुरू करण्यासाठी काम जमा करा किंवा एखादे उत्तर सेव्ह करा';
	@override String get streakToday => 'आजपासून सुरू करा';
	@override String get streakBest => 'आतापर्यंतचा तुमचा सर्वोत्तम';
	@override String streakBestDays({required Object days}) => 'सर्वोत्तम: ${days}';
}

// Path: student.progress.page
class _Translations$student$progress$page$mr extends Translations$student$progress$page$en {
	_Translations$student$progress$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझी प्रगती';
	@override String get sub => 'तुम्ही स्वतःच्या तुलनेत कसे करत आहात. हे फक्त तुम्ही, तुमचे शिक्षक आणि तुम्ही निवडलेले कुटुंबीय पाहतात.';
	@override String get loading => 'तुमची प्रगती लोड होत आहे…';
	@override String get emptyTitle => 'अजून दाखवण्यासारखे काही नाही';
	@override String get emptyBody => 'एखाद्या वर्गात सामील व्हा आणि थोडे काम जमा करा. तुमची प्रगती इथे तुमच्या स्वतःच्या मागील कामाशी तुलना करून दिसेल.';
	@override String get join => 'वर्गात सामील व्हा';
	@override String get allSubjects => 'सर्व विषय';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
}

// Path: student.progress.save
class _Translations$student$progress$save$mr extends Translations$student$progress$save$en {
	_Translations$student$progress$save$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get saving => 'सेव्ह होत आहे…';
	@override String get saved => 'सेव्ह झाले';
	@override String get failed => 'ते सेव्ह होऊ शकले नाही. पुन्हा प्रयत्न करा.';
}

// Path: student.today.counts
class _Translations$student$today$counts$mr extends Translations$student$today$counts$en {
	_Translations$student$today$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String done({required Object total, required Object done}) => '${total} पैकी ${done} पूर्ण';
}

// Path: student.today.doodle
class _Translations$student$today$doodle$mr extends Translations$student$today$doodle$en {
	_Translations$student$today$doodle$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'अडला आहात? Doodle ला विचारा.';
	@override String get body => 'हिंदी, हिंग्लिश, तमिळ किंवा इंग्रजीत लिहा किंवा बोला. Doodle सूचना देतो, उत्तरे नाही.';
	@override String get talk => 'Doodle शी बोला';
	@override String get type => 'त्याऐवजी लिहा';
}

// Path: student.today.doubts
class _Translations$student$today$doubts$mr extends Translations$student$today$doubts$en {
	_Translations$student$today$doubts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'माझ्या शंका';
	@override String get all => 'सर्व';
	@override String answered({required Object n}) => '${n} ची उत्तरे मिळाली';
	@override String open({required Object n}) => '${n} खुले';
	@override String get empty => 'अजून शंका नाहीत. अडलात तर Doodle ला किंवा तुमच्या शिक्षकांना विचारा.';
	@override String openDoubt({required Object text}) => 'शंका उघडा: ${text}';
	@override String moreTime({required Object name}) => 'आणखी वेळ · ${name}';
	@override late final _Translations$student$today$doubts$status$mr status = _Translations$student$today$doubts$status$mr._(_root);
}

// Path: student.today.errors
class _Translations$student$today$errors$mr extends Translations$student$today$errors$en {
	_Translations$student$today$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'तुमचा दिवस लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
}

// Path: student.today.format
class _Translations$student$today$format$mr extends Translations$student$today$format$en {
	_Translations$student$today$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$today$format$relDay$mr relDay = _Translations$student$today$format$relDay$mr._(_root);
	@override late final _Translations$student$today$format$due$mr due = _Translations$student$today$format$due$mr._(_root);
	@override late final _Translations$student$today$format$ago$mr ago = _Translations$student$today$format$ago$mr._(_root);
}

// Path: student.today.homework
class _Translations$student$today$homework$mr extends Translations$student$today$homework$en {
	_Translations$student$today$homework$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'गृहपाठ';
	@override String get all => 'सर्व गृहपाठ';
	@override String get empty => 'सध्या करण्यासारखे काही नाही. नवीन गृहपाठ इथे दिसेल.';
	@override String get start => 'सुरू करा';
	@override String get continueWork => 'पुढे सुरू ठेवा';
	@override String continueQ({required Object n}) => 'Q${n} पासून पुढे सुरू ठेवा';
}

// Path: student.today.line
class _Translations$student$today$line$mr extends Translations$student$today$line$en {
	_Translations$student$today$line$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get join => '. ';
	@override String get end => '.';
	@override String get none => 'या आठवड्यात काहीही जमा करायचे नाही';
	@override String get allHandedIn => 'या आठवड्यातील सर्व काम जमा झाले आहे';
	@override String left({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'या आठवड्यात ${n} काम जमा करायचे आहे',
		other: 'या आठवड्यात ${n} कामे जमा करायची आहेत',
	);
	@override String get streakStart => 'नव्या सलग मालिकेचा पहिला दिवस';
	@override String streakDays({required Object n}) => 'सलग ${n} दिवस';
}

// Path: student.today.marked
class _Translations$student$today$marked$mr extends Translations$student$today$marked$en {
	_Translations$student$today$marked$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'नुकतेच तपासले';
	@override String get yourTeacher => 'तुमचे शिक्षक';
	@override String markedIt({required Object teacher}) => '${teacher} यांनी हे तपासले आहे. उघडून पहा तुमचे गुण कुठून आले.';
	@override String teacherSays({required Object teacher}) => '${teacher}: ';
	@override String get seeFeedback => 'अभिप्राय पहा';
}

// Path: student.today.page
class _Translations$student$today$page$mr extends Translations$student$today$page$en {
	_Translations$student$today$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचा दिवस तयार होत आहे…';
	@override String get namaste => 'नमस्कार';
	@override String namasteName({required Object name}) => 'नमस्कार, ${name}';
}

// Path: student.today.posts
class _Translations$student$today$posts$mr extends Translations$student$today$posts$en {
	_Translations$student$today$posts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुमच्या वर्गांकडून';
	@override String get all => 'सर्व वर्ग';
	@override String get empty => 'तुमच्या वर्गांकडून कोणतीही नवीन पोस्ट नाही.';
	@override String open({required Object name}) => '${name} उघडा';
	@override String get pinned => 'पिन केलेले';
}

// Path: student.today.timetable
class _Translations$student$today$timetable$mr extends Translations$student$today$timetable$en {
	_Translations$student$today$timetable$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आजचे वर्ग';
	@override String get empty => 'आज वेळापत्रकात कोणताही वर्ग नाही.';
	@override String get now => 'आता';
	@override String get present => 'हजर';
	@override String get late => 'उशिरा';
	@override String get absent => 'गैरहजर';
}

// Path: student.today.week
class _Translations$student$today$week$mr extends Translations$student$today$week$en {
	_Translations$student$today$week$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'या आठवड्यात';
	@override String get handedIn => 'जमा केले';
	@override String get due => 'या आठवड्यात जमा करायचे';
	@override String get average => 'सरासरी';
	@override String get averageOnceMarked => 'सरासरी, तपासल्यानंतर';
	@override String get withDoodle => 'Doodle सोबत';
	@override String get notTracked => 'अजून मोजले जात नाही';
}

// Path: student.work.answers
class _Translations$student$work$answers$mr extends Translations$student$work$answers$en {
	_Translations$student$work$answers$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$work$answers$choice$mr choice = _Translations$student$work$answers$choice$mr._(_root);
	@override late final _Translations$student$work$answers$fill$mr fill = _Translations$student$work$answers$fill$mr._(_root);
	@override late final _Translations$student$work$answers$match$mr match = _Translations$student$work$answers$match$mr._(_root);
	@override late final _Translations$student$work$answers$numerical$mr numerical = _Translations$student$work$answers$numerical$mr._(_root);
	@override late final _Translations$student$work$answers$ordering$mr ordering = _Translations$student$work$answers$ordering$mr._(_root);
	@override late final _Translations$student$work$answers$response$mr response = _Translations$student$work$answers$response$mr._(_root);
	@override late final _Translations$student$work$answers$working$mr working = _Translations$student$work$answers$working$mr._(_root);
	@override late final _Translations$student$work$answers$written$mr written = _Translations$student$work$answers$written$mr._(_root);
}

// Path: student.work.attempt
class _Translations$student$work$attempt$mr extends Translations$student$work$attempt$en {
	_Translations$student$work$attempt$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get questions => 'प्रश्न';
	@override String answeredOf({required Object total, required Object answered}) => '${total} पैकी ${answered} ची उत्तरे दिली';
	@override String get reviewSubmit => 'तपासा आणि जमा करा';
	@override String get saves => 'तुमची उत्तरे आपोआप जतन होतात. तुम्ही कधीही जाऊन परत येऊ शकता.';
	@override String savesBefore({required Object date}) => 'तुमची उत्तरे आपोआप जतन होतात. तुम्ही ${date} च्या आधी कधीही जाऊन परत येऊ शकता.';
	@override String get legendAnswered => 'उत्तर दिले';
	@override String get legendNotAnswered => 'उत्तर दिले नाही';
	@override String get legendFlagged => 'तपासण्यासाठी खूण केलेले';
	@override String tileQuestion({required Object n}) => 'प्रश्न ${n}';
	@override String get tileAnswered => 'उत्तर दिले';
	@override String get tileNotAnswered => 'उत्तर दिले नाही';
	@override String get tileFlagged => 'खूण केलेले';
	@override String get tileCurrent => 'सध्याचा';
}

// Path: student.work.counts
class _Translations$student$work$counts$mr extends Translations$student$work$counts$en {
	_Translations$student$work$counts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String questions({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} प्रश्न',
		other: '${n} प्रश्न',
	);
	@override String marks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} गुण',
		other: '${n} गुण',
	);
	@override String words({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: '${n} शब्द',
		other: '${n} शब्द',
	);
	@override String wordsRange({required Object words, required Object min, required Object max}) => '${words} · ${min}–${max} शब्दांचे लक्ष्य ठेवा';
	@override String wordsAtLeast({required Object words, required Object min}) => '${words} · किमान ${min} चे लक्ष्य ठेवा';
	@override String wordsUpTo({required Object words, required Object max}) => '${words} · जास्तीत जास्त ${max} पर्यंत लक्ष्य ठेवा';
}

// Path: student.work.errors
class _Translations$student$work$errors$mr extends Translations$student$work$errors$en {
	_Translations$student$work$errors$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get load => 'हे काम लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get save => 'तुमचे उत्तर जतन करता आले नाही. कनेक्शन तपासा; ते इथेच राहील आणि कनेक्शन परत आल्यावर जतन होईल.';
	@override String get photo => 'फोटो जोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get submit => 'जमा करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get ask => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get gone => 'हे काम आता इथे नाही. कदाचित तुमच्या शिक्षकांनी ते काढून टाकले असेल.';
	@override String get unsaved => 'काही उत्तरे अजून जतन झालेली नाहीत, म्हणून काहीही जमा झाले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get photoType => 'फोटो (PNG, JPEG, WebP किंवा HEIC) किंवा PDF जोडा.';
	@override String get photoSize => 'ती फाइल 8 MB पेक्षा मोठी आहे. लहान फोटो वापरून पहा.';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
}

// Path: student.work.format
class _Translations$student$work$format$mr extends Translations$student$work$format$en {
	_Translations$student$work$format$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$work$format$due$mr due = _Translations$student$work$format$due$mr._(_root);
}

// Path: student.work.handedIn
class _Translations$student$work$handedIn$mr extends Translations$student$work$handedIn$en {
	_Translations$student$work$handedIn$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String submittedTo({required Object teacher}) => '${teacher} यांच्याकडे जमा केले';
	@override String summary({required Object title, required Object total, required Object answered}) => '${title} · ${total} पैकी ${answered} ची उत्तरे दिली';
	@override String at({required Object date, required Object time}) => ' · ${date}, ${time}';
	@override String releasesWritten({required Object teacher}) => '${teacher} लेखी उत्तरे तपासल्यानंतर गुण जाहीर करतील. तुम्हाला सूचना मिळेल, आणि मग ज्या प्रश्नांत गुण गेले त्यात Doodle तुम्हाला मदत करू शकतो.';
	@override String releases({required Object teacher}) => '${teacher} तपासल्यानंतर गुण जाहीर करतील. तुम्हाला सूचना मिळेल, आणि मग ज्या प्रश्नांत गुण गेले त्यात Doodle तुम्हाला मदत करू शकतो.';
	@override String marksLater({required Object teacher}) => '${teacher} तपासल्यानंतर गुण येतील. गुण जाहीर झाले की तुम्हाला सूचना मिळेल.';
	@override String get back => 'गृहपाठाकडे परत';
	@override String get show => 'माझी उत्तरे पहा';
	@override String get hide => 'माझी उत्तरे लपवा';
	@override String get yourAnswers => 'तुमची उत्तरे. आता तुम्ही ती बदलू शकत नाही.';
}

// Path: student.work.kinds
class _Translations$student$work$kinds$mr extends Translations$student$work$kinds$en {
	_Translations$student$work$kinds$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get practice => 'सराव';
	@override String get worksheet => 'वर्कशीट';
	@override String get test => 'चाचणी';
	@override String get quiz => 'क्विझ';
	@override String get practiceSet => 'सराव संच';
}

// Path: student.work.page
class _Translations$student$work$page$mr extends Translations$student$work$page$en {
	_Translations$student$work$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get loading => 'तुमचे काम उघडत आहे…';
	@override String get handedIn => 'जमा झाले';
	@override String handedInOn({required Object date}) => '${date} ला जमा केले';
	@override String get backToHomework => 'गृहपाठाकडे परत';
	@override String get noQuestionsTitle => 'इथे अजून प्रश्न नाहीत.';
	@override String get noQuestionsBody => 'तुमच्या शिक्षकांनी यात अजून प्रश्न जोडलेले नाहीत.';
	@override String missedUntil({required Object teacher, required Object date}) => 'राहिले · ${teacher} यांच्याकडे ${date} पर्यंत जमा करता येईल';
	@override String get missedStill => 'राहिले · तुम्ही अजूनही जमा करू शकता';
	@override String doodleOff({required Object kind}) => 'या ${kind} मध्ये Doodle बंद आहे';
}

// Path: student.work.question
class _Translations$student$work$question$mr extends Translations$student$work$question$en {
	_Translations$student$work$question$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Doodle कडून सूचना घ्या';
	@override String get previous => 'मागील';
	@override String get next => 'पुढील';
	@override String get flag => 'नंतर तपासा';
	@override String get flagged => 'खूण केली';
	@override String get flagOff => 'तपासण्यासाठी खूण केली आहे. खूण काढा';
}

// Path: student.work.result
class _Translations$student$work$result$mr extends Translations$student$work$result$en {
	_Translations$student$work$result$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$student$work$result$box$mr box = _Translations$student$work$result$box$mr._(_root);
	@override late final _Translations$student$work$result$list$mr list = _Translations$student$work$result$list$mr._(_root);
	@override late final _Translations$student$work$result$question$mr question = _Translations$student$work$result$question$mr._(_root);
}

// Path: student.work.review
class _Translations$student$work$review$mr extends Translations$student$work$review$en {
	_Translations$student$work$review$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'जमा करण्यापूर्वी तपासा';
	@override String get intro => 'खूण केलेली किंवा रिकामी उत्तरे तपासा. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.';
	@override String get colQuestion => 'प्रश्न';
	@override String get colType => 'प्रकार';
	@override String get colMarks => 'गुण';
	@override String get colStatus => 'स्थिती';
	@override String get answered => 'उत्तर दिले';
	@override String get notAnswered => 'उत्तर दिले नाही';
	@override String get flagged => 'खूण केलेले';
	@override String goTo({required Object n}) => 'Q${n} वर जा';
	@override String blanks({required Object count, required Object list}) => '${count} ची उत्तरे दिली नाहीत: ${list}. तरीही तुम्ही जमा करू शकता.';
	@override String submitKind({required Object kind}) => '${kind} जमा करा';
	@override String get back => 'प्रश्नांकडे परत';
	@override String confirmTitle({required Object title}) => '${title} जमा करायचे?';
	@override String confirmBody({required Object total, required Object answered}) => 'तुम्ही ${total} पैकी ${answered} प्रश्नांची उत्तरे दिली आहेत. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.';
	@override String confirmBodyFlagged({required Object total, required Object answered, required Object flagged}) => 'तुम्ही ${total} पैकी ${answered} प्रश्नांची उत्तरे दिली आहेत आणि ${flagged} वर खूण केली आहे. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.';
	@override String get keepChecking => 'तपासत राहा';
	@override String get submit => 'जमा करा';
	@override String get submitting => 'जमा होत आहे…';
}

// Path: student.work.save
class _Translations$student$work$save$mr extends Translations$student$work$save$en {
	_Translations$student$work$save$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get saving => 'जतन करत आहे…';
	@override String get saved => 'जतन केले';
	@override String get notSaved => 'अजून जतन झाले नाही';
	@override String get tryAgain => 'पुन्हा प्रयत्न करा';
}

// Path: student.work.teacher
class _Translations$student$work$teacher$mr extends Translations$student$work$teacher$en {
	_Translations$student$work$teacher$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get fallback => 'तुमचे शिक्षक';
	@override String get fallbackCap => 'तुमचे शिक्षक';
}

// Path: student.work.types
class _Translations$student$work$types$mr extends Translations$student$work$types$en {
	_Translations$student$work$types$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get group => 'प्रश्न गट';
	@override String get trueFalse => 'बरोबर की चूक';
	@override String get assertionReason => 'विधान आणि कारण';
	@override String get essay => 'निबंध';
	@override String get mcq => 'बहुपर्यायी';
	@override String get msq => 'सर्व योग्य पर्याय निवडा';
	@override String get nat => 'संख्यात्मक';
	@override String get subjective => 'लेखी उत्तर';
	@override String get fillBlank => 'रिकाम्या जागा भरा';
	@override String get match => 'जोड्या लावा';
	@override String get ordering => 'क्रमाने लावा';
}

// Path: system.soon.liveClasses
class _Translations$system$soon$liveClasses$mr extends Translations$system$soon$liveClasses$en {
	_Translations$system$soon$liveClasses$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'लाइव्ह वर्ग';
	@override String get lead => 'Tarklo वरून ऑनलाइन शिकवा. हजेरी, रेकॉर्डिंग आणि वर्गातील शंका, सर्व एकाच ठिकाणी.';
	@override String get planned => '2027 ची सुरुवात';
	@override String get startTitle => 'वर्गाच्या पेजवरून सुरू करा';
	@override String get startBody => 'वर्गाच्या पेजवरून एका क्लिकमध्ये. विद्यार्थी त्यांच्या गृहपाठाच्या यादीतून सामील होतात.';
	@override String get attendanceTitle => 'हजेरी आपोआप';
	@override String get attendanceBody => 'जो सामील होतो त्याची हजेरी लागते. बाकीचे तुम्ही दुरुस्त करता.';
	@override String get doubtsTitle => 'वर्गानंतरच्या शंका';
	@override String get doubtsBody => 'चॅटमधील प्रश्न Folio ने गट करून शंका विभागात जातात.';
}

// Path: system.status.notFound
class _Translations$system$status$notFound$mr extends Translations$system$status$notFound$en {
	_Translations$system$status$notFound$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'हे पेज इथे नाही';
	@override String get body => 'लिंक जुनी असू शकते, किंवा पेज हलवले किंवा हटवले गेले असेल. यात तुमची काहीही चूक नाही.';
}

// Path: system.status.serverError
class _Translations$system$status$serverError$mr extends Translations$system$status$serverError$en {
	_Translations$system$status$serverError$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आमच्या बाजूने काहीतरी बिघडले';
	@override String get body => 'आम्ही हे पेज लोड करू शकलो नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';
	@override String get contact => 'हे वारंवार होत असेल तर हा कोड support@tarklo.app वर पाठवा.';
}

// Path: system.status.offline
class _Translations$system$status$offline$mr extends Translations$system$status$offline$en {
	_Translations$system$status$offline$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुम्ही ऑफलाइन आहात';
	@override String get body => 'या पेजसाठी इंटरनेट हवे. तुमचे कनेक्शन तपासा, मग पुन्हा प्रयत्न करा.';
	@override String get backTitle => 'तुम्ही पुन्हा ऑनलाइन आहात';
	@override String get backBody => 'Tarklo पुन्हा सर्व्हरपर्यंत पोहोचू शकते.';
}

// Path: system.status.maintenance
class _Translations$system$status$maintenance$mr extends Translations$system$status$maintenance$en {
	_Translations$system$status$maintenance$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarklo अपडेट केले जात आहे';
	@override String get soon => 'आम्ही लवकरच परत येऊ. काहीही गमावलेले नाही.';
	@override String by({required Object time}) => 'आम्ही ${time} पर्यंत परत येऊ. काहीही गमावलेले नाही.';
}

// Path: system.status.noAccess
class _Translations$system$status$noAccess$mr extends Translations$system$status$noAccess$en {
	_Translations$system$status$noAccess$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तुम्हाला याचा अॅक्सेस नाही';
	@override String get body => 'हे अशा वर्गाचे आहे ज्यात तुम्ही नाही, किंवा त्याच्या मालकाने ते तुमच्यासोबत शेअर केलेले नाही.';
}

// Path: system.status.expiredLink
class _Translations$system$status$expiredLink$mr extends Translations$system$status$expiredLink$en {
	_Translations$system$status$expiredLink$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ही आमंत्रण लिंक संपली आहे';
	@override String get body => 'वर्गाच्या लिंक 7 दिवसांनंतर, किंवा शिक्षकाने नवीन कोड बनवल्यावर काम करणे बंद करतात. नवीन लिंक मागा, किंवा फळ्यावरील कोड टाइप करा.';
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
	@override late final _Translations$teacherProfile$notify$events$folioDraftedMarks$mr folioDraftedMarks = _Translations$teacherProfile$notify$events$folioDraftedMarks$mr._(_root);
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
	@override String get folio => 'Folio';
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

// Path: student.classes.format.relDay
class _Translations$student$classes$format$relDay$mr extends Translations$student$classes$format$relDay$en {
	_Translations$student$classes$format$relDay$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: student.classes.format.due
class _Translations$student$classes$format$due$mr extends Translations$student$classes$format$due$en {
	_Translations$student$classes$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
}

// Path: student.doodle.chats.groups
class _Translations$student$doodle$chats$groups$mr extends Translations$student$doodle$chats$groups$en {
	_Translations$student$doodle$chats$groups$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get yesterday => 'काल';
	@override String get earlier => 'त्याआधी';
}

// Path: student.doodle.question.chat
class _Translations$student$doodle$question$chat$mr extends Translations$student$doodle$question$chat$en {
	_Translations$student$doodle$question$chat$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get askAbout => 'या प्रश्नाबद्दल Doodle ला विचारा.';
	@override String get hintsNot => 'Doodle सूचना देतो, उत्तरे नाही.';
	@override String get thinking => 'Doodle विचार करत आहे';
	@override String canHelp({required Object teacher}) => '${teacher} यात मदत करू शकतात';
	@override String get canHelpYours => 'तुमचे शिक्षक यात मदत करू शकतात';
	@override String ask({required Object teacher}) => '${teacher} यांना विचारा';
	@override String get askYours => 'तुमच्या शिक्षकांना विचारा';
	@override String get notNow => 'आत्ता नाही';
	@override String hint({required Object hint}) => 'सूचना ${hint}';
	@override String get input => 'Doodle ला विचारा…';
	@override String get sendToDoodle => 'Doodle ला पाठवा';
	@override late final _Translations$student$doodle$question$chat$quick$mr quick = _Translations$student$doodle$question$chat$quick$mr._(_root);
}

// Path: student.doodle.question.handoff
class _Translations$student$doodle$question$handoff$mr extends Translations$student$doodle$question$handoff$en {
	_Translations$student$doodle$question$handoff$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get yourQuestion => 'तुमचा प्रश्न';
	@override String ask({required Object teacher}) => 'तुम्हाला ${teacher} यांना काय विचारायचे आहे?';
	@override String get askYours => 'तुम्हाला तुमच्या शिक्षकांना काय विचारायचे आहे?';
	@override String get doodleAdds => 'Doodle जोडतो';
	@override String get share => 'या प्रश्नासाठी Doodle सोबतचे माझे चॅट शेअर करा';
	@override String get nothingToShare => 'शेअर करण्यासारखे अजून काही नाही.';
	@override String sendTo({required Object teacher}) => '${teacher} यांना पाठवा';
	@override String get sendToYours => 'तुमच्या शिक्षकांना पाठवा';
	@override String get sending => 'पाठवत आहे…';
	@override String get notNow => 'आत्ता नाही';
	@override String replied({required Object teacher}) => '${teacher} यांनी उत्तर दिले आहे. खाली वाचा.';
	@override String get repliedYours => 'तुमच्या शिक्षकांनी उत्तर दिले आहे. खाली वाचा.';
	@override String sent({required Object teacher}) => '${teacher} यांना पाठवले. त्यांचे उत्तर इथे दिसेल.';
	@override String get sentYours => 'तुमच्या शिक्षकांना पाठवले. त्यांचे उत्तर इथे दिसेल.';
	@override String get tryNext => 'तोपर्यंत पुढचा प्रश्न करून पहा';
}

// Path: student.doodle.question.note
class _Translations$student$doodle$question$note$mr extends Translations$student$doodle$question$note$en {
	_Translations$student$doodle$question$note$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String answerSoFar({required Object summary}) => 'आतापर्यंतचे उत्तर: ${summary}';
	@override String get photo => 'कृतीच्या फोटोसह';
	@override String hints({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n,
		one: 'Doodle कडून ${n} सूचना मिळाली',
		other: 'Doodle कडून ${n} सूचना मिळाल्या',
	);
}

// Path: student.doodle.question.page
class _Translations$student$doodle$question$page$mr extends Translations$student$doodle$question$page$en {
	_Translations$student$doodle$question$page$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get opening => 'प्रश्न उघडत आहे…';
	@override String get hints => 'सूचना, उत्तरे नाही';
	@override String get tapTalk => 'माइक टॅप करा आणि बोला';
	@override String get chatTab => 'चॅट';
	@override String get voiceTab => 'आवाज';
}

// Path: student.doodle.question.side
class _Translations$student$doodle$question$side$mr extends Translations$student$doodle$question$side$en {
	_Translations$student$doodle$question$side$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get back => 'कामाकडे परत';
	@override String readOnly({required Object teacher}) => 'जमा केले आहे, त्यामुळे हे उत्तर तसेच राहील. Doodle आणि ${teacher} तरीही ते समजून घ्यायला तुम्हाला मदत करू शकतात.';
	@override String get readOnlyYours => 'जमा केले आहे, त्यामुळे हे उत्तर तसेच राहील. Doodle आणि तुमचे शिक्षक तरीही ते समजून घ्यायला तुम्हाला मदत करू शकतात.';
	@override String get check => 'तपासा';
	@override String get saved => 'सेव्ह झाले. Doodle जोडले गेले की ते तपासेल.';
	@override String get saveFailed => 'तुमचे उत्तर सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';
	@override String get working => 'तुमची कृती';
	@override String workingAsked({required Object teacher}) => '${teacher} यांनी यात तुमची कृती मागितली आहे. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो.';
	@override String get workingAskedYours => 'तुमच्या शिक्षकांनी यात तुमची कृती मागितली आहे. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो.';
	@override String workingOptional({required Object teacher}) => 'ऐच्छिक. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो, आणि तुम्ही सांगितले तर ${teacher} यांना ती दिसते.';
	@override String get workingOptionalYours => 'ऐच्छिक. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो, आणि तुम्ही सांगितले तर तुमच्या शिक्षकांना ती दिसते.';
	@override String get noPhoto => 'तुमच्या कृतीचा फोटो नाही.';
	@override String step({required Object number}) => 'प्रश्न ${number}';
	@override String get stepDone => ', पूर्ण';
	@override String get stepCurrent => ', सध्याचा';
	@override String get yourTeacher => 'तुमचे शिक्षक';
}

// Path: student.doodle.question.voice
class _Translations$student$doodle$question$voice$mr extends Translations$student$doodle$question$voice$en {
	_Translations$student$doodle$question$voice$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Doodle सोबत बोलून समजून घ्या';
	@override String get body => 'कोणत्याही भाषेत. Doodle तुमची कृती वाचतो, एकावेळी एक सूचना देतो, आणि काहीही जमा होण्यापूर्वी तुमचे उत्तर तुम्हाला वाचून दाखवतो.';
	@override String get useChat => 'त्याऐवजी चॅट वापरा';
	@override String get tried => 'Doodle ला अजून ऐकता येत नाही. काहीही रेकॉर्ड किंवा पाठवले गेले नाही.';
	@override String get prompt => 'बोलण्यासाठी टॅप करा, कोणत्याही भाषेत. तुमच्या होकाराशिवाय काहीही जमा होत नाही.';
	@override String get mic => 'Doodle शी बोला';
}

// Path: student.homework.detail.actions
class _Translations$student$homework$detail$actions$mr extends Translations$student$homework$detail$actions$en {
	_Translations$student$homework$detail$actions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get startTest => 'चाचणी सुरू करा';
	@override String get start => 'सुरू करा';
	@override String get continueWork => 'पुढे सुरू ठेवा';
	@override String get seeMarks => 'गुण पहा';
	@override String get seeAnswers => 'माझी उत्तरे पहा';
	@override String get doNow => 'आत्ता करा';
	@override String get askMore => 'आणखी वेळ मागा';
	@override String asked({required Object teacher}) => 'तुम्ही ${teacher} यांना आणखी वेळ मागितला आहे. उत्तर माझ्या शंकांमध्ये येईल.';
	@override String get openDoubts => 'माझ्या शंका उघडा';
}

// Path: student.homework.detail.ask
class _Translations$student$homework$detail$ask$mr extends Translations$student$homework$detail$ask$en {
	_Translations$student$homework$detail$ask$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String title({required Object teacher}) => '${teacher} यांना आणखी वेळ मागा';
	@override String body({required Object title}) => '${title}. आणखी वेळ का हवा आणि कधीपर्यंत जमा कराल ते सांगा.';
	@override String bodyDue({required Object title, required Object date}) => '${title} ची अंतिम तारीख ${date} होती. आणखी वेळ का हवा आणि कधीपर्यंत जमा कराल ते सांगा.';
	@override String get hint => 'त्या आठवड्यात गैरहजर राहावे लागले. शुक्रवारपर्यंत जमा करता येईल का?';
	@override String get cancel => 'रद्द करा';
	@override String send({required Object teacher}) => '${teacher} यांना पाठवा';
	@override String get sending => 'पाठवत आहे…';
	@override String sent({required Object teacher}) => '${teacher} यांना पाठवले';
}

// Path: student.homework.detail.facts
class _Translations$student$homework$detail$facts$mr extends Translations$student$homework$detail$facts$en {
	_Translations$student$homework$detail$facts$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get type => 'प्रकार';
	@override String get questions => 'प्रश्न';
	@override String get time => 'वेळ';
	@override String timeValue({required Object n}) => 'सुमारे ${n} मिनिटे';
	@override String get score => 'गुण';
	@override String get why => 'का';
	@override String get whyValue => 'तुमच्या एका शंकेनंतर पाठवले';
	@override String get lateWork => 'उशिरा जमा';
	@override String lateStill({required Object teacher}) => '${teacher} यांच्याकडे अजूनही जमा करता येईल';
	@override String lateUntil({required Object teacher, required Object date}) => '${teacher} यांच्याकडे ${date} पर्यंत जमा करता येईल';
}

// Path: student.homework.detail.notes
class _Translations$student$homework$detail$notes$mr extends Translations$student$homework$detail$notes$en {
	_Translations$student$homework$detail$notes$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get yourTeacher => 'तुमचे शिक्षक';
	@override String get yourTeacherCap => 'तुमचे शिक्षक';
	@override String from({required Object teacher}) => '${teacher} यांच्याकडून';
	@override String noteFrom({required Object teacher}) => '${teacher} यांची नोंद';
	@override String get doodleOn => 'यात Doodle सूचना देऊन मदत करू शकतो. तो उत्तरे देत नाही.';
	@override String get doodleOffTest => 'या चाचणीत Doodle बंद आहे.';
	@override String get doodleOff => 'यात Doodle बंद आहे.';
}

// Path: student.homework.week.label
class _Translations$student$homework$week$label$mr extends Translations$student$homework$week$label$en {
	_Translations$student$homework$week$label$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String day({required Object date, required Object what}) => '${date}: ${what}';
	@override String dayToday({required Object date, required Object what}) => '${date}, आज: ${what}';
	@override String get nothing => 'काही जमा करायचे नाही';
	@override String some({required Object count, required Object names}) => '${count} जमा करायचे: ${names}';
}

// Path: student.profile.family.code
class _Translations$student$profile$family$code$mr extends Translations$student$profile$family$code$en {
	_Translations$student$profile$family$code$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String added({required Object title}) => '${title} जोडले गेले';
	@override String get askEnter => 'त्यांना हे Tarklo मध्ये टाकायला सांगा.';
	@override String cantSend({required Object contact}) => 'Tarklo अजून हे ${contact} यांना पाठवू शकत नाही, त्यामुळे ते तुम्ही स्वतः शेअर करा. त्यांनी ते टाकले की त्यांना तुमचा साप्ताहिक सारांश मिळेल.';
	@override String get cantSendThem => 'Tarklo अजून हे त्यांना पाठवू शकत नाही, त्यामुळे ते तुम्ही स्वतः शेअर करा. त्यांनी ते टाकले की त्यांना तुमचा साप्ताहिक सारांश मिळेल.';
	@override String get copy => 'कोड कॉपी करा';
	@override String get copied => 'कोड कॉपी झाला';
	@override String get done => 'झाले';
}

// Path: student.profile.family.form
class _Translations$student$profile$family$form$mr extends Translations$student$profile$family$form$en {
	_Translations$student$profile$family$form$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कुटुंबातील सदस्य जोडा';
	@override String get who => 'कोण';
	@override String get theirName => 'त्यांचे नाव';
	@override String get phoneOrEmail => 'फोन किंवा ईमेल';
	@override String get cancel => 'रद्द करा';
	@override String get addGetCode => 'जोडा आणि त्यांचा कोड मिळवा';
	@override String get adding => 'जोडत आहे…';
	@override String get nameRequired => 'त्यांचे नाव टाका.';
	@override String get contactRequired => 'त्यांचा फोन नंबर किंवा ईमेल टाका.';
	@override String get contactCheck => 'क्रमांक किंवा ईमेल तपासून पुन्हा प्रयत्न करा.';
}

// Path: student.profile.family.list
class _Translations$student$profile$family$list$mr extends Translations$student$profile$family$list$en {
	_Translations$student$profile$family$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'कुटुंब';
	@override String get sub => 'ज्यांना तुमचा साप्ताहिक सारांश मिळतो. ते तुमचे Doodle चॅट कधीच पाहत नाहीत.';
	@override String get weekly => 'साप्ताहिक सारांश';
	@override String get weeklyHelp => 'तुमचे गुण आणि जमा केलेले काम, आठवड्यातून एकदा, इथे जोडलेल्या सर्वांना.';
	@override String get noOne => 'अजून कोणालाही जोडलेले नाही.';
	@override String get addTitle => 'कोणालातरी जोडा';
	@override String get addHelp => 'त्यांना Tarklo मध्ये टाकण्यासाठी एक कोड मिळतो';
	@override String get add => 'जोडा';
	@override String get remove => 'काढा';
	@override String get removing => 'काढत आहे…';
	@override String get linked => 'जोडलेले';
	@override String get waitingCode => 'त्यांच्या कोडची प्रतीक्षा';
	@override String get askEnter => 'त्यांना हे Tarklo मध्ये टाकायला सांगा';
	@override late final _Translations$student$profile$family$list$relations$mr relations = _Translations$student$profile$family$list$relations$mr._(_root);
}

// Path: student.profile.family.removal
class _Translations$student$profile$family$removal$mr extends Translations$student$profile$family$removal$en {
	_Translations$student$profile$family$removal$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '${name} यांना काढायचे?';
	@override String get titleThem => 'त्यांना काढायचे?';
	@override String get body => 'त्यांना तुमचा साप्ताहिक सारांश मिळणे बंद होईल. तुम्ही त्यांना नंतर पुन्हा जोडू शकता.';
	@override String toast({required Object name}) => '${name} यांना आता तुमचा सारांश मिळणार नाही';
	@override String get toastThey => 'त्यांना आता तुमचा सारांश मिळणार नाही';
}

// Path: student.profile.language.speeds
class _Translations$student$profile$language$speeds$mr extends Translations$student$profile$language$speeds$en {
	_Translations$student$profile$language$speeds$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get slow => 'हळू';
	@override String get normal => 'सामान्य';
	@override String get fast => 'जलद';
}

// Path: student.progress.lost.types
class _Translations$student$progress$lost$types$mr extends Translations$student$progress$lost$types$en {
	_Translations$student$progress$lost$types$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mcq => 'MCQ';
	@override String get msq => 'MSQ';
	@override String get nat => 'संख्यात्मक';
	@override String get fillBlank => 'रिकाम्या जागा';
	@override String get match => 'जोड्या';
	@override String get ordering => 'क्रम';
	@override String get subjective => 'लेखी';
}

// Path: student.today.doubts.status
class _Translations$student$today$doubts$status$mr extends Translations$student$today$doubts$status$en {
	_Translations$student$today$doubts$status$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get answered => 'उत्तर मिळाले';
	@override String get solved => 'सुटले';
	@override String get inClass => 'वर्गात';
	@override String get withdrawn => 'मागे घेतले';
	@override String get waiting => 'प्रतीक्षेत';
}

// Path: student.today.format.relDay
class _Translations$student$today$format$relDay$mr extends Translations$student$today$format$relDay$en {
	_Translations$student$today$format$relDay$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get today => 'आज';
	@override String get tomorrow => 'उद्या';
	@override String get yesterday => 'काल';
}

// Path: student.today.format.due
class _Translations$student$today$format$due$mr extends Translations$student$today$format$due$en {
	_Translations$student$today$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
}

// Path: student.today.format.ago
class _Translations$student$today$format$ago$mr extends Translations$student$today$format$ago$en {
	_Translations$student$today$format$ago$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get now => 'आत्ताच';
	@override String minutes({required Object n}) => '${n} मिनिटांपूर्वी';
	@override String hours({required Object n}) => '${n} तासांपूर्वी';
}

// Path: student.work.answers.choice
class _Translations$student$work$answers$choice$mr extends Translations$student$work$answers$choice$en {
	_Translations$student$work$answers$choice$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pickEvery => 'प्रत्येक योग्य पर्याय निवडा.';
	@override String option({required Object letter, required Object text}) => 'पर्याय ${letter}: ${text}';
}

// Path: student.work.answers.fill
class _Translations$student$work$answers$fill$mr extends Translations$student$work$answers$fill$en {
	_Translations$student$work$answers$fill$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String blank({required Object n}) => 'रिकामी जागा ${n}';
}

// Path: student.work.answers.match
class _Translations$student$work$answers$match$mr extends Translations$student$work$answers$match$en {
	_Translations$student$work$answers$match$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get listOne => 'यादी I';
	@override String get listTwo => 'यादी II';
	@override String get many => 'यादी I मधील एक बाब यादी II मधील एकापेक्षा जास्त बाबींशी जुळू शकते.';
	@override String get pick => 'निवडा';
	@override String get pickAll => 'जुळणारे सर्व निवडा';
	@override String matchNone({required Object row}) => '${row} ची जोडी: निवडलेली नाही';
	@override String matchSome({required Object row, required Object picked}) => '${row} ची जोडी: ${picked}';
}

// Path: student.work.answers.numerical
class _Translations$student$work$answers$numerical$mr extends Translations$student$work$answers$numerical$en {
	_Translations$student$work$answers$numerical$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get label => 'तुमचे उत्तर, संख्या';
	@override String get hint => 'उत्तर';
	@override String get noUnit => 'एकक नाही';
	@override String get unit => 'एकक';
	@override String get unitNone => 'एकक: नाही. एकक निवडा';
	@override String unitSome({required Object unit}) => 'एकक: ${unit}. एकक निवडा';
	@override String get help => 'फक्त संख्या लिहा. एकक यादीतून निवडा.';
}

// Path: student.work.answers.ordering
class _Translations$student$work$answers$ordering$mr extends Translations$student$work$answers$ordering$en {
	_Translations$student$work$answers$ordering$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String up({required Object item}) => '"${item}" वर हलवा';
	@override String down({required Object item}) => '"${item}" खाली हलवा';
	@override String get help => 'बाणांनी एकेक पायरी वर किंवा खाली हलवा.';
	@override String get right => 'हा क्रम बरोबर आहे';
}

// Path: student.work.answers.response
class _Translations$student$work$answers$response$mr extends Translations$student$work$answers$response$en {
	_Translations$student$work$answers$response$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'उत्तर नाही';
}

// Path: student.work.answers.working
class _Translations$student$work$answers$working$mr extends Translations$student$work$answers$working$en {
	_Translations$student$work$answers$working$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get photo => 'तुमच्या कृतीचा फोटो';
	@override String get add => 'तुमच्या कृतीचा फोटो जोडा';
	@override String get another => 'आणखी एक फोटो जोडा';
	@override String get adding => 'फोटो जोडत आहे…';
	@override String remove({required Object name}) => '${name} काढा';
	@override String required({required Object teacher}) => '${teacher} यांनी यात तुमची कृती मागितली आहे.';
	@override String method({required Object teacher}) => '${teacher} पद्धतीलाही गुण देतात, म्हणून तुमच्या रफ कामाचा फोटो उपयोगी ठरेल.';
	@override String optional({required Object teacher}) => 'तुमच्या रफ कामाचा फोटो ${teacher} यांना तुमची पद्धत समजण्यास मदत करतो.';
	@override String get pickerTitle => 'तुमच्या कृतीचा फोटो जोडा';
}

// Path: student.work.answers.written
class _Translations$student$work$answers$written$mr extends Translations$student$work$answers$written$en {
	_Translations$student$work$answers$written$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get label => 'तुमचे उत्तर';
	@override String get hint => 'तुमचे उत्तर लिहा';
	@override String get hintCompact => 'कृती आणि उत्तर';
}

// Path: student.work.format.due
class _Translations$student$work$format$due$mr extends Translations$student$work$format$due$en {
	_Translations$student$work$format$due$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get none => 'अंतिम तारीख नाही';
	@override String todayAt({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे';
	@override String tomorrowAt({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे';
	@override String on({required Object date}) => '${date} पर्यंत जमा करायचे आहे';
	@override String get closedYesterday => 'काल बंद झाले';
	@override String closed({required Object date}) => '${date} ला बंद झाले';
}

// Path: student.work.result.box
class _Translations$student$work$result$box$mr extends Translations$student$work$result$box$en {
	_Translations$student$work$result$box$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String lastN({required Object subject, required Object n}) => '${subject} मधील तुमचे मागील ${n}';
	@override String noteFrom({required Object teacher}) => '${teacher} यांची नोंद';
	@override String get fullMarks => 'प्रत्येक प्रश्नात पूर्ण गुण.';
	@override String whereWent({required Object marks}) => '${marks} कुठे गेले';
	@override String getBack({required Object marks}) => 'ते ${marks} परत मिळवा';
	@override String get doodleOffer => 'ज्यात गुण गेले, त्यावरच Doodle एक छोटा सराव बनवू शकतो.';
	@override String get practise => 'Doodle सोबत सराव करा';
	@override String get doodleOff => 'Doodle अजून जोडलेला नाही, त्यामुळे तो हा सराव बनवू शकत नाही. खाली एखाद्या गुणाबद्दल तुम्ही शिक्षकांना तरीही विचारू शकता.';
}

// Path: student.work.result.list
class _Translations$student$work$result$list$mr extends Translations$student$work$result$list$en {
	_Translations$student$work$result$list$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रश्नानुसार';
	@override String all({required Object n}) => 'सर्व ${n}';
	@override String get lostOnly => 'जिथे गुण गेले';
	@override String get noLostTitle => 'एकही गुण गेला नाही';
	@override String get noLostBody => 'प्रत्येक प्रश्नात पूर्ण गुण. छान.';
}

// Path: student.work.result.question
class _Translations$student$work$result$question$mr extends Translations$student$work$result$question$en {
	_Translations$student$work$result$question$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get notMarked => 'तपासायचे';
	@override String get yourAnswer => 'तुमचे उत्तर';
	@override String get markingPoints => 'गुण देण्याचे मुद्दे';
	@override String get notMarkedYet => 'अजून तपासलेले नाही.';
	@override String get rightAnswer => 'बरोबर उत्तर';
	@override String partRight({required Object points, required Object marks}) => 'यातील काही भाग बरोबर आहे: ${points} पैकी ${marks}';
	@override String get partNotAll => 'सगळे उत्तराशी जुळले नाही';
	@override String get noMatch => 'यावेळी उत्तराशी जुळले नाही';
	@override String answerKey({required Object answer}) => 'उत्तर: ${answer}';
	@override String get practiseThis => 'याचा सराव Doodle सोबत करा';
	@override String get askAbout => 'या गुणाबद्दल विचारा';
	@override String askTitle({required Object label, required Object teacher}) => '${label} बद्दल ${teacher} यांना विचारा';
	@override String askBody({required Object teacher}) => '${teacher} यांना तुमच्या प्रश्नासोबत तुमचे उत्तर आणि गुण देण्याचे मुद्दे दिसतात. शिक्षकांनी ठरवले तरच गुण बदलतो.';
	@override String get askSeed => 'यात गुण का गेला ते सांगाल का?';
	@override String get askHint => 'तुम्हाला काय विचारायचे आहे?';
	@override String get cancel => 'रद्द करा';
	@override String send({required Object teacher}) => '${teacher} यांना पाठवा';
	@override String get sending => 'पाठवत आहे…';
	@override String sent({required Object teacher}) => '${teacher} यांना पाठवले. उत्तर तुम्हाला शंका विभागात दिसेल.';
	@override String get openDoubts => 'शंका विभागात उघडा';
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

// Path: teacherProfile.notify.events.folioDraftedMarks
class _Translations$teacherProfile$notify$events$folioDraftedMarks$mr extends Translations$teacherProfile$notify$events$folioDraftedMarks$en {
	_Translations$teacherProfile$notify$events$folioDraftedMarks$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folio ने गुणांचा मसुदा बनवला';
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
	@override String get detail => 'Folio ने गटवलेल्या खुल्या शंका, दिवसातून एकदा';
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

// Path: student.doodle.question.chat.quick
class _Translations$student$doodle$question$chat$quick$mr extends Translations$student$doodle$question$chat$quick$en {
	_Translations$student$doodle$question$chat$quick$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'आणखी एक सूचना';
	@override String get why => 'असे का?';
	@override String get ask => 'शिक्षकांना विचारायचे आहे';
}

// Path: student.profile.family.list.relations
class _Translations$student$profile$family$list$relations$mr extends Translations$student$profile$family$list$relations$en {
	_Translations$student$profile$family$list$relations$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get mother => 'आई';
	@override String get father => 'वडील';
	@override String get guardian => 'पालक';
	@override String get other => 'इतर';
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
			'assignments.folio.title' => 'Folio ची तपासणी',
			'assignments.folio.body' => 'पाठवण्यापूर्वी Folio हे पूर्ण वाचून पाहू शकतो: किती वेळ लागेल, कोणते हाताने तपासावे लागेल, आणि सोपे-कठीण प्रश्नांचा समतोल योग्य आहे का.',
			'assignments.folio.ask' => 'Folio ला तपासायला सांगा',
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
			'assignments.kinds.help.test' => 'चाचणीत Doodle च्या सूचना सुरुवातीला बंद असतात.',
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
			'assignments.options.doodleTitle' => 'Doodle ला सूचना देऊ द्या',
			'assignments.options.doodleHelp' => 'Doodle उत्तर न सांगता दिशा दाखवतो. वापरलेल्या सूचना रिपोर्टमध्ये दिसतात.',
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
			'assignments.preview.hint' => 'अडकलात? Doodle तुम्हाला सूचना देऊ शकतो.',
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
			'assignments.summary.options.doodle' => 'Doodle च्या सूचना चालू',
			'assignments.summary.options.answers' => 'बंद झाल्यावर उत्तरे दिसतात',
			'assignments.summary.options.none' => 'काहीही नाही',
			'assignments.summary.due.today' => 'आज जमा करायचे आहे',
			'assignments.summary.due.tomorrow' => 'उद्या जमा करायचे आहे',
			'assignments.summary.due.day' => ({required Object day}) => '${day} पर्यंत जमा करायचे आहे',
			'assignments.summary.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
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
			'auth.hero.folioCap' => 'शिक्षकांसाठी. तपासणी, मसुदे आणि नियोजनात सोबत.',
			'auth.hero.doodleCap' => 'विद्यार्थ्यांसाठी. संयमी शिक्षक, एक-एक पाऊल.',
			'auth.judges.welcome' => 'परीक्षकांचे स्वागत आहे',
			'auth.judges.body' => 'तुमचा प्रवास सोपा व्हावा म्हणून आम्ही तयार खाती बनवली आहेत, ज्यांत आधीच एक वर्ग आहे. सुरुवातीपासून सुरू करायचे आहे? खाली खाते तयार करा किंवा साइन इन करा. तुमच्याकडे दोन्ही पर्याय आहेत.',
			'auth.judges.signingIn' => 'साइन इन होत आहे…',
			'auth.judges.asMeera' => 'मीरा म्हणून साइन इन करा',
			'auth.judges.asAarav' => 'आरव म्हणून साइन इन करा',
			'auth.judges.note' => 'मीरा शिक्षिका आहे (भौतिकशास्त्र). आरव तिच्या विद्यार्थ्यांपैकी एक आहे.',
			'auth.legal.pre' => 'पुढे जाऊन तुम्ही आमच्या ',
			'auth.legal.terms' => 'अटी',
			'auth.legal.mid' => ' आणि ',
			'auth.legal.privacy' => 'गोपनीयता धोरणाशी',
			'auth.legal.post' => ' सहमत होता.',
			'auth.reset.changedTitle' => 'पासवर्ड बदलला',
			'auth.reset.changedSub' => 'आता तुम्ही त्याने साइन इन करू शकता.',
			'auth.reset.chooseTitle' => 'नवीन पासवर्ड निवडा',
			'auth.reset.badLinkSub' => 'रीसेट लिंक एकदाच चालतात, 1 तास.',
			'auth.reset.chooseSub' => 'किमान 8 अक्षरे वापरा. पुढच्या वेळी तुम्ही यानेच साइन इन कराल.',
			'auth.reset.newPassword' => 'नवीन पासवर्ड',
			'auth.reset.confirmPassword' => 'पासवर्डची खात्री करा',
			'auth.reset.save' => 'नवीन पासवर्ड जतन करा',
			'auth.reset.saving' => 'जतन करत आहे…',
			'auth.reset.requestLink' => 'नवीन लिंक मागवा',
			'auth.reset.missingCode' => 'या रीसेट लिंकमध्ये कोड नाही. नवीन लिंक मागवा आणि ती ईमेलमधून उघडा.',
			'auth.reset.mismatch' => 'दोन्ही पासवर्ड जुळत नाहीत.',
			'auth.reset.expired' => 'ही रीसेट लिंक कालबाह्य झाली आहे किंवा आधीच वापरली गेली आहे. नवीन लिंक मागवा.',
			'auth.reset.failed' => 'तुमचा पासवर्ड बदलता आला नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.',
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
			'banks.detail.emptyBody' => 'तुमचा पहिला प्रश्न जोडा, किंवा Folio ला विषयावरून काही प्रश्नांचा मसुदा बनवायला सांगा.',
			'banks.detail.askFolio' => 'Folio ला विचारा',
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
			_ => null,
		} ?? switch (path) {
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
			'banks.editor.shell.variablesNote' => 'Folio नवे प्रकार बनवताना हे बदलतो. त्यांची नावे कुरळ्या कंसात आहेत तशीच ठेवा.',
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
			'banks.folio.original' => 'मूळ',
			'banks.folio.makingVariants' => 'Folio नवे प्रकार बनवत आहे',
			'banks.folio.splitting' => 'Folio प्रश्न भागांमध्ये विभागत आहे',
			'banks.folio.whenVariables' => 'ते जोडले गेल्यावर, Folio फक्त निळी मूल्ये बदलेल आणि प्रत्येक नवे उत्तर काढेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.',
			'banks.folio.whenOptions' => 'ते जोडले गेल्यावर, Folio पर्यायांचा क्रम बदलेल आणि उत्तर त्यांच्यासोबत सरकेल. कोणते प्रकार ठेवायचे ते तुम्ही निवडता.',
			'banks.folio.whenSplit' => 'ते जोडले गेल्यावर, Folio याचे प्रत्येकी गुणांसह भाग करेल, आणि तुम्ही ठेवलेले भाग मूळ प्रश्नाखाली जतन करेल.',
			'banks.folio.saveVariants' => 'नवे प्रकार जतन करा',
			'banks.folio.saveNew' => 'नवीन प्रश्न म्हणून जतन करा',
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
			'banks.more.howVariantsBody' => 'Folio फक्त निळी मूल्ये बदलतो आणि नवे उत्तर काढतो, त्यामुळे पद्धत तीच राहते.',
			'banks.more.markingPoints' => 'गुणदान मुद्दे',
			'banks.more.noMarkingPoints' => 'अजून गुणदान मुद्दे नाहीत. संपादित करा वरून जोडा.',
			'banks.more.idealAnswer' => 'आदर्श उत्तर',
			'banks.more.notWritten' => 'अजून लिहिलेले नाही.',
			'banks.more.answer' => 'उत्तर',
			'banks.more.noAnswer' => 'उत्तर ठरवलेले नाही.',
			'banks.more.variants' => 'नवे प्रकार',
			'banks.more.reshuffle' => 'Folio पर्यायांचा क्रम बदलतो, म्हणजे शेजारी बसलेल्या विद्यार्थ्यांची उत्तरे सारखी येत नाहीत.',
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
			'banks.tags.bankHelp' => 'जास्तीत जास्त 5 टॅग. त्यांमुळे तुम्हाला आणि Folio ला नंतर प्रश्न शोधायला मदत होते.',
			'banks.tags.editorHelp' => 'टॅगमुळे तुम्हाला आणि Folio ला नंतर प्रश्न शोधायला मदत होते.',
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
			'classes.assignments.markWithFolio' => 'Folio कडून तपासा',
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
			'classes.folio.ready' => ({required num n, required Object title, required Object due}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याने ${title} जमा केले नाही (${due}). त्याला आठवण करून देणारा संदेश पाठवू का?', other: '${n} विद्यार्थ्यांनी ${title} जमा केले नाही (${due}). त्यांना आठवण करून देणारा संदेश पाठवू का?', ), 
			'classes.folio.working' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्यासाठी संदेश तयार करत आहे…', other: '${n} विद्यार्थ्यांसाठी संदेश तयार करत आहे…', ), 
			'classes.folio.reminded' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थ्याला आठवण करून दिली', other: '${n} विद्यार्थ्यांना आठवण करून दिली', ), 
			'classes.folio.sendNudge' => 'आठवण पाठवा',
			'classes.folio.notNow' => 'आत्ता नको',
			'classes.folio.sendReminder' => 'त्याऐवजी रिमाइंडर पाठवा',
			'classes.folio.sending' => 'पाठवत आहे…',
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
			'classes.marking.drawer.title' => 'Folio कडून तपासा',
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
			_ => null,
		} ?? switch (path) {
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
			'common.enums.questionType.mcq' => 'MCQ',
			'common.enums.questionType.msq' => 'MSQ',
			'common.enums.questionType.nat' => 'संख्यात्मक',
			'common.enums.questionType.subjective' => 'लेखी',
			'common.enums.questionType.fillBlank' => 'रिकाम्या जागा भरा',
			'common.enums.questionType.match' => 'जोड्या लावा',
			'common.enums.questionType.ordering' => 'क्रमाने लावा',
			'common.enums.questionType.group' => 'प्रश्न गट',
			'common.enums.typeShort.mcq' => 'MCQ',
			'common.enums.typeShort.msq' => 'MSQ',
			'common.enums.typeShort.nat' => 'संख्यात्मक',
			'common.enums.typeShort.subjective' => 'लेखी',
			'common.enums.typeShort.fillBlank' => 'रिकाम्या जागा',
			'common.enums.typeShort.match' => 'जोड्या',
			'common.enums.typeShort.ordering' => 'क्रम',
			'common.enums.typeShort.group' => 'गट',
			'common.enums.difficulty.easy' => 'सोपे',
			'common.enums.difficulty.medium' => 'मध्यम',
			'common.enums.difficulty.hard' => 'कठीण',
			'common.enums.preset.trueFalse' => 'बरोबर की चूक',
			'common.enums.preset.assertionReason' => 'विधान आणि कारण',
			'common.enums.preset.essay' => 'निबंध',
			'common.enums.assignmentKind.practice' => 'सराव',
			'common.enums.assignmentKind.worksheet' => 'वर्कशीट',
			'common.enums.assignmentKind.test' => 'चाचणी',
			'common.enums.assignmentKind.quiz' => 'क्विझ',
			'common.enums.assignmentKind.practiceSet' => 'सराव संच',
			'common.enums.attendance.present' => 'हजर',
			'common.enums.attendance.late' => 'उशिरा',
			'common.enums.attendance.absent' => 'गैरहजर',
			'common.enums.doubtKind.doubt' => 'शंका',
			'common.enums.doubtKind.moreTime' => 'जास्त वेळ',
			'common.enums.doubtKind.markQuery' => 'गुणांबद्दल शंका',
			'common.format.relDay.today' => 'आज',
			'common.format.relDay.tomorrow' => 'उद्या',
			'common.format.relDay.yesterday' => 'काल',
			'common.format.due.none' => 'अंतिम तारीख नाही',
			'common.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'common.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'common.format.due.closedYesterday' => 'काल बंद झाले',
			'common.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'common.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'common.format.ago.now' => 'आत्ताच',
			'common.format.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'common.format.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'common.format.about.minutes' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'common.format.about.hours' => ({required Object h}) => 'सुमारे ${h} तास',
			'common.format.about.hoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे',
			'common.format.duration.minutes' => ({required Object m}) => '${m} मि',
			'common.format.duration.hours' => ({required Object h}) => '${h} तास',
			'common.format.duration.hoursMinutes' => ({required Object h, required Object m}) => '${h} तास ${m} मि',
			'common.format.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण', other: '${n} गुण', ), 
			'common.ui.tryAgain' => 'पुन्हा प्रयत्न करा',
			'common.ui.cancel' => 'रद्द करा',
			'common.ui.undo' => 'पूर्ववत करा',
			'common.ui.close' => 'बंद करा',
			'common.ui.soon' => 'लवकरच',
			'common.ui.search' => 'शोधा',
			'common.ui.stepLess' => 'एक पायरी कमी',
			'common.ui.stepMore' => 'एक पायरी जास्त',
			'common.ui.remove' => ({required Object label}) => '${label} काढा',
			'common.ui.folioNotConnected' => 'Folio अजून जोडलेले नाही. Folio सेवा सुरू झाली की हे चालेल.',
			'common.ui.doodleNotConnected' => 'Doodle अजून जोडलेले नाही. तुमचे शिक्षक तरीही मदत करू शकतात: शंका विभागातून त्यांना विचारा.',
			'common.ui.people' => ({required Object n}) => '${n} जण',
			'common.ui.morePeople' => ({required Object n}) => 'आणखी ${n} दाखवा',
			'common.ui.peopleFailed' => 'यादी लोड करता आली नाही.',
			'doubts.common.draft' => 'Folio कडून मसुदा बनवा',
			'doubts.common.sending' => 'पाठवत आहे…',
			'doubts.common.marking' => 'चिन्हांकित करत आहे…',
			'doubts.common.cancel' => 'रद्द करा',
			'doubts.common.dismiss' => 'बंद करा',
			'doubts.detail.opening' => 'संभाषण उघडत आहे…',
			'doubts.detail.replyHint' => ({required Object name}) => '${name} ला उत्तर द्या. ते आपल्या शंकांमध्ये पाहतील.',
			'doubts.detail.reply' => 'उत्तर द्या',
			'doubts.detail.inClass' => 'वर्गात',
			'doubts.detail.inClassNote' => ({required Object name}) => '‘वर्गात’ मुळे तुम्ही हे वर्गात समजावून सांगाल हे ${name} ला कळते.',
			'doubts.detail.doodleChat' => ({required Object name}) => 'Doodle चॅट · ${name} ने शेअर केले',
			'doubts.detail.notShared' => ({required Object name}) => '${name} ने Doodle चॅटमधून शंका विचारली, पण ते चॅट शेअर केले नाही.',
			'doubts.detail.thread' => 'संभाषण',
			'doubts.detail.noReplies' => 'अजून उत्तरे नाहीत. पहिले उत्तर तुमचे असेल.',
			'doubts.detail.doodle' => 'DOODLE',
			'doubts.detail.doodleHint' => ({required Object hint}) => 'DOODLE · सूचना ${hint}',
			'doubts.detail.teacherTag' => ({required Object name}) => '${name} · शिक्षक',
			'doubts.errors.load' => 'तुमच्या शंका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.detail' => 'ही शंका उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.send' => 'तुमचे उत्तर पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.errors.inClass' => 'हे वर्गासाठी चिन्हांकित करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'doubts.folio.reading' => 'Folio त्यांच्या शंका वाचत आहे…',
			'doubts.folio.reteach' => ({required Object text}) => 'पुन्हा शिकवा: ${text}',
			'doubts.folio.drafting' => 'Folio मसुदा लिहित आहे…',
			'doubts.folio.unavailable' => 'Folio आत्ता उत्तर देऊ शकला नाही. एका मिनिटाने पुन्हा प्रयत्न करा.',
			'doubts.folio.failed' => 'हे झाले नाही. पुन्हा प्रयत्न करा.',
			'doubts.folio.noVoice' => 'हा ब्राउझर वाचून दाखवू शकत नाही.',
			'doubts.folio.stop' => 'थांबवा',
			'doubts.folio.asking' => 'Folio ला विचारत आहे…',
			'doubts.folio.retry' => 'पुन्हा प्रयत्न करा',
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
			'doubts.inbox.title' => 'इनबॉक्स',
			'doubts.inbox.open' => 'खुल्या',
			'doubts.inbox.answered' => 'उत्तरे दिलेल्या',
			'doubts.inbox.answeredCount' => ({required Object n}) => 'उत्तरे दिलेल्या · ${n}',
			'doubts.inbox.emptyOpen' => 'इथे काहीही खुले नाही.',
			'doubts.inbox.emptyAnswered' => 'अजून उत्तर दिलेल्या शंका नाहीत. तुमची उत्तरे इथे दिसतील.',
			'doubts.inbox.showAll' => 'सर्व शंका दाखवा',
			'doubts.inbox.doodlePrefix' => 'Doodle:',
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
			'doubts.stats.settled' => 'या आठवड्यात Doodle ने स्वतः सोडवलेल्या शंका',
			'doubts.stats.passedOn' => 'तुमच्याकडे आलेल्या, अजून खुल्या',
			'doubts.stats.noReplies' => 'अजून उत्तरे नाहीत',
			'doubts.stats.median' => 'तुमच्या उत्तराचा मध्यम वेळ',
			'doubts.summary.caughtUp' => 'सगळे पाहून झाले. विद्यार्थ्यांच्या नवीन शंका इथे येतील.',
			'doubts.summary.open' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} खुली शंका', other: '${n} खुल्या शंका', ), 
			'doubts.summary.places' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} ठिकाणी', other: '${n} ठिकाणी', ), 
			'doubts.summary.count' => ({required Object doubts}) => '${doubts}.',
			'doubts.summary.inPlaces' => ({required Object doubts, required Object places}) => '${doubts}, ${places}.',
			'doubts.summary.mostIn' => ({required num n, required Object doubts, required Object places, required Object className, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.', other: '${doubts}, ${places}. सर्वाधिक: ${className} मधील ${n} विद्यार्थी ${where} वर.', ), 
			'doubts.summary.explainer' => 'वर्ग आणि असाइनमेंटच्या प्रश्नानुसार गटांत.',
			'doubts.summary.hear' => 'ऐका',
			'doubts.toasts.sent' => ({required Object name}) => 'पाठवले. ${name} यांना ते त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.replied' => ({required Object name}) => '${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.markedOne' => ({required Object name}) => 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${name} यांना मिळेल',
			'doubts.toasts.markedMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्याला मिळेल', other: 'वर्गासाठी चिन्हांकित केले. तुम्ही हे समजावून सांगाल अशी नोंद ${n} विद्यार्थ्यांना मिळेल', ), 
			'doubts.toasts.groupSentOne' => ({required Object name}) => 'पाठवले. ${name} यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल',
			'doubts.toasts.groupSentMany' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'पाठवले. ${n} विद्यार्थ्याला तुमचे उत्तर त्याच्या शंकांमध्ये दिसेल', other: 'पाठवले. ${n} विद्यार्थ्यांना तुमचे उत्तर त्यांच्या शंकांमध्ये दिसेल', ), 
			'errors.api.offline' => 'Tarklo पर्यंत पोहोचता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'errors.api.server' => 'Tarklo मध्ये काहीतरी अडचण आली. कृपया थोड्या वेळाने पुन्हा प्रयत्न करा.',
			'errors.api.failed' => 'काहीतरी चुकले. कृपया पुन्हा प्रयत्न करा.',
			'errors.api.cancelled' => 'विनंती रद्द केली.',
			'errors.api.requestFailed' => 'विनंती पूर्ण झाली नाही',
			'errors.auth.register' => 'नोंदणी होऊ शकली नाही.',
			'errors.auth.signIn' => 'साइन इन होऊ शकले नाही.',
			'errors.auth.google' => 'Google ने साइन इन होऊ शकले नाही.',
			'errors.auth.googleToken' => 'Google साइन-इनमधून ID टोकन मिळाले नाही.',
			'errors.auth.refresh' => 'सत्र नवे करता आले नाही.',
			'errors.auth.noRefreshToken' => 'रिफ्रेश टोकन सापडले नाही.',
			'errors.auth.me' => 'सध्याच्या वापरकर्त्याची माहिती मिळवता आली नाही.',
			'errors.auth.createUser' => 'वापरकर्ता तयार करता आला नाही.',
			'errors.auth.getUser' => 'वापरकर्त्याची माहिती मिळवता आली नाही.',
			'errors.auth.deleteUser' => 'वापरकर्ता हटवता आला नाही.',
			'errors.auth.getUsers' => 'वापरकर्त्यांची यादी मिळवता आली नाही.',
			'errors.auth.updateUser' => 'वापरकर्त्याची माहिती अपडेट करता आली नाही.',
			'errors.auth.weakPassword' => 'दिलेला पासवर्ड खूप कमकुवत आहे.',
			'errors.auth.emailInUse' => 'या ईमेलचे खाते आधीच अस्तित्वात आहे.',
			'errors.auth.userNotFound' => 'या ईमेलचा कोणताही वापरकर्ता सापडला नाही.',
			'errors.auth.wrongPassword' => 'या वापरकर्त्यासाठी चुकीचा पासवर्ड दिला.',
			'errors.auth.invalidEmail' => 'ईमेल पत्ता योग्य नाही.',
			'errors.auth.userDisabled' => 'हे वापरकर्ता खाते बंद केले आहे.',
			'errors.auth.tooManyRequests' => 'खूप विनंत्या झाल्या. नंतर पुन्हा प्रयत्न करा.',
			'errors.auth.notEnabled' => 'ईमेल आणि पासवर्डने साइन इन करणे सुरू केलेले नाही.',
			'errors.auth.invalidCredential' => 'दिलेली खात्याची माहिती चुकीची आहे किंवा कालबाह्य झाली आहे.',
			'errors.auth.unknown' => 'एक अज्ञात त्रुटी आली.',
			'errors.auth.signUpUnexpected' => 'साइन अप करताना अनपेक्षित त्रुटी आली',
			'errors.auth.signInUnexpected' => 'साइन इन करताना अनपेक्षित त्रुटी आली',
			'errors.auth.resetUnexpected' => 'पासवर्ड रीसेट ईमेल पाठवताना अनपेक्षित त्रुटी आली',
			'errors.auth.signOutFailed' => 'साइन आउट करताना त्रुटी आली',
			'folio.approval.waiting' => 'तुमच्या मंजुरीची वाट',
			'folio.approval.afterCall' => 'Folio ने अजून काहीही बदललेले नाही. कॉलनंतर इथे मंजूर करा.',
			'folio.approval.approved' => 'मंजूर',
			'folio.approval.rejected' => 'नामंजूर',
			'folio.approval.approve' => 'मंजूर करा',
			'folio.approval.reject' => 'नामंजूर करा',
			'folio.approval.approving' => 'करत आहे…',
			'folio.approval.failed' => 'हे झाले नाही. पुन्हा प्रयत्न करा.',
			'folio.approval.pendingTitle' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'मंजुरीसाठी ${n} बदल', other: 'मंजुरीसाठी ${n} बदल', ), 
			'folio.card.saveToBank' => 'संचात जतन करा',
			'folio.card.addToPaper' => 'प्रश्नपत्रिकेत जोडा',
			'folio.card.edit' => 'संपादित करा',
			'folio.card.report' => 'अहवाल',
			'folio.card.practiceBoth' => 'दोघांसाठी सराव संच बनवा',
			'folio.card.practice' => 'सराव संच बनवा',
			'folio.card.marks' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} गुण', other: '${value} गुण', ), 
			'folio.card.types.mcq' => 'MCQ',
			'folio.card.types.msq' => 'MSQ',
			'folio.card.types.nat' => 'संख्यात्मक',
			'folio.card.types.subjective' => 'लेखी',
			'folio.card.types.fillBlank' => 'रिकाम्या जागा',
			'folio.card.types.match' => 'जोड्या',
			'folio.card.types.ordering' => 'क्रम',
			'folio.card.types.group' => 'गट',
			'folio.card.difficulty.easy' => 'सोपे',
			'folio.card.difficulty.medium' => 'मध्यम',
			'folio.card.difficulty.hard' => 'कठीण',
			'folio.chats.newChat' => 'नवीन चॅट',
			'folio.chats.search' => 'चॅट शोधा',
			'folio.chats.loading' => 'तुमचे चॅट लोड होत आहेत…',
			'folio.chats.noMatchTitle' => ({required Object q}) => '“${q}” शी जुळणारे चॅट नाही.',
			'folio.chats.noMatchBody' => 'शीर्षक किंवा संदेशांमधले दुसरे शब्द वापरून पहा.',
			'folio.chats.clearSearch' => 'शोध पुसा',
			'folio.chats.emptyTitle' => 'अजून चॅट नाही.',
			'folio.chats.emptyBody' => 'Folio ला काहीतरी विचारा, चॅट इथे दिसेल.',
			'folio.chats.deleted' => 'चॅट हटवले',
			'folio.chats.noMessages' => 'अजून संदेश नाहीत',
			'folio.chats.rename' => 'नाव बदला',
			'folio.chats.delete' => 'हटवा',
			'folio.chats.moreFor' => ({required Object title}) => '${title} साठी आणखी पर्याय',
			'folio.chats.rowOpen' => ({required Object title}) => '${title}, उघडे आहे',
			'folio.chats.titleHint' => 'चॅटचे शीर्षक',
			'folio.chats.groups.today' => 'आज',
			'folio.chats.groups.yesterday' => 'काल',
			'folio.chats.groups.thisWeek' => 'या आठवड्यात',
			'folio.chats.groups.earlier' => 'आधी',
			'folio.composer.addContext' => 'संदर्भ जोडा',
			'folio.composer.hint' => 'Folio ला विचारा, किंवा वर्ग, विद्यार्थी किंवा फाइल जोडा',
			'folio.composer.disclaimer' => 'Folio मसुदा बनवतो; निर्णय तुम्ही घेता. तुम्ही पाठवेपर्यंत विद्यार्थ्यांकडे काहीही जात नाही.',
			'folio.composer.stop' => 'थांबवा',
			'folio.composer.send' => 'पाठवा',
			'folio.composer.stopTip' => 'Folio ची वाट पाहणे थांबवा',
			'folio.composer.sendTip' => 'पाठवा (Enter)',
			'folio.composer.talk' => 'Folio शी बोला',
			'folio.context.title' => 'Folio काय वापरत आहे',
			'folio.context.sub' => 'या चॅटचा संदर्भ. जे योग्य नाही ते काढून टाका.',
			'folio.context.empty' => 'अजून काही नाही. वर्ग, विद्यार्थी, असाइनमेंट किंवा फाइल जोडण्यासाठी संदेश बॉक्समधील + वापरा.',
			'folio.context.remove' => ({required Object label}) => '${label} काढा',
			'folio.context.removed' => ({required Object label}) => '${label} या चॅटमधून काढले',
			'folio.context.onlySees' => 'Folio फक्त तुमचे वर्ग, संच आणि इथले दस्तऐवज पाहू शकतो.',
			'folio.context.added' => ({required Object label}) => '${label}, जोडले आहे',
			'folio.context.dismiss' => 'बंद करा',
			'folio.docs.title' => 'तुमचे दस्तऐवज',
			'folio.docs.upload' => 'अपलोड करा',
			'folio.docs.uploading' => 'अपलोड होत आहे…',
			'folio.docs.sub' => 'Folio हे वाचतो आणि वापरलेल्या पानाचा संदर्भ देतो.',
			'folio.docs.emptyTitle' => 'अजून दस्तऐवज नाहीत.',
			'folio.docs.emptyBody' => 'Folio ने वाचण्यासाठी अभ्यासक्रम, एखादा धडा किंवा वर्कशीट अपलोड करा.',
			'folio.docs.deleteTitle' => 'हा दस्तऐवज हटवायचा?',
			'folio.docs.deleteBody' => ({required Object name}) => '${name} तुमच्या दस्तऐवजांमधून जाईल आणि Folio ते वापरणे थांबवेल. ज्या चॅटमध्ये त्याचा उल्लेख होता त्यांचा मजकूर तसाच राहील.',
			'folio.docs.deleteConfirm' => 'दस्तऐवज हटवा',
			'folio.docs.delete' => ({required Object name}) => '${name} हटवा',
			'folio.docs.pages' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} पान', other: '${n} पाने', ), 
			'folio.docs.status.uploaded' => 'अपलोड झाले · जोडले गेल्यावर Folio ते वाचेल',
			'folio.docs.status.reading' => 'Folio ते वाचत आहे',
			'folio.docs.status.ready' => 'तयार',
			'folio.docs.status.failed' => 'ही फाइल वाचता आली नाही. पुन्हा अपलोड करून पहा.',
			'folio.errors.chatsLoad' => 'तुमचे चॅट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.threadLoad' => 'हे चॅट उघडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.chatMissing' => 'हे चॅट आता इथे नाही. कदाचित ते हटवले गेले असेल.',
			'folio.errors.send' => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.contextSave' => 'Folio जे वापरत आहे ते अपडेट करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.rename' => 'चॅटचे नाव बदलता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.delete' => 'चॅट हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.docsLoad' => 'तुमचे दस्तऐवज लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.classesLoad' => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.studentsLoad' => 'विद्यार्थी लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.assignmentsLoad' => 'असाइनमेंट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.upload' => ({required Object name}) => '${name} अपलोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.errors.deleteDoc' => ({required Object name}) => '${name} हटवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'folio.format.due.none' => 'अंतिम तारीख नाही',
			'folio.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'folio.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'folio.format.due.closedYesterday' => 'काल बंद झाले',
			'folio.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'folio.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'folio.greeting.title' => 'आपण कशावर काम करूया?',
			'folio.greeting.titleNamed' => ({required Object name}) => '${name}, आपण कशावर काम करूया?',
			'folio.greeting.sub' => 'तुमच्या वर्गांबद्दल काहीही विचारा, किंवा यापैकी एकाने सुरुवात करा.',
			'folio.greeting.suggest.testChapter' => ({required Object className, required Object chapter}) => '${className} साठी ${chapter} वर 20 गुणांची चाचणी बनवा',
			'folio.greeting.suggest.testClass' => ({required Object name}) => '${name} साठी 20 गुणांची चाचणी बनवा',
			'folio.greeting.suggest.testAny' => 'माझ्या संचांतून 20 गुणांची चाचणी बनवा',
			'folio.greeting.suggest.testSub' => 'तुमच्या संचांतून प्रश्न निवडतो',
			'folio.greeting.suggest.mark' => ({required Object title}) => '${title} तपासायला मला मदत करा',
			'folio.greeting.suggest.markWritten' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} लेखी उत्तर बाकी', other: '${n} लेखी उत्तरे बाकी', ), 
			'folio.greeting.suggest.markCount' => ({required Object className, required Object n}) => '${className} मध्ये ${n} तपासायचे',
			'folio.greeting.suggest.markScheme' => 'गुणदान योजना लिहायला मला मदत करा',
			'folio.greeting.suggest.markSchemeSub' => 'लेखी प्रश्नासाठी',
			'folio.greeting.suggest.plan' => ({required Object title}) => 'उद्याचा पाठ आखा: ${title}',
			'folio.greeting.suggest.planMinutes' => ({required Object minutes}) => '${minutes} मिनिटे, एक्झिट तिकिटासह',
			'folio.greeting.suggest.planAny' => '40 मिनिटांचा पाठ आखा',
			'folio.greeting.suggest.planAnySub' => 'एक्झिट तिकिटासह',
			'folio.greeting.suggest.student' => ({required Object name, required Object chapter}) => '${name} ला ${chapter} मध्ये अडचण का येत आहे?',
			'folio.greeting.suggest.studentSub' => 'त्यांचे अलीकडचे काम पाहतो',
			'folio.greeting.suggest.studentAny' => 'या आठवड्यात कोणाला मदतीची गरज आहे?',
			'folio.greeting.suggest.studentAnySub' => 'तुमच्या सर्व वर्गांतील अलीकडचे गुण पाहतो',
			'folio.page.uploadDialog' => 'Folio साठी दस्तऐवज अपलोड करा',
			'folio.page.openFailed' => 'ती फाइल उघडता आली नाही. दुसरी फाइल वापरून पहा.',
			'folio.page.uploaded' => ({required Object name}) => '${name} अपलोड झाले',
			'folio.page.uploadedToChat' => ({required Object name}) => '${name} अपलोड झाले आणि या चॅटमध्ये जोडले',
			'folio.page.contextTitle' => 'संदर्भ आणि दस्तऐवज',
			'folio.page.contextSub' => 'या चॅटसाठी Folio काय वापरतो',
			'folio.page.contextLabel' => 'संदर्भ आणि दस्तऐवज',
			'folio.page.contextLabelUsed' => ({required Object n}) => 'संदर्भ आणि दस्तऐवज, ${n} वापरात',
			'folio.page.contextButton' => 'संदर्भ',
			'folio.page.contextButtonUsed' => ({required Object n}) => 'संदर्भ · ${n}',
			'folio.page.chats' => 'चॅट',
			'folio.page.closeChats' => 'चॅट बंद करा',
			'folio.page.chatsTitle' => ({required Object title}) => 'चॅट: ${title}',
			'folio.picker.aClass' => 'एक वर्ग',
			'folio.picker.aStudent' => 'एक विद्यार्थी',
			'folio.picker.anAssignment' => 'एक असाइनमेंट',
			'folio.picker.aDocument' => 'एक दस्तऐवज',
			'folio.picker.pickClassForStudent' => 'एक विद्यार्थी · त्याचा वर्ग निवडा',
			'folio.picker.pickClassForAssignment' => 'एक असाइनमेंट · वर्ग निवडा',
			'folio.picker.pickClass' => 'वर्ग निवडा',
			'folio.picker.noClasses' => 'अजून वर्ग नाहीत. वर्ग विभागात एक तयार करा.',
			'folio.picker.studentsIn' => ({required Object name}) => '${name} मधील विद्यार्थी',
			'folio.picker.noStudents' => ({required Object name}) => '${name} मध्ये अजून विद्यार्थी नाहीत.',
			'folio.picker.rollNo' => ({required Object rollNo}) => 'रोल नं. ${rollNo}',
			'folio.picker.assignmentsIn' => ({required Object name}) => '${name} मधील असाइनमेंट',
			'folio.picker.noAssignments' => ({required Object name}) => '${name} मध्ये अजून असाइनमेंट नाहीत.',
			'folio.picker.draft' => 'मसुदा',
			'folio.picker.documents' => 'तुमचे दस्तऐवज',
			'folio.picker.noDocuments' => 'अजून दस्तऐवज नाहीत.',
			'folio.picker.uploadFile' => 'फाइल अपलोड करा',
			'folio.picker.back' => 'मागे',
			'folio.picker.tryAgain' => 'पुन्हा प्रयत्न करा',
			'folio.picker.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} विद्यार्थी', other: '${n} विद्यार्थी', ), 
			'folio.status.ready' => 'तयार',
			'folio.status.reading' => 'तुमचा संदेश वाचत आहे',
			'folio.status.writing' => 'लिहीत आहे',
			'folio.status.done' => 'झाले',
			'folio.status.notConnected' => 'अजून जोडलेले नाही',
			'folio.thread.opening' => 'चॅट उघडत आहे…',
			'folio.thread.missingTitle' => 'हे चॅट आता इथे नाही.',
			'folio.thread.missingBody' => 'कदाचित ते हटवले गेले असेल.',
			'folio.thread.startNew' => 'नवीन चॅट सुरू करा',
			'folio.thread.emptyTitle' => 'इथे अजून काही नाही.',
			'folio.thread.emptyBody' => 'खाली Folio ला काहीतरी विचारा. वर्ग, विद्यार्थी किंवा फाइल + ने जोडा, म्हणजे तुम्हाला काय म्हणायचे आहे ते त्याला कळेल.',
			'folio.thread.sending' => 'पाठवत आहे…',
			'folio.thread.stoppedMine' => 'थांबवले. Folio याला उत्तर देणार नाही.',
			'folio.thread.tryAgain' => 'पुन्हा प्रयत्न करा',
			'folio.thread.copy' => 'कॉपी करा',
			'folio.thread.copied' => 'कॉपी झाले',
			'folio.thread.source' => ({required Object label}) => 'स्रोत: ${label}',
			'folio.thread.sourceOpen' => ({required Object label}) => 'स्रोत: ${label}. दस्तऐवज दाखवा',
			'folio.thread.hideSteps' => 'Folio ने ते कसे केले ते लपवा',
			'folio.thread.showSteps' => 'Folio ने ते कसे केले ते दाखवा',
			'folio.thread.stepsHeader' => ({required Object steps}) => 'Folio ने कसे केले · ${steps}',
			'folio.thread.steps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} पायरी', other: '${n} पायऱ्या', ), 
			'folio.thread.readingNote' => 'Folio तुमचा संदेश वाचत आहे',
			'folio.thread.stoppedNote' => 'थांबवले. Folio कदाचित हे पार्श्वभूमीत पूर्ण करेल; पाहण्यासाठी चॅट पुन्हा उघडा.',
			'folio.thread.cutOffNote' => 'Folio चे उत्तर पूर्ण होण्यापूर्वी कनेक्शन तुटले. पूर्ण उत्तर पाहण्यासाठी थोड्या वेळाने चॅट पुन्हा उघडा.',
			'folio.thread.failed' => 'Folio हे उत्तर पूर्ण करू शकले नाही. कृपया पुन्हा विचारा.',
			'folioVoice.examples.test.gloss' => 'उद्यासाठी विजेवर चाचणी बनव',
			'folioVoice.examples.test.what' => 'Folio तुमच्या संचांतून प्रश्न निवडतो, जमा करण्याची तारीख ठरवतो आणि चाचणी वाचून दाखवतो: वर्ग, प्रश्न, गुण, तारीख आणि कोणाला कळवले जाईल. तुम्ही “हो” म्हणाल तेव्हाच ती प्रसिद्ध होते.',
			'folioVoice.examples.attendance.gloss' => 'हजेरी घ्या, सगळे हजर आहेत',
			'folioVoice.examples.attendance.what' => 'Folio नावे तुमच्या वर्गयादीशी जुळवतो, कोण हजर आणि कोण गैरहजर ते वाचून दाखवतो, आणि तुम्ही “हो” म्हणालात तरच जतन करतो.',
			'folioVoice.examples.remind.gloss' => 'ज्यांनी जमा केले नाही त्या सर्वांना आठवण करून द्या',
			'folioVoice.examples.remind.what' => 'Folio ताजे असाइनमेंट कोणी जमा केले नाही ते शोधतो, नावे आणि संदेश वाचून दाखवतो, आणि तुम्ही “हो” म्हणालात तरच पाठवतो.',
			'folioVoice.examples.report.gloss' => 'माझा वर्ग कसा चालला आहे?',
			'folioVoice.examples.report.what' => 'फक्त वाचन. Folio अहवालातून सरासरी, सर्वात कमकुवत धडा आणि चुकलेले काम बोलून सांगतो. काहीही बदलत नाही, त्यामुळे पुष्टी करण्यासारखे काही नसते.',
			'folioVoice.examples.doubts.gloss' => 'विद्यार्थी कुठे अडकत आहेत?',
			'folioVoice.examples.doubts.what' => 'फक्त वाचन. Folio शंकांमधून विद्यार्थी कुठे अडकले आहेत ते बोलून सांगतो, आणि ते उघडण्यासाठी एक बटण देतो.',
			_ => null,
		} ?? switch (path) {
			'folioVoice.intro.title' => 'Folio शी हिंदी, हिंग्लिश किंवा इंग्रजीत बोला',
			'folioVoice.intro.body' => 'तुम्हाला जे हवे ते बोला: चाचणी तयार करा, हजेरी घ्या, ज्यांनी जमा केले नाही त्या विद्यार्थ्यांना आठवण करून द्या, किंवा वर्ग कसा चालला आहे ते विचारा. तुमचे शब्द Folio ला जसे ऐकू येतात तसे इथे दिसतात, आणि त्यांच्या खाली Folio ची उत्तरे.',
			'folioVoice.intro.ifYouSay' => 'तुम्ही म्हणालात तर',
			'folioVoice.intro.changes' => 'काहीतरी बदलते',
			'folioVoice.intro.readOnly' => 'फक्त वाचन',
			'folioVoice.intro.explains' => 'हे Folio काय करेल ते सांगते. मायकवर टॅप करून हे बोला; अजून काहीही झालेले नाही.',
			'folioVoice.intro.trySaying' => 'हे बोलून पहा',
			'folioVoice.mic.tipEnd' => 'संपवा',
			'folioVoice.mic.tipTalk' => 'बोला',
			'folioVoice.mic.labelEnd' => 'Folio शी बातचीत संपवा',
			'folioVoice.mic.labelTalk' => 'Folio शी बोला',
			'folioVoice.page.title' => 'Folio शी बोला',
			'folioVoice.page.back' => 'Folio चॅटवर परत जा',
			'folioVoice.page.typeInstead' => 'टाइप करा',
			'folioVoice.page.languageToast' => ({required Object language}) => 'तुम्ही ${language} बोललात तर Folio त्याच भाषेत उत्तर देईल. तुम्ही भाषा मिसळूही शकता.',
			'folioVoice.page.languageLabel' => ({required Object language}) => 'Folio ${language} मध्ये उत्तर देतो. भाषा बदला',
			'folioVoice.page.chatTitle' => 'Folio शी बातचीत',
			'folioVoice.page.mixed' => 'मिश्र',
			'folioVoice.readback.rows.change' => 'काय',
			'folioVoice.readback.rows.changeHint' => 'बदल, एका ओळीत: चाचणी, हजेरी, आठवण',
			'folioVoice.readback.rows.classroom' => 'वर्ग',
			'folioVoice.readback.rows.classroomHint' => 'कोणता वर्ग, आणि किती विद्यार्थी',
			'folioVoice.readback.rows.due' => 'केव्हा',
			'folioVoice.readback.rows.dueHint' => 'जमा करण्याची तारीख किंवा वेळ',
			'folioVoice.readback.rows.told' => 'कोणाला कळवले जाईल',
			'folioVoice.readback.rows.toldHint' => 'कोणत्या विद्यार्थ्यांना कळवले जाईल, कोणाला कळवायचे असल्यास',
			'folioVoice.readback.pill.none' => 'पुष्टी करण्यासारखे अजून काही नाही',
			'folioVoice.readback.pill.waiting' => 'तुमच्या “हो” ची वाट पाहत आहे',
			'folioVoice.readback.pill.confirmed' => 'पुष्टी झाली',
			'folioVoice.readback.pill.cancelled' => 'रद्द केले',
			'folioVoice.readback.titleLive' => 'तुम्ही “हो” म्हणाल तेव्हा Folio हे करेल',
			'folioVoice.readback.titleIdle' => 'कोणताही बदल करण्यापूर्वी Folio तो वाचून दाखवतो',
			'folioVoice.readback.yes' => 'हो, पुढे जा',
			'folioVoice.readback.cancel' => 'रद्द करा',
			'folioVoice.readback.orSay' => 'किंवा “हो” किंवा “नाही” म्हणा',
			'folioVoice.readback.note' => 'तुम्ही “हो” म्हणेपर्यंत काहीही बदलत नाही. जे प्रश्न फक्त वाचतात, जसे वर्ग कसा चालला आहे, त्यांना उत्तर मिळते, कार्ड नाही.',
			'folioVoice.readback.view' => 'Folio ने काय बनवले ते पहा',
			'folioVoice.readback.viewTitle' => 'Folio ने काय बनवले',
			'folioVoice.readback.viewSub' => 'नीट पाहून घ्या. तुमच्या होकाराशिवाय काहीही सेव्ह होणार नाही.',
			'folioVoice.side.responseTitle' => 'उत्तराची वेळ',
			'folioVoice.side.responseSub' => 'तुम्ही बोलणे थांबवल्यापासून Folio च्या पहिल्या शब्दापर्यंत.',
			'folioVoice.side.lastTurn' => 'मागची फेरी',
			'folioVoice.side.median' => 'मध्यक',
			'folioVoice.side.bars' => 'प्रत्येक फेरीसाठी एक पट्टी इथे दिसेल.',
			'folioVoice.side.didTitle' => 'Folio ने काय केले',
			'folioVoice.side.didSub' => 'Folio ने उचललेले प्रत्येक पाऊल, जसे घडले तसे.',
			'folioVoice.side.stepsEmptyTitle' => 'Folio काम करत असताना पायऱ्या इथे दिसतील.',
			'folioVoice.side.stepsEmptyBody' => 'प्रत्येक पायरीसोबत तिची वेळ दिसते. बदल तुमच्या “हो” ची वाट पाहतात.',
			'folioVoice.side.foot' => 'बदल तुमच्या “हो” ची वाट पाहतात. Folio फक्त तुमचे वर्ग आणि संच पाहतो.',
			'folioVoice.stage.unavailable' => 'Folio ला आत्ता ऐकू येत नाही: Folio सेवेने उत्तर दिले नाही. थोड्या वेळाने पुन्हा प्रयत्न करा, किंवा चॅटमध्ये Folio ला टाइप करा.',
			'folioVoice.stage.noMic' => 'Folio ला तुमचा मायक्रोफोन हवा आहे. ब्राउझरच्या अ‍ॅड्रेस बारमध्ये त्याला परवानगी द्या, मग मायकवर पुन्हा टॅप करा.',
			'folioVoice.stage.unsupported' => 'Folio शी बोलणे सध्या संगणकावर Chrome मध्ये चालते. या डिव्हाइसवर चॅटमध्ये Folio ला टाइप करा.',
			'folioVoice.stage.hint.interrupted' => 'थांबले. Folio ऐकत आहे.',
			'folioVoice.stage.hint.idle' => 'बोलण्यासाठी टॅप करा. Folio ला थांबवण्यासाठी केव्हाही मधेच बोला.',
			'folioVoice.stage.hint.connecting' => 'Folio शी जोडत आहे…',
			'folioVoice.stage.hint.listening' => 'ऐकत आहे. संपवण्यासाठी मायकवर टॅप करा.',
			'folioVoice.stage.hint.speaking' => 'Folio उत्तर देत आहे. मधेच थांबवण्यासाठी बोला.',
			'folioVoice.stage.hint.workingPractice' => 'Folio तुमचा सराव संच बनवत आहे. साधारण अर्धा मिनिट लागतो; कॉल चालू ठेवा.',
			'folioVoice.stage.hint.working' => 'Folio यावर काम करत आहे. साधारण अर्धा मिनिट लागतो; कॉल चालू ठेवा.',
			'folioVoice.stage.head.waiting' => 'Folio सेवेची वाट पाहत आहे',
			'folioVoice.stage.head.idle' => 'बोलण्यासाठी मायकवर टॅप करा',
			'folioVoice.stage.head.connecting' => 'जोडत आहे…',
			'folioVoice.stage.head.listening' => 'ऐकत आहे',
			'folioVoice.stage.head.speaking' => 'बोलत आहे',
			'folioVoice.stage.head.working' => 'काम सुरू आहे…',
			'folioVoice.stage.you' => 'तुम्ही',
			'home.doubts.overline' => 'Doodle कडून आलेल्या शंका',
			'home.doubts.empty' => 'Doodle ला एखाद्या विद्यार्थ्याची शंका सूचनांनी सोडवता आली नाही, तर ती शंका इथे तुमच्याकडे येते.',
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
			'home.folio.questionTonight' => 'आज रात्री आपण काय बनवू?',
			'home.folio.questionToday' => 'आज आपण काय बनवू?',
			'home.folio.open' => 'Folio उघडा',
			'home.folio.ask' => ({required Object label}) => 'Folio ला विचारा: ${label}',
			'home.folio.hint' => 'विचारा, किंवा विद्यार्थी, पेपर किंवा फाइल जोडा',
			'home.folio.send' => 'Folio ला पाठवा',
			'home.folio.suggest.recap' => ({required Object chapter}) => '${chapter} वर 10 मिनिटांची उजळणी',
			'home.folio.suggest.recapFor' => ({required Object className, required Object chapter}) => '${className} साठी ${chapter} वर 10 मिनिटांची उजळणी',
			'home.folio.suggest.feedback' => ({required Object title}) => '${title} साठी फीडबॅकचे मसुदे',
			'home.folio.suggest.warmUp' => ({required Object title}) => '${title} साठी वॉर्म-अप क्विझ',
			'home.folio.suggest.reportCard' => ({required Object name}) => '${name} चे रिपोर्ट कार्ड',
			'home.folio.suggest.defaults.0' => '10 प्रश्नांचा सराव संच',
			'home.folio.suggest.defaults.1' => 'माझ्या बँकमधून एक घटक चाचणी',
			'home.folio.suggest.defaults.2' => 'एका वर्गाची रिपोर्ट कार्डे',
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
			'landing.ais.overline' => 'दोन AI, एक वर्ग',
			'landing.ais.title' => 'Folio शिक्षकासोबत काम करतो. Doodle विद्यार्थ्यासोबत बसतो.',
			'landing.ais.lede' => 'ते कधीच एकमेकांची जागा घेत नाहीत. Folio मसुदे तयार करतो आणि निर्णय शिक्षकाचा असतो. Doodle सूचना देतो आणि विद्यार्थी स्वतः उत्तर शोधतो.',
			'landing.ais.folioTag' => 'स्टाफ रूममधला तुमचा चुणचुणीत सहकारी',
			'landing.ais.folioPoints.0' => 'तुमच्या प्रश्नसंचातून काही मिनिटांत प्रश्नपत्रिका बनवतो',
			'landing.ais.folioPoints.1' => 'कोणत्याही प्रश्नाचे नवे प्रकार बनवतो, बदल चिन्हांकित करून',
			'landing.ais.folioPoints.2' => 'गुण आणि अभिप्रायाचे मसुदे लिहितो. तुम्ही तपासा, सुधारा आणि जाहीर करा',
			'landing.ais.folioPoints.3' => 'सत्रातील प्रत्यक्ष कामावरून प्रगती पत्रके लिहितो',
			'landing.ais.doodleTag' => 'एक संयमी मोठा मित्र, केव्हाही',
			'landing.ais.doodlePoints.0' => 'उत्तर देण्याआधी सूचना देतो',
			'landing.ais.doodlePoints.1' => 'तुम्ही काय प्रयत्न केला ते विचारतो आणि जे बरोबर होते तिथून सुरुवात करतो',
			'landing.ais.doodlePoints.2' => 'एक-एक पाऊल, तुमच्या गतीने',
			'landing.ais.doodlePoints.3' => 'तुम्ही ज्या भाषेत विचार करता त्या भाषेत समजावतो',
			'landing.audience.teacher' => 'मी शिक्षक आहे',
			'landing.audience.student' => 'मी विद्यार्थी आहे',
			'landing.bento.banks.overline' => 'प्रश्नसंच',
			'landing.bento.banks.title' => 'तुम्ही तयार केलेला प्रत्येक प्रश्न, पुन्हा वापरण्यास तयार',
			'landing.bento.banks.body' => 'वर्ग, धडा आणि काठिण्यानुसार लावलेले. त्यात शोधा, गाळणी लावा, किंवा Folio ला संतुलित संच निवडू द्या.',
			'landing.bento.banks.tags.0' => 'ओमचा नियम',
			'landing.bento.banks.tags.1' => 'अपवर्तन',
			'landing.bento.banks.tags.2' => 'भिंगाचे सूत्र',
			'landing.bento.banks.tags.3' => 'विद्युत शक्ती',
			'landing.bento.banks.tags.4' => 'चुंबकत्व',
			'landing.bento.banks.tags.5' => 'इयत्ता 9',
			'landing.bento.banks.tags.6' => 'इयत्ता 10',
			'landing.bento.variants.overline' => 'प्रकार',
			'landing.bento.variants.title' => 'तीच पद्धत, नव्या संख्या',
			'landing.bento.variants.body' => 'फक्त मूल्ये बदलतात, आणि ती नेहमी दाखवली जातात, म्हणून तपासणी निष्पक्ष राहते.',
			'landing.bento.variants.resistance' => 'रोध',
			'landing.bento.variants.current' => 'विद्युतधारा',
			'landing.bento.marking.overline' => 'तपासणी',
			'landing.bento.marking.title' => 'Folio मसुदा बनवतो. निर्णय तुमचा.',
			'landing.bento.marking.body' => 'अभिप्राय जो काय बरोबर झाले त्यापासून सुरू होतो.',
			'landing.bento.reports.overline' => 'अहवाल',
			'landing.bento.reports.title' => 'प्रत्यक्ष कामातून रिपोर्ट कार्ड',
			'landing.bento.reports.body' => 'प्रत्येक गुण, प्रत्येक टिप्पणी, एका क्लिकमध्ये.',
			'landing.bento.plans.overline' => 'हजेरी आणि नियोजन',
			'landing.bento.plans.title' => 'उद्याची तयारी आधीच पूर्ण',
			'landing.bento.plans.topics.0' => 'अपवर्तन, भाग 2',
			'landing.bento.plans.topics.1' => 'भिंगाचे सूत्र',
			'landing.bento.plans.topics.2' => 'घटक चाचणीचा आढावा',
			'landing.chats.folio.context' => 'इयत्ता 10 B · भौतिकशास्त्र',
			'landing.chats.folio.ask' => 'उद्यासाठी Q4 चे 3 प्रकार बनव.',
			'landing.chats.folio.reply' => 'झाले. मी फक्त संख्या बदलल्या आहेत, त्यामुळे पद्धत तीच राहते.',
			'landing.chats.folio.keep' => 'तिन्ही ठेव.',
			'landing.chats.folio.added' => 'उद्याच्या प्रश्नपत्रिकेत जोडले. 5 पैकी 3 पूर्ण.',
			'landing.chats.doodle.context' => 'भौतिकशास्त्र · ओमचा नियम',
			'landing.chats.doodle.stuck' => 'मला Q4 समजत नाही.',
			'landing.chats.doodle.slow' => 'हळूहळू करूया. प्रश्नात कोणती दोन मूल्ये दिली आहेत?',
			'landing.chats.doodle.values' => 'R = 12 Ω आणि I = 0.5 A',
			'landing.chats.doodle.formula' => 'बरोबर, दोन्ही. आता सांग, कोणते सूत्र V, I आणि R ला जोडते?',
			'landing.closing.title' => 'तुमच्या संध्याकाळी परत मिळवा.',
			'landing.closing.lede' => 'काही मिनिटांत तुमचा पहिला वर्ग तयार करा. तुमचे स्वतःचे प्रश्न आणा, किंवा Folio पासून सुरुवात करा.',
			'landing.closing.getStarted' => 'सुरू करा',
			'landing.closing.signIn' => 'साइन इन',
			'landing.desk.sheet.student' => 'दिया एस. · इयत्ता 10 B',
			'landing.desk.sheet.test' => 'घटक चाचणी · ओमचा नियम',
			'landing.desk.sheet.q4' => 'प्र4. ',
			'landing.desk.sheet.question' => ({required Object resistance, required Object current}) => 'एका तारेचा रोध ${resistance} आहे आणि त्यातून ${current} विद्युतधारा वाहते. व्होल्टेज काढा.',
			'landing.desk.progress.title' => 'आज 5 पैकी 2 पूर्ण',
			'landing.desk.progress.line' => 'मग संध्याकाळ तुमची',
			'landing.desk.folio.line' => 'मी 10 B साठी Q4 चे 3 प्रकार बनवले आहेत. ठेवू, बदलू की काढून टाकू?',
			'landing.desk.folio.chips.0' => 'सर्व ठेवा',
			'landing.desk.folio.chips.1' => 'संपादित करा',
			'landing.desk.folio.chips.2' => 'काढा',
			'landing.desk.doodle.withStudent' => 'कबीरसोबत · Q4',
			'landing.desk.doodle.line' => 'विद्युतधारेसाठी तुला काय मिळाले? I = V / R वापरून बघ.',
			'landing.features.overline' => 'हे काय करते',
			'landing.features.title' => 'धड्यापासून प्रगती पत्रकापर्यंत, मधले सर्व काही.',
			'landing.footer.line' => 'शिकवणे म्हणजे फक्त कागदपत्रे नव्हे. Tarklo, म्हणजे तर्क लो: विचार करून उत्तर शोधा.',
			'landing.footer.madeFor' => 'शिक्षक आणि विद्यार्थ्यांसाठी बनवले',
			'landing.footer.productTitle' => 'उत्पादन',
			'landing.footer.folio' => 'शिक्षकांसाठी Folio',
			'landing.footer.doodle' => 'विद्यार्थ्यांसाठी Doodle',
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
			'landing.hero.badge' => 'Folio आणि Doodle यांना भेटा',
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
			'landing.how.steps.0.body' => 'तुमच्या प्रश्नसंचातून प्रश्न निवडा किंवा Folio ला सांगा. प्रकारांमुळे प्रत्येक विद्यार्थी प्रामाणिक राहतो, अतिरिक्त कामाशिवाय.',
			'landing.how.steps.1.title' => 'तपासा',
			'landing.how.steps.1.body' => 'विद्यार्थी कागदावर किंवा स्क्रीनवर जमा करतात. Folio गुण आणि अभिप्रायाचा मसुदा बनवतो; तुम्ही तपासून जाहीर करता.',
			'landing.how.steps.2.title' => 'वाढा',
			'landing.how.steps.2.body' => 'प्रत्येक विद्यार्थी जिथे अडला तिथून Doodle पुढे नेतो, आणि पुढच्या वर्गाआधी तुम्हाला कळते की कोणाला तुमची गरज आहे.',
			'landing.marquee.jobs.0' => 'प्रश्नपत्रिका',
			'landing.marquee.jobs.1' => 'नवीन प्रकार',
			'landing.marquee.jobs.2' => 'तपासणी आणि अभिप्राय',
			'landing.marquee.jobs.3' => 'प्रगती पत्रक',
			'landing.marquee.jobs.4' => 'उपस्थिती',
			'landing.marquee.jobs.5' => 'धड्यांची योजना',
			'landing.marquee.jobs.6' => 'प्रश्नसंच',
			'landing.marquee.jobs.7' => 'वैयक्तिक शिकवणी',
			'landing.nav.sections.ais' => 'Folio आणि Doodle',
			'landing.nav.sections.how' => 'हे कसे काम करते',
			'landing.nav.sections.features' => 'हे काय करते',
			'landing.nav.sections.students' => 'विद्यार्थ्यांसाठी',
			'landing.nav.getStarted' => 'सुरू करा',
			'landing.nav.signIn' => 'साइन इन',
			'landing.nav.openMenu' => 'मेनू उघडा',
			'landing.nav.closeMenu' => 'मेनू बंद करा',
			'landing.nav.home' => 'Tarklo मुख्यपृष्ठ',
			'landing.nav.language' => 'भाषा',
			'landing.studentDemo.place' => 'भौतिकशास्त्र · 10 पैकी प्रश्न 4',
			'landing.studentDemo.time' => 'सुमारे 3 मिनिटे',
			'landing.studentDemo.question' => ({required Object resistance, required Object current}) => 'एका तारेचा रोध ${resistance} आहे आणि त्यातून ${current} विद्युतधारा वाहते. त्याच्या दोन टोकांमधील व्होल्टेज किती?',
			'landing.studentDemo.reply.right' => 'हो. 0.5 × 12 = 6, म्हणजे व्होल्टेज 6 V आहे. छान केलेस.',
			'landing.studentDemo.reply.close' => 'जवळपास. तू 12 ला 0.5 ने भागलेस. त्याऐवजी गुणून बघ: V = I × R.',
			'landing.studentDemo.reply.miss' => 'अगदी बरोबर नाही. कोणते सूत्र V, I आणि R ला जोडते?',
			'landing.students.overline' => 'विद्यार्थ्यांसाठी',
			'landing.students.title' => 'एका वेळी एक प्रश्न. लाल बॅज नाहीत.',
			'landing.students.lede' => 'विद्यार्थ्यांच्या स्क्रीन जाणूनबुजून शांत ठेवल्या आहेत. एखादे उत्तर निवडा आणि Doodle कसा प्रतिसाद देतो ते पहा.',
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
			'papers.folio.draftLine' => ({required Object marks}) => 'मी ही प्रश्नपत्रिका तयार करू का? मी तुमच्या प्रश्नसंचांतून ${marks} गुणांनुसार प्रश्न निवडेन, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.',
			'papers.folio.draftNotConnected' => 'Folio अजून जोडलेला नाही. Folio सेवा सुरू झाल्यावर हे काम करेल.',
			'papers.folio.setBReady' => 'Set B तयार आहे: तेच प्रश्न आणि गुण, प्रत्येक पर्यायांची यादी नव्या क्रमाने. उत्तरसूची त्यानुसार बदलते.',
			'papers.folio.setBNotConnected' => 'Set B मधील संख्या बदलण्यासाठी Folio लागतो, जो अजून जोडलेला नाही. Folio सेवा सुरू झाल्यावर हे काम करेल.',
			'papers.folio.setBOffer' => 'दुसरा सेट हवा का, म्हणजे शेजारी बसलेल्यांना वेगळी प्रश्नपत्रिका मिळेल? मी पर्याय फेरबदल करेन आणि संख्या बदलेन.',
			'papers.folio.draftButton' => 'Folio कडून तयार करून घ्या',
			'papers.folio.setBButton' => 'Set B बनवा',
			'papers.folio.makingSetB' => 'Set B बनत आहे…',
			'papers.form.title' => 'नवीन प्रश्नपत्रिका',
			'papers.form.lead' => 'मूलभूत गोष्टी ठरवा. नंतर काहीही बदलता येईल.',
			'papers.form.titleLabel' => 'शीर्षक',
			'papers.form.titleHint' => 'मासिक चाचणी · नोव्हेंबर',
			'papers.form.classLabel' => 'वर्ग',
			'papers.form.time' => 'वेळ (मिनिटे)',
			'papers.form.marks' => 'एकूण गुण',
			'papers.form.folioTitle' => 'Folio ला तयार करू द्या',
			'papers.form.folioBody' => 'Folio गुणांनुसार तुमच्या प्रश्नसंचांतून प्रश्न निवडतो, सोपे, मध्यम आणि कठीण यांच्या मिश्रणासह.',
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
			'papers.time.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'papers.time.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'papers.time.ago.today' => 'आज',
			'papers.time.ago.tomorrow' => 'उद्या',
			'papers.time.ago.yesterday' => 'काल',
			'papers.time.edited.now' => 'आत्ताच बदलले',
			'papers.time.edited.yesterday' => 'काल बदलले',
			'papers.time.edited.when' => ({required Object when}) => '${when} बदलले',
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
			'reports.chapters.sub' => 'सरासरी गुण. एखाद्यावर क्लिक करून Folio ला त्याबद्दल विचारा.',
			'reports.chapters.emptyTitle' => 'अजून धडे नाहीत',
			'reports.chapters.emptyBody' => 'उत्तरे तपासली जातात तसे धडे भरत जातात.',
			'reports.chapters.ask' => ({required Object name}) => 'Folio ला ${name} बद्दल विचारा',
			'reports.chapters.paler' => 'फिकट पट्ट्या 60% पेक्षा कमी आहेत.',
			'reports.chapters.tip' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${name}: ${n} उत्तरावर ${pct}', other: '${name}: ${n} उत्तरांवर ${pct}', ), 
			'reports.chapters.rowLabel' => ({required Object name, required Object pct}) => '${name}, ${pct}. Folio ला याबद्दल विचारा',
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
			_ => null,
		} ?? switch (path) {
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
			'reports.folio.action' => 'सराव संच बनवा',
			'reports.folio.asking' => 'Folio ला विचारत आहे…',
			'reports.folio.weakest' => 'सर्वात कमकुवत धडा',
			'reports.folio.focusOverline' => ({required Object name}) => 'Folio · ${name}',
			'reports.folio.focusAll' => ({required num n, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', other: '${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', ), 
			'reports.folio.focusIn' => ({required num n, required Object className, required Object name, required Object pct}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरावर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', other: '${className} मध्ये ${name} ची सरासरी ${n} उत्तरांवर ${pct} आहे. Folio त्यावर एक छोटा सराव संच बनवू शकते, सोपे प्रश्न आधी.', ), 
			'reports.folio.weakAll' => ({required Object name, required Object pct}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.folio.weakAllIn' => ({required Object name, required Object pct, required Object className}) => 'तुमच्या सर्व वर्गांमध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर (${className}). पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.folio.weakIn' => ({required Object className, required Object name, required Object pct}) => '${className} मध्ये ${name} हा सर्वात कमकुवत धडा आहे, ${pct} वर. पुढच्या चाचणीआधी Folio त्यावर एक छोटा सराव संच बनवू शकते.',
			'reports.folio.none' => 'अजून कोणताही धडा वेगळा दिसत नाही. आणखी उत्तरे तपासली की पुन्हा पाहण्यासारखा धडा इथे दिसेल.',
			'reports.folio.studentRead' => ({required Object name}) => '${name} बद्दल Folio चे मत',
			'reports.folio.studentBody' => ({required Object name}) => '${name} बद्दल Folio चे मत इथे येईल: काय चांगले चालले आहे, कोणत्या धड्यावर काम करायचे आणि त्याला जुळणारा सराव संच.',
			'reports.folio.reading' => ({required Object name}) => 'Folio ${name} चा अहवाल वाचत आहे…',
			'reports.folio.nextStep' => ({required Object text}) => 'पुढे: ${text}',
			'reports.folio.openChat' => 'Folio मध्ये उघडा',
			'reports.folio.unavailable' => 'Folio आत्ता उत्तर देऊ शकला नाही. एका मिनिटाने पुन्हा प्रयत्न करा.',
			'reports.folio.failed' => 'हे झाले नाही. पुन्हा प्रयत्न करा.',
			'reports.folio.retry' => 'पुन्हा प्रयत्न करा',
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
			'reports.student.drafting' => ({required Object name}) => 'Folio ${name} बद्दल नोटचा मसुदा बनवत आहे',
			'reports.student.noteTitle' => 'पालकांसाठी नोट',
			'reports.student.noteBody' => ({required Object name}) => 'Folio ${name} च्या अहवालावरून नोटचा मसुदा बनवते; तुम्ही त्यात बदल करता, मग ती ${name} च्या प्रोफाइलवरील पालकांच्या संपर्कावर जाते.',
			'reports.student.onTimeOf' => ({required Object total, required Object done}) => '${total} पैकी ${done}',
			'reports.student.nothingDue' => 'अजून काही जमा करायचे नाही',
			'reports.student.neverLate' => 'कधीही उशीर नाही',
			'reports.student.late' => ({required Object n}) => '${n} उशिरा',
			'reports.student.missing' => ({required Object n}) => '${n} जमा नाही',
			'reports.student.classAverage' => ({required Object pct}) => 'वर्गाची सरासरी ${pct}',
			'reports.student.doodle' => 'Doodle सोबत सराव',
			'reports.student.notTracked' => 'अजून नोंदवले जात नाही',
			'reports.student.doodleNote' => 'सराव नोंदवला जाऊ लागला की Doodle सोबतचे मिनिटे इथे दिसतील',
			'reports.student.standing' => 'वर्गातील स्थान',
			'reports.student.standingNone' => 'अजून पुरेसे गुण नाहीत',
			'reports.student.standingLine' => ({required Object className, required Object total, required Object rank}) => '${className} मध्ये सरासरीनुसार ${total} पैकी क्रमांक ${rank}',
			'reports.student.noteHint' => ({required Object name}) => 'Folio ने हे ${name} च्या अहवालावरून लिहिले आहे. ते तपासा, मग पालकांना पाठवायच्या संदेशात कॉपी करा.',
			'reports.student.copy' => 'कॉपी करा',
			'reports.student.copied' => 'नोट कॉपी झाली',
			'reports.student.again' => 'पुन्हा लिहा',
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
			'reports.watchlist.working' => 'Folio काम करत आहे',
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
			'shell.account.account' => 'खाते',
			'shell.account.profile' => 'प्रोफाइल आणि सेटिंग्ज',
			'shell.account.myProgress' => 'माझी प्रगती',
			'shell.account.searchQuestions' => 'प्रश्न शोधा',
			'shell.account.language' => ({required Object name}) => 'भाषा · ${name}',
			'shell.account.languageTitle' => 'भाषा',
			'shell.account.dayTheme' => 'दिवसाची थीम',
			'shell.account.eveningTheme' => 'संध्याकाळची थीम',
			'shell.account.signOut' => 'साइन आउट',
			'shell.nav.today' => 'आज',
			'shell.nav.classes' => 'वर्ग',
			'shell.nav.doubts' => 'शंका',
			'shell.nav.banks' => 'प्रश्नसंच',
			'shell.nav.banksShort' => 'संच',
			'shell.nav.papers' => 'पेपर',
			'shell.nav.reports' => 'अहवाल',
			'shell.nav.homework' => 'गृहपाठ',
			'shell.nav.progress' => 'प्रगती',
			'shell.nav.home' => 'Tarklo, आजच्या पेजवर जा',
			'shell.notifications.title' => 'सूचना',
			'shell.notifications.unread' => ({required Object n}) => 'सूचना, ${n} न वाचलेल्या',
			'shell.notifications.failedTitle' => 'सूचना लोड होऊ शकल्या नाहीत.',
			'shell.notifications.failedBody' => 'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'shell.notifications.emptyTitle' => 'सर्व पाहून झाले',
			'shell.notifications.open' => 'उघडा',
			'shell.notifications.newCount' => ({required Object n}) => '${n} नवीन',
			'shell.notifications.markAll' => 'सर्व वाचल्या म्हणून खूण करा',
			'shell.notifications.markedAll' => 'सर्व वाचल्या म्हणून खूण केली',
			'shell.notifications.help' => 'यांचा अर्थ',
			'shell.notifications.settings' => 'सूचना सेटिंग्ज',
			'shell.notifications.tabs.all' => 'सर्व',
			'shell.notifications.tabs.needsYou' => 'तुमची गरज',
			'shell.notifications.tabs.toDo' => 'करायचे',
			'shell.notifications.tabs.fromFolio' => 'Folio कडून',
			'shell.notifications.tabs.fromDoodle' => 'Doodle कडून',
			'shell.notifications.groups.today' => 'आज',
			'shell.notifications.groups.yesterday' => 'काल',
			'shell.notifications.groups.earlier' => 'आधी',
			'shell.notifications.retry' => 'पुन्हा प्रयत्न करा',
			'shell.notifications.emptyTeacher' => 'आत्ता तुमची गरज नाही. गुण तयार झाले किंवा विद्यार्थी अडकले की Folio तुम्हाला सांगेल.',
			'shell.notifications.emptyStudent' => 'काही नवीन नाही. शिक्षकांनी उत्तर दिले किंवा गुण आले की Doodle तुम्हाला सांगेल.',
			'shell.notifications.emptyTab' => 'इथे काही नाही',
			'shell.notifications.emptyTabBody' => 'या यादीत आत्ता काही नाही.',
			'shell.notifications.older' => 'जुन्या पहा',
			'shell.notifications.quiet' => 'सकाळी 7 पर्यंत शांत',
			'shell.notifications.quietOn' => 'सकाळी 7 पर्यंत शांत · चालू',
			'shell.notifications.quietOnToast' => 'सकाळी 7 पर्यंत पॉप-अप नाहीत. सगळे इथे येत राहील.',
			'shell.notifications.quietOffToast' => 'पॉप-अप पुन्हा चालू',
			'shell.notifications.more' => 'अधिक',
			'shell.notifications.markRead' => 'वाचली म्हणून खूण करा',
			'shell.notifications.markUnread' => 'न वाचलेली म्हणून खूण करा',
			'shell.notifications.remove' => 'ही काढा',
			'shell.notifications.removed' => 'काढली',
			'shell.notifications.actionFailed' => 'हे झाले नाही. पुन्हा प्रयत्न करा.',
			'shell.notifications.dismiss' => 'बाजूला करा',
			'shell.notifications.close' => 'बंद करा',
			'shell.notifications.justNow' => 'आत्ताच',
			'shell.notifications.actions.review' => 'पाहा',
			'shell.notifications.actions.reply' => 'उत्तर द्या',
			'shell.notifications.actions.start' => 'सुरू करा',
			'shell.notifications.actions.seeMarks' => 'गुण पाहा',
			'shell.notifications.actions.openWork' => 'उघडा',
			'shell.notificationsHelp.back' => 'सूचनांकडे परत',
			'shell.notificationsHelp.teacherIntro' => 'प्रत्येक प्रकारच्या सूचनेचा स्वतःचा रंग आहे, त्यामुळे वाचण्याआधीच एका नजरेत ती कशाबद्दल आहे ते कळते.',
			'shell.notificationsHelp.studentIntro' => 'प्रत्येक प्रकारच्या सूचनेचा स्वतःचा रंग आहे, त्यामुळे एका नजरेत कळते.',
			'shell.notificationsHelp.folio' => 'Folio',
			'shell.notificationsHelp.folioBody' => 'Folio ने पूर्ण केलेले practice set आणि मसुदे. पाहण्यासाठी उघडा; काहीही आपोआप लागू होत नाही.',
			'shell.notificationsHelp.needsYou' => 'तुमची गरज',
			'shell.notificationsHelp.needsYouBody' => 'विद्यार्थ्यांच्या शंका आणि त्यांचे पाठपुरावे. हे \'तुमची गरज\' मध्ये असतात.',
			'shell.notificationsHelp.workIn' => 'जमा झालेले काम',
			'shell.notificationsHelp.workInBody' => 'काम जमा होईल तसे.',
			'shell.notificationsHelp.schedule' => 'वेळापत्रक',
			'shell.notificationsHelp.scheduleBody' => 'आठवणी, अंतिम तारखा आणि पाठवलेले गुण.',
			'shell.notificationsHelp.activity' => 'वर्गातील घडामोडी',
			'shell.notificationsHelp.activityBody' => 'पोस्ट, नवीन सदस्य आणि बाकी सर्व.',
			'shell.notificationsHelp.doodle' => 'Doodle',
			'shell.notificationsHelp.doodleBody' => 'Doodle कडून सराव आणि मदत. कधीही टोकणे नाही.',
			'shell.notificationsHelp.teachers' => 'शिक्षक',
			'shell.notificationsHelp.teachersBody' => 'तुमच्या शंकांची उत्तरे आणि नवीन गृहपाठ.',
			'shell.notificationsHelp.goodNews' => 'चांगली बातमी',
			'shell.notificationsHelp.goodNewsBody' => 'गुण आले आणि जास्त वेळ मिळाला.',
			'shell.notificationsHelp.posts' => 'वर्गाच्या पोस्ट',
			'shell.notificationsHelp.postsBody' => 'तुमच्या वर्गांच्या घोषणा.',
			'shell.notificationsHelp.tipsTitle' => 'उपयोगी गोष्टी',
			'shell.notificationsHelp.tipOpen' => 'सूचना उघडल्यावर ती वाचलेली होते.',
			'shell.notificationsHelp.tipMenu' => 'सूचनेवरील … ने ती न वाचलेली करा किंवा काढा.',
			'shell.notificationsHelp.tipQuiet' => 'सकाळी 7 पर्यंत शांत पॉप-अप थांबवते. सगळे इथे येत राहते.',
			'shell.notificationsHelp.tipSettings' => ({required Object place}) => 'ईमेलवर काय यावे ते ${place} → सूचना मध्ये निवडा.',
			'shell.notificationsHelp.placeTeacher' => 'प्रोफाइल आणि सेटिंग्ज',
			'shell.notificationsHelp.placeStudent' => 'प्रोफाइल',
			'shell.roles.teacher' => 'शिक्षक',
			'shell.roles.student' => 'विद्यार्थी',
			'student.classes.classwork.emptyTitle' => 'अजून वर्गकार्य नाही',
			'student.classes.classwork.emptyBody' => 'या वर्गाचा गृहपाठ, चाचण्या आणि सराव इथे दिसतील.',
			'student.classes.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'student.classes.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण', other: '${n} गुण', ), 
			'student.classes.errors.loadClasses' => 'तुमचे वर्ग लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.noClassForCode' => 'या कोडचा कोणताही वर्ग सापडला नाही. शिक्षकांकडून कोड तपासून घ्या.',
			'student.classes.errors.codeTooShort' => 'कोडची सर्व 6 अक्षरे टाका.',
			'student.classes.errors.offline' => 'Tarklo शी संपर्क होऊ शकला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.join' => ({required Object name}) => '${name} मध्ये सामील होता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.mute' => ({required Object title}) => '${title} च्या सूचना बंद करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.unmute' => ({required Object title}) => '${title} च्या सूचना सुरू करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.leave' => ({required Object title}) => '${title} सोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.stream' => 'वर्गाची स्ट्रीम लोड करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.materials' => 'साहित्य लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.people' => 'या वर्गात कोण आहे ते लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.comment' => 'तुमची टिप्पणी पोस्ट करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.openFile' => ({required Object name}) => '${name} उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.classes.errors.openLink' => 'ही लिंक उघडता आली नाही. शिक्षकांना ती तपासायला सांगा.',
			'student.classes.errors.timetable' => 'वेळापत्रक लोड करता आले नाही.',
			'student.classes.format.relDay.today' => 'आज',
			'student.classes.format.relDay.tomorrow' => 'उद्या',
			'student.classes.format.relDay.yesterday' => 'काल',
			'student.classes.format.due.none' => 'अंतिम तारीख नाही',
			'student.classes.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'student.classes.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'student.classes.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'student.classes.format.due.closedYesterday' => 'काल बंद झाले',
			'student.classes.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'student.classes.header.code' => ({required Object code}) => 'कोड ${code}',
			'student.classes.header.muted' => 'सूचना बंद',
			'student.classes.header.mute' => 'या वर्गाच्या सूचना बंद करा',
			'student.classes.header.unmute' => 'या वर्गाच्या सूचना सुरू करा',
			'student.classes.header.leave' => 'वर्ग सोडा',
			'student.classes.header.more' => ({required Object title}) => '${title} साठी आणखी पर्याय',
			'student.classes.header.dismiss' => 'बंद करा',
			'student.classes.join.title' => 'वर्गात सामील व्हा',
			'student.classes.join.codeHint' => 'शिक्षकांचा 6 अक्षरी कोड टाका.',
			'student.classes.join.find' => 'वर्ग शोधा',
			'student.classes.join.finding' => 'शोधत आहे…',
			'student.classes.join.found' => 'वर्ग सापडला',
			'student.classes.join.sees' => ({required Object name, required Object teacher}) => 'तुम्हाला ${name} वर्गाचा गृहपाठ दिसेल, आणि ${teacher} तुमचे काम आणि तुम्ही पाठवलेल्या शंका पाहू शकतात.',
			'student.classes.join.students' => ({required num n, required Object value}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${value} विद्यार्थी', other: '${value} विद्यार्थी', ), 
			'student.classes.join.join' => 'सामील व्हा',
			'student.classes.join.joining' => 'सामील होत आहे…',
			'student.classes.join.notMine' => 'हा माझा नाही',
			'student.classes.join.youAreIn' => ({required Object name}) => 'तुम्ही ${name} मध्ये आहात',
			'student.classes.join.startHomework' => 'गृहपाठ सुरू करा',
			'student.classes.join.another' => 'दुसऱ्या वर्गात सामील व्हा',
			'student.classes.join.open' => ({required Object title}) => '${title} उघडा',
			'student.classes.join.codeLetter' => ({required Object n}) => 'कोडचे अक्षर ${n}',
			'student.classes.kinds.practice' => 'सराव',
			'student.classes.kinds.worksheet' => 'वर्कशीट',
			'student.classes.kinds.test' => 'चाचणी',
			'student.classes.kinds.quiz' => 'क्विझ',
			'student.classes.kinds.practiceSet' => 'सराव संच',
			'student.classes.leave.title' => ({required Object title}) => '${title} सोडायचा?',
			'student.classes.leave.body' => ({required Object teacher}) => 'तुम्हाला त्याचा गृहपाठ आणि पोस्ट दिसणे बंद होईल. तुमचे जुने गुण ${teacher} यांच्याकडेच राहतील. तुम्ही कोडने पुन्हा सामील होऊ शकता.',
			'student.classes.leave.confirm' => 'वर्ग सोडा',
			'student.classes.leave.yourTeacher' => 'तुमचे शिक्षक',
			'student.classes.list.toDo' => ({required Object n}) => '${n} करायचे',
			'student.classes.list.allDone' => 'सर्व पूर्ण',
			'student.classes.list.muted' => 'सूचना बंद',
			'student.classes.materials.emptyTitle' => 'अजून साहित्य नाही',
			'student.classes.materials.emptyBody' => 'तुमच्या शिक्षकांच्या नोंदी, व्हिडिओ आणि लिंक इथे दिसतील.',
			'student.classes.materials.open' => 'उघडा',
			'student.classes.materials.opening' => 'उघडत आहे…',
			'student.classes.materials.askDoodle' => 'याबद्दल Doodle ला विचारा',
			'student.classes.materials.doodleOff' => ({required Object title}) => 'Doodle अजून जोडलेला नाही, त्यामुळे तो ${title} समजावून सांगू शकत नाही. शिक्षक तरीही मदत करू शकतात: त्यांना शंका विभागातून विचारा.',
			'student.classes.materials.kindFile' => 'फाइल',
			'student.classes.materials.kindPdf' => 'PDF',
			'student.classes.materials.kindImage' => 'इमेज',
			'student.classes.materials.kindVideo' => 'व्हिडिओ',
			'student.classes.materials.kindLink' => 'लिंक',
			'student.classes.page.title' => 'वर्ग',
			'student.classes.page.subtitle' => 'तुमचे वर्ग, तुमच्या शिक्षकांच्या पोस्ट आणि त्यांनी शेअर केलेले साहित्य.',
			'student.classes.page.loading' => 'तुमचे वर्ग लोड होत आहेत…',
			'student.classes.page.noClassesTitle' => 'तुम्ही अजून कोणत्याही वर्गात नाही',
			'student.classes.page.noClassesBody' => '‘वर्गात सामील व्हा’ मध्ये शिक्षकांचा 6 अक्षरी कोड टाका. त्यांचा गृहपाठ आणि पोस्ट इथे दिसतील.',
			'student.classes.page.you' => 'तुम्ही',
			'student.classes.page.youInitial' => 'तु',
			'student.classes.people.emptyTitle' => 'इथे अजून कोणीही नाही',
			'student.classes.people.emptyBody' => 'तुमचे शिक्षक आणि वर्गमित्र इथे दिसतील.',
			'student.classes.people.teacher' => 'शिक्षक',
			'student.classes.people.teachers' => 'शिक्षक',
			'student.classes.people.classmates' => 'वर्गमित्र',
			'student.classes.people.noClassmates' => 'अजून वर्गमित्र नाहीत.',
			'student.classes.people.you' => '(तुम्ही)',
			'student.classes.people.privacy' => 'वर्गमित्रांना तुमचे फक्त पहिले नाव दिसते. तुमचे गुण आणि Doodle चॅट खाजगी आहेत.',
			'student.classes.status.todo' => 'करायचे',
			'student.classes.status.started' => 'सुरू केले',
			'student.classes.status.startedOf' => ({required Object total, required Object done}) => 'सुरू केले · ${total} पैकी ${done}',
			'student.classes.status.waiting' => 'गुणांची प्रतीक्षा',
			'student.classes.status.handedLate' => 'उशिरा जमा केले',
			'student.classes.status.missed' => 'राहिले',
			'student.classes.status.marked' => 'तपासले',
			'student.classes.status.canHandIn' => ({required Object date}) => 'तुम्ही हे ${date} पर्यंत अजूनही जमा करू शकता.',
			'student.classes.status.noDueDate' => 'अंतिम तारीख नाही',
			'student.classes.status.todayAt' => ({required Object time}) => 'आज, ${time}',
			'student.classes.status.tomorrowAt' => ({required Object time}) => 'उद्या, ${time}',
			'student.classes.stream.emptyTitle' => 'अजून पोस्ट नाहीत',
			'student.classes.stream.emptyBody' => 'तुमच्या शिक्षकांच्या नोंदी आणि गृहपाठ इथे दिसतील.',
			'student.classes.stream.pinned' => 'पिन केलेले',
			'student.classes.stream.posting' => 'पोस्ट होत आहे…',
			'student.classes.stream.addComment' => 'वर्गासाठी टिप्पणी लिहा',
			'student.classes.stream.post' => 'पोस्ट करा',
			'student.classes.stream.comingUp' => 'येणारे काम',
			'student.classes.stream.nothingDue' => 'काहीही जमा करायचे नाही.',
			'student.classes.stream.timetable' => 'वेळापत्रक',
			'student.classes.stream.noTimetable' => 'या आठवड्यात वेळापत्रकात कोणताही वर्ग नाही.',
			'student.classes.stream.open' => ({required Object label}) => '${label} उघडा',
			'student.classes.tabs.stream' => 'स्ट्रीम',
			'student.classes.tabs.classwork' => 'वर्गकार्य',
			'student.classes.tabs.materials' => 'साहित्य',
			'student.classes.tabs.people' => 'लोक',
			'student.classes.toasts.muted' => ({required Object title}) => 'सूचना बंद केल्या: ${title}',
			'student.classes.toasts.unmuted' => ({required Object title}) => 'सूचना पुन्हा सुरू: ${title}',
			'student.classes.toasts.left' => ({required Object title}) => 'तुम्ही वर्ग सोडला: ${title}',
			'student.classes.toasts.joined' => ({required Object title}) => 'सामील झालात: ${title}',
			'student.classes.toasts.commentPosted' => 'वर्गात टिप्पणी पोस्ट केली',
			'student.classes.waiting.none' => 'अजून काहीही प्रतीक्षेत नाही. नवीन गृहपाठ इथे दिसेल.',
			'student.classes.waiting.noneTeacher' => ({required Object teacher}) => 'अजून काहीही प्रतीक्षेत नाही. ${teacher} यांचा गृहपाठ इथे दिसेल.',
			'student.classes.waiting.one' => ({required Object title}) => '${title} तुमची वाट पाहत आहे.',
			'student.classes.waiting.oneDue' => ({required Object title, required Object due}) => '${title} तुमची वाट पाहत आहे, ${due}.',
			'student.classes.waiting.more' => ({required Object n}) => 'त्यानंतर आणखी ${n}.',
			'student.doodle.chats.empty' => 'अजून चॅट नाहीत. तुम्ही Doodle ला जे विचारता ते इथे दिसेल.',
			'student.doodle.chats.newChat' => 'नवीन चॅट',
			'student.doodle.chats.groups.today' => 'आज',
			'student.doodle.chats.groups.yesterday' => 'काल',
			'student.doodle.chats.groups.earlier' => 'त्याआधी',
			'student.doodle.chats.untitledVoice' => 'Doodle शी संभाषण',
			'student.doodle.chats.untitledChat' => 'Doodle शी चॅट',
			'student.doodle.chats.talkWhen' => ({required Object when}) => 'संभाषण · ${when}',
			'student.doodle.composer.close' => 'बंद करा',
			'student.doodle.composer.addPhoto' => 'फोटो जोडा',
			'student.doodle.composer.hint' => 'Doodle ला विचारा, कोणत्याही भाषेत',
			'student.doodle.composer.talk' => 'बोला',
			'student.doodle.composer.footer' => 'Doodle सूचना देतो, उत्तरे नाही. तुमच्या शिक्षकांकडे काहीही पाठवण्यापूर्वी तो तुम्हाला विचारतो.',
			'student.doodle.composer.sendTip' => 'पाठवा (Enter)',
			'student.doodle.composer.send' => 'पाठवा',
			'student.doodle.connection.reply' => 'Doodle अजून जोडलेले नाही, त्यामुळे ते उत्तर देऊ शकत नाही. तुमचा संदेश इथे सेव्ह आहे. आत्ता अडला असाल, तर शंका या भागातून तुमच्या शिक्षकांना विचारा.',
			'student.doodle.connection.photo' => 'Doodle जोडले गेले की तुमच्या कृतीचे फोटो वाचेल. आत्ता तुम्ही कुठे अडलात ते लिहा, किंवा शंका या भागातून तुमच्या शिक्षकांना विचारा.',
			'student.doodle.connection.voice' => 'Doodle जोडले गेले की त्याच्याशी बोलता येईल. आत्ता तुमचा प्रश्न लिहा, किंवा शंका या भागातून तुमच्या शिक्षकांना विचारा.',
			'student.doodle.connection.sets' => 'Doodle जोडले गेले की तुमचे गेलेले गुण पाहून सराव संच बनवू शकेल.',
			'student.doodle.connection.question' => 'Doodle अजून जोडलेले नाही, त्यामुळे ते उत्तर देऊ शकत नाही. तुमचा संदेश सेव्ह आहे. तुम्ही त्याऐवजी तुमच्या शिक्षकांना विचारू शकता.',
			'student.doodle.connection.voicePane' => 'Doodle चा आवाज अजून जोडलेला नाही, त्यामुळे तो ऐकू किंवा बोलू शकत नाही. तुमचे प्रश्न सेव्ह करण्यासाठी चॅट वापरा, किंवा तुमच्या शिक्षकांना विचारा.',
			'student.doodle.conversation.opening' => 'तुमचे चॅट उघडत आहे…',
			'student.doodle.conversation.hints' => 'सूचना, उत्तरे नाही',
			'student.doodle.conversation.goToQuestion' => 'प्रश्नाकडे जा',
			'student.doodle.conversation.talkInstead' => 'बोलून विचारा',
			'student.doodle.conversation.helloTitle' => 'आज आपण काय शिकतोय?',
			'student.doodle.conversation.helloTitleName' => ({required Object name}) => '${name}, आज आपण काय शिकतोय?',
			'student.doodle.conversation.helloSub' => 'तुमच्या गृहपाठाबद्दल, एखाद्या धड्याबद्दल किंवा जे चुकले त्याबद्दल विचारा.',
			'student.doodle.conversation.empty' => 'या चॅटमध्ये अजून काही नाही. खाली Doodle ला विचारा.',
			'student.doodle.conversation.hint' => ({required Object hint}) => 'सूचना ${hint}',
			'student.doodle.conversation.thinking' => 'Doodle विचार करत आहे',
			'student.doodle.errors.chats' => 'तुमचे चॅट लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.thread' => 'हे चॅट उघडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.chatMissing' => 'हे चॅट आता इथे नाही.',
			'student.doodle.errors.send' => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.context' => 'तुमचे सराव संच लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.question' => 'हा प्रश्न लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.questionMissing' => 'हा प्रश्न आता इथे नाही.',
			'student.doodle.errors.sendFailed' => 'ते पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.doubt' => 'ते तुमच्या शिक्षकांना पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.photo' => 'फोटो जोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.errors.writeQuestion' => 'तुम्हाला काय विचारायचे आहे ते लिहा.',
			'student.doodle.escalation.sent' => 'तुमच्या शिक्षकांना पाठवले',
			'student.doodle.escalation.canHelp' => 'तुमचे शिक्षक यात मदत करू शकतात',
			'student.doodle.escalation.sending' => 'पाठवत आहे…',
			'student.doodle.escalation.sendMine' => 'माझ्या शिक्षकांना पाठवा',
			'student.doodle.escalation.askDoubts' => 'शंकांमध्ये विचारा',
			'student.doodle.escalation.notNow' => 'आत्ता नाही',
			'student.doodle.escalation.failed' => 'पाठवता आले नाही. पुन्हा प्रयत्न करा.',
			'student.doodle.escalation.openDoubts' => 'माझ्या शंका उघडा',
			'student.doodle.format.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'student.doodle.format.afterDoubt' => 'तुमच्या शंकेनंतर',
			'student.doodle.format.handedIn' => 'जमा केले',
			'student.doodle.page.chatsTitle' => 'तुमचे चॅट',
			'student.doodle.page.chatsSub' => 'लिहून आणि बोलून केलेले, आणि प्रत्येकाचा निकाल',
			'student.doodle.page.sideTitle' => 'सराव आणि Doodle',
			'student.doodle.page.sideSub' => 'सराव संच, आजचा तुमचा वेळ आणि Doodle कसे काम करतो',
			'student.doodle.page.sideButton' => 'सराव संच आणि Doodle कसे काम करतो',
			'student.doodle.question.chat.askAbout' => 'या प्रश्नाबद्दल Doodle ला विचारा.',
			'student.doodle.question.chat.hintsNot' => 'Doodle सूचना देतो, उत्तरे नाही.',
			'student.doodle.question.chat.thinking' => 'Doodle विचार करत आहे',
			'student.doodle.question.chat.canHelp' => ({required Object teacher}) => '${teacher} यात मदत करू शकतात',
			'student.doodle.question.chat.canHelpYours' => 'तुमचे शिक्षक यात मदत करू शकतात',
			'student.doodle.question.chat.ask' => ({required Object teacher}) => '${teacher} यांना विचारा',
			'student.doodle.question.chat.askYours' => 'तुमच्या शिक्षकांना विचारा',
			'student.doodle.question.chat.notNow' => 'आत्ता नाही',
			'student.doodle.question.chat.hint' => ({required Object hint}) => 'सूचना ${hint}',
			'student.doodle.question.chat.input' => 'Doodle ला विचारा…',
			'student.doodle.question.chat.sendToDoodle' => 'Doodle ला पाठवा',
			'student.doodle.question.chat.quick.hint' => 'आणखी एक सूचना',
			'student.doodle.question.chat.quick.why' => 'असे का?',
			'student.doodle.question.chat.quick.ask' => 'शिक्षकांना विचारायचे आहे',
			'student.doodle.question.handoff.yourQuestion' => 'तुमचा प्रश्न',
			'student.doodle.question.handoff.ask' => ({required Object teacher}) => 'तुम्हाला ${teacher} यांना काय विचारायचे आहे?',
			'student.doodle.question.handoff.askYours' => 'तुम्हाला तुमच्या शिक्षकांना काय विचारायचे आहे?',
			'student.doodle.question.handoff.doodleAdds' => 'Doodle जोडतो',
			'student.doodle.question.handoff.share' => 'या प्रश्नासाठी Doodle सोबतचे माझे चॅट शेअर करा',
			'student.doodle.question.handoff.nothingToShare' => 'शेअर करण्यासारखे अजून काही नाही.',
			'student.doodle.question.handoff.sendTo' => ({required Object teacher}) => '${teacher} यांना पाठवा',
			'student.doodle.question.handoff.sendToYours' => 'तुमच्या शिक्षकांना पाठवा',
			'student.doodle.question.handoff.sending' => 'पाठवत आहे…',
			'student.doodle.question.handoff.notNow' => 'आत्ता नाही',
			'student.doodle.question.handoff.replied' => ({required Object teacher}) => '${teacher} यांनी उत्तर दिले आहे. खाली वाचा.',
			'student.doodle.question.handoff.repliedYours' => 'तुमच्या शिक्षकांनी उत्तर दिले आहे. खाली वाचा.',
			'student.doodle.question.handoff.sent' => ({required Object teacher}) => '${teacher} यांना पाठवले. त्यांचे उत्तर इथे दिसेल.',
			'student.doodle.question.handoff.sentYours' => 'तुमच्या शिक्षकांना पाठवले. त्यांचे उत्तर इथे दिसेल.',
			'student.doodle.question.handoff.tryNext' => 'तोपर्यंत पुढचा प्रश्न करून पहा',
			'student.doodle.question.note.answerSoFar' => ({required Object summary}) => 'आतापर्यंतचे उत्तर: ${summary}',
			'student.doodle.question.note.photo' => 'कृतीच्या फोटोसह',
			'student.doodle.question.note.hints' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'Doodle कडून ${n} सूचना मिळाली', other: 'Doodle कडून ${n} सूचना मिळाल्या', ), 
			'student.doodle.question.page.opening' => 'प्रश्न उघडत आहे…',
			'student.doodle.question.page.hints' => 'सूचना, उत्तरे नाही',
			'student.doodle.question.page.tapTalk' => 'माइक टॅप करा आणि बोला',
			'student.doodle.question.page.chatTab' => 'चॅट',
			'student.doodle.question.page.voiceTab' => 'आवाज',
			'student.doodle.question.side.back' => 'कामाकडे परत',
			'student.doodle.question.side.readOnly' => ({required Object teacher}) => 'जमा केले आहे, त्यामुळे हे उत्तर तसेच राहील. Doodle आणि ${teacher} तरीही ते समजून घ्यायला तुम्हाला मदत करू शकतात.',
			'student.doodle.question.side.readOnlyYours' => 'जमा केले आहे, त्यामुळे हे उत्तर तसेच राहील. Doodle आणि तुमचे शिक्षक तरीही ते समजून घ्यायला तुम्हाला मदत करू शकतात.',
			'student.doodle.question.side.check' => 'तपासा',
			'student.doodle.question.side.saved' => 'सेव्ह झाले. Doodle जोडले गेले की ते तपासेल.',
			'student.doodle.question.side.saveFailed' => 'तुमचे उत्तर सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doodle.question.side.working' => 'तुमची कृती',
			'student.doodle.question.side.workingAsked' => ({required Object teacher}) => '${teacher} यांनी यात तुमची कृती मागितली आहे. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो.',
			'student.doodle.question.side.workingAskedYours' => 'तुमच्या शिक्षकांनी यात तुमची कृती मागितली आहे. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो.',
			'student.doodle.question.side.workingOptional' => ({required Object teacher}) => 'ऐच्छिक. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो, आणि तुम्ही सांगितले तर ${teacher} यांना ती दिसते.',
			'student.doodle.question.side.workingOptionalYours' => 'ऐच्छिक. तुम्ही कुठवर आला आहात ते पाहण्यासाठी Doodle ती वाचतो, आणि तुम्ही सांगितले तर तुमच्या शिक्षकांना ती दिसते.',
			'student.doodle.question.side.noPhoto' => 'तुमच्या कृतीचा फोटो नाही.',
			'student.doodle.question.side.step' => ({required Object number}) => 'प्रश्न ${number}',
			_ => null,
		} ?? switch (path) {
			'student.doodle.question.side.stepDone' => ', पूर्ण',
			'student.doodle.question.side.stepCurrent' => ', सध्याचा',
			'student.doodle.question.side.yourTeacher' => 'तुमचे शिक्षक',
			'student.doodle.question.voice.title' => 'Doodle सोबत बोलून समजून घ्या',
			'student.doodle.question.voice.body' => 'कोणत्याही भाषेत. Doodle तुमची कृती वाचतो, एकावेळी एक सूचना देतो, आणि काहीही जमा होण्यापूर्वी तुमचे उत्तर तुम्हाला वाचून दाखवतो.',
			'student.doodle.question.voice.useChat' => 'त्याऐवजी चॅट वापरा',
			'student.doodle.question.voice.tried' => 'Doodle ला अजून ऐकता येत नाही. काहीही रेकॉर्ड किंवा पाठवले गेले नाही.',
			'student.doodle.question.voice.prompt' => 'बोलण्यासाठी टॅप करा, कोणत्याही भाषेत. तुमच्या होकाराशिवाय काहीही जमा होत नाही.',
			'student.doodle.question.voice.mic' => 'Doodle शी बोला',
			'student.doodle.side.setsTitle' => 'सराव संच',
			'student.doodle.side.setsSub' => 'तुमच्या शिक्षकांकडून, तुमच्यासाठी पाठवलेले.',
			'student.doodle.side.setsEmpty' => 'सध्या तुमच्या शिक्षकांकडून कोणतेही सराव संच नाहीत.',
			'student.doodle.side.today' => 'आज',
			'student.doodle.side.notTracked' => 'अजून मोजले जात नाही',
			'student.doodle.side.todayHelp' => 'Doodle जोडले गेले की तुमच्या शाळेच्या रोजच्या मर्यादेच्या तुलनेत Doodle सोबतचे तुमचे मिनिटे इथे दिसतील.',
			'student.doodle.side.how' => 'Doodle कसे काम करतो',
			'student.doodle.side.rules.0' => 'गृहपाठात Doodle सूचना देतो आणि प्रश्न विचारतो. तो उत्तरे देत नाही.',
			'student.doodle.side.rules.1' => 'चाचणीत शिक्षकांनी सांगितले तर Doodle बंद असतो.',
			'student.doodle.side.rules.2' => 'सूचना पुरेशा नसतील तर Doodle तुमची शंका तुमच्या शिक्षकांकडे पाठवण्याची तयारी दाखवतो. तुमच्या होकाराशिवाय काहीही जात नाही.',
			'student.doodle.side.rules.3' => 'तुमचे चॅट खाजगी आहेत. शिक्षक ते तेव्हाच पाहतात जेव्हा तुम्ही एखाद्या शंकेसोबत ते शेअर करता.',
			'student.doodle.side.from' => ({required Object teacher}) => '${teacher} यांच्याकडून',
			'student.doodle.side.fromYours' => 'तुमच्या शिक्षकांकडून',
			'student.doodle.side.resume' => 'सुरू ठेवा',
			'student.doodle.side.start' => 'सुरू करा',
			'student.doodle.suggestions.lostTitle' => ({required Object title}) => '${title} मध्ये जे गुण गेले ते पाहूया',
			'student.doodle.suggestions.lostDetail' => ({required Object total, required Object score}) => 'तुम्हाला ${total} पैकी ${score} मिळाले',
			'student.doodle.suggestions.lostPrompt' => ({required Object title}) => '${title} मध्ये जे गुण गेले ते समजायला मला मदत करा.',
			'student.doodle.suggestions.reviseTitle' => ({required Object title}) => '${title} ची उजळणी करा',
			'student.doodle.suggestions.revisePrompt' => ({required Object title}) => '${title} ची उजळणी करायला मला मदत करा.',
			'student.doodle.suggestions.finishTitle' => ({required Object title}) => '${title} पूर्ण करायला मदत करा',
			'student.doodle.suggestions.startTitle' => ({required Object title}) => '${title} सुरू करायला मदत करा',
			'student.doodle.suggestions.finishPrompt' => ({required Object title}) => '${title} पूर्ण करायला मला मदत करा. मला सूचना द्या, उत्तर नको.',
			'student.doodle.suggestions.startPrompt' => ({required Object title}) => '${title} सुरू करायला मला मदत करा. मला सूचना द्या, उत्तर नको.',
			'student.doodle.suggestions.explainTitle' => 'वर्गातले काहीतरी समजावून सांगा',
			'student.doodle.suggestions.explainDetail' => 'कोणताही धडा, तुमच्या भाषेत',
			'student.doodle.suggestions.explainPrompt' => 'वर्गातले हे सोप्या शब्दांत समजावून सांगाल का: ',
			'student.doubts.actions.thanks' => 'धन्यवाद, समजले',
			'student.doubts.actions.saving' => 'सेव्ह होत आहे…',
			'student.doubts.actions.stillConfused' => 'अजूनही गोंधळ आहे',
			'student.doubts.actions.tryAgain' => 'Doodle सोबत पुन्हा करून पहा',
			'student.doubts.actions.addDetail' => ({required Object teacher}) => '${teacher} यांच्यासाठी आणखी तपशील जोडा',
			'student.doubts.actions.addDetailYours' => 'तुमच्या शिक्षकांसाठी आणखी तपशील जोडा',
			'student.doubts.actions.reply' => ({required Object teacher}) => '${teacher} यांना उत्तर द्या',
			'student.doubts.actions.replyYours' => 'तुमच्या शिक्षकांना उत्तर द्या',
			'student.doubts.actions.send' => 'पाठवा',
			'student.doubts.actions.sending' => 'पाठवत आहे…',
			'student.doubts.actions.withdraw' => 'मला समजले, ही शंका मागे घ्या',
			'student.doubts.actions.withdrawing' => 'मागे घेत आहे…',
			'student.doubts.actions.stillConfusedStart' => 'मला अजूनही समजत नाही की ',
			'student.doubts.errors.load' => 'तुमच्या शंका लोड करता आल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doubts.errors.open' => 'ही शंका उघडता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doubts.errors.missing' => 'ही शंका आता इथे नाही.',
			'student.doubts.errors.solve' => 'सुटले म्हणून खूण करता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doubts.errors.withdraw' => 'शंका मागे घेता आली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doubts.errors.reply' => 'तुमचे उत्तर पाठवता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.doubts.list.openTab' => 'खुले',
			'student.doubts.list.solvedTab' => 'सुटलेले',
			'student.doubts.list.loading' => 'तुमच्या शंका लोड होत आहेत…',
			'student.doubts.list.openTitle' => 'काहीही खुले नाही',
			'student.doubts.list.openBody' => 'Doodle ने एखादी शंका तुमच्या शिक्षकांकडे पाठवली की ती त्यांच्या उत्तरासह इथे दिसते.',
			'student.doubts.list.solvedTitle' => 'अजून काही सुटलेले नाही',
			'student.doubts.list.solvedBody' => 'तुम्ही सुटले म्हणून खूण केलेल्या शंका इथे येतील.',
			'student.doubts.list.foot' => 'आधी Doodle ला विचारा. सूचना पुरेशा नसतील तर Doodle तुमची शंका पुढे पाठवण्याची तयारी दाखवतो, तुम्ही कुठे अडलात त्यासह. ती फक्त त्या शिक्षकांनाच दिसते.',
			'student.doubts.notes.waiting' => ({required Object teacher}) => '${teacher} यांच्या उत्तराची वाट पाहत आहोत. उत्तर आले की तुम्हाला सूचना मिळेल.',
			'student.doubts.notes.waitingYours' => 'तुमच्या शिक्षकांच्या उत्तराची वाट पाहत आहोत. उत्तर आले की तुम्हाला सूचना मिळेल.',
			'student.doubts.notes.sent' => ({required Object teacher}) => '${teacher} यांना पाठवले. उत्तर आले की तुम्हाला सूचना मिळेल.',
			'student.doubts.notes.sentYours' => 'तुमच्या शिक्षकांना पाठवले. उत्तर आले की तुम्हाला सूचना मिळेल.',
			'student.doubts.notes.inClass' => ({required Object teacher}) => '${teacher} हे वर्गात समजावून सांगतील.',
			'student.doubts.notes.inClassYours' => 'तुमचे शिक्षक हे वर्गात समजावून सांगतील.',
			'student.doubts.page.title' => 'माझ्या शंका',
			'student.doubts.page.subtitle' => 'Doodle ने तुमच्या शिक्षकांना पाठवलेल्या शंका आणि त्यांची उत्तरे.',
			'student.doubts.page.askDoodle' => 'आधी Doodle ला विचारा',
			'student.doubts.status.waiting' => 'प्रतीक्षेत',
			'student.doubts.status.answered' => 'उत्तर मिळाले',
			'student.doubts.status.inClass' => 'वर्गात',
			'student.doubts.status.solved' => 'सुटले',
			'student.doubts.status.withdrawn' => 'मागे घेतले',
			'student.doubts.thread.you' => 'तुम्ही',
			'student.doubts.thread.me' => 'मी',
			'student.doubts.thread.yourTeacher' => 'तुमचे शिक्षक',
			'student.doubts.thread.theQuestion' => 'प्रश्न',
			'student.doubts.thread.opening' => 'शंका उघडत आहे…',
			'student.doubts.thread.noneTitle' => 'कोणतीही शंका उघडलेली नाही',
			'student.doubts.thread.noneBody' => 'कुठे अडलात का? आधी Doodle ला विचारा. सूचना पुरेशा नसतील तर Doodle ती शंका तुमच्या शिक्षकांकडे पाठवू शकतो.',
			'student.doubts.thread.nonePick' => 'उत्तरे पाहण्यासाठी यादीतून एक निवडा.',
			'student.doubts.thread.openChat' => 'Doodle सोबतचे तुमचे चॅट उघडा',
			'student.doubts.thread.sending' => 'पाठवत आहे…',
			'student.doubts.thread.doodleAdded' => ({required Object teacher}) => ' ने ${teacher} यांच्यासाठी जोडले',
			'student.doubts.thread.doodleAddedYours' => ' ने तुमच्या शिक्षकांसाठी जोडले',
			'student.doubts.toasts.sent' => ({required Object teacher}) => '${teacher} यांना पाठवले',
			'student.doubts.toasts.sentYours' => 'तुमच्या शिक्षकांना पाठवले',
			'student.doubts.toasts.solved' => 'सुटले म्हणून खूण केली',
			'student.doubts.toasts.withdrawn' => 'शंका मागे घेतली',
			'student.doubts.where.aboutMark' => 'एका गुणाबद्दल',
			'student.doubts.where.aboutMarkOf' => ({required Object base}) => '${base} · गुणाबद्दल',
			'student.doubts.where.moreTime' => 'आणखी वेळ मागितला',
			'student.doubts.where.moreTimeFor' => ({required Object title}) => '${title} साठी आणखी वेळ',
			'student.doubts.where.fromDoodle' => 'Doodle सोबतच्या चॅटमधून',
			'student.doubts.where.notHomework' => 'गृहपाठातून नाही',
			'student.doubts.where.todayAt' => ({required Object time}) => 'आज, ${time}',
			'student.doubts.where.yesterday' => 'काल',
			'student.homework.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'student.homework.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण', other: '${n} गुण', ), 
			'student.homework.counts.things' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} काम', other: '${n} कामे', ), 
			'student.homework.counts.aboutMinutes' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'student.homework.counts.aboutHours' => ({required Object h}) => 'सुमारे ${h} तास',
			'student.homework.counts.aboutHoursMinutes' => ({required Object h, required Object m}) => 'सुमारे ${h} तास ${m} मिनिटे',
			'student.homework.detail.actions.startTest' => 'चाचणी सुरू करा',
			'student.homework.detail.actions.start' => 'सुरू करा',
			'student.homework.detail.actions.continueWork' => 'पुढे सुरू ठेवा',
			'student.homework.detail.actions.seeMarks' => 'गुण पहा',
			'student.homework.detail.actions.seeAnswers' => 'माझी उत्तरे पहा',
			'student.homework.detail.actions.doNow' => 'आत्ता करा',
			'student.homework.detail.actions.askMore' => 'आणखी वेळ मागा',
			'student.homework.detail.actions.asked' => ({required Object teacher}) => 'तुम्ही ${teacher} यांना आणखी वेळ मागितला आहे. उत्तर माझ्या शंकांमध्ये येईल.',
			'student.homework.detail.actions.openDoubts' => 'माझ्या शंका उघडा',
			'student.homework.detail.ask.title' => ({required Object teacher}) => '${teacher} यांना आणखी वेळ मागा',
			'student.homework.detail.ask.body' => ({required Object title}) => '${title}. आणखी वेळ का हवा आणि कधीपर्यंत जमा कराल ते सांगा.',
			'student.homework.detail.ask.bodyDue' => ({required Object title, required Object date}) => '${title} ची अंतिम तारीख ${date} होती. आणखी वेळ का हवा आणि कधीपर्यंत जमा कराल ते सांगा.',
			'student.homework.detail.ask.hint' => 'त्या आठवड्यात गैरहजर राहावे लागले. शुक्रवारपर्यंत जमा करता येईल का?',
			'student.homework.detail.ask.cancel' => 'रद्द करा',
			'student.homework.detail.ask.send' => ({required Object teacher}) => '${teacher} यांना पाठवा',
			'student.homework.detail.ask.sending' => 'पाठवत आहे…',
			'student.homework.detail.ask.sent' => ({required Object teacher}) => '${teacher} यांना पाठवले',
			'student.homework.detail.facts.type' => 'प्रकार',
			'student.homework.detail.facts.questions' => 'प्रश्न',
			'student.homework.detail.facts.time' => 'वेळ',
			'student.homework.detail.facts.timeValue' => ({required Object n}) => 'सुमारे ${n} मिनिटे',
			'student.homework.detail.facts.score' => 'गुण',
			'student.homework.detail.facts.why' => 'का',
			'student.homework.detail.facts.whyValue' => 'तुमच्या एका शंकेनंतर पाठवले',
			'student.homework.detail.facts.lateWork' => 'उशिरा जमा',
			'student.homework.detail.facts.lateStill' => ({required Object teacher}) => '${teacher} यांच्याकडे अजूनही जमा करता येईल',
			'student.homework.detail.facts.lateUntil' => ({required Object teacher, required Object date}) => '${teacher} यांच्याकडे ${date} पर्यंत जमा करता येईल',
			'student.homework.detail.notes.yourTeacher' => 'तुमचे शिक्षक',
			'student.homework.detail.notes.yourTeacherCap' => 'तुमचे शिक्षक',
			'student.homework.detail.notes.from' => ({required Object teacher}) => '${teacher} यांच्याकडून',
			'student.homework.detail.notes.noteFrom' => ({required Object teacher}) => '${teacher} यांची नोंद',
			'student.homework.detail.notes.doodleOn' => 'यात Doodle सूचना देऊन मदत करू शकतो. तो उत्तरे देत नाही.',
			'student.homework.detail.notes.doodleOffTest' => 'या चाचणीत Doodle बंद आहे.',
			'student.homework.detail.notes.doodleOff' => 'यात Doodle बंद आहे.',
			'student.homework.empty.todoTitle' => 'सध्या करण्यासारखे काही नाही.',
			'student.homework.empty.todoBody' => 'तुमच्या शिक्षकांचा नवीन गृहपाठ इथे दिसेल.',
			'student.homework.empty.doneTitle' => 'अजून काहीही जमा केलेले नाही.',
			'student.homework.empty.doneBody' => 'तुम्ही जमा केलेले काम इथे दिसेल, आणि गुण जाहीर झाले की गुणही.',
			'student.homework.empty.missedTitle' => 'काहीही राहिलेले नाही.',
			'student.homework.empty.missedBody' => 'जे जमा करायचे होते ते सर्व जमा झाले आहे.',
			'student.homework.errors.load' => 'तुमचा गृहपाठ लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.homework.errors.ask' => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.homework.errors.writeFirst' => 'आधी एक छोटा संदेश लिहा.',
			'student.homework.errors.instructions' => 'शिक्षकांच्या सूचना लोड करता आल्या नाहीत.',
			'student.homework.errors.tryAgain' => 'पुन्हा प्रयत्न करा',
			'student.homework.groups.today' => 'आज',
			'student.homework.groups.thisWeek' => 'या आठवड्यात',
			'student.homework.groups.later' => 'नंतर',
			'student.homework.kinds.practice' => 'सराव',
			'student.homework.kinds.worksheet' => 'वर्कशीट',
			'student.homework.kinds.test' => 'चाचणी',
			'student.homework.kinds.quiz' => 'क्विझ',
			'student.homework.kinds.practiceSet' => 'सराव संच',
			'student.homework.page.loading' => 'तुमचा गृहपाठ लोड होत आहे…',
			'student.homework.page.title' => 'गृहपाठ',
			'student.homework.page.subtitle' => 'तुमच्या शिक्षकांनी दिलेले सर्व काम, जमा करण्याच्या तारखेनुसार.',
			'student.homework.row.due' => 'अंतिम तारीख',
			'student.homework.row.wasDue' => 'अंतिम तारीख होती',
			'student.homework.row.noDueDate' => 'अंतिम तारीख नाही',
			'student.homework.status.started' => ({required Object total, required Object done}) => '${total} पैकी ${done} पूर्ण',
			'student.homework.status.notStarted' => 'सुरू झाले नाही',
			'student.homework.status.marked' => 'तपासले',
			'student.homework.status.waiting' => 'गुणांची प्रतीक्षा',
			'student.homework.status.missed' => 'राहिले',
			'student.homework.tabs.todo' => 'करायचे',
			'student.homework.tabs.done' => 'पूर्ण',
			'student.homework.tabs.missed' => 'राहिलेले',
			'student.homework.tabs.allClasses' => 'सर्व वर्ग',
			'student.homework.week.todayTag' => ({required Object day}) => '${day} · आज',
			'student.homework.week.nothingDue' => 'काही जमा करायचे नाही',
			'student.homework.week.label.day' => ({required Object date, required Object what}) => '${date}: ${what}',
			'student.homework.week.label.dayToday' => ({required Object date, required Object what}) => '${date}, आज: ${what}',
			'student.homework.week.label.nothing' => 'काही जमा करायचे नाही',
			'student.homework.week.label.some' => ({required Object count, required Object names}) => '${count} जमा करायचे: ${names}',
			'student.profile.account.title' => 'खाते',
			'student.profile.account.thisDevice' => 'या डिव्हाइसवर साइन इन',
			'student.profile.account.deviceHelp' => 'साइन इन केलेल्या डिव्हाइसची यादी अजून उपलब्ध नाही.',
			'student.profile.account.deviceHelpEmail' => ({required Object email}) => '${email}. साइन इन केलेल्या डिव्हाइसची यादी अजून उपलब्ध नाही.',
			'student.profile.account.signOut' => 'साइन आउट',
			'student.profile.account.download' => 'माझा डेटा डाउनलोड करा',
			'student.profile.account.downloadHelp' => 'तुमचे प्रोफाइल, सेटिंग्ज, वर्ग, उत्तरे, शंका आणि Doodle चॅट, एका JSON फाइलमध्ये.',
			'student.profile.account.savedTo' => ({required Object where}) => '${where} मध्ये सेव्ह केले.',
			'student.profile.account.preparing' => 'तयार होत आहे…',
			'student.profile.account.downloaded' => 'डाउनलोड झाले',
			'student.profile.account.downloads' => 'डाउनलोड',
			'student.profile.details.yourName' => 'तुमचे नाव',
			'student.profile.details.signedInAs' => ({required Object email}) => '${email} ने साइन इन',
			'student.profile.details.firstName' => 'पहिले नाव',
			'student.profile.details.lastName' => 'आडनाव',
			'student.profile.details.lastNameHelp' => 'तुमचे शिक्षक तुमचे पहिले नाव आणि आडनाव पाहतात.',
			'student.profile.details.classmateName' => 'वर्गमित्रांना दिसणारे नाव',
			'student.profile.details.phone' => 'फोन',
			'student.profile.details.board' => 'बोर्ड',
			'student.profile.details.stateBoard' => 'राज्य मंडळ',
			'student.profile.errors.load' => 'तुमच्या सेटिंग्ज लोड होऊ शकल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.errors.save' => 'ते सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.errors.guardians' => 'तुमचे कुटुंबीय लोड करता आले नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.errors.add' => 'त्यांना जोडता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.errors.remove' => 'त्यांना काढता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.errors.export' => 'तुमचा डेटा डाउनलोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.profile.family.code.added' => ({required Object title}) => '${title} जोडले गेले',
			'student.profile.family.code.askEnter' => 'त्यांना हे Tarklo मध्ये टाकायला सांगा.',
			'student.profile.family.code.cantSend' => ({required Object contact}) => 'Tarklo अजून हे ${contact} यांना पाठवू शकत नाही, त्यामुळे ते तुम्ही स्वतः शेअर करा. त्यांनी ते टाकले की त्यांना तुमचा साप्ताहिक सारांश मिळेल.',
			'student.profile.family.code.cantSendThem' => 'Tarklo अजून हे त्यांना पाठवू शकत नाही, त्यामुळे ते तुम्ही स्वतः शेअर करा. त्यांनी ते टाकले की त्यांना तुमचा साप्ताहिक सारांश मिळेल.',
			'student.profile.family.code.copy' => 'कोड कॉपी करा',
			'student.profile.family.code.copied' => 'कोड कॉपी झाला',
			'student.profile.family.code.done' => 'झाले',
			'student.profile.family.form.title' => 'कुटुंबातील सदस्य जोडा',
			'student.profile.family.form.who' => 'कोण',
			'student.profile.family.form.theirName' => 'त्यांचे नाव',
			'student.profile.family.form.phoneOrEmail' => 'फोन किंवा ईमेल',
			'student.profile.family.form.cancel' => 'रद्द करा',
			'student.profile.family.form.addGetCode' => 'जोडा आणि त्यांचा कोड मिळवा',
			'student.profile.family.form.adding' => 'जोडत आहे…',
			'student.profile.family.form.nameRequired' => 'त्यांचे नाव टाका.',
			'student.profile.family.form.contactRequired' => 'त्यांचा फोन नंबर किंवा ईमेल टाका.',
			'student.profile.family.form.contactCheck' => 'क्रमांक किंवा ईमेल तपासून पुन्हा प्रयत्न करा.',
			'student.profile.family.list.title' => 'कुटुंब',
			'student.profile.family.list.sub' => 'ज्यांना तुमचा साप्ताहिक सारांश मिळतो. ते तुमचे Doodle चॅट कधीच पाहत नाहीत.',
			'student.profile.family.list.weekly' => 'साप्ताहिक सारांश',
			'student.profile.family.list.weeklyHelp' => 'तुमचे गुण आणि जमा केलेले काम, आठवड्यातून एकदा, इथे जोडलेल्या सर्वांना.',
			'student.profile.family.list.noOne' => 'अजून कोणालाही जोडलेले नाही.',
			'student.profile.family.list.addTitle' => 'कोणालातरी जोडा',
			'student.profile.family.list.addHelp' => 'त्यांना Tarklo मध्ये टाकण्यासाठी एक कोड मिळतो',
			'student.profile.family.list.add' => 'जोडा',
			'student.profile.family.list.remove' => 'काढा',
			'student.profile.family.list.removing' => 'काढत आहे…',
			'student.profile.family.list.linked' => 'जोडलेले',
			'student.profile.family.list.waitingCode' => 'त्यांच्या कोडची प्रतीक्षा',
			'student.profile.family.list.askEnter' => 'त्यांना हे Tarklo मध्ये टाकायला सांगा',
			'student.profile.family.list.relations.mother' => 'आई',
			'student.profile.family.list.relations.father' => 'वडील',
			'student.profile.family.list.relations.guardian' => 'पालक',
			'student.profile.family.list.relations.other' => 'इतर',
			'student.profile.family.removal.title' => ({required Object name}) => '${name} यांना काढायचे?',
			'student.profile.family.removal.titleThem' => 'त्यांना काढायचे?',
			'student.profile.family.removal.body' => 'त्यांना तुमचा साप्ताहिक सारांश मिळणे बंद होईल. तुम्ही त्यांना नंतर पुन्हा जोडू शकता.',
			'student.profile.family.removal.toast' => ({required Object name}) => '${name} यांना आता तुमचा सारांश मिळणार नाही',
			'student.profile.family.removal.toastThey' => 'त्यांना आता तुमचा सारांश मिळणार नाही',
			'student.profile.language.title' => 'भाषा आणि आवाज',
			'student.profile.language.sub' => 'Doodle ज्या भाषेत उत्तर देतो ती भाषा. तुम्ही कोणतीही भाषा बोलला तरी Doodle समजतो.',
			'student.profile.language.speed' => 'Doodle च्या बोलण्याचा वेग',
			'student.profile.language.englishLines' => 'Doodle च्या उत्तरांखाली इंग्रजी दाखवा',
			'student.profile.language.englishHelp' => 'विषयातील शब्द इंग्रजीत असतात तेव्हा मदत होते',
			'student.profile.language.speeds.slow' => 'हळू',
			'student.profile.language.speeds.normal' => 'सामान्य',
			'student.profile.language.speeds.fast' => 'जलद',
			'student.profile.notify.title' => 'सूचना',
			'student.profile.notify.newHomework' => 'नवीन गृहपाठ',
			'student.profile.notify.newHomeworkHelp' => 'शिक्षकांनी काही दिले की',
			'student.profile.notify.dueTomorrow' => 'उद्या जमा करायचे आहे',
			'student.profile.notify.dueTomorrowHelp' => 'आदल्या दिवशी आठवण',
			'student.profile.notify.marks' => 'गुण आणि अभिप्राय',
			'student.profile.notify.marksHelp' => 'तपासलेले काम परत आले की',
			'student.profile.notify.doubtReplies' => 'माझ्या शंकांची उत्तरे',
			'student.profile.notify.doubtRepliesHelp' => 'तुमच्या शिक्षकांकडून',
			'student.profile.notify.quiet' => 'शांत वेळ',
			'student.profile.notify.quietHelp' => 'या वेळांदरम्यान कोणत्याही सूचना येणार नाहीत.',
			'student.profile.notify.from' => 'सुरू',
			'student.profile.notify.to' => 'संपते',
			'student.profile.notify.quietFrom' => 'शांत वेळ सुरू',
			'student.profile.notify.quietUntil' => 'शांत वेळ संपते',
			'student.profile.page.title' => 'प्रोफाइल आणि सेटिंग्ज',
			'student.profile.page.sub' => 'तुमचे तपशील, तुमची भाषा आणि कोण काय पाहतो.',
			'student.profile.page.loading' => 'तुमच्या सेटिंग्ज लोड होत आहेत…',
			'student.profile.page.navLabel' => 'सेटिंग्जचे भाग',
			'student.profile.privacy.title' => 'कोण काय पाहतो',
			'student.profile.privacy.teacherChats' => 'शिक्षक माझे Doodle चॅट वाचू शकतात',
			'student.profile.privacy.teacherChatsOn' => 'तुमचे शिक्षक Doodle सोबतचे तुमचे चॅट उघडू शकतात.',
			'student.profile.privacy.teacherChatsOff' => 'बंद: ते Doodle सोबत घालवलेला वेळ पाहतात, चॅट नाही.',
			'student.profile.privacy.classmateFull' => 'वर्गमित्र माझे पूर्ण नाव पाहतात',
			'student.profile.privacy.seeName' => ({required Object name}) => 'त्यांना ${name} दिसते.',
			'student.profile.privacy.seeFull' => 'त्यांना तुमचे पूर्ण नाव दिसते.',
			'student.profile.privacy.offName' => ({required Object name}) => 'बंद: त्यांना ${name} दिसते.',
			'student.profile.privacy.offChosen' => 'बंद: तुम्ही निवडलेले नाव त्यांना दिसते.',
			'student.profile.sections.profile' => 'प्रोफाइल',
			'student.profile.sections.language' => 'भाषा आणि आवाज',
			'student.profile.sections.notify' => 'सूचना',
			'student.profile.sections.family' => 'कुटुंब',
			'student.profile.sections.privacy' => 'कोण काय पाहतो',
			'student.profile.sections.account' => 'खाते',
			'student.profile.sees.teachers' => 'तुमचे शिक्षक पाहतात',
			'student.profile.sees.answers' => 'तुमची उत्तरे, गुण आणि सोडवण्याची पद्धत',
			'student.profile.sees.doubts' => 'तुम्ही त्यांना पाठवलेल्या शंका',
			'student.profile.sees.chats' => 'तुमचे Doodle चॅट',
			'student.profile.sees.time' => 'Doodle सोबत घालवलेला वेळ, चॅट नाही',
			'student.profile.sees.attendance' => 'उपस्थिती',
			'student.profile.sees.you' => 'फक्त तुम्ही पाहता',
			'student.profile.sees.yourChats' => 'तुमचे Doodle चॅट, एखाद्या शंकेसोबत शेअर केले नाही तर',
			'student.profile.sees.yourData' => 'तुमच्या सेटिंग्ज आणि तुम्ही डाउनलोड केलेला डेटा',
			'student.profile.sees.classmates' => 'वर्गमित्र पाहतात',
			'student.profile.sees.fullName' => 'वर्गाच्या याद्या आणि टिप्पण्यांमध्ये तुमचे पूर्ण नाव',
			'student.profile.sees.chosenName' => 'वर्गाच्या याद्या आणि टिप्पण्यांमध्ये तुम्ही निवडलेले नाव',
			'student.profile.shared.saving' => 'सेव्ह होत आहे…',
			'student.profile.shared.saved' => 'सेव्ह झाले',
			'student.profile.shared.choose' => 'निवडा',
			'student.profile.shared.notSet' => 'ठरवलेले नाही',
			'student.profile.shared.selectLabel' => ({required Object label, required Object value}) => '${label}: ${value}',
			'student.profile.shared.tryAgain' => 'पुन्हा प्रयत्न करा',
			'student.profile.validation.firstNameRequired' => 'तुमचे पहिले नाव टाका. तुमचे शिक्षक ते तुमच्या कामावर पाहतात.',
			'student.profile.validation.tooLong' => ({required Object max}) => '${max} अक्षरांपेक्षा कमी ठेवा.',
			'student.profile.validation.classmateRequired' => 'वर्गमित्रांना दिसणारे नाव टाका, जसे की तुमचे पहिले नाव.',
			'student.profile.validation.phoneChars' => 'फक्त अंक टाका; हवे तर + आणि देश कोडही.',
			'student.profile.validation.phoneShort' => 'हा क्रमांक खूप लहान वाटतो. तपासून पुन्हा प्रयत्न करा.',
			'student.profile.validation.phoneLong' => 'हा क्रमांक खूप मोठा वाटतो. तपासून पुन्हा प्रयत्न करा.',
			'student.progress.activity.title' => 'गेले 8 आठवडे',
			'student.progress.activity.sub' => 'गृहपाठ आणि उत्तरे',
			'student.progress.activity.none' => 'गेल्या 8 आठवड्यांत कोणतीही हालचाल नाही.',
			'student.progress.activity.some' => ({required Object days, required Object total}) => 'गेल्या 56 दिवसांपैकी ${days} दिवस सक्रिय, एकूण ${total} कामे पूर्ण.',
			'student.progress.activity.less' => 'कमी',
			'student.progress.activity.more' => 'जास्त',
			'student.progress.activity.weekdays.0' => 'सो',
			'student.progress.activity.weekdays.1' => '',
			'student.progress.activity.weekdays.2' => 'बु',
			'student.progress.activity.weekdays.3' => '',
			'student.progress.activity.weekdays.4' => 'शु',
			'student.progress.activity.weekdays.5' => '',
			'student.progress.activity.weekdays.6' => '',
			'student.progress.activity.nothing' => 'त्या दिवशी काही नाही',
			'student.progress.activity.things' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} काम पूर्ण', other: '${n} कामे पूर्ण', ), 
			'student.progress.chapters.title' => 'धडे',
			'student.progress.chapters.sub' => 'आधी ते, ज्यांच्यात अजून सराव हवा',
			'student.progress.chapters.empty' => 'तुमचे काही काम तपासले गेले की धडे इथे दिसतील.',
			'student.progress.chapters.practise' => 'Doodle सोबत सराव करा',
			'student.progress.chapters.notConnected' => ({required Object chapter}) => 'Doodle अजून जोडलेले नाही, त्यामुळे ते ${chapter} वर सराव संच बनवू शकत नाही. तुमचे शिक्षक तरीही मदत करू शकतात: शंका या भागातून त्यांना विचारा.',
			'student.progress.errors.load' => 'तुमची प्रगती लोड होऊ शकली नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.progress.errors.goal' => 'तुमचे ध्येय सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.progress.errors.family' => 'ते सेव्ह होऊ शकले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.progress.family.title' => 'कुटुंबासोबत शेअर करा',
			'student.progress.family.loadError' => 'तुमच्या शेअरिंग सेटिंग्ज लोड होऊ शकल्या नाहीत. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.progress.family.weekly' => 'साप्ताहिक सारांश',
			'student.progress.family.help' => 'तुमचे गुण आणि जमा केलेले काम, आठवड्यातून एकदा. तुमचे Doodle चॅट कधीच नाहीत.',
			'student.progress.family.helpWho' => ({required Object who}) => '${who} तुमचे Doodle चॅट कधीच नाहीत.',
			'student.progress.family.none' => 'अजून कोणालाही जोडलेले नाही.',
			'student.progress.family.waiting' => ({required Object names}) => '${names} यांनी त्यांचा कोड टाकण्याची वाट पाहत आहोत.',
			'student.progress.family.goesTo' => ({required Object names}) => '${names} यांना जाते.',
			'student.progress.family.link' => 'प्रोफाइलमध्ये कुटुंबीय जोडा किंवा काढा',
			'student.progress.goal.title' => 'माझे ध्येय',
			'student.progress.goal.loadError' => 'तुमचे ध्येय लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.progress.goal.remove' => 'काढा',
			'student.progress.goal.pick' => 'तुमच्या स्वतःच्या गुणांनुसार गाठण्यासाठी एक सरासरी निवडा.',
			'student.progress.goal.set' => 'ध्येय ठरवा',
			'student.progress.goal.aiming' => 'मला गाठायची सरासरी',
			'student.progress.goal.lower' => 'ध्येय 5 ने कमी करा',
			'student.progress.goal.raise' => 'ध्येय 5 ने वाढवा',
			'student.progress.goal.current' => ({required Object value}) => 'ध्येय ${value}%',
			'student.progress.goal.marksLater' => 'काही काम तपासले की तुमचे गुण त्याच्या तुलनेत दिसतील.',
			'student.progress.goal.reached' => ({required Object at}) => 'तुम्ही ${at}% वर आहात. हे तुमच्या ध्येयाइतके किंवा त्याहून जास्त आहे.',
			'student.progress.goal.reachedIn' => ({required Object subject, required Object at}) => 'तुम्ही ${subject} मध्ये ${at}% वर आहात. हे तुमच्या ध्येयाइतके किंवा त्याहून जास्त आहे.',
			'student.progress.goal.toGo' => ({required num n, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुम्ही ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.', other: 'तुम्ही ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.', ), 
			'student.progress.goal.toGoIn' => ({required num n, required Object subject, required Object at}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुम्ही ${subject} मध्ये ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.', other: 'तुम्ही ${subject} मध्ये ${at}% वर आहात. ध्येयासाठी ${n} गुण बाकी.', ), 
			'student.progress.lost.title' => 'माझे गुण कुठे जातात',
			'student.progress.lost.empty' => 'तुमच्या तपासलेल्या कामात आतापर्यंत काहीही गेलेले नाही.',
			'student.progress.lost.points' => 'जे मुद्दे अनेकदा राहून जातात',
			'student.progress.lost.source' => 'या सत्रातील तुमच्या शिक्षकांच्या गुणदान मुद्द्यांवरून.',
			'student.progress.lost.label' => ({required Object type, required Object share, required Object possible, required Object lost}) => '${type}: तुमचे गेलेले ${share}% गुण, ${possible} पैकी ${lost}',
			'student.progress.lost.tip' => ({required Object possible, required Object lost}) => '${possible} पैकी ${lost} गुण गेले',
			'student.progress.lost.times' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'एकदा', other: '${n} वेळा', ), 
			'student.progress.lost.types.mcq' => 'MCQ',
			'student.progress.lost.types.msq' => 'MSQ',
			'student.progress.lost.types.nat' => 'संख्यात्मक',
			'student.progress.lost.types.fillBlank' => 'रिकाम्या जागा',
			'student.progress.lost.types.match' => 'जोड्या',
			'student.progress.lost.types.ordering' => 'क्रम',
			'student.progress.lost.types.subjective' => 'लेखी',
			'student.progress.marks.title' => 'माझे गुण',
			'student.progress.marks.last' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'तुमचे मागील काम', other: 'मागील ${n} कामे', ), 
			'student.progress.marks.empty' => 'अजून तपासलेले काम नाही. शिक्षकांनी गुण जाहीर केले की ते इथे दिसतील.',
			'student.progress.marks.tipFallback' => 'तपासलेले काम',
			'student.progress.marks.summary' => ({required num n, required Object parts}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'माझे मागील काम, गुणांसह: ${parts}.', other: 'माझी मागील ${n} कामे, सर्वात जुने आधी: ${parts}.', ), 
			'student.progress.marks.summaryAverage' => ({required Object pct}) => ' तुमची सरासरी ${pct} आहे.',
			'student.progress.marks.myAverage' => ({required Object pct}) => 'माझी सरासरी ${pct}',
			'student.progress.numbers.average' => 'माझी सरासरी',
			'student.progress.numbers.subjectAverage' => ({required Object subject}) => '${subject} मधील सरासरी',
			'student.progress.numbers.onTime' => 'वेळेवर जमा केले',
			'student.progress.numbers.notTracked' => 'अजून मोजले जात नाही',
			'student.progress.numbers.withDoodle' => 'या आठवड्यात Doodle सोबत',
			'student.progress.numbers.withDoodleOn' => ({required Object subject}) => '${subject} वर Doodle सोबत',
			'student.progress.numbers.connectedNote' => 'Doodle जोडले गेले की दिसेल',
			'student.progress.numbers.inARow' => 'सलग',
			'student.progress.numbers.changeSame' => 'मागील 3 महिन्यांसारखेच',
			'student.progress.numbers.changeUp' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'मागील 3 महिन्यांपेक्षा ${n} गुण जास्त', other: 'मागील 3 महिन्यांपेक्षा ${n} गुण जास्त', ), 
			'student.progress.numbers.changeDown' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'मागील 3 महिन्यांपेक्षा ${n} गुण कमी', other: 'मागील 3 महिन्यांपेक्षा ${n} गुण कमी', ), 
			'student.progress.numbers.days' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} दिवस', other: '${n} दिवस', ), 
			'student.progress.numbers.onTimeNone' => 'अजून काहीही जमा करायचे नाही',
			'student.progress.numbers.onTimeMissed' => ({required Object n}) => '${n} राहिले',
			'student.progress.numbers.onTimeAll' => 'आतापर्यंत सगळे',
			'student.progress.numbers.onTimeLate' => ({required Object n}) => '${n} उशिरा जमा झाले',
			'student.progress.numbers.streakNone' => 'सुरू करण्यासाठी काम जमा करा किंवा एखादे उत्तर सेव्ह करा',
			'student.progress.numbers.streakToday' => 'आजपासून सुरू करा',
			'student.progress.numbers.streakBest' => 'आतापर्यंतचा तुमचा सर्वोत्तम',
			'student.progress.numbers.streakBestDays' => ({required Object days}) => 'सर्वोत्तम: ${days}',
			'student.progress.page.title' => 'माझी प्रगती',
			'student.progress.page.sub' => 'तुम्ही स्वतःच्या तुलनेत कसे करत आहात. हे फक्त तुम्ही, तुमचे शिक्षक आणि तुम्ही निवडलेले कुटुंबीय पाहतात.',
			'student.progress.page.loading' => 'तुमची प्रगती लोड होत आहे…',
			'student.progress.page.emptyTitle' => 'अजून दाखवण्यासारखे काही नाही',
			'student.progress.page.emptyBody' => 'एखाद्या वर्गात सामील व्हा आणि थोडे काम जमा करा. तुमची प्रगती इथे तुमच्या स्वतःच्या मागील कामाशी तुलना करून दिसेल.',
			'student.progress.page.join' => 'वर्गात सामील व्हा',
			'student.progress.page.allSubjects' => 'सर्व विषय',
			'student.progress.page.tryAgain' => 'पुन्हा प्रयत्न करा',
			'student.progress.save.saving' => 'सेव्ह होत आहे…',
			'student.progress.save.saved' => 'सेव्ह झाले',
			'student.progress.save.failed' => 'ते सेव्ह होऊ शकले नाही. पुन्हा प्रयत्न करा.',
			'student.today.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'student.today.counts.done' => ({required Object total, required Object done}) => '${total} पैकी ${done} पूर्ण',
			'student.today.doodle.title' => 'अडला आहात? Doodle ला विचारा.',
			'student.today.doodle.body' => 'हिंदी, हिंग्लिश, तमिळ किंवा इंग्रजीत लिहा किंवा बोला. Doodle सूचना देतो, उत्तरे नाही.',
			'student.today.doodle.talk' => 'Doodle शी बोला',
			'student.today.doodle.type' => 'त्याऐवजी लिहा',
			'student.today.doubts.title' => 'माझ्या शंका',
			'student.today.doubts.all' => 'सर्व',
			'student.today.doubts.answered' => ({required Object n}) => '${n} ची उत्तरे मिळाली',
			'student.today.doubts.open' => ({required Object n}) => '${n} खुले',
			'student.today.doubts.empty' => 'अजून शंका नाहीत. अडलात तर Doodle ला किंवा तुमच्या शिक्षकांना विचारा.',
			'student.today.doubts.openDoubt' => ({required Object text}) => 'शंका उघडा: ${text}',
			'student.today.doubts.moreTime' => ({required Object name}) => 'आणखी वेळ · ${name}',
			'student.today.doubts.status.answered' => 'उत्तर मिळाले',
			'student.today.doubts.status.solved' => 'सुटले',
			'student.today.doubts.status.inClass' => 'वर्गात',
			'student.today.doubts.status.withdrawn' => 'मागे घेतले',
			'student.today.doubts.status.waiting' => 'प्रतीक्षेत',
			'student.today.errors.load' => 'तुमचा दिवस लोड करता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.today.format.relDay.today' => 'आज',
			'student.today.format.relDay.tomorrow' => 'उद्या',
			'student.today.format.relDay.yesterday' => 'काल',
			'student.today.format.due.none' => 'अंतिम तारीख नाही',
			'student.today.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'student.today.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'student.today.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'student.today.format.due.closedYesterday' => 'काल बंद झाले',
			'student.today.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'student.today.format.ago.now' => 'आत्ताच',
			'student.today.format.ago.minutes' => ({required Object n}) => '${n} मिनिटांपूर्वी',
			'student.today.format.ago.hours' => ({required Object n}) => '${n} तासांपूर्वी',
			'student.today.homework.title' => 'गृहपाठ',
			'student.today.homework.all' => 'सर्व गृहपाठ',
			'student.today.homework.empty' => 'सध्या करण्यासारखे काही नाही. नवीन गृहपाठ इथे दिसेल.',
			'student.today.homework.start' => 'सुरू करा',
			'student.today.homework.continueWork' => 'पुढे सुरू ठेवा',
			'student.today.homework.continueQ' => ({required Object n}) => 'Q${n} पासून पुढे सुरू ठेवा',
			'student.today.line.join' => '. ',
			'student.today.line.end' => '.',
			'student.today.line.none' => 'या आठवड्यात काहीही जमा करायचे नाही',
			'student.today.line.allHandedIn' => 'या आठवड्यातील सर्व काम जमा झाले आहे',
			'student.today.line.left' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: 'या आठवड्यात ${n} काम जमा करायचे आहे', other: 'या आठवड्यात ${n} कामे जमा करायची आहेत', ), 
			'student.today.line.streakStart' => 'नव्या सलग मालिकेचा पहिला दिवस',
			'student.today.line.streakDays' => ({required Object n}) => 'सलग ${n} दिवस',
			'student.today.marked.title' => 'नुकतेच तपासले',
			'student.today.marked.yourTeacher' => 'तुमचे शिक्षक',
			'student.today.marked.markedIt' => ({required Object teacher}) => '${teacher} यांनी हे तपासले आहे. उघडून पहा तुमचे गुण कुठून आले.',
			'student.today.marked.teacherSays' => ({required Object teacher}) => '${teacher}: ',
			'student.today.marked.seeFeedback' => 'अभिप्राय पहा',
			'student.today.page.loading' => 'तुमचा दिवस तयार होत आहे…',
			'student.today.page.namaste' => 'नमस्कार',
			'student.today.page.namasteName' => ({required Object name}) => 'नमस्कार, ${name}',
			'student.today.posts.title' => 'तुमच्या वर्गांकडून',
			'student.today.posts.all' => 'सर्व वर्ग',
			'student.today.posts.empty' => 'तुमच्या वर्गांकडून कोणतीही नवीन पोस्ट नाही.',
			'student.today.posts.open' => ({required Object name}) => '${name} उघडा',
			'student.today.posts.pinned' => 'पिन केलेले',
			'student.today.timetable.title' => 'आजचे वर्ग',
			'student.today.timetable.empty' => 'आज वेळापत्रकात कोणताही वर्ग नाही.',
			'student.today.timetable.now' => 'आता',
			'student.today.timetable.present' => 'हजर',
			'student.today.timetable.late' => 'उशिरा',
			'student.today.timetable.absent' => 'गैरहजर',
			'student.today.week.title' => 'या आठवड्यात',
			'student.today.week.handedIn' => 'जमा केले',
			'student.today.week.due' => 'या आठवड्यात जमा करायचे',
			'student.today.week.average' => 'सरासरी',
			'student.today.week.averageOnceMarked' => 'सरासरी, तपासल्यानंतर',
			'student.today.week.withDoodle' => 'Doodle सोबत',
			'student.today.week.notTracked' => 'अजून मोजले जात नाही',
			'student.work.answers.choice.pickEvery' => 'प्रत्येक योग्य पर्याय निवडा.',
			'student.work.answers.choice.option' => ({required Object letter, required Object text}) => 'पर्याय ${letter}: ${text}',
			'student.work.answers.fill.blank' => ({required Object n}) => 'रिकामी जागा ${n}',
			'student.work.answers.match.listOne' => 'यादी I',
			'student.work.answers.match.listTwo' => 'यादी II',
			'student.work.answers.match.many' => 'यादी I मधील एक बाब यादी II मधील एकापेक्षा जास्त बाबींशी जुळू शकते.',
			'student.work.answers.match.pick' => 'निवडा',
			'student.work.answers.match.pickAll' => 'जुळणारे सर्व निवडा',
			'student.work.answers.match.matchNone' => ({required Object row}) => '${row} ची जोडी: निवडलेली नाही',
			'student.work.answers.match.matchSome' => ({required Object row, required Object picked}) => '${row} ची जोडी: ${picked}',
			'student.work.answers.numerical.label' => 'तुमचे उत्तर, संख्या',
			'student.work.answers.numerical.hint' => 'उत्तर',
			'student.work.answers.numerical.noUnit' => 'एकक नाही',
			'student.work.answers.numerical.unit' => 'एकक',
			'student.work.answers.numerical.unitNone' => 'एकक: नाही. एकक निवडा',
			'student.work.answers.numerical.unitSome' => ({required Object unit}) => 'एकक: ${unit}. एकक निवडा',
			'student.work.answers.numerical.help' => 'फक्त संख्या लिहा. एकक यादीतून निवडा.',
			'student.work.answers.ordering.up' => ({required Object item}) => '"${item}" वर हलवा',
			'student.work.answers.ordering.down' => ({required Object item}) => '"${item}" खाली हलवा',
			'student.work.answers.ordering.help' => 'बाणांनी एकेक पायरी वर किंवा खाली हलवा.',
			'student.work.answers.ordering.right' => 'हा क्रम बरोबर आहे',
			'student.work.answers.response.none' => 'उत्तर नाही',
			'student.work.answers.working.photo' => 'तुमच्या कृतीचा फोटो',
			'student.work.answers.working.add' => 'तुमच्या कृतीचा फोटो जोडा',
			'student.work.answers.working.another' => 'आणखी एक फोटो जोडा',
			'student.work.answers.working.adding' => 'फोटो जोडत आहे…',
			'student.work.answers.working.remove' => ({required Object name}) => '${name} काढा',
			'student.work.answers.working.required' => ({required Object teacher}) => '${teacher} यांनी यात तुमची कृती मागितली आहे.',
			'student.work.answers.working.method' => ({required Object teacher}) => '${teacher} पद्धतीलाही गुण देतात, म्हणून तुमच्या रफ कामाचा फोटो उपयोगी ठरेल.',
			'student.work.answers.working.optional' => ({required Object teacher}) => 'तुमच्या रफ कामाचा फोटो ${teacher} यांना तुमची पद्धत समजण्यास मदत करतो.',
			'student.work.answers.working.pickerTitle' => 'तुमच्या कृतीचा फोटो जोडा',
			'student.work.answers.written.label' => 'तुमचे उत्तर',
			_ => null,
		} ?? switch (path) {
			'student.work.answers.written.hint' => 'तुमचे उत्तर लिहा',
			'student.work.answers.written.hintCompact' => 'कृती आणि उत्तर',
			'student.work.attempt.questions' => 'प्रश्न',
			'student.work.attempt.answeredOf' => ({required Object total, required Object answered}) => '${total} पैकी ${answered} ची उत्तरे दिली',
			'student.work.attempt.reviewSubmit' => 'तपासा आणि जमा करा',
			'student.work.attempt.saves' => 'तुमची उत्तरे आपोआप जतन होतात. तुम्ही कधीही जाऊन परत येऊ शकता.',
			'student.work.attempt.savesBefore' => ({required Object date}) => 'तुमची उत्तरे आपोआप जतन होतात. तुम्ही ${date} च्या आधी कधीही जाऊन परत येऊ शकता.',
			'student.work.attempt.legendAnswered' => 'उत्तर दिले',
			'student.work.attempt.legendNotAnswered' => 'उत्तर दिले नाही',
			'student.work.attempt.legendFlagged' => 'तपासण्यासाठी खूण केलेले',
			'student.work.attempt.tileQuestion' => ({required Object n}) => 'प्रश्न ${n}',
			'student.work.attempt.tileAnswered' => 'उत्तर दिले',
			'student.work.attempt.tileNotAnswered' => 'उत्तर दिले नाही',
			'student.work.attempt.tileFlagged' => 'खूण केलेले',
			'student.work.attempt.tileCurrent' => 'सध्याचा',
			'student.work.counts.questions' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} प्रश्न', other: '${n} प्रश्न', ), 
			'student.work.counts.marks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} गुण', other: '${n} गुण', ), 
			'student.work.counts.words' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mr'))(n, one: '${n} शब्द', other: '${n} शब्द', ), 
			'student.work.counts.wordsRange' => ({required Object words, required Object min, required Object max}) => '${words} · ${min}–${max} शब्दांचे लक्ष्य ठेवा',
			'student.work.counts.wordsAtLeast' => ({required Object words, required Object min}) => '${words} · किमान ${min} चे लक्ष्य ठेवा',
			'student.work.counts.wordsUpTo' => ({required Object words, required Object max}) => '${words} · जास्तीत जास्त ${max} पर्यंत लक्ष्य ठेवा',
			'student.work.errors.load' => 'हे काम लोड करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.work.errors.save' => 'तुमचे उत्तर जतन करता आले नाही. कनेक्शन तपासा; ते इथेच राहील आणि कनेक्शन परत आल्यावर जतन होईल.',
			'student.work.errors.photo' => 'फोटो जोडता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.work.errors.submit' => 'जमा करता आले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.work.errors.ask' => 'तुमचा संदेश पाठवता आला नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.work.errors.gone' => 'हे काम आता इथे नाही. कदाचित तुमच्या शिक्षकांनी ते काढून टाकले असेल.',
			'student.work.errors.unsaved' => 'काही उत्तरे अजून जतन झालेली नाहीत, म्हणून काहीही जमा झाले नाही. कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'student.work.errors.photoType' => 'फोटो (PNG, JPEG, WebP किंवा HEIC) किंवा PDF जोडा.',
			'student.work.errors.photoSize' => 'ती फाइल 8 MB पेक्षा मोठी आहे. लहान फोटो वापरून पहा.',
			'student.work.errors.tryAgain' => 'पुन्हा प्रयत्न करा',
			'student.work.format.due.none' => 'अंतिम तारीख नाही',
			'student.work.format.due.todayAt' => ({required Object time}) => 'आज ${time} पर्यंत जमा करायचे आहे',
			'student.work.format.due.tomorrowAt' => ({required Object time}) => 'उद्या ${time} पर्यंत जमा करायचे आहे',
			'student.work.format.due.on' => ({required Object date}) => '${date} पर्यंत जमा करायचे आहे',
			'student.work.format.due.closedYesterday' => 'काल बंद झाले',
			'student.work.format.due.closed' => ({required Object date}) => '${date} ला बंद झाले',
			'student.work.handedIn.submittedTo' => ({required Object teacher}) => '${teacher} यांच्याकडे जमा केले',
			'student.work.handedIn.summary' => ({required Object title, required Object total, required Object answered}) => '${title} · ${total} पैकी ${answered} ची उत्तरे दिली',
			'student.work.handedIn.at' => ({required Object date, required Object time}) => ' · ${date}, ${time}',
			'student.work.handedIn.releasesWritten' => ({required Object teacher}) => '${teacher} लेखी उत्तरे तपासल्यानंतर गुण जाहीर करतील. तुम्हाला सूचना मिळेल, आणि मग ज्या प्रश्नांत गुण गेले त्यात Doodle तुम्हाला मदत करू शकतो.',
			'student.work.handedIn.releases' => ({required Object teacher}) => '${teacher} तपासल्यानंतर गुण जाहीर करतील. तुम्हाला सूचना मिळेल, आणि मग ज्या प्रश्नांत गुण गेले त्यात Doodle तुम्हाला मदत करू शकतो.',
			'student.work.handedIn.marksLater' => ({required Object teacher}) => '${teacher} तपासल्यानंतर गुण येतील. गुण जाहीर झाले की तुम्हाला सूचना मिळेल.',
			'student.work.handedIn.back' => 'गृहपाठाकडे परत',
			'student.work.handedIn.show' => 'माझी उत्तरे पहा',
			'student.work.handedIn.hide' => 'माझी उत्तरे लपवा',
			'student.work.handedIn.yourAnswers' => 'तुमची उत्तरे. आता तुम्ही ती बदलू शकत नाही.',
			'student.work.kinds.practice' => 'सराव',
			'student.work.kinds.worksheet' => 'वर्कशीट',
			'student.work.kinds.test' => 'चाचणी',
			'student.work.kinds.quiz' => 'क्विझ',
			'student.work.kinds.practiceSet' => 'सराव संच',
			'student.work.page.loading' => 'तुमचे काम उघडत आहे…',
			'student.work.page.handedIn' => 'जमा झाले',
			'student.work.page.handedInOn' => ({required Object date}) => '${date} ला जमा केले',
			'student.work.page.backToHomework' => 'गृहपाठाकडे परत',
			'student.work.page.noQuestionsTitle' => 'इथे अजून प्रश्न नाहीत.',
			'student.work.page.noQuestionsBody' => 'तुमच्या शिक्षकांनी यात अजून प्रश्न जोडलेले नाहीत.',
			'student.work.page.missedUntil' => ({required Object teacher, required Object date}) => 'राहिले · ${teacher} यांच्याकडे ${date} पर्यंत जमा करता येईल',
			'student.work.page.missedStill' => 'राहिले · तुम्ही अजूनही जमा करू शकता',
			'student.work.page.doodleOff' => ({required Object kind}) => 'या ${kind} मध्ये Doodle बंद आहे',
			'student.work.question.hint' => 'Doodle कडून सूचना घ्या',
			'student.work.question.previous' => 'मागील',
			'student.work.question.next' => 'पुढील',
			'student.work.question.flag' => 'नंतर तपासा',
			'student.work.question.flagged' => 'खूण केली',
			'student.work.question.flagOff' => 'तपासण्यासाठी खूण केली आहे. खूण काढा',
			'student.work.result.box.lastN' => ({required Object subject, required Object n}) => '${subject} मधील तुमचे मागील ${n}',
			'student.work.result.box.noteFrom' => ({required Object teacher}) => '${teacher} यांची नोंद',
			'student.work.result.box.fullMarks' => 'प्रत्येक प्रश्नात पूर्ण गुण.',
			'student.work.result.box.whereWent' => ({required Object marks}) => '${marks} कुठे गेले',
			'student.work.result.box.getBack' => ({required Object marks}) => 'ते ${marks} परत मिळवा',
			'student.work.result.box.doodleOffer' => 'ज्यात गुण गेले, त्यावरच Doodle एक छोटा सराव बनवू शकतो.',
			'student.work.result.box.practise' => 'Doodle सोबत सराव करा',
			'student.work.result.box.doodleOff' => 'Doodle अजून जोडलेला नाही, त्यामुळे तो हा सराव बनवू शकत नाही. खाली एखाद्या गुणाबद्दल तुम्ही शिक्षकांना तरीही विचारू शकता.',
			'student.work.result.list.title' => 'प्रश्नानुसार',
			'student.work.result.list.all' => ({required Object n}) => 'सर्व ${n}',
			'student.work.result.list.lostOnly' => 'जिथे गुण गेले',
			'student.work.result.list.noLostTitle' => 'एकही गुण गेला नाही',
			'student.work.result.list.noLostBody' => 'प्रत्येक प्रश्नात पूर्ण गुण. छान.',
			'student.work.result.question.notMarked' => 'तपासायचे',
			'student.work.result.question.yourAnswer' => 'तुमचे उत्तर',
			'student.work.result.question.markingPoints' => 'गुण देण्याचे मुद्दे',
			'student.work.result.question.notMarkedYet' => 'अजून तपासलेले नाही.',
			'student.work.result.question.rightAnswer' => 'बरोबर उत्तर',
			'student.work.result.question.partRight' => ({required Object points, required Object marks}) => 'यातील काही भाग बरोबर आहे: ${points} पैकी ${marks}',
			'student.work.result.question.partNotAll' => 'सगळे उत्तराशी जुळले नाही',
			'student.work.result.question.noMatch' => 'यावेळी उत्तराशी जुळले नाही',
			'student.work.result.question.answerKey' => ({required Object answer}) => 'उत्तर: ${answer}',
			'student.work.result.question.practiseThis' => 'याचा सराव Doodle सोबत करा',
			'student.work.result.question.askAbout' => 'या गुणाबद्दल विचारा',
			'student.work.result.question.askTitle' => ({required Object label, required Object teacher}) => '${label} बद्दल ${teacher} यांना विचारा',
			'student.work.result.question.askBody' => ({required Object teacher}) => '${teacher} यांना तुमच्या प्रश्नासोबत तुमचे उत्तर आणि गुण देण्याचे मुद्दे दिसतात. शिक्षकांनी ठरवले तरच गुण बदलतो.',
			'student.work.result.question.askSeed' => 'यात गुण का गेला ते सांगाल का?',
			'student.work.result.question.askHint' => 'तुम्हाला काय विचारायचे आहे?',
			'student.work.result.question.cancel' => 'रद्द करा',
			'student.work.result.question.send' => ({required Object teacher}) => '${teacher} यांना पाठवा',
			'student.work.result.question.sending' => 'पाठवत आहे…',
			'student.work.result.question.sent' => ({required Object teacher}) => '${teacher} यांना पाठवले. उत्तर तुम्हाला शंका विभागात दिसेल.',
			'student.work.result.question.openDoubts' => 'शंका विभागात उघडा',
			'student.work.review.title' => 'जमा करण्यापूर्वी तपासा',
			'student.work.review.intro' => 'खूण केलेली किंवा रिकामी उत्तरे तपासा. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.',
			'student.work.review.colQuestion' => 'प्रश्न',
			'student.work.review.colType' => 'प्रकार',
			'student.work.review.colMarks' => 'गुण',
			'student.work.review.colStatus' => 'स्थिती',
			'student.work.review.answered' => 'उत्तर दिले',
			'student.work.review.notAnswered' => 'उत्तर दिले नाही',
			'student.work.review.flagged' => 'खूण केलेले',
			'student.work.review.goTo' => ({required Object n}) => 'Q${n} वर जा',
			'student.work.review.blanks' => ({required Object count, required Object list}) => '${count} ची उत्तरे दिली नाहीत: ${list}. तरीही तुम्ही जमा करू शकता.',
			'student.work.review.submitKind' => ({required Object kind}) => '${kind} जमा करा',
			'student.work.review.back' => 'प्रश्नांकडे परत',
			'student.work.review.confirmTitle' => ({required Object title}) => '${title} जमा करायचे?',
			'student.work.review.confirmBody' => ({required Object total, required Object answered}) => 'तुम्ही ${total} पैकी ${answered} प्रश्नांची उत्तरे दिली आहेत. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.',
			'student.work.review.confirmBodyFlagged' => ({required Object total, required Object answered, required Object flagged}) => 'तुम्ही ${total} पैकी ${answered} प्रश्नांची उत्तरे दिली आहेत आणि ${flagged} वर खूण केली आहे. जमा केल्यानंतर तुम्ही उत्तरे बदलू शकणार नाही.',
			'student.work.review.keepChecking' => 'तपासत राहा',
			'student.work.review.submit' => 'जमा करा',
			'student.work.review.submitting' => 'जमा होत आहे…',
			'student.work.save.saving' => 'जतन करत आहे…',
			'student.work.save.saved' => 'जतन केले',
			'student.work.save.notSaved' => 'अजून जतन झाले नाही',
			'student.work.save.tryAgain' => 'पुन्हा प्रयत्न करा',
			'student.work.teacher.fallback' => 'तुमचे शिक्षक',
			'student.work.teacher.fallbackCap' => 'तुमचे शिक्षक',
			'student.work.types.group' => 'प्रश्न गट',
			'student.work.types.trueFalse' => 'बरोबर की चूक',
			'student.work.types.assertionReason' => 'विधान आणि कारण',
			'student.work.types.essay' => 'निबंध',
			'student.work.types.mcq' => 'बहुपर्यायी',
			'student.work.types.msq' => 'सर्व योग्य पर्याय निवडा',
			'student.work.types.nat' => 'संख्यात्मक',
			'student.work.types.subjective' => 'लेखी उत्तर',
			'student.work.types.fillBlank' => 'रिकाम्या जागा भरा',
			'student.work.types.match' => 'जोड्या लावा',
			'student.work.types.ordering' => 'क्रमाने लावा',
			'system.banner.back' => 'पुन्हा ऑनलाइन.',
			'system.banner.checking' => 'तपासत आहे…',
			'system.banner.offline' => 'तुम्ही ऑफलाइन आहात. आम्ही Tarklo पर्यंत पोहोचण्याचा प्रयत्न करत राहू.',
			'system.banner.tryNow' => 'आता पाहा',
			'system.soon.badge' => 'लवकरच येत आहे',
			'system.soon.planned' => ({required Object when}) => 'नियोजन: ${when}. योजना बदलू शकतात.',
			'system.soon.back' => 'आजच्या पेजवर परत',
			'system.soon.liveClasses.title' => 'लाइव्ह वर्ग',
			'system.soon.liveClasses.lead' => 'Tarklo वरून ऑनलाइन शिकवा. हजेरी, रेकॉर्डिंग आणि वर्गातील शंका, सर्व एकाच ठिकाणी.',
			'system.soon.liveClasses.planned' => '2027 ची सुरुवात',
			'system.soon.liveClasses.startTitle' => 'वर्गाच्या पेजवरून सुरू करा',
			'system.soon.liveClasses.startBody' => 'वर्गाच्या पेजवरून एका क्लिकमध्ये. विद्यार्थी त्यांच्या गृहपाठाच्या यादीतून सामील होतात.',
			'system.soon.liveClasses.attendanceTitle' => 'हजेरी आपोआप',
			'system.soon.liveClasses.attendanceBody' => 'जो सामील होतो त्याची हजेरी लागते. बाकीचे तुम्ही दुरुस्त करता.',
			'system.soon.liveClasses.doubtsTitle' => 'वर्गानंतरच्या शंका',
			'system.soon.liveClasses.doubtsBody' => 'चॅटमधील प्रश्न Folio ने गट करून शंका विभागात जातात.',
			'system.status.goToToday' => 'आजच्या पेजवर जा',
			'system.status.tryAgain' => 'पुन्हा प्रयत्न करा',
			'system.status.trying' => 'प्रयत्न सुरू आहे',
			'system.status.goBack' => 'मागे जा',
			'system.status.continueButton' => 'पुढे जा',
			'system.status.copy' => 'कॉपी करा',
			'system.status.copyCode' => 'एरर कोड कॉपी करा',
			'system.status.codeCopied' => 'एरर कोड कॉपी झाला',
			'system.status.errorId' => ({required Object id}) => 'एरर ${id}',
			'system.status.typeAll' => ({required Object n}) => 'सर्व ${n} अक्षरे टाइप करा',
			'system.status.joinWithCode' => 'कोडने सामील व्हा',
			'system.status.notFound.title' => 'हे पेज इथे नाही',
			'system.status.notFound.body' => 'लिंक जुनी असू शकते, किंवा पेज हलवले किंवा हटवले गेले असेल. यात तुमची काहीही चूक नाही.',
			'system.status.serverError.title' => 'आमच्या बाजूने काहीतरी बिघडले',
			'system.status.serverError.body' => 'आम्ही हे पेज लोड करू शकलो नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.',
			'system.status.serverError.contact' => 'हे वारंवार होत असेल तर हा कोड support@tarklo.app वर पाठवा.',
			'system.status.offline.title' => 'तुम्ही ऑफलाइन आहात',
			'system.status.offline.body' => 'या पेजसाठी इंटरनेट हवे. तुमचे कनेक्शन तपासा, मग पुन्हा प्रयत्न करा.',
			'system.status.offline.backTitle' => 'तुम्ही पुन्हा ऑनलाइन आहात',
			'system.status.offline.backBody' => 'Tarklo पुन्हा सर्व्हरपर्यंत पोहोचू शकते.',
			'system.status.maintenance.title' => 'Tarklo अपडेट केले जात आहे',
			'system.status.maintenance.soon' => 'आम्ही लवकरच परत येऊ. काहीही गमावलेले नाही.',
			'system.status.maintenance.by' => ({required Object time}) => 'आम्ही ${time} पर्यंत परत येऊ. काहीही गमावलेले नाही.',
			'system.status.noAccess.title' => 'तुम्हाला याचा अॅक्सेस नाही',
			'system.status.noAccess.body' => 'हे अशा वर्गाचे आहे ज्यात तुम्ही नाही, किंवा त्याच्या मालकाने ते तुमच्यासोबत शेअर केलेले नाही.',
			'system.status.expiredLink.title' => 'ही आमंत्रण लिंक संपली आहे',
			'system.status.expiredLink.body' => 'वर्गाच्या लिंक 7 दिवसांनंतर, किंवा शिक्षकाने नवीन कोड बनवल्यावर काम करणे बंद करतात. नवीन लिंक मागा, किंवा फळ्यावरील कोड टाइप करा.',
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
			'teacherProfile.billing.points.1' => 'या महिन्यात Folio च्या किती कृती झाल्या',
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
			'teacherProfile.folio.title' => 'Folio',
			'teacherProfile.folio.introTitle' => 'Folio मसुदा बनवतो; निर्णय तुमचा.',
			'teacherProfile.folio.introBody' => 'तुम्ही पाठवत नाही तोपर्यंत काहीही विद्यार्थ्यांपर्यंत पोहोचत नाही. या सेटिंग्ज ठरवतात की Folio कसा बोलतो आणि तुमच्यासाठी काय तयार ठेवतो.',
			'teacherProfile.folio.language' => 'Folio ची भाषा',
			'teacherProfile.folio.languageHelp' => 'उत्तरे आणि आवाजासाठी. तुम्ही तरीही कोणत्याही भाषेत बोलू शकता.',
			'teacherProfile.folio.langEn' => 'इंग्रजी',
			'teacherProfile.folio.langHinglish' => 'Hinglish',
			'teacherProfile.folio.langHi' => 'हिन्दी',
			'teacherProfile.folio.readBack' => 'प्रत्येक बदलाआधी पुन्हा वाचून दाखवणे',
			'teacherProfile.folio.readBackHelp' => 'Folio काय बनवेल, पाठवेल किंवा तपासेल ते सांगतो आणि तुमच्या होकाराची वाट पाहतो. नेहमी चालू.',
			'teacherProfile.folio.draftMarks' => 'लेखी उत्तरे येताच गुणांचा मसुदा बनवणे',
			'teacherProfile.folio.draftMarksHelp' => 'वर्गांमध्ये तुमच्या तपासणीसाठी तयार. तुम्ही जाहीर करेपर्यंत विद्यार्थ्यांना काही दिसत नाही.',
			'teacherProfile.folio.groupDoubts' => 'विद्यार्थ्यांच्या शंका विषयांमध्ये गटवणे',
			'teacherProfile.folio.groupDoubtsHelp' => 'शंका मध्ये विद्यार्थी कुठे अडतात ते दिसते, पुन्हा शिकवण्याच्या सूचनेसह.',
			'teacherProfile.folio.readDocs' => 'Folio ला माझे अपलोड केलेले दस्तऐवज वाचू द्या',
			'teacherProfile.folio.readDocsHelp' => 'तुमचा अभ्यासक्रम, नोट्स आणि NCERT चे धडे, म्हणजे उत्तरांमध्ये पानाचा संदर्भ असतो.',
			'teacherProfile.folio.voiceSpeed' => 'Folio च्या आवाजाचा वेग',
			'teacherProfile.folio.voiceSpeedHelp' => 'Folio शी बोलण्यासाठी',
			'teacherProfile.folio.slower' => 'हळू',
			'teacherProfile.folio.normal' => 'सामान्य',
			'teacherProfile.folio.faster' => 'जलद',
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
			'teacherProfile.notify.events.folioDraftedMarks.title' => 'Folio ने गुणांचा मसुदा बनवला',
			'teacherProfile.notify.events.folioDraftedMarks.detail' => 'लेखी उत्तरे तुमच्या तपासणीसाठी तयार',
			'teacherProfile.notify.events.extensionRequests.title' => 'आणखी वेळ मागितला',
			'teacherProfile.notify.events.extensionRequests.detail' => 'एका विद्यार्थ्याने मुदतवाढ मागितली',
			'teacherProfile.notify.events.markQuestions.title' => 'गुणाबद्दल विचारले',
			'teacherProfile.notify.events.markQuestions.detail' => 'एका विद्यार्थ्याने एखाद्या गुणावर प्रश्न विचारला',
			'teacherProfile.notify.events.doubtsDigest.title' => 'शंकांचा सारांश',
			'teacherProfile.notify.events.doubtsDigest.detail' => 'Folio ने गटवलेल्या खुल्या शंका, दिवसातून एकदा',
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
			'teacherProfile.page.sub' => 'तुमचे तपशील, Folio तुमच्यासाठी कसे काम करतो, आम्ही तुम्हाला काय ईमेल करतो आणि तुमचा प्लॅन.',
			'teacherProfile.page.loading' => 'तुमच्या सेटिंग्ज लोड होत आहेत…',
			'teacherProfile.page.loadError' => 'सेटिंग्ज लोड होऊ शकल्या नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.page.saveError' => 'हे सेव्ह होऊ शकले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.',
			'teacherProfile.page.navLabel' => 'सेटिंग्जचे भाग',
			'teacherProfile.page.soon' => 'लवकरच',
			'teacherProfile.page.sections.profile' => 'प्रोफाइल',
			'teacherProfile.page.sections.teaching' => 'शिकवणे',
			'teacherProfile.page.sections.folio' => 'Folio',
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
			'teacherProfile.profile.languageHelp' => 'बटणे, मेनू आणि Doodle काय म्हणतो ते. Hinglish निवडल्यास अॅप इंग्रजीतच राहते.',
			'teacherProfile.profile.languageHinglish' => 'Hinglish',
			'teacherProfile.profile.bio' => 'विद्यार्थी आणि पालकांसाठी एक ओळ',
			'teacherProfile.profile.bioHint' => 'भौतिकशास्त्र, इयत्ता 9 आणि 10. तुमच्या शंका Doodle कडे विचारा; मी दुसऱ्या सकाळपर्यंत उत्तर देतो/देते.',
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
			'teacherProfile.teaching.sub' => 'Folio याचा वापर प्रश्न निवडण्यासाठी, प्रश्नपत्रिका बनवण्यासाठी आणि तुमच्या तपासणीशी जुळवण्यासाठी करतो.',
			'teacherProfile.teaching.subjects' => 'विषय',
			'teacherProfile.teaching.noSubjects' => 'अजून कोणताही विषय नाही',
			'teacherProfile.teaching.addSubject' => 'विषय जोडा',
			'teacherProfile.teaching.removeSubject' => ({required Object subject}) => '${subject} काढा',
			'teacherProfile.teaching.addTitle' => 'एक विषय जोडा',
			'teacherProfile.teaching.addBody' => 'Folio याचा वापर प्रश्नसंच आणि प्रश्नपत्रिका सुचवण्यासाठी करतो.',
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
			_ => null,
		};
	}
}
