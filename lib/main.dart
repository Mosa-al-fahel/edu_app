import 'package:edu_app/core/di/dependency_injection.dart';
import 'package:edu_app/core/router/router.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/features/chat_helper/data/model/messages_model.dart';
import 'package:edu_app/features/courses/data/model/courses/course_adapter.dart';
import 'package:edu_app/features/courses/data/model/lessons/lesson_adapter.dart';
import 'package:edu_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await Hive.initFlutter();
  Hive.registerAdapter(ChatTurnAdapter());
  Hive.registerAdapter(CourseEntityAdapter());
    Hive.registerAdapter(LessonEntityAdapter());

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp(router: AppRouter()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});
  final AppRouter router;
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(375, 812),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRouts.courses,
        onGenerateRoute: router.getRouts,
      ),
    );
  }
}
