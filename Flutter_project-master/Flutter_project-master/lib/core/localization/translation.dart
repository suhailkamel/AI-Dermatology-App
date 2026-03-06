import 'package:get/get.dart';

class MyTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar': {
          // --- General ---
          '100': 'خطأ',
          '101': 'نجاح',
          '102': 'تنبيه',
          '103': 'أو',
          
          // --- Splash Screen ---
          '104': 'كاشف الفطريات الجلدية',

          // --- Login Screen ---
          '105': 'تسجيل الدخول',
          '106': 'تسجيل الدخول باستخدام جوجل',
          '107': 'البريد الإلكتروني',
          '108': 'كلمة المرور',
          '109': 'دخول',
          '110': 'هل نسيت كلمة المرور؟',
          '111': 'ليس لديك حساب؟',
          '112': 'إنشاء حساب جديد',
          '113': 'بيانات غير موجودة',
          '114': 'الرجاء تسجيل الدخول يدوياً أولاً لتفعيل هذه الميزة.',
          '115': 'البريد الإلكتروني أو كلمة المرور غير صحيحة.',
          '116': 'حدث خطأ غير متوقع: @error',
          
          // --- SignUp Screen ---
          '117': 'إنشاء حساب',
          '118': 'التسجيل باستخدام جوجل',
          '119': 'الاسم الأول',
          '120': 'الاسم الأخير',
          '121': 'إنشاء الحساب',
          '122': 'لديك حساب بالفعل؟',
          '123': 'لم يتم إنشاء الحساب. قد يكون البريد الإلكتروني مسجلاً بالفعل.',
          '124': 'خطأ في التسجيل',

          // --- Verify Code Screen ---
          '125': 'التحقق من الرمز',
          '126': 'تحقق من بريدك الإلكتروني',
          '127': 'لقد أرسلنا رمز تحقق مكون من 6 أرقام إلى عنوان بريدك الإلكتروني.',
          '128': 'لم تستلم الرمز؟',
          '129': 'إعادة الإرسال',
          '130': 'رمز التحقق الذي أدخلته غير صحيح.',
          '131': 'تم إرسال رمز تحقق جديد إلى بريدك الإلكتروني.',

          // --- Success SignUp Screen ---
          '132': 'تم إنشاء حسابك بنجاح',
          '133': 'سيتم توجيهك إلى صفحة تسجيل الدخول الآن...',

          // --- Home Content Screen ---
          '134': 'جاري تحضير الصورة...',
          '135': 'قم بتصوير أو رفع صورة المنطقة المصابة للحصول على تشخيص فوري',
          '136': 'تنبيه: هذا التطبيق مخصص للاستخدام الإرشادي فقط ولا يغني عن استشارة الطبيب المختص',
          '137': 'ارفع صورة لتحليلها',
          '138': 'يدعم صيغ JPG, PNG',
          '139': 'المعرض',
          '140': 'الكاميرا',
          '141': 'تعليمات التصوير',
          '142': '• تأكد من وضوح الصورة ووجود الإضاءة\n• قرب من المنطقة المصابة المشتبهة\n• تجنب استخدام الفلاش',

          // --- Analysis Screen ---
          '143': 'جاري التحليل',
          '144': 'الذكاء الاصطناعي يحلل الصورة...',
          '145': 'تحليل الصورة',
          '146': 'فحص الأنماط',
          '147': 'نتائج التشخيص',
          '148': 'فشل التحليل',
          '149': 'لا يمكن الحصول على نتيجة من الخادم.',
          '150': 'حدث خطأ غير متوقع أثناء التحليل.',
          
          // --- Result Screen ---
          '151': 'الرجاء تحديد التشخيص الصحيح من القائمة.',
          '152': 'المستخدم غير مسجل دخوله',
          '153': 'تم الحفظ بنجاح',
          '154': 'شكراً لك، تم حفظ تقييمك.',
          '155': 'خطأ: لا توجد بيانات.',
          '156': 'نتائج التحليل',
          '157': 'تحليل صورة جديدة',
          '158': 'هل التشخيص الذي تم توقعه صحيح؟',
          '159': 'غير صحيح',
          '160': 'صحيح',
          '161': 'الرجاء تحديد التشخيص الصحيح',
          '162': 'تأكيد وحفظ',
          '163': 'منخفضة',
          '164': 'مرتفعة',
          '165': 'متوسطة',
          '166': 'التشخيص',
          '167': 'دقة التشخيص: @confidence%',

          // --- Profile Screen ---
          '168': 'الملف الشخصي',
          '169': 'تغيير كلمة المرور',
          '170': 'تفعيل البصمة',
          '171': ' اللغة',
          '172': 'التغيير للفاتح',
          '173': 'التغيير للداكن',
          '174': 'تسجيل الخروج',
          '175': 'لا يوجد بريد إلكتروني',
          '176': 'جهازك لا يدعم المصادقة الحيوية.',
          '177': 'تم التفعيل بنجاح',
          '178': 'الرجاء تسجيل الخروج ثم الدخول مرة أخرى يدوياً لحفظ بياناتك.',
          '182': 'كاشف الفطريات الجلدية',
          '183': 'يعمل بالذكاء الاصطناعي',
        },
        'en': {
          // --- General ---
          '100': 'Error',
          '101': 'Success',
          '102': 'Alert',
          '103': 'OR',

          // --- Splash Screen ---
          '104': 'Skin Fungus Detector',

          // --- Login Screen ---
          '105': 'Sign In',
          '106': 'Sign In with Google',
          '107': 'Email',
          '108': 'Password',
          '109': 'Login',
          '110': 'Forgot Password?',
          '111': "Don't have an account?",
          '112': 'Create a new account',
          '113': 'No data found',
          '114': 'Please log in manually first to enable this feature.',
          '115': 'Incorrect email or password.',
          '116': 'An unexpected error occurred: @error',

          // --- SignUp Screen ---
          '117': 'Create Account',
          '118': 'Sign Up with Google',
          '119': 'First Name',
          '120': 'Last Name',
          '121': 'Create Account',
          '122': 'Already have an account?',
          '123': 'Could not create account. The email may already be registered.',
          '124': 'Sign-up Error',

          // --- Verify Code Screen ---
          '125': 'Verify Code',
          '126': 'Check Your Email',
          '127': 'We have sent a 6-digit verification code to your email address.',
          '128': "Didn't receive the code?",
          '129': 'Resend',
          '130': 'The verification code you entered is incorrect.',
          '131': 'A new verification code has been sent to your email.',

          // --- Success SignUp Screen ---
          '132': 'Your account has been created successfully',
          '133': 'You will be redirected to the login page now...',

          // --- Home Content Screen ---
          '134': 'Preparing image...',
          '135': 'Take or upload a photo of the affected area for an instant diagnosis',
          '136': 'Disclaimer: This app is for guidance purposes only and does not replace consultation with a specialist doctor.',
          '137': 'Upload an image to analyze',
          '138': 'Supports JPG, PNG formats',
          '139': 'Gallery',
          '140': 'Camera',
          '141': 'Photo Instructions',
          '142': '• Ensure the image is clear and well-lit\n• Get close to the suspected affected area\n• Avoid using flash',

          // --- Analysis Screen ---
          '143': 'Analyzing',
          '144': 'The AI is analyzing the image...',
          '145': 'Analyzing Image',
          '146': 'Scanning Patterns',
          '147': 'Diagnosis Results',
          '148': 'Analysis Failed',
          '149': 'Could not get a prediction from the server.',
          '150': 'An unexpected error occurred during analysis.',
          
          // --- Result Screen ---
          '151': 'Please select the correct diagnosis from the list.',
          '152': 'User is not logged in',
          '153': 'Saved Successfully',
          '154': 'Thank you, your feedback has been saved.',
          '155': 'Error: No data found.',
          '156': 'Analysis Results',
          '157': 'Analyze a New Image',
          '158': 'Is the predicted diagnosis correct?',
          '159': 'Incorrect',
          '160': 'Correct',
          '161': 'Please select the correct diagnosis',
          '162': 'Confirm and Save',
          '163': 'Low',
          '164': 'High',
          '165': 'Medium',
          '166': 'Diagnosis',
          '167': 'Confidence: @confidence%',

          // --- Profile Screen ---
          '168': 'Profile',
          '169': 'Change Password',
          '170': 'Enable Biometric ',
          '171': 'Language',
          '172': 'Switch to Light',
          '173': 'Switch to Dark',
          '174': 'Logout',
          '175': 'No email available',
          '176': 'Your device does not support biometrics.',
          '177': 'Enabled successfully',
          '178': 'Please log out and log in again manually to save your credentials.',
          '182': 'Skin Fungus Detector',
          '183': 'Powered by Artificial Intelligence',
        },
      };
}