import 'package:blood_bridge/screens/borading_screens/onborading_screen.dart';
import 'package:blood_bridge/screens/chat/chat.dart';
import 'package:blood_bridge/screens/home/home.dart';
import 'package:blood_bridge/screens/home/main.dart';
import 'package:blood_bridge/screens/home/notifications.dart';
import 'package:blood_bridge/screens/home/profile/profile.dart';
import 'package:blood_bridge/screens/home/profile/history.dart';
import 'package:blood_bridge/screens/home/profile/lastdonation.dart';
import 'package:blood_bridge/screens/home/request.dart';
import 'package:blood_bridge/screens/home/request/my_requests.dart';
import 'package:blood_bridge/screens/home/request/regula_request.dart';
import 'package:blood_bridge/screens/home/request/urgent_request.dart';
import 'package:blood_bridge/screens/home/settings/changepass.dart';
import 'package:blood_bridge/screens/home/settings/coupons.dart';
import 'package:blood_bridge/screens/home/settings/edit.dart';
import 'package:blood_bridge/screens/home/settings/help.dart';
import 'package:blood_bridge/screens/home/settings/privacy.dart';
import 'package:blood_bridge/screens/home/sidemenu/aboutus.dart';
import 'package:blood_bridge/screens/home/sidemenu/faq.dart';
import 'package:blood_bridge/screens/home/sidemenu/settings.dart';
import 'package:blood_bridge/screens/home/sidemenu/tips.dart';
import 'package:blood_bridge/screens/signin_singup/forget_password/done.dart';
import 'package:blood_bridge/screens/signin_singup/forget_password/forget_password.dart';
import 'package:blood_bridge/screens/signin_singup/singin_screen.dart';
import 'package:blood_bridge/screens/signin_singup/regscreen.dart';
import 'package:blood_bridge/screens/signin_singup/signup_screen.dart';

class AppRoutes {
  static final routes = {
    rescreen: (context) => const Regscreen(),
    onborading: (context) => const OnboradingScreen(),
    singup: (context) => const SignUpScreen(),
    singin: (context) => const SinginScreen(),
    forgetpass: (context) => const ForgetPassword(),
    done: (context) => const Done(),
    home: (context) => const Home(),
    main: (context) => const Main(),
    notifications: (context) => const Notifications(),
    chat: (context) => const Chat(),
    profile: (context) => const Profile(),
    aboutus: (context) => const Aboutus(),
    tips: (context) => const Tips(),
    faq: (context) => const Faq(),
    settings: (context) => const Settings(),
    privacy: (context) => Privacy(),
    help: (context) => const Help(),
    coupons: (context) => const Coupons(),
    request: (context) => const Request(),
    regularRequest: (context) => const RegulaRequest(),
    urgentrequest: (context) => const Urgentrequest(),
    myrequests: (context) => const Myrequests(),
    edit: (context) => const Edit(),
    changepass: (context) => const Changepass(),
    history: (context) => const History(),
    lastdonation: (context) => const Lastdonation(),
  };
  static const rescreen = '/rescreen';
  static const onborading = '/onborading';
  static const singup = '/singup';
  static const singin = '/singin';
  static const forgetpass = '/forgetpass';
  static const done = '/done';
  static const home = '/home';
  static const main = '/main';
  static const notifications = '/notifications';
  static const chat = '/chat';
  static const profile = '/profile';
  static const aboutus = '/aboutus';
  static const tips = '/tips';
  static const faq = '/faq';
  static const settings = '/settings';
  static const privacy = '/privacy';
  static const help = '/help';
  static const coupons = '/coupons';
  static const request = '/request';
  static const regularRequest = '/regularRequest';
  static const urgentrequest = '/urgentrequest';
  static const myrequests = '/myrequests';
  static const edit = '/edit';
  static const changepass = '/changepass';
  static const history = '/history';
  static const lastdonation = '/lastdonation';
}
