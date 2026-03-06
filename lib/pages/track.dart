import 'package:flutter/material.dart';

class TrackPage extends StatelessWidget {
  const TrackPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                      "تتبع الطلب",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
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

                const SizedBox(height: 10),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/talab.png',
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 10),

                Column(
                  children: const [
                    Text(
                      "سيتم توصيل طعامك خلال",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Text(
                          "20/15",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "دقيقة",
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const Divider(height: 25),

                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "معلومات الطلب",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.end,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.end,
                      children: const [
                        Text(
                          'معكرونه بالصوص و قطع بانية حار',
                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'هناك حقيقة مثبتة منذ زمن طويل',
                        ),
                        Text(
                          'وهي أن المحتوى المقروء لصفحة',
                        ),
                        SizedBox(height: 5),
                        Text(
                          '2.20 ج.م',
                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(15),
                      child: Image.asset(
                        'assets/1.png',
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                Column(
                  children: const [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        Text('#8456156'),
                        Text('رقم التعريف بالطلب'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        Text('1973'),
                        Text('كود التحقق'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        Text('1'),
                        Text('عدد العناصر'),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 90),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style:
                        OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: Colors.orange),
                          padding:
                          const EdgeInsets
                              .symmetric(
                              vertical: 15),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(10),
                          ),
                        ),
                        child: const Text(
                          "إلغاء الطلب",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.orange,
                          padding:
                          const EdgeInsets
                              .symmetric(
                              vertical: 15),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(10),
                          ),
                        ),
                        child: const Text(
                          "تتبع الطلب",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}