import 'package:flutter/material.dart';
import 'package:movie_app/pages/home/food_page_body.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/small_text.dart';

class MainFoodPage extends StatefulWidget {
  const MainFoodPage({super.key});

  @override
  State<MainFoodPage> createState() => _MainFoodPageState();
}

class _MainFoodPageState extends State<MainFoodPage> {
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
            Column(
              children: [
                BigText(
                  text: "Nigeria",
                  color: AppColors.mainColor,
                  size: 20 * Dimensions.hpx,
                ),
                Row(
                  children: [
                    SmallText(text: 'Lagos', color: Colors.black54),
                    Icon(Icons.arrow_drop_down, size: 20 * Dimensions.hpx)
                  ],
                )
              ],
            ),
            Center(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
        const Expanded(child: SingleChildScrollView(child: FoodPageBody())),
      ],
    ));
  }
}
