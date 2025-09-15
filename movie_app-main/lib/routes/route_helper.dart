import 'package:get/get.dart';
import 'package:movie_app/pages/food/recommended_food_details.dart';
import 'package:movie_app/pages/home/main_movie_page.dart';

class RouteHelper {
  static const String initial = "/";
  static const String movieDetail = "/movie-detail";

  static String getInitial() => '$initial';
  static String getMovieDetail(int pageId) => '$movieDetail?pageId=$pageId';

  static List<GetPage> routes = [
    GetPage(
      name: initial,
      page: () => const MainMoviePage(),
    ),
    GetPage(
        name: movieDetail,
        page: () {
          var pageId = Get.parameters['pageId'];
          return RecomendedFoodDetail(
            pageId: int.parse(pageId!),
          );
        },
        transition: Transition.fadeIn),
  ];
}
