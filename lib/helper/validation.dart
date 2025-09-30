class Validation {
  // دالة للتحقق من البريد الإلكتروني
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "الرجاء إدخال البريد الإلكتروني";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return "البريد الإلكتروني غير صالح";
    }
    return null;
  }

  // دالة للتحقق من كلمة المرور
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "الرجاء إدخال كلمة المرور";
    }
    if (value.length < 6) {
      return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل";
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "يجب أن تحتوي كلمة المرور على رقم واحد على الأقل";
    }
    return null; 
  }

  // دالة للتحقق من الاسم
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "الرجاء إدخال الاسم";
    }
    if (value.length < 3) {
      return "الاسم يجب أن يكون 3 أحرف على الأقل";
    }
    // التحقق أن الاسم يحتوي فقط على حروف ومسافات
    if (!RegExp(r'^[a-zA-Z\u0600-\u06FF ]+$').hasMatch(value)) {
      return "الاسم يجب أن يحتوي على حروف فقط";
    }
    return null; // صالح
  }
}
