class Validators {
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'برجاء ادخال بريد الكتروني حقيقي';
    }
    if (!email.contains('@') || !email.contains('.')) {
      return 'البريد الإلكتروني غير صحيح';
    }
    return null;
  }

  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'برجاء ادخال كلمة مرور تحتوي على حروف وارقام';
    }
    if (password.length < 6) {
      return 'كلمة المرور يجب ان تكون 6 احرف على الاقل';
    }
    return null;
  }
}