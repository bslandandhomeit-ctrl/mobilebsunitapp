// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get appTitle => 'BS Units';

  @override
  String get home => 'ទំព័រដើម';

  @override
  String get more => 'ផ្សេងៗ';

  @override
  String get projects => 'គម្រោង';

  @override
  String get units => 'អចលនទ្រព្យ';

  @override
  String get unitTypes => 'ប្រភេទអចលនទ្រព្យ';

  @override
  String get searchByUnitCode => 'ស្វែងរកតាមលេខអចលនទ្រព្យ…';

  @override
  String get loadMore => 'មើលបន្ថែម';

  @override
  String get noProjectsFound => 'មិនទាន់មានគម្រោងទេ។';

  @override
  String get noUnitsFound => 'រកមិនឃើញអចលនទ្រព្យទេ។';

  @override
  String get phoneNumber => 'លេខទូរស័ព្ទ';

  @override
  String get password => 'ពាក្យសម្ងាត់';

  @override
  String get logIn => 'ចូល';

  @override
  String get forgotPassword => 'ភ្លេចពាក្យសម្ងាត់?';

  @override
  String get pleaseEnterPhoneAndPassword =>
      'សូមបញ្ចូលលេខទូរស័ព្ទ និងពាក្យសម្ងាត់របស់អ្នក។';

  @override
  String get resetPassword => 'កំណត់ពាក្យសម្ងាត់ឡើងវិញ';

  @override
  String get enterPhoneForCode =>
      'សូមបញ្ចូលលេខទូរស័ព្ទរបស់អ្នកដើម្បីទទួលកូដផ្ទៀងផ្ទាត់តាមសារ SMS។';

  @override
  String get sendCode => 'ផ្ញើកូដ';

  @override
  String enterCodeSentTo(String phone) {
    return 'សូមបញ្ចូលកូដដែលបានផ្ញើទៅ $phone។';
  }

  @override
  String get verificationCode => 'កូដផ្ទៀងផ្ទាត់';

  @override
  String get verify => 'ផ្ទៀងផ្ទាត់';

  @override
  String get enterNewPassword => 'សូមបញ្ចូលពាក្យសម្ងាត់ថ្មីរបស់អ្នក។';

  @override
  String get newPassword => 'ពាក្យសម្ងាត់​ថ្មី';

  @override
  String get changePassword => 'ផ្លាស់ប្តូរពាក្យសម្ងាត់';

  @override
  String get currentPassword => 'ពាក្យសម្ងាត់​បច្ចុប្បន្ន';

  @override
  String get newPasswordMinChars => 'ពាក្យសម្ងាត់​ថ្មី (យ៉ាងតិច ៦ តួអក្សរ)';

  @override
  String get profile => 'ប្រូហ្វាល';

  @override
  String get name => 'ឈ្មោះ';

  @override
  String get email => 'អុីម៉ែល';

  @override
  String get gender => 'ភេទ';

  @override
  String get male => 'ប្រុស';

  @override
  String get female => 'ស្រី';

  @override
  String get birthdate => 'ថ្ងៃខែឆ្នាំកំណើត';

  @override
  String get notSet => 'មិនទាន់កំណត់';

  @override
  String get save => 'រក្សាទុក';

  @override
  String get members => 'សមាជិកក្រុម';

  @override
  String get noMembersFound => 'មិនទាន់មានសមាជិកទេ។';

  @override
  String get notifications => 'សេចក្ដីជូនដំណឹង';

  @override
  String get noNotificationsFound => 'មិនទាន់មានសេចក្ដីជូនដំណឹងទេ។';

  @override
  String get announcements => 'សេចក្ដីប្រកាស';

  @override
  String get noPostsFound => 'មិនទាន់មានសេចក្ដីប្រកាសទេ។';

  @override
  String get holdRequests => 'សំម្នើរព្យួរ';

  @override
  String get depositRequests => 'សំម្នើរកក់ប្រាក់';

  @override
  String get contractRequests => 'សំម្នើរកុងត្រា';

  @override
  String get noHoldRequestsFound => 'រកមិនឃើញសំម្នើរព្យួរទេ។';

  @override
  String get noDepositRequestsFound => 'រកមិនឃើញសំម្នើរកក់ប្រាក់ទេ។';

  @override
  String get noContractRequestsFound => 'រកមិនឃើញសំម្នើរកុងត្រាទេ។';

  @override
  String get requestHold => 'ស្នើរព្យួរ';

  @override
  String get convertToDeposit => 'ប្តូរទៅជាកក់ប្រាក់';

  @override
  String get requestContract => 'ស្នើរកុងត្រា';

  @override
  String get changeUnitTerms => 'ផ្លាស់ប្តូរអចលនទ្រព្យ';

  @override
  String get approve => 'អនុម័ត';

  @override
  String get reject => 'បដិសេធ';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get submitHoldRequest => 'ដាក់ស្នើសំម្នើរព្យួរ';

  @override
  String get submitDepositRequest => 'ដាក់ស្នើសំម្នើរកក់ប្រាក់';

  @override
  String get submitContractRequest => 'ដាក់ស្នើសំម្នើរកុងត្រា';

  @override
  String holdDuration(int days) {
    return 'រយៈពេលព្យួរ៖ $days ថ្ងៃ';
  }

  @override
  String get unitStatus => 'ស្ថានភាព';

  @override
  String get noActionsAvailable =>
      'គ្មានសកម្មភាពសម្រាប់អចលនទ្រព្យនេះទេនៅពេលនេះ។';

  @override
  String get comments => 'មតិយោបល់';

  @override
  String get addComment => 'បន្ថែមមតិយោបល់…';

  @override
  String get noCommentsYet => 'មិនទាន់មានមតិយោបល់ទេ។';

  @override
  String get customer => 'អតិថិជន';

  @override
  String get unit => 'អចលនទ្រព្យ';

  @override
  String get depositAndDiscount => 'ប្រាក់កក់ និង ការបញ្ចុះតម្លៃ';

  @override
  String get paymentOption => 'ជម្រើសនៃការបង់ប្រាក់';

  @override
  String get remark => 'សម្គាល់ (ស្រេចចិត្ត)';

  @override
  String get viewContract => 'ពិនិត្យកុងត្រា';

  @override
  String get requestCancelReason => 'មូលហេតុ';

  @override
  String get loanCalculator => 'គណនាកម្ចី';

  @override
  String get supportCenter => 'មជ្ឈមណ្ឌលជំនួយ';

  @override
  String get aboutApp => 'អំពី BS Units';

  @override
  String get logOut => 'ចាកចេញ';

  @override
  String get search => 'ស្វែងរក';

  @override
  String get somethingWentWrong => 'មានបញ្ហាកើតឡើង។ សូមព្យាយាមម្តងទៀត។';

  @override
  String get cannotReachServer =>
      'មិនអាចភ្ជាប់ទៅម៉ាស៊ីនមេបានទេ។ សូមពិនិត្យការតភ្ជាប់អ៊ីនធឺណិតរបស់អ្នក។';

  @override
  String get updateRequired => 'តម្រូវឱ្យធ្វើបច្ចុប្បន្នភាព';

  @override
  String get update => 'ធ្វើបច្ចុប្បន្នភាព';

  @override
  String get retry => 'ព្យាយាមម្តងទៀត';

  @override
  String get unitsByStatus => 'អចលនទ្រព្យតាមស្ថានភាព';

  @override
  String get attachPhotos => 'ភ្ជាប់រូបភាព';

  @override
  String get error => 'កំហុស';

  @override
  String get failedToPostComment => 'បរាជ័យក្នុងការផ្ញើមតិយោបល់។';

  @override
  String get depositInProgressHint =>
      'អចលនទ្រព្យនេះកំពុងស្ថិតក្នុងដំណើរការកក់ប្រាក់។ នៅពេលវាត្រូវបានអនុម័ត សូមស្នើសុំកុងត្រាតាមរយៈ សំណើររបស់ខ្ញុំ > សំម្នើរកក់ប្រាក់។';

  @override
  String get passwordChanged => 'ពាក្យសម្ងាត់ត្រូវបានផ្លាស់ប្តូរ';

  @override
  String get passwordChangedMessage =>
      'ពាក្យសម្ងាត់របស់អ្នកត្រូវបានធ្វើបច្ចុប្បន្នភាព។';

  @override
  String get profileUpdated => 'ប្រូហ្វាលត្រូវបានធ្វើបច្ចុប្បន្នភាព';

  @override
  String get profileUpdatedMessage => 'ប្រូហ្វាលរបស់អ្នកត្រូវបានរក្សាទុក។';

  @override
  String get passwordReset => 'ពាក្យសម្ងាត់ត្រូវបានកំណត់ឡើងវិញ';

  @override
  String get passwordResetMessage =>
      'ឥឡូវអ្នកអាចចូលដោយប្រើពាក្យសម្ងាត់ថ្មីរបស់អ្នក។';

  @override
  String get notification => 'សេចក្ដីជូនដំណឹង';

  @override
  String get post => 'ប្រកាស';

  @override
  String get failedToLoadPost => 'បរាជ័យក្នុងការផ្ទុកប្រកាស។';

  @override
  String get reasonRequired => 'មូលហេតុ (ត្រូវការ)';

  @override
  String get reasonOptional => 'មូលហេតុ (ស្រេចចិត្ត)';

  @override
  String get back => 'ត្រឡប់ក្រោយ';

  @override
  String get confirm => 'បញ្ជាក់';

  @override
  String get unknownStatus => 'ស្ថានភាពមិនស្គាល់';

  @override
  String unitNumber(String id) {
    return 'អចលនទ្រព្យ #$id';
  }

  @override
  String get cancelHoldRequest => 'បោះបង់សំម្នើរព្យួរ';

  @override
  String get cancelDepositRequest => 'បោះបង់សំម្នើរកក់ប្រាក់';

  @override
  String get cancelContractRequest => 'បោះបង់សំម្នើរកុងត្រា';

  @override
  String get rejectHoldRequest => 'បដិសេធសំម្នើរព្យួរ';

  @override
  String get rejectDepositRequest => 'បដិសេធសំម្នើរកក់ប្រាក់';

  @override
  String get rejectContractRequest => 'បដិសេធសំម្នើរកុងត្រា';

  @override
  String get contract => 'កុងត្រា';

  @override
  String get holdRequested => 'បានស្នើសុំព្យួរ';

  @override
  String holdRequestedMessage(String unit) {
    return 'សំម្នើរព្យួររបស់អ្នកសម្រាប់ $unit ត្រូវបានដាក់ស្នើ។';
  }

  @override
  String get holdSubmitDescription =>
      'ការដាក់ស្នើសំម្នើរនេះនឹងធ្វើការព្យួរអចលនទ្រព្យនេះជាបណ្តោះអាសន្នរហូតដល់មានការអនុម័ត។';

  @override
  String get requestDeposit => 'ស្នើសុំកក់ប្រាក់';

  @override
  String listedPrice(String price) {
    return 'តម្លៃដាក់លក់៖ $price';
  }

  @override
  String get customerName => 'ឈ្មោះអតិថិជន';

  @override
  String get customerPhone => 'លេខទូរស័ព្ទអតិថិជន';

  @override
  String get addSecondCustomer => 'បន្ថែមអតិថិជនទីពីរ (អ្នកទិញរួម)';

  @override
  String get secondCustomerName => 'ឈ្មោះអតិថិជនទីពីរ';

  @override
  String get secondCustomerPhone => 'លេខទូរស័ព្ទអតិថិជនទីពីរ';

  @override
  String get depositAmount => 'ចំនួនប្រាក់កក់';

  @override
  String get otherDiscountAllowance => 'ការបញ្ចុះតម្លៃផ្សេងទៀត';

  @override
  String get useCustomLoanTerms =>
      'ប្រើលក្ខខណ្ឌកម្ចីផ្ទាល់ខ្លួន ជំនួសឱ្យជម្រើសដែលមានស្រាប់';

  @override
  String get loanDurationYears => 'រយៈពេលកម្ចី (ឆ្នាំ)';

  @override
  String get annualInterestRate => 'អត្រាការប្រាក់ប្រចាំឆ្នាំ (%)';

  @override
  String get specialDiscountPercent => 'ការបញ្ចុះតម្លៃពិសេស (%)';

  @override
  String get hasFirstPayment => 'មានការបង់ប្រាក់លើកដំបូង';

  @override
  String get firstPaymentDurationMonths => 'រយៈពេលបង់ប្រាក់លើកដំបូង (ខែ)';

  @override
  String get firstPaymentPercentage => 'ភាគរយបង់ប្រាក់លើកដំបូង (%)';

  @override
  String get depositRequested => 'បានស្នើសុំកក់ប្រាក់';

  @override
  String depositRequestedMessage(String unit) {
    return 'សំម្នើរកក់ប្រាក់របស់អ្នកសម្រាប់ $unit ត្រូវបានដាក់ស្នើ។';
  }

  @override
  String get requestContractTitle => 'ស្នើសុំកុងត្រា';

  @override
  String get depositRequestLabel => 'សំម្នើរកក់ប្រាក់';

  @override
  String depositRequestSummary(String id, String unitId) {
    return '#$id · អចលនទ្រព្យ #$unitId';
  }

  @override
  String get signedDate => 'កាលបរិច្ឆេទចុះហត្ថលេខា';

  @override
  String get firstPaymentDate => 'កាលបរិច្ឆេទបង់ប្រាក់លើកដំបូង';

  @override
  String get attachSignedContractHint =>
      'សូមភ្ជាប់រូបភាពយ៉ាងតិចមួយសន្លឹកនៃកុងត្រាដែលបានចុះហត្ថលេខា។';

  @override
  String get attachmentRequiredError =>
      'ត្រូវការឯកសារភ្ជាប់យ៉ាងតិចមួយ (ឧទាហរណ៍ ទំព័រកុងត្រាដែលបានចុះហត្ថលេខា)។';

  @override
  String get gallery => 'វិចិត្រសាល';

  @override
  String get camera => 'កាមេរ៉ា';

  @override
  String get contractRequested => 'បានស្នើសុំកុងត្រា';

  @override
  String get contractRequestedMessage =>
      'សំម្នើរកុងត្រារបស់អ្នកត្រូវបានដាក់ស្នើ។';

  @override
  String get changeUnitTermsTitle => 'ផ្លាស់ប្តូរអចលនទ្រព្យ / លក្ខខណ្ឌ';

  @override
  String get currentUnit => 'អចលនទ្រព្យបច្ចុប្បន្ន';

  @override
  String get searchDifferentUnitHint =>
      'ស្វែងរកអចលនទ្រព្យផ្សេង (ទុកទទេដើម្បីរក្សាទុកបច្ចុប្បន្ន)';

  @override
  String newUnitLabel(String name) {
    return 'អចលនទ្រព្យថ្មី៖ $name';
  }

  @override
  String get updated => 'បានធ្វើបច្ចុប្បន្នភាព';

  @override
  String get depositRequestUpdatedMessage =>
      'សំម្នើរកក់ប្រាក់ត្រូវបានធ្វើបច្ចុប្បន្នភាព។';

  @override
  String get saveChanges => 'រក្សាទុកការផ្លាស់ប្តូរ';

  @override
  String get paymentOptions => 'ជម្រើសនៃការបង់ប្រាក់';

  @override
  String get noPaymentOptionsForUnitType =>
      'គ្មានជម្រើសនៃការបង់ប្រាក់សម្រាប់ប្រភេទអចលនទ្រព្យនេះទេ។';

  @override
  String depositAmountShort(String amount) {
    return 'ប្រាក់កក់៖ $amount';
  }

  @override
  String loanDurationYearsShort(String years) {
    return '$years ឆ្នាំ';
  }

  @override
  String interestPercentShort(String percent) {
    return 'ការប្រាក់ $percent%';
  }

  @override
  String unitsByStatusTitle(String project) {
    return '$project — អចលនទ្រព្យតាមស្ថានភាព';
  }

  @override
  String get failedToLoadUnits => 'បរាជ័យក្នុងការផ្ទុកអចលនទ្រព្យ។';

  @override
  String get searchUnitCodeHint => 'ស្វែងរកលេខអចលនទ្រព្យ…';

  @override
  String get startTypingUnitCode => 'សូមចាប់ផ្តើមវាយលេខអចលនទ្រព្យ។';

  @override
  String get loanAmount => 'ចំនួនប្រាក់កម្ចី';

  @override
  String get numberOfMonths => 'ចំនួនខែ';

  @override
  String get calculate => 'គណនា';

  @override
  String get monthlyPayment => 'ការបង់ប្រាក់ប្រចាំខែ';

  @override
  String get totalPayment => 'ការបង់ប្រាក់សរុប';

  @override
  String get totalInterest => 'ការប្រាក់សរុប';

  @override
  String get telegramGroup => 'ក្រុម Telegram';

  @override
  String versionLabel(String version, String build) {
    return 'កំណែ $version ($build)';
  }

  @override
  String get failedToLoadContractPdf => 'បរាជ័យក្នុងការផ្ទុកឯកសារកុងត្រា PDF។';

  @override
  String updateRequiredMessage(String version) {
    return 'តម្រូវឱ្យមានកំណែថ្មី ($version) ដើម្បីបន្តប្រើកម្មវិធីនេះ។';
  }

  @override
  String get documentScanner => 'ស្កេនឯកសារ';

  @override
  String get documentScannerHint =>
      'ថតរូបឯកសារ ឬអត្តសញ្ញាណប័ណ្ណ កាត់រូបភាព រួចរក្សាទុកទៅកាន់វិចិត្រសាលរបស់អ្នក។';

  @override
  String get takePhoto => 'ថតរូប';

  @override
  String get scanAnother => 'ស្កេនម្តងទៀត';

  @override
  String get done => 'រួចរាល់';

  @override
  String get imageSaved => 'រូបភាពត្រូវបានរក្សាទុក';

  @override
  String get imageSavedToGallery =>
      'រូបភាពត្រូវបានរក្សាទុកទៅកាន់វិចិត្រសាលរបស់អ្នក។';

  @override
  String get failedToSaveImage => 'បរាជ័យក្នុងការរក្សាទុករូបភាព។';

  @override
  String get saveImage => 'រក្សាទុកក្នុងវិចិត្រសាល';

  @override
  String get cropImage => 'កាត់រូបភាព';

  @override
  String get showPassword => 'បង្ហាញពាក្យសម្ងាត់';

  @override
  String get hidePassword => 'លាក់ពាក្យសម្ងាត់';

  @override
  String get shareUnitLabel => 'ចែករំលែកយូនីត';

  @override
  String get shareUnitFailed =>
      'មិនអាចចែករំលែកយូនីតនេះបានទេ។ សូមព្យាយាមម្តងទៀត។';

  @override
  String get eLearningTitle => 'ការសិក្សាអេឡិចត្រូនិច';

  @override
  String get lessonCategoryAll => 'ទាំងអស់';

  @override
  String get lessonCategoryProduct => 'ស្គាល់ផលិតផល';

  @override
  String get lessonCategoryPayOption => 'ជម្រើសបង់ប្រាក់';

  @override
  String get lessonCategoryProjectInsight => 'ព័ត៌មានគម្រោង';

  @override
  String get lessonCategoryFaq => 'សំណួរដែលសួរញឹកញាប់';

  @override
  String get lessonSearchHint => 'ស្វែងរកមេរៀន';

  @override
  String get noLessons => 'មិនទាន់មានមេរៀនទេ។';

  @override
  String get lessonLoadFailed => 'មិនអាចទាញយកមេរៀនបានទេ។ សូមព្យាយាមម្តងទៀត។';

  @override
  String get lessonMarkDone => 'សម្គាល់ថារៀនចប់';

  @override
  String get lessonDone => 'រៀនចប់ហើយ';

  @override
  String get lessonLivePayOptions => 'ជម្រើសបង់ប្រាក់បច្ចុប្បន្ន';

  @override
  String get lessonWatchVideo => 'មើលវីដេអូ';

  @override
  String get learnYourLearning => 'ការសិក្សារបស់អ្នក';

  @override
  String get learnLessonsDone => 'មេរៀនបានរៀន';

  @override
  String get learnStreakDays => 'ថ្ងៃជាប់គ្នា';

  @override
  String get learnPoints => 'ពិន្ទុ';

  @override
  String get learnBadgesTitle => 'ផ្លាកសម្គាល់';

  @override
  String get learnAreasTitle => 'រៀនតាមផ្នែក';

  @override
  String get learnAllLessons => 'មេរៀនទាំងអស់';

  @override
  String get badgeFirstLesson => 'មេរៀនដំបូង';

  @override
  String get badgeFiveLessons => '៥ មេរៀន';

  @override
  String get badgeTwentyLessons => '២០ មេរៀន';

  @override
  String get badgeQuizAce => 'ឆ្នើមតេស្ត';

  @override
  String get badgeStreak3 => '៣ ថ្ងៃជាប់គ្នា';

  @override
  String get badgeStreak7 => '៧ ថ្ងៃជាប់គ្នា';

  @override
  String get badgePayMaster => 'ជំនាញជម្រើសបង់ប្រាក់';

  @override
  String get learnNext => 'បន្ទាប់';

  @override
  String get learnBack => 'ត្រឡប់';

  @override
  String get learnStartQuiz => 'ចាប់ផ្តើមតេស្ត';

  @override
  String get learnFinishLesson => 'បញ្ចប់មេរៀន';

  @override
  String get learnLessonComplete => 'បានចប់មេរៀន!';

  @override
  String get learnLessonCompleteHint => 'ធ្វើតេស្តខ្លីៗដើម្បីចងចាំឱ្យបានល្អ។';

  @override
  String get learnQuizTitle => 'តេស្ត';

  @override
  String get learnSubmit => 'ដាក់ស្នើ';

  @override
  String get learnQuizPassed => 'ល្អណាស់!';

  @override
  String get learnQuizFailed =>
      'ជិតត្រូវហើយ! សូមអានមេរៀនម្តងទៀត រួចសាកល្បងម្តងទៀត។';

  @override
  String get learnScoreLabel => 'ពិន្ទុរបស់អ្នក';

  @override
  String get learnTryAgain => 'សាកល្បងម្តងទៀត';

  @override
  String get learnBackToLessons => 'ត្រឡប់ទៅមេរៀន';

  @override
  String get learnNewBadge => 'ផ្លាកថ្មី!';

  @override
  String get learnCorrect => 'ត្រឹមត្រូវ';

  @override
  String get learnWrong => 'មិនទាន់ត្រូវ';

  @override
  String get learnSwipeHint => 'អូស ឬចុចបន្ទាប់';

  @override
  String get learnPointsEarned => 'ពិន្ទុ';

  @override
  String get unitCode => 'លេខកូដយូនីត';

  @override
  String get project => 'គម្រោង';

  @override
  String get unitType => 'ប្រភេទយូនីត';

  @override
  String get unitPriceLabel => 'តម្លៃយូនីត (\$)';

  @override
  String get houseSizeLabel => 'ទំហំផ្ទះ';

  @override
  String get landSizeLabel => 'ទំហំដី';

  @override
  String get bedroomsLabel => 'បន្ទប់គេង';

  @override
  String get bathroomsLabel => 'បន្ទប់ទឹក';

  @override
  String get livingRoomsLabel => 'បន្ទប់ទទួលភ្ញៀវ';

  @override
  String get kitchensLabel => 'ផ្ទះបាយ';

  @override
  String get swimmingPoolsLabel => 'អាងហែលទឹក';

  @override
  String get unitInformationTitle => 'ព័ត៌មានយូនីត';

  @override
  String get contractPriceNote =>
      'នេះជាតម្លៃកិច្ចសន្យាមុនការបញ្ចុះតម្លៃផ្សេងៗ។';

  @override
  String get holdTabLabel => 'សំណើកក់ទុក';

  @override
  String get depositTabLabel => 'សំណើកក់ប្រាក់';

  @override
  String get contractTabLabel => 'សំណើកិច្ចសន្យា';

  @override
  String get filterTitle => 'តម្រង';

  @override
  String get allProjectsLabel => 'គម្រោងទាំងអស់';

  @override
  String get availableAndUnavailable => 'ទំនេរ និងមិនទំនេរ';

  @override
  String get allStatusesLabel => 'ស្ថានភាពទាំងអស់';

  @override
  String get applyFiltersLabel => 'អនុវត្តតម្រង';

  @override
  String get detailLoadError =>
      'មិនអាចទាញយកព័ត៌មានយូនីតថ្មីបានទេ។ សូមព្យាយាមម្ដងទៀត។';

  @override
  String get previewLabel => 'មើលជាមុន';

  @override
  String get exteriorLabel => 'ផ្នែកខាងក្រៅ';

  @override
  String get interiorLabel => 'ផ្នែកខាងក្នុង';

  @override
  String get floorPlanLabel => 'ប្លង់ជាន់';

  @override
  String get noImagesLabel => 'មិនមានរូបភាព';

  @override
  String get paymentOptionsLoadError =>
      'មិនអាចទាញយកជម្រើសបង់ប្រាក់បានទេ។ សូមព្យាយាមម្ដងទៀត ឬជ្រើសរើស ផ្សេងទៀត។';

  @override
  String get requiredFieldLabel => 'សូមបំពេញព័ត៌មាននេះ។';

  @override
  String get invalidPhoneLabel =>
      'សូមបញ្ចូលលេខទូរសព្ទចាប់ផ្តើមដោយ 0 (៩–១០ ខ្ទង់)។';

  @override
  String get invalidNumberLabel =>
      'សូមបញ្ចូលលេខត្រឹមត្រូវក្នុងចន្លោះដែលបានអនុញ្ញាត។';

  @override
  String get customerInformationTitle => 'ព័ត៌មានអតិថិជន';

  @override
  String get customerOneNameLabel => 'នាមត្រកូល និងនាមខ្លួន (អតិថិជនទី១) *';

  @override
  String get customerTwoNameLabel => 'នាមត្រកូល និងនាមខ្លួន (អតិថិជនទី២)';

  @override
  String get customerOneGenderLabel => 'ភេទ (អតិថិជនទី១) *';

  @override
  String get customerTwoGenderLabel => 'ភេទ (អតិថិជនទី២)';

  @override
  String get customerPhonesTitle => 'លេខទូរសព្ទ (អតិថិជន)';

  @override
  String get phoneLineOneLabel => 'លេខទី១ *';

  @override
  String get phoneLineTwoLabel => 'លេខទី២';

  @override
  String get otherDiscountDepositTitle => 'ការបញ្ចុះតម្លៃផ្សេង និងប្រាក់កក់';

  @override
  String get otherDiscountNote =>
      'ការបញ្ចុះតម្លៃរបស់ក្រុមហ៊ុនដែលបង្ហាញក្នុងកិច្ចសន្យា មិនមែនការបញ្ចុះតម្លៃរបស់ភ្នាក់ងារទេ។ ត្រូវការអនុម័តពីអ្នកគ្រប់គ្រងការលក់។';

  @override
  String get promotionalDiscountLabel => 'ការបញ្ចុះតម្លៃប្រូម៉ូសិន (\$)';

  @override
  String get promotionalDiscountNote =>
      'ប្រព័ន្ធគណនាដោយស្វ័យប្រវត្តិតាមប្រូម៉ូសិនកំពុងដំណើរការ។';

  @override
  String get noneLabel => 'គ្មាន';

  @override
  String get otherLabel => 'ផ្សេងទៀត';

  @override
  String get standardLabel => 'ស្តង់ដារ';

  @override
  String get otherPaymentOptionNote =>
      'ជម្រើសបង់ប្រាក់ផ្សេងត្រូវការអនុម័តពីអ្នកគ្រប់គ្រងការលក់។';

  @override
  String get installmentMonthsLabel => 'រយៈពេលបង់រំលស់ (ខែ)';

  @override
  String get downPaymentLabel => 'ប្រាក់បង់ដំបូង';

  @override
  String get downPaymentAmountLabel => 'ចំនួនប្រាក់បង់ដំបូង (\$)';

  @override
  String get remarkPlaceholder => 'បញ្ចូលកំណត់សម្គាល់របស់អ្នក…';

  @override
  String get saveLabel => 'រក្សាទុក';

  @override
  String get nextLabel => 'បន្ទាប់';

  @override
  String get yes => 'បាទ/ចាស';

  @override
  String get no => 'ទេ';

  @override
  String get holdButtonLabel => 'កក់ទុក';

  @override
  String get depositButtonLabel => 'កក់ប្រាក់';

  @override
  String get customPaymentHint =>
      'ជ្រើសរើស ផ្សេងទៀត ដើម្បីបញ្ចូលលក្ខខណ្ឌបង់ប្រាក់ផ្ទាល់ខ្លួន។';

  @override
  String get holdDaysLabel => 'ចំនួនថ្ងៃ';

  @override
  String get expirationDateLabel => 'ថ្ងៃផុតកំណត់';

  @override
  String get holdDateLabel => 'ថ្ងៃស្នើសុំកក់';

  @override
  String get requestDateLabel => 'ថ្ងៃស្នើសុំ';

  @override
  String get requestedByLabel => 'អ្នកស្នើសុំ';

  @override
  String get receivedAmountLabel => 'ប្រាក់បានទទួល';

  @override
  String get salesManagerLabel => 'អ្នកគ្រប់គ្រងការលក់';

  @override
  String get unitControllerLabel => 'អ្នកគ្រប់គ្រងយូនីត';

  @override
  String get floorLabel => 'ជាន់';

  @override
  String get holdRequestTitle => 'សំណើកក់';

  @override
  String get depositRequestTitle => 'សំណើប្រាក់កក់';

  @override
  String get requestAttachmentsTitle => 'ឯកសារភ្ជាប់ *';

  @override
  String get requestAttachmentsNote =>
      'រួមមាន៖ អត្តសញ្ញាណប័ណ្ណ លិខិតឆ្លងដែន ឬឯកសារពាក់ព័ន្ធផ្សេងទៀត។';

  @override
  String get priceTitle => 'តម្លៃ';

  @override
  String get promotionPriceLabel => 'តម្លៃប្រូម៉ូសិន';

  @override
  String promotionDiscountLabel(String amount) {
    return 'បញ្ចុះ $amount';
  }

  @override
  String promotionValidUntil(String date) {
    return 'មានសុពលភាពរហូតដល់ $date';
  }

  @override
  String get addDepositCustomer => 'បន្ថែមអតិថិជន';

  @override
  String get removeDepositCustomer => 'លុបអតិថិជន';

  @override
  String depositCustomerNumber(int number) {
    return 'អតិថិជនទី $number';
  }

  @override
  String get depositCustomerGender => 'ភេទ *';

  @override
  String get findCustomer => 'ស្វែងរកអតិថិជនដែលមានស្រាប់';

  @override
  String get customerNoMatchHint =>
      'រកមិនឃើញអតិថិជនដែលមានស្រាប់ទេ។ បន្តដើម្បីបង្កើតអតិថិជនថ្មី។';

  @override
  String get customerSearchFailed =>
      'មិនអាចស្វែងរកអតិថិជនបានឥឡូវនេះទេ។ អ្នកអាចបញ្ចូលព័ត៌មានដោយខ្លួនឯង។';

  @override
  String get customerExistsTitle => 'លេខទូរស័ព្ទនេះជាអតិថិជនរួចហើយ';

  @override
  String customerExistsBody(String name, String account) {
    return '$name ($account) មានលេខទូរស័ព្ទនេះរួចហើយក្នុង Be Loan។ ប្រើអតិថិជននេះជំនួសឱ្យការបង្កើតថ្មីឬទេ?';
  }

  @override
  String get customerExistsUse => 'ប្រើអតិថិជននេះ';

  @override
  String get customerExistsCreateNew => 'បង្កើតអតិថិជនថ្មី';

  @override
  String get customerPickerTitle => 'ជ្រើសរើសអតិថិជន';

  @override
  String get customerPickerHint =>
      'ស្វែងរកតាមឈ្មោះ លេខទូរស័ព្ទ ឬអត្តសញ្ញាណប័ណ្ណ';

  @override
  String get customerPickerNone => 'រកមិនឃើញអតិថិជនទេ។';

  @override
  String customerPickerCreateNew(String term) {
    return 'បង្កើតអតិថិជនថ្មី \"$term\"';
  }

  @override
  String get scanToPayTitle => 'ស្កេនដើម្បីបង់ប្រាក់កក់';

  @override
  String get scanToPayNote =>
      'បង្ហាញ QR នេះដល់អតិថិជន។ បន្ទាប់ពីបង់ប្រាក់រួច សូមបន្តបំពេញព័ត៌មានអតិថិជន។';

  @override
  String get scanToPayNoQr =>
      'មិនទាន់មានរូបភាព QR សម្រាប់ធនាគារនៃគម្រោងនេះទេ។ សូមផ្តល់លេខគណនីខាងក្រោមដល់អតិថិជន។';

  @override
  String get bankAccountNameLabel => 'ឈ្មោះគណនី';

  @override
  String get bankAccountNumberLabel => 'លេខគណនី';

  @override
  String get paymentOptionSkip => 'រំលង';

  @override
  String get paymentOptionAdd => 'បន្ថែមជម្រើសនៃការបង់ប្រាក់';

  @override
  String get paymentOptionSkipNote =>
      'រំលងដើម្បីរក្សាទុកប្រាក់កក់ឥឡូវនេះ។ អាចជ្រើសរើសជម្រើសបង់ប្រាក់នៅពេលក្រោយ។';

  @override
  String get preReceiptTitle => 'បង្កាន់ដៃបឋម';

  @override
  String get preReceiptNotPaid => 'សំណើប្រាក់កក់ - អ្នកគិតលុយមិនទាន់ទទួលប្រាក់';

  @override
  String get preReceiptDate => 'កាលបរិច្ឆេទ';

  @override
  String get preReceiptCustomer => 'អតិថិជន';

  @override
  String get preReceiptPhone => 'ទូរស័ព្ទ';

  @override
  String get preReceiptProject => 'គម្រោង';

  @override
  String get preReceiptUnit => 'យូនីត';

  @override
  String get preReceiptPayTo => 'បង់ទៅ';

  @override
  String get preReceiptFooter =>
      'នេះមិនមែនជាបង្កាន់ដៃផ្លូវការទេ។ អ្នកគិតលុយនឹងផ្តល់បង្កាន់ដៃផ្លូវការនៅពេលទទួលប្រាក់កក់។';

  @override
  String get preReceiptShare => 'ចែករំលែក';

  @override
  String get preReceiptDone => 'រួចរាល់';

  @override
  String get preReceiptSavePdf => 'រក្សាទុក PDF';

  @override
  String get depAttachmentsTitle => 'ឯកសារភ្ជាប់ (មិនតម្រូវ)';

  @override
  String get depIdFront => 'អត្តសញ្ញាណប័ណ្ណ - ផ្នែកខាងមុខ';

  @override
  String get depIdBack => 'អត្តសញ្ញាណប័ណ្ណ - ផ្នែកខាងក្រោយ';

  @override
  String get depTransferProof =>
      'ភស្តុតាងនៃការផ្ទេរប្រាក់ - អតិថិជនបានផ្ទេរប្រាក់ទៅធនាគាររបស់ក្រុមហ៊ុន';

  @override
  String get depTakePhoto => 'ថតរូប';

  @override
  String get depFromGallery => 'ជ្រើសរើសពីវិចិត្រសាល';

  @override
  String get depRemovePhoto => 'លុប';

  @override
  String get depOnFile => 'មានរួចហើយ - ចុចដើម្បីប្ដូរ';

  @override
  String depAttachmentsFailed(String error) {
    return 'បានរក្សាទុកប្រាក់កក់ ប៉ុន្តែមិនអាចផ្ទុករូបភាពឡើងបានទេ៖ $error';
  }

  @override
  String get forcePasswordChangeNote =>
      'ដើម្បីសុវត្ថិភាព សូមកំណត់ពាក្យសម្ងាត់ថ្មី មុនពេលបន្ត។';

  @override
  String get deleteAccount => 'លុបគណនី';

  @override
  String get deleteAccountIntro =>
      'សកម្មភាពនេះនឹងបិទគណនីរបស់អ្នក ហើយអ្នកនឹងចាកចេញពីឧបករណ៍ទាំងអស់។ មិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get deleteAccountDetails =>
      'គណនីអតិថិជន៖ ឈ្មោះ លេខទូរស័ព្ទ អ៊ីមែល និងរូបថតរបស់អ្នកត្រូវបានលុប។\n\nគណនីបុគ្គលិក និងភ្នាក់ងារលក់៖ គណនីត្រូវបានបិទ ហើយអ៊ីមែល រូបថត និងហត្ថលេខារបស់អ្នកត្រូវបានលុប។ ឈ្មោះ និងលេខទូរស័ព្ទនៅតែស្ថិតក្នុងកំណត់ត្រាប្រាក់កក់ កិច្ចសន្យា និងកម្រៃជើងសាររបស់ក្រុមហ៊ុន ដែលក្រុមហ៊ុនត្រូវរក្សាទុក។';

  @override
  String get deleteAccountConfirm => 'ខ្ញុំយល់ថាមិនអាចត្រឡប់វិញបានទេ';

  @override
  String get deleteAccountButton => 'លុបគណនីរបស់ខ្ញុំ';

  @override
  String get deleteAccountDone => 'គណនីរបស់អ្នកត្រូវបានលុបរួចរាល់។';

  @override
  String get masterPlanLabel => 'ប្លង់មេ';

  @override
  String get noMasterPlan => 'គម្រោងនេះមិនទាន់មានប្លង់មេទេ';

  @override
  String get sampleContracts => 'គំរូកិច្ចសន្យា';

  @override
  String get saveFloorPlan => 'រក្សាទុកប្លង់ផ្ទះ';

  @override
  String get searchProjectHint => 'ស្វែងរកគម្រោង ឬប្រភេទផ្ទះ…';

  @override
  String contractCount(int count) {
    return 'កិច្ចសន្យាចំនួន $count';
  }

  @override
  String get noContractsFound => 'រកមិនឃើញកិច្ចសន្យាទេ';

  @override
  String get loanButtonLabel => 'គណនាកម្ចី';

  @override
  String get priceAfterDiscount => 'តម្លៃក្រោយបញ្ចុះ (\$)';

  @override
  String get loanInputError =>
      'សូមពិនិត្យលេខ៖ ចំនួនខែត្រូវធំជាង 0 ហើយប្រាក់បង់ដំបូងត្រូវតិចជាងតម្លៃ';
}
