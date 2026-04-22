import 'package:flutter/material.dart';
import 'package:wasl_app/features/home/presentation/screen/home_page.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({super.key});

  @override
  State<MyOrder> createState() => _MyOrderState();
}

class _MyOrderState extends State<MyOrder> {

  int selectedIndex = 0;

  /// ORDERS DATA
  List<Map<String, dynamic>> orders = [
    {
      "title": "تيشيرتات قطن",
      "supplier": "مصنع النور للأقمشة",
      "orderNumber": "HGO-356",
      "quantity": "50",
      "price": "3500",
      "date": "24 فبراير 2026",
      "status": "قيد المراجعة",
    },
    {
      "title": "قمصان رجالية",
      "supplier": "مصنع الثياب الرجالية",
      "orderNumber": "HGO-234",
      "quantity": "20",
      "price": "2600",
      "date": "22 فبراير 2026",
      "status": "قيد الشحن", // ✅ الجديد
    },
    {
      "title": "ملابس أطفال",
      "supplier": "مصنع التوحيد والنور",
      "orderNumber": "HGO-456",
      "quantity": "38",
      "price": "3500",
      "date": "19 فبراير 2026",
      "status": "مكتمل",
    }
  ];

  List<Map<String, dynamic>> get filteredOrders {

    if (selectedIndex == 1) {
      return orders.where((o) => o["status"] == "قيد المراجعة").toList();
    }

    if (selectedIndex == 2) {
      return orders.where((o) => o["status"] == "قيد الشحن").toList();
    }

    return orders;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        children: [

          /// HEADER
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: ColorsManager.textFieldBorder,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 50,left:20,right:20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  InkWell(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder:(context)=>HomePage()));
                    },
                    child: const Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height:24),

                  Text(
                    "طلباتي",
                    style: TxtStyle.size20weight700White,
                  )

                ],
              ),
            ),
          ),

          const SizedBox(height:16),

          /// FILTER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:16),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  filterButton("قيد الشحن",2),
                  filterButton("قيد المراجعة",1),
                  filterButton("الكل",0),

                ],
              ),
            ),
          ),

          const SizedBox(height:10),

          /// LIST
          Expanded(
            child: ListView.builder(
              itemCount: filteredOrders.length,
              itemBuilder: (context,index){

                var order = filteredOrders[index];

                return orderCard(order);
              },
            ),
          )

        ],
      ),
    );
  }

  /// FILTER BUTTON
  Widget filterButton(String text,int index){

    return GestureDetector(
      onTap: (){
        setState(() {
          selectedIndex=index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal:18,vertical:8),
        decoration: BoxDecoration(
          color: selectedIndex==index
              ? ColorsManager.textFieldBorder
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selectedIndex==index
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }

  /// ORDER CARD
  Widget orderCard(Map order){

    String status = order["status"];

    Color statusColor;
    Color bgColor;

    if(status=="بانتظار الدفع"){
      statusColor = ColorsManager.textFieldBorder;
      bgColor = ColorsManager.lightBlue;
    }
    else if(status=="مكتمل"){
      statusColor = ColorsManager.green;
      bgColor = ColorsManager.lightGreen;
    }
    else if(status=="قيد الشحن"){ // ✅ الجديد
      statusColor = ColorsManager.purple;
      bgColor = ColorsManager.lightPurple;
    }
    else{
      statusColor = ColorsManager.red;
      bgColor = ColorsManager.orange;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:16,vertical:8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [

            /// TOP
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Container(
                  padding: const EdgeInsets.symmetric(horizontal:10,vertical:4),
                  decoration: BoxDecoration(
                    color:bgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color:statusColor,
                      fontSize:12,
                    ),
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text(
                      order["title"],
                      style: TxtStyle.size22weight700blue,
                    ),

                    Text(
                      order["supplier"],
                      style: TxtStyle.size18weight400grey,
                    ),

                  ],
                ),

              ],
            ),

            const SizedBox(height:16),

            /// ORDER NUMBER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order["orderNumber"]),
                Text("رقم الطلب",style: TxtStyle.size16weight400txtGrey),
              ],
            ),

            const SizedBox(height:8),

            /// QUANTITY
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order["quantity"]),
                Text("الكمية",style: TxtStyle.size16weight400txtGrey),
              ],
            ),

            const SizedBox(height:8),

            /// PRICE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "جنيه مصري",
                      style: TxtStyle.size16weight700blueTxt,
                    ),
                    const SizedBox(width: 6),

                    Text(
                      order["price"],
                      style: TxtStyle.size16weight700blueTxt,
                    ),





                  ],
                ),

                Text("الإجمالي",style: TxtStyle.size16weight400txtGrey),

              ],
            ),

            const SizedBox(height:12),

            /// DATE
            Row(
              children: [

                const Spacer(),

                Text(
                  order["date"],
                  style: TxtStyle.size14weight400grey,
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}