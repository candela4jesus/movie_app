
import 'package:get/get.dart';
import 'package:movie_app/controllers/movie_controller.dart';
import 'package:movie_app/data/api/api_client.dart';
import 'package:movie_app/data/repository/movie_repo.dart';

Future<void> init() async {
  print('repos initialized');
  //initialize api client
  Get.lazyPut(() => ApiClient(appBaseUrl: "https://api.themoviedb.org"));

  //initialize repositories
  Get.lazyPut(() => MovieRepo(apiClient: Get.find()));

  //initialize controllers
  Get.lazyPut(() => MovieController(movieRepo: Get.find()));
}
