import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fa, this message translates to:
  /// **'Demo App'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In fa, this message translates to:
  /// **'تلاش مجدد'**
  String get retry;

  /// No description provided for @loginTitle.
  ///
  /// In fa, this message translates to:
  /// **'ورود'**
  String get loginTitle;

  /// No description provided for @homeTitle.
  ///
  /// In fa, this message translates to:
  /// **'خانه'**
  String get homeTitle;

  /// No description provided for @logout.
  ///
  /// In fa, this message translates to:
  /// **'خروج'**
  String get logout;

  /// No description provided for @save.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In fa, this message translates to:
  /// **'انصراف'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In fa, this message translates to:
  /// **'افزودن'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @saved.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره شد'**
  String get saved;

  /// No description provided for @deleted.
  ///
  /// In fa, this message translates to:
  /// **'حذف شد'**
  String get deleted;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف رکورد'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In fa, this message translates to:
  /// **'این عمل قابل بازگشت نیست. ادامه می‌دهید؟'**
  String get deleteConfirmBody;

  /// No description provided for @requiredField.
  ///
  /// In fa, this message translates to:
  /// **'این فیلد الزامی است'**
  String get requiredField;

  /// No description provided for @errorOffline.
  ///
  /// In fa, this message translates to:
  /// **'اتصال به اینترنت برقرار نیست'**
  String get errorOffline;

  /// No description provided for @errorTimeout.
  ///
  /// In fa, this message translates to:
  /// **'پاسخی از سرور دریافت نشد؛ دوباره تلاش کنید'**
  String get errorTimeout;

  /// No description provided for @errorUnauthorized.
  ///
  /// In fa, this message translates to:
  /// **'نشست شما منقضی شده است'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In fa, this message translates to:
  /// **'دسترسی لازم را ندارید'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In fa, this message translates to:
  /// **'مورد درخواستی پیدا نشد'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In fa, this message translates to:
  /// **'این رکورد توسط کاربر دیگری تغییر کرده است؛ صفحه را تازه‌سازی کنید'**
  String get errorConflict;

  /// No description provided for @errorRateLimit.
  ///
  /// In fa, this message translates to:
  /// **'تعداد درخواست‌ها زیاد است؛ کمی بعد دوباره تلاش کنید'**
  String get errorRateLimit;

  /// No description provided for @errorServer.
  ///
  /// In fa, this message translates to:
  /// **'خطای سرور؛ بعداً دوباره تلاش کنید'**
  String get errorServer;

  /// No description provided for @errorUnknown.
  ///
  /// In fa, this message translates to:
  /// **'خطای ناشناخته رخ داد'**
  String get errorUnknown;

  /// No description provided for @loginTabPassword.
  ///
  /// In fa, this message translates to:
  /// **'رمز عبور'**
  String get loginTabPassword;

  /// No description provided for @loginTabOtp.
  ///
  /// In fa, this message translates to:
  /// **'کد پیامکی'**
  String get loginTabOtp;

  /// No description provided for @loginUsername.
  ///
  /// In fa, this message translates to:
  /// **'نام کاربری'**
  String get loginUsername;

  /// No description provided for @loginPassword.
  ///
  /// In fa, this message translates to:
  /// **'رمز عبور'**
  String get loginPassword;

  /// No description provided for @loginMobile.
  ///
  /// In fa, this message translates to:
  /// **'شماره موبایل'**
  String get loginMobile;

  /// No description provided for @loginCode.
  ///
  /// In fa, this message translates to:
  /// **'کد تأیید'**
  String get loginCode;

  /// No description provided for @loginSendCode.
  ///
  /// In fa, this message translates to:
  /// **'ارسال کد'**
  String get loginSendCode;

  /// No description provided for @loginSubmit.
  ///
  /// In fa, this message translates to:
  /// **'ورود'**
  String get loginSubmit;

  /// No description provided for @invalidMobile.
  ///
  /// In fa, this message translates to:
  /// **'شماره موبایل معتبر وارد کنید'**
  String get invalidMobile;

  /// No description provided for @productsTitle.
  ///
  /// In fa, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @productsEmpty.
  ///
  /// In fa, this message translates to:
  /// **'No products yet'**
  String get productsEmpty;

  /// No description provided for @productNew.
  ///
  /// In fa, this message translates to:
  /// **'New product'**
  String get productNew;

  /// No description provided for @productEditTitle.
  ///
  /// In fa, this message translates to:
  /// **'Edit product'**
  String get productEditTitle;

  /// No description provided for @productDetailTitle.
  ///
  /// In fa, this message translates to:
  /// **'Product'**
  String get productDetailTitle;

  /// No description provided for @productFieldTitle.
  ///
  /// In fa, this message translates to:
  /// **'Title'**
  String get productFieldTitle;

  /// No description provided for @usersTitle.
  ///
  /// In fa, this message translates to:
  /// **'کاربران'**
  String get usersTitle;

  /// No description provided for @usersEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هنوز کاربری وجود ندارد'**
  String get usersEmpty;

  /// No description provided for @userNew.
  ///
  /// In fa, this message translates to:
  /// **'کاربر جدید'**
  String get userNew;

  /// No description provided for @userEditTitle.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش کاربر'**
  String get userEditTitle;

  /// No description provided for @userDetailTitle.
  ///
  /// In fa, this message translates to:
  /// **'کاربر'**
  String get userDetailTitle;

  /// No description provided for @userUsername.
  ///
  /// In fa, this message translates to:
  /// **'نام کاربری'**
  String get userUsername;

  /// No description provided for @userPassword.
  ///
  /// In fa, this message translates to:
  /// **'رمز عبور'**
  String get userPassword;

  /// No description provided for @userFirstName.
  ///
  /// In fa, this message translates to:
  /// **'نام'**
  String get userFirstName;

  /// No description provided for @userLastName.
  ///
  /// In fa, this message translates to:
  /// **'نام خانوادگی'**
  String get userLastName;

  /// No description provided for @userMobile.
  ///
  /// In fa, this message translates to:
  /// **'موبایل'**
  String get userMobile;

  /// No description provided for @userNationalCode.
  ///
  /// In fa, this message translates to:
  /// **'کد ملی'**
  String get userNationalCode;

  /// No description provided for @userEmail.
  ///
  /// In fa, this message translates to:
  /// **'ایمیل'**
  String get userEmail;

  /// No description provided for @userRole.
  ///
  /// In fa, this message translates to:
  /// **'نقش'**
  String get userRole;

  /// No description provided for @userProvince.
  ///
  /// In fa, this message translates to:
  /// **'استان'**
  String get userProvince;

  /// No description provided for @userCity.
  ///
  /// In fa, this message translates to:
  /// **'شهر'**
  String get userCity;

  /// No description provided for @userActive.
  ///
  /// In fa, this message translates to:
  /// **'فعال'**
  String get userActive;

  /// No description provided for @userInactive.
  ///
  /// In fa, this message translates to:
  /// **'غیرفعال'**
  String get userInactive;

  /// No description provided for @userCreatedAt.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ ایجاد'**
  String get userCreatedAt;

  /// No description provided for @invalidNationalCode.
  ///
  /// In fa, this message translates to:
  /// **'کد ملی معتبر وارد کنید'**
  String get invalidNationalCode;

  /// No description provided for @regionsTitle.
  ///
  /// In fa, this message translates to:
  /// **'مناطق'**
  String get regionsTitle;

  /// No description provided for @provincesTab.
  ///
  /// In fa, this message translates to:
  /// **'استان‌ها'**
  String get provincesTab;

  /// No description provided for @citiesTab.
  ///
  /// In fa, this message translates to:
  /// **'شهرها'**
  String get citiesTab;

  /// No description provided for @provinceNew.
  ///
  /// In fa, this message translates to:
  /// **'استان جدید'**
  String get provinceNew;

  /// No description provided for @provinceEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش استان'**
  String get provinceEdit;

  /// No description provided for @cityNew.
  ///
  /// In fa, this message translates to:
  /// **'شهر جدید'**
  String get cityNew;

  /// No description provided for @cityEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش شهر'**
  String get cityEdit;

  /// No description provided for @regionName.
  ///
  /// In fa, this message translates to:
  /// **'نام'**
  String get regionName;

  /// No description provided for @regionsEmpty.
  ///
  /// In fa, this message translates to:
  /// **'موردی وجود ندارد'**
  String get regionsEmpty;

  /// No description provided for @selectProvince.
  ///
  /// In fa, this message translates to:
  /// **'یک استان انتخاب کنید'**
  String get selectProvince;

  /// No description provided for @rolesTitle.
  ///
  /// In fa, this message translates to:
  /// **'نقش‌ها'**
  String get rolesTitle;

  /// No description provided for @roleNew.
  ///
  /// In fa, this message translates to:
  /// **'نقش جدید'**
  String get roleNew;

  /// No description provided for @roleEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش نقش'**
  String get roleEdit;

  /// No description provided for @roleName.
  ///
  /// In fa, this message translates to:
  /// **'نام'**
  String get roleName;

  /// No description provided for @roleDescription.
  ///
  /// In fa, this message translates to:
  /// **'توضیحات'**
  String get roleDescription;

  /// No description provided for @rolesEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هنوز نقشی وجود ندارد'**
  String get rolesEmpty;

  /// No description provided for @roleScopesTitle.
  ///
  /// In fa, this message translates to:
  /// **'دسترسی‌ها'**
  String get roleScopesTitle;

  /// No description provided for @scopeEntity.
  ///
  /// In fa, this message translates to:
  /// **'نام موجودیت (مثلاً user)'**
  String get scopeEntity;

  /// No description provided for @scopeRead.
  ///
  /// In fa, this message translates to:
  /// **'مشاهده'**
  String get scopeRead;

  /// No description provided for @scopeCreate.
  ///
  /// In fa, this message translates to:
  /// **'ایجاد'**
  String get scopeCreate;

  /// No description provided for @scopeUpdate.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get scopeUpdate;

  /// No description provided for @scopeDelete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get scopeDelete;

  /// No description provided for @scopeVisibility.
  ///
  /// In fa, this message translates to:
  /// **'سطح دید رکورد'**
  String get scopeVisibility;

  /// No description provided for @visibilityOwn.
  ///
  /// In fa, this message translates to:
  /// **'رکوردهای خود'**
  String get visibilityOwn;

  /// No description provided for @visibilityRoles.
  ///
  /// In fa, this message translates to:
  /// **'نقش‌های مرتبط'**
  String get visibilityRoles;

  /// No description provided for @visibilityAssigned.
  ///
  /// In fa, this message translates to:
  /// **'ارجاع‌شده'**
  String get visibilityAssigned;

  /// No description provided for @visibilityAll.
  ///
  /// In fa, this message translates to:
  /// **'همهٔ رکوردها'**
  String get visibilityAll;

  /// No description provided for @scopeNew.
  ///
  /// In fa, this message translates to:
  /// **'دسترسی جدید'**
  String get scopeNew;

  /// No description provided for @scopesEmpty.
  ///
  /// In fa, this message translates to:
  /// **'دسترسی‌ای تعریف نشده است'**
  String get scopesEmpty;

  /// No description provided for @auditTitle.
  ///
  /// In fa, this message translates to:
  /// **'گزارش تغییرات'**
  String get auditTitle;

  /// No description provided for @auditEntityFilter.
  ///
  /// In fa, this message translates to:
  /// **'نام موجودیت'**
  String get auditEntityFilter;

  /// No description provided for @auditEmpty.
  ///
  /// In fa, this message translates to:
  /// **'موردی ثبت نشده است'**
  String get auditEmpty;

  /// No description provided for @auditBefore.
  ///
  /// In fa, this message translates to:
  /// **'قبل'**
  String get auditBefore;

  /// No description provided for @auditAfter.
  ///
  /// In fa, this message translates to:
  /// **'بعد'**
  String get auditAfter;

  /// No description provided for @auditAdded.
  ///
  /// In fa, this message translates to:
  /// **'افزودن'**
  String get auditAdded;

  /// No description provided for @auditModified.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get auditModified;

  /// No description provided for @auditDeleted.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get auditDeleted;

  /// No description provided for @profileTitle.
  ///
  /// In fa, this message translates to:
  /// **'پروفایل'**
  String get profileTitle;

  /// No description provided for @profileLanguage.
  ///
  /// In fa, this message translates to:
  /// **'زبان'**
  String get profileLanguage;

  /// No description provided for @languageFa.
  ///
  /// In fa, this message translates to:
  /// **'فارسی'**
  String get languageFa;

  /// No description provided for @languageEn.
  ///
  /// In fa, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @changePassword.
  ///
  /// In fa, this message translates to:
  /// **'تغییر رمز عبور'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In fa, this message translates to:
  /// **'رمز فعلی'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In fa, this message translates to:
  /// **'رمز جدید'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In fa, this message translates to:
  /// **'تکرار رمز جدید'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In fa, this message translates to:
  /// **'رمزها یکسان نیستند'**
  String get passwordMismatch;

  /// No description provided for @passwordChanged.
  ///
  /// In fa, this message translates to:
  /// **'رمز عبور تغییر کرد'**
  String get passwordChanged;

  /// No description provided for @supportTitle.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبانی'**
  String get supportTitle;

  /// No description provided for @chatHint.
  ///
  /// In fa, this message translates to:
  /// **'پیام خود را بنویسید'**
  String get chatHint;

  /// No description provided for @chatSend.
  ///
  /// In fa, this message translates to:
  /// **'ارسال'**
  String get chatSend;

  /// No description provided for @chatAttach.
  ///
  /// In fa, this message translates to:
  /// **'پیوست فایل'**
  String get chatAttach;

  /// No description provided for @chatEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هنوز پیامی وجود ندارد'**
  String get chatEmpty;

  /// No description provided for @attachmentsTitle.
  ///
  /// In fa, this message translates to:
  /// **'فایل‌ها'**
  String get attachmentsTitle;

  /// No description provided for @attachmentsEmpty.
  ///
  /// In fa, this message translates to:
  /// **'فایلی بارگذاری نشده است'**
  String get attachmentsEmpty;

  /// No description provided for @attachmentUpload.
  ///
  /// In fa, this message translates to:
  /// **'بارگذاری فایل'**
  String get attachmentUpload;

  /// No description provided for @attachmentUploaded.
  ///
  /// In fa, this message translates to:
  /// **'فایل بارگذاری شد'**
  String get attachmentUploaded;

  /// No description provided for @attachmentOpenFailed.
  ///
  /// In fa, this message translates to:
  /// **'باز کردن فایل ممکن نشد'**
  String get attachmentOpenFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
