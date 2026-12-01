import 'package:flutter/material.dart';
import 'package:flutter_application_online_groceries/widgets/app_button.dart';
import 'package:flutter_application_online_groceries/widgets/failedScreen.dart';
import 'package:flutter_application_online_groceries/widgets/favoruriteProduct.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FavoruriteScreen());
  }
}

class FavoruriteScreen extends StatelessWidget {
  const FavoruriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(
              "Favorurite",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight(400),
                color: Color(0xff181725),
              ),
            ),

            SizedBox(height: 32.7),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/Sprite.png",
              NameProduct: "Sprite Can",
              CountProduct: "325ml,Price",
              SaleProduct: "\$1.50",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/coke.png",
              NameProduct: "Diet Coke",
              CountProduct: "355ml, Price",
              SaleProduct: "\$1.99",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/grapeJuice.png",
              NameProduct: "Apple & Grape Juice",
              CountProduct: "2L, Price",
              SaleProduct: "\$15.50",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/cocacola.png",
              NameProduct: "Coca Cola Can",
              CountProduct: "325ml,Price",
              SaleProduct: "\$4.99",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/pepci.png",
              NameProduct: "Pepis Can",
              CountProduct: "330ml, Price",
              SaleProduct: "\$4.99",
            ),

            Divider(),

            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) =>FailedScreen()
                     
                );
              },
            ),

            App_Button(
              text: "Add All To Cart",
              buttoncolor: Color(0xff53B175),
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}



