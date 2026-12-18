// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Demo App';

  @override
  String get retry => 'Retry';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get homeTitle => 'Home';

  @override
  String get logout => 'Sign out';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get saved => 'Saved';

  @override
  String get deleted => 'Deleted';

  @override
  String get deleteConfirmTitle => 'Delete record';

  @override
  String get deleteConfirmBody => 'This cannot be undone. Continue?';

  @override
  String get requiredField => 'This field is required';

  @override
  String get errorOffline => 'No internet connection';

  @override
  String get errorTimeout => 'The server did not respond; try again';

  @override
  String get errorUnauthorized => 'Your session has expired';

  @override
  String get errorForbidden => 'You do not have access';

  @override
  String get errorNotFound => 'The requested item was not found';

  @override
  String get errorConflict =>
      'This record was changed by someone else; refresh the page';

  @override
  String get errorRateLimit => 'Too many requests; try again shortly';

  @override
  String get errorServer => 'Server error; try again later';

  @override
  String get errorUnknown => 'An unknown error occurred';

  @override
  String get loginTabPassword => 'Password';

  @override
  String get loginTabOtp => 'SMS code';

  @override
  String get loginUsername => 'Username';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginMobile => 'Mobile number';

  @override
  String get loginCode => 'Verification code';

  @override
  String get loginSendCode => 'Send code';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get invalidMobile => 'Enter a valid mobile number';

  @override
  String get productsTitle => 'Products';

  @override
  String get productsEmpty => 'No products yet';

  @override
  String get productNew => 'New product';

  @override
  String get productEditTitle => 'Edit product';

  @override
  String get productDetailTitle => 'Product';

  @override
  String get productFieldTitle => 'Title';

  @override
  String get usersTitle => 'Users';

  @override
  String get usersEmpty => 'No users yet';

  @override
  String get userNew => 'New user';

  @override
  String get userEditTitle => 'Edit user';

  @override
  String get userDetailTitle => 'User';

  @override
  String get userUsername => 'Username';

  @override
  String get userPassword => 'Password';

  @override
  String get userFirstName => 'First name';

  @override
  String get userLastName => 'Last name';

  @override
  String get userMobile => 'Mobile';

  @override
  String get userNationalCode => 'National code';

  @override
  String get userEmail => 'Email';

  @override
  String get userRole => 'Role';

  @override
  String get userProvince => 'Province';

  @override
  String get userCity => 'City';

  @override
  String get userActive => 'Active';

  @override
  String get userInactive => 'Inactive';

  @override
  String get userCreatedAt => 'Created at';

  @override
  String get invalidNationalCode => 'Enter a valid national code';

  @override
  String get regionsTitle => 'Regions';

  @override
  String get provincesTab => 'Provinces';

  @override
  String get citiesTab => 'Cities';

  @override
  String get provinceNew => 'New province';

  @override
  String get provinceEdit => 'Edit province';

  @override
  String get cityNew => 'New city';

  @override
  String get cityEdit => 'Edit city';

  @override
  String get regionName => 'Name';

  @override
  String get regionsEmpty => 'Nothing here yet';

  @override
  String get selectProvince => 'Select a province';

  @override
  String get rolesTitle => 'Roles';

  @override
  String get roleNew => 'New role';

  @override
  String get roleEdit => 'Edit role';

  @override
  String get roleName => 'Name';

  @override
  String get roleDescription => 'Description';

  @override
  String get rolesEmpty => 'No roles yet';

  @override
  String get roleScopesTitle => 'Permissions';

  @override
  String get scopeEntity => 'Entity name (e.g. user)';

  @override
  String get scopeRead => 'Read';

  @override
  String get scopeCreate => 'Create';

  @override
  String get scopeUpdate => 'Update';

  @override
  String get scopeDelete => 'Delete';

  @override
  String get scopeVisibility => 'Row visibility';

  @override
  String get visibilityOwn => 'Own records';

  @override
  String get visibilityRoles => 'Same roles';

  @override
  String get visibilityAssigned => 'Assigned';

  @override
  String get visibilityAll => 'All records';

  @override
  String get scopeNew => 'New permission';

  @override
  String get scopesEmpty => 'No permissions defined';

  @override
  String get auditTitle => 'Audit log';

  @override
  String get auditEntityFilter => 'Entity name';

  @override
  String get auditEmpty => 'No records';

  @override
  String get auditBefore => 'Before';

  @override
  String get auditAfter => 'After';

  @override
  String get auditAdded => 'Added';

  @override
  String get auditModified => 'Modified';

  @override
  String get auditDeleted => 'Deleted';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLanguage => 'Language';

  @override
  String get languageFa => 'فارسی';

  @override
  String get languageEn => 'English';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm new password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get supportTitle => 'Support';

  @override
  String get chatHint => 'Write a message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatAttach => 'Attach a file';

  @override
  String get chatEmpty => 'No messages yet';

  @override
  String get attachmentsTitle => 'Files';

  @override
  String get attachmentsEmpty => 'No files uploaded';

  @override
  String get attachmentUpload => 'Upload a file';

  @override
  String get attachmentUploaded => 'File uploaded';

  @override
  String get attachmentOpenFailed => 'Could not open the file';
}
