import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int quantity = 1;
  double price = 2.20;
  double delivery = 0.30;

  @override
  Widget build(BuildContext context) {
    double subTotal = price * quantity;
    double total = subTotal + delivery;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.notifications,
                        color: Colors.grey, size: 30),
                    const Text(
                      "عربة التسوق",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                /// Product
                Row(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'معكرونه بالصوص و قطع بانية حار',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                fontWeight:
                                FontWeight.bold,
                                fontSize: 16),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              Container(
                                decoration:
                                BoxDecoration(
                                  border: Border.all(
                                      color: Colors
                                          .grey
                                          .shade300),
                                  borderRadius:
                                  BorderRadius
                                      .circular(8),
                                ),
                                child: Row(
                                  mainAxisSize:
                                  MainAxisSize
                                      .min,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          quantity++;
                                        });
                                      },
                                      icon: const Icon(
                                          Icons.add,
                                          color: Colors
                                              .orange),
                                    ),
                                    Text(
                                      "$quantity",
                                      style: const TextStyle(
                                          fontSize:
                                          16,
                                          fontWeight:
                                          FontWeight
                                              .bold),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          if (quantity >
                                              1) {
                                            quantity--;
                                          }
                                        });
                                      },
                                      icon: const Icon(
                                          Icons.remove,
                                          color: Colors
                                              .orange),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "${price.toStringAsFixed(2)} ج.م",
                                style: const TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/1.png',
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                const Align(
                  alignment:
                  Alignment.centerRight,
                  child: Text(
                    "ملخص الدفع",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,
                  children: [
                    Text(
                        "${subTotal.toStringAsFixed(2)} ج.م"),
                    const Text("المجموع الفرعي"),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,
                  children: [
                    Text(
                        "${delivery.toStringAsFixed(2)} ج.م"),
                    const Text("توصيل"),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,
                  children: [
                    Text(
                      "${total.toStringAsFixed(2)} ج.م",
                      style: const TextStyle(
                          fontWeight:
                          FontWeight.bold),
                    ),
                    const Text(
                      "المبلغ الإجمالي",
                      style: TextStyle(
                          fontWeight:
                          FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Container(
                  padding:
                  const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius:
                    BorderRadius.circular(
                        10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,
                        children: [
                          Text(
                            "${total.toStringAsFixed(2)} ج.م",
                            style: const TextStyle(
                                color:
                                Colors.orange,
                                fontWeight:
                                FontWeight
                                    .bold,
                                fontSize: 18),
                          ),
                          const Text(
                            ":الإجمالي",
                            style: TextStyle(
                                color:
                                Colors.orange,
                                fontWeight:
                                FontWeight
                                    .bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            Colors.red,
                            padding:
                            const EdgeInsets
                                .symmetric(
                                vertical:
                                15),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  10),
                            ),
                          ),
                          child: const Text(
                            "إتمام عملية الشراء",
                            style: TextStyle(
                                color:
                                Colors.white,
                                fontSize: 16,
                                fontWeight:
                                FontWeight
                                    .bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}