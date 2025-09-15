import 'package:flutter/material.dart';
import 'package:movie_app/pages/home/movie_page_body.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/small_text.dart';

class MainMoviePage extends StatefulWidget {
  const MainMoviePage({super.key});

  @override
  State<MainMoviePage> createState() => _MainMoviePageState();
}

class _MainMoviePageState extends State<MainMoviePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        //showing the header
        Container(
          margin: EdgeInsets.only(
              top: 45 * Dimensions.hpx,
              left: 20 * Dimensions.hpx,
              right: 20 * Dimensions.hpx,
              bottom: 15 * Dimensions.hpx),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Center(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BigText(
                  text: "Scene Stream",
                  color: AppColors.mainColor,
                  size: 28 * Dimensions.hpx,
                ),
                Container(
                  width: 45 * Dimensions.hpx,
                  height: 45 * Dimensions.hpx,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                        image: AssetImage('assets/image/icon/icon.png')),
                    borderRadius: BorderRadius.circular(15 * Dimensions.hpx),
                  ),
                )
              ],
            )),
            Center(
              child: Container(
                width: 40 * Dimensions.hpx,
                height: 40 * Dimensions.hpx,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15 * Dimensions.hpx),
                  gradient: AppColors.mainGradient,
                ),
                child: Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 22 * Dimensions.hpx,
                ),
              ),
            )
          ]),
        ),
        //showing the body
        const Expanded(child: SingleChildScrollView(child: MoviePageBody())),
      ],
    ));
  }
}
