import 'package:flutter/material.dart';
import 'package:flutter_application_online_groceries/widgets/favoruriteProduct.dart';
import 'package:flutter_application_online_groceries/widgets/search_box.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Explore2());
  }
}

class Explore2 extends StatelessWidget {
  const Explore2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [

          SearchBox(),
          SizedBox(height: 20,),

          Expanded(
            child:Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .7,
                  mainAxisSpacing:12,
                  crossAxisSpacing: 12,
                  ),
                 itemBuilder: (context , index)=>Product_Items(),
                 itemCount: 20,
                 ),
            ) 
          )
        ],
      ),),
    );
  }
}
class Product_Items extends StatelessWidget {
  const Product_Items({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          width: 173,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffE2E2E2)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/apple.png"),
        
              SizedBox(height: 12),
        
              Text(
                "Red Apple",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                  color: Color(0xff181725),
                ),
              ),
        
              SizedBox(height: 5),
        
              Text(
                "1Kg,Priceg",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(400),
                  color: Color(0xff7C7C7C),
                ),
              ),
        
              SizedBox(height: 36.8),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$4.99",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(14.33),
                    decoration: BoxDecoration(
                      color: Color(0xff53B175),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Icon(
                      Icons.add,
                      size: 25,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
  }
}

