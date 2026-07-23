import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ftfl_practical_demo/core/di/injection_container.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_bloc.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_event.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/home_bottom_navigation.dart';
import 'package:ftfl_practical_demo/features/main_screen.dart';

import 'core/theme/app_theme.dart';
import 'features/home/presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: BlocProvider(
            create: (_) => sl<HomeBloc>()..add(const GetUsersEvent()),
            child: MainScreen(),
          ),
        );
      },
    );
  }
}
