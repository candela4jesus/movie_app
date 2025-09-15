import 'dart:async';

import 'package:get/get.dart';
import 'package:movie_app/data/repository/movie_repo.dart';
import 'package:movie_app/models/movies.dart';

class MovieController extends GetxController {
  final MovieRepo movieRepo;
  var isLoading = false.obs;
  var isError = false.obs;
  Timer? _retryTimer;

  MovieController({required this.movieRepo});

  MovieList _movieList = MovieList(movies: []);
  MovieList get movieList => _movieList;

  @override
  void onInit() {
    super.onInit();
    getMovieList();
  }

  Future<void> getMovieList() async {
    try {
      // Replace with your API request logic
      Response response = await movieRepo.getMovieList();

      if (response.statusCode != 200) {
        // Handle error, and set up a retry
        isError(true);
        _movieList = MovieList(movies: []);
        update();
        print('getMovieList failed');
        _scheduleRetry();
      } else {
        print('getMovieList SUCCESS');
        // _movieList = MovieList(movies: []);
        _movieList = MovieList.fromJson(response.body);
        //print(_movieList.totalMovie.toString());
        update();
      }
    } catch (e) {
      isError(true);
      _scheduleRetry();
    } finally {
      isLoading(false);
    }
  }

  void _scheduleRetry() {
    _retryTimer?.cancel(); // Cancel any existing timer
    _retryTimer = Timer(const Duration(seconds: 5), () {
      getMovieList();
    });
  }

  @override
  void onClose() {
    _retryTimer?.cancel(); // Cancel the timer when the controller is disposed
    super.onClose();
  }

 
}

