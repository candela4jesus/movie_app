import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/controllers/movie_controller.dart';
import 'package:movie_app/routes/route_helper.dart';
import 'helper/dependencies.dart' as dep;
import 'package:movie_app/pages/home/main_movie_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.find<MovieController>().getMovieList();
    // print('getMovieList SUCCESS');
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
   
      home: const MainMoviePage(),
      initialRoute:  RouteHelper.initial,
       getPages: RouteHelper.routes,
    );
  }
}
