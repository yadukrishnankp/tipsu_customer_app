import 'package:email_validator/email_validator.dart';

mixin InputValidation {
  bool isUsernameValid(String username) {
    if (username.length == 0) {
      return false;
    }
    else{
      return true;
    }
  }
  bool nameValid(String name) {
    if (name.length == 0) {
      return false;
    }
    else{
      return true;
    }

  }

  bool isEmailValid(String email) {
    if(EmailValidator.validate(email)){
      return true;
    }
    else{
      return false;
    }

  }

  bool isMobileValid(String value){
    if(value.length==10){
      return true;
    }
    else{
      return false;
    }

  }
  bool isPasswordValid(String value){
    if(value.length!=0){
      return true;
    }
    else{
      return false;
    }

   }

   bool isDateValid(String value){
    if(value.length!=0){
      return true;
    }
    else{
      return false;
    }

   }

   bool isConfrimPasswordValid(String password,String cPassword){
    if(password.toString()==cPassword){
      return true;
    }
    else{
      return false;
    }

   }
}
