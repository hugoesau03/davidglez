import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

const textosCorreo = EmailSignInTexts(
  title: 'Inicia sesión con tu correo',
  forgotPassword: '¿Olvidaste tu contraseña?',
  signIn: 'Iniciar sesión',
  dontHaveAnAccount: '¿Primera vez aquí? ',
  signUp: 'Crear cuenta',
  signUpTitle: 'Crea tu cuenta con el correo de tu invitación',
  continueAction: 'Continuar',
  alreadyHaveAnAccount: '¿Ya tienes cuenta? ',
  verifyAccountTitle: 'Verifica tu cuenta',
  verifyResetCodeTitle: 'Verifica el código',
  verificationMessage:
      'Te enviamos un correo con un código. Revisa tu bandeja y escríbelo aquí.',
  verify: 'Verificar',
  setAccountPasswordTitle: 'Elige tu contraseña',
  passwordLabel: 'Contraseña',
  backToSignUp: 'Volver a crear cuenta',
  setNewPasswordTitle: 'Elige una contraseña nueva',
  newPasswordLabel: 'Contraseña nueva',
  resetPasswordTitle: 'Recuperar contraseña',
  resetPasswordDescription:
      'Escribe tu correo y te mandaremos un código para cambiar tu contraseña.',
  requestPasswordReset: 'Enviar código',
  resetPassword: 'Cambiar contraseña',
  backToSignIn: 'Volver a iniciar sesión',
  emailLabel: 'Correo',
  termsIntro: 'He leído y acepto los ',
  termsAndConditions: 'Términos y condiciones',
  andText: ' y el ',
  privacyPolicy: 'Aviso de privacidad',
);

const textosBasicos = BasicSignInTexts(
  noAuthenticationProvidersConfigured:
      'No hay formas de iniciar sesión configuradas.',
  orContinueWith: 'o continúa con',
);

const textosContrasena = PasswordRequirementTexts(
  minLengthTemplate: 'Al menos {length} caracteres',
  maxLengthTemplate: 'Máximo {length} caracteres',
  containsLowercase: 'Al menos una minúscula',
  containsUppercase: 'Al menos una mayúscula',
  containsNumber: 'Al menos un número',
  containsSpecialCharacter: 'Al menos un carácter especial',
);
