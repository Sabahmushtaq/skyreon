import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skyreon/core/services/navigations.dart';

import 'package:skyreon/features/dashboard/home_view_model.dart';
import 'package:skyreon/features/edit/edit_user_details_view_model.dart';
import 'package:skyreon/features/login/login_view_model.dart';
import 'package:skyreon/features/logout/logout_view_model.dart';
import 'package:skyreon/features/signup/signup_view_model.dart';
import 'package:skyreon/service_locator.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
   setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider( providers: [
        ChangeNotifierProvider(create: (_) => locator<LoginViewModel>()),
        ChangeNotifierProvider(create: (_) => locator<SignUpViewModel>()),
         ChangeNotifierProvider(create: (_) => locator<UserViewModel>()),
          ChangeNotifierProvider(create: (_) => locator<UserDetailsViewModel>()),
            ChangeNotifierProvider(create: (_) => locator<LogoutViewModel>()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false,
      
        title: 'SkyReon',
       // Use your custom theme
      theme: ThemeData(
              brightness: Brightness.light,
              colorScheme: ColorScheme.light(
              primary: Colors.white,
secondary: Colors.blue,                    
background: Colors.white,               

                surface: Colors.white,
                error: Colors.red,
                onPrimary: Colors.white,
                onSecondary: Colors.black,
                onBackground: Colors.black,
                onSurface: Colors.black,
                onError: Colors.white,
              ),useMaterial3: true,
             
              scaffoldBackgroundColor: Colors.white,
      ),
      
      
       onGenerateRoute: AppRoutes.generateRoute,
        initialRoute: AppRoutes.splash,
      ),
    );
  }
}

