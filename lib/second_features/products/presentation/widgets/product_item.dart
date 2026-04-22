import 'package:flutter/material.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../screens/product_update.dart';

class ProductItem extends StatefulWidget {
  final String id;
  final String title;
  final String category;
  final String price;
  final String minQty;
  final String availableQty;
  final double progress;

  const ProductItem({
    super.key,
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.minQty,
    required this.availableQty,
    required this.progress,
  });

  @override
  State<ProductItem> createState() =>
      _ProductItemState();
}

class _ProductItemState
    extends State<ProductItem>
    with SingleTickerProviderStateMixin {
  late AnimationController
  _controller;

  double animatedValue = 0;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(
          vsync: this,
          duration:
          const Duration(seconds: 3),
        );

    _controller.addListener(() {
      setState(() {
        animatedValue =
            _controller.value *
                widget.progress;
      });
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(
      BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.symmetric(
          vertical: 8),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius:
        BorderRadius.circular(
            16),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,
            children: [
              Padding(
                padding:
                const EdgeInsets.only(
                    bottom: 8),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                            ProductUpdate(
                              productId:
                              widget.id,
                            ),
                      ),
                    );
                  },
                  child:
                  const Icon(
                    Icons
                        .arrow_back_sharp,
                    size: 22,
                    color:
                    Colors.grey,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .end,
                children: [
                  Text(
                    widget.title,
                    style: TxtStyle
                        .size16weight700Black,
                  ),
                  Text(
                    widget.category,
                    style: TxtStyle
                        .size18weight400grey,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(
              height: 12),

          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .end,
            children: [
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .end,
                children: [
                  Text(
                    "السعر",
                    style: TxtStyle
                        .size16weight400grey,
                  ),
                  Text(
                    widget.price,
                    style: TxtStyle
                        .size16weight700Blue,
                  ),
                ],
              ),
              const SizedBox(
                  width: 16),
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .end,
                children: [
                  Text(
                    "الحد الأدنى",
                    style: TxtStyle
                        .size16weight400grey,
                  ),
                  Text(
                    widget.minQty,
                    style: TxtStyle
                        .size14weight700Black,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(
              height: 12),

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
                children: [
                  Text(
                    "المخزون",
                    style: TxtStyle
                        .size16weight400grey,
                  ),
                  Text(
                    "${widget.availableQty} وحدة متاحة",
                    style: TxtStyle
                        .size16weight400grey,
                  ),
                ],
              ),
              const SizedBox(
                  height: 6),

              Directionality(
                textDirection:
                TextDirection.rtl,
                child: ClipRRect(
                  borderRadius:
                  BorderRadius
                      .circular(10),
                  child: Stack(
                    children: [
                      Container(
                        height: 6,
                        color: Colors
                            .grey
                            .shade300,
                      ),
                      FractionallySizedBox(
                        widthFactor:
                        animatedValue,
                        child:
                        Container(
                          height: 7,
                          decoration:
                          const BoxDecoration(
                            gradient:
                            LinearGradient(
                              colors: [
                                Color(
                                    0xFF42A5F5),
                                Color(
                                    0xFF0D47A1),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}