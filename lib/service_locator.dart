

import 'package:get_it/get_it.dart';
import 'package:skyreon/data/data_sources/auth_data_source.dart';
import 'package:skyreon/data/data_sources/user_data_source.dart';
import 'package:skyreon/repository/auth_repository.dart';
import 'package:skyreon/repository/user_repository.dart';
import 'package:skyreon/features/dashboard/home_view_model.dart';
import 'package:skyreon/features/edit/edit_user_details_view_model.dart';
import 'package:skyreon/features/login/login_view_model.dart';
import 'package:skyreon/features/logout/logout_view_model.dart';

import 'package:skyreon/features/signup/signup_view_model.dart';



final GetIt locator = GetIt.instance;
void setupLocator() {

 


  // Services
  locator.registerLazySingleton<AuthService>(() => AuthService());
  locator.registerLazySingleton<UserService>(() => UserService());

 //repository
locator.registerLazySingleton<AuthRepository>(() => AuthRepository(locator<AuthService>()));
locator.registerLazySingleton<UserRepository>(() => UserRepository(locator<UserService>()));
  // ViewModels
  locator.registerFactory<LoginViewModel>(
    () => LoginViewModel(locator<AuthRepository>()),
  );
  locator.registerFactory<SignUpViewModel>(
    () => SignUpViewModel(locator<AuthRepository>()),
  );
   locator.registerFactory<LogoutViewModel>(
    () => LogoutViewModel(locator<AuthRepository>()),
  );
  locator.registerFactory<UserViewModel>(
    () => UserViewModel(locator<UserRepository>()),
  );
 locator.registerFactory<UserDetailsViewModel>(
    () => UserDetailsViewModel(locator<UserRepository>()),
  );

}
