import 'package:flutter/widgets.dart';

import 'package:demo_app/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
