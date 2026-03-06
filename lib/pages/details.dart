import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'first.dart';
import 'package:mix/controllers/details_cubit.dart';
import 'package:mix/controllers/details_state.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DetailsCubit(),
      child: const _DetailsView(),
    );
  }
}

class _DetailsView extends StatelessWidget {
  const _DetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: 250,
                          width: double.infinity,
                          child: Image.asset(
                            "assets/22.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          left: 20,
                          top: 20,
                          child: const Icon(
                            Icons.notifications,
                            color: Colors.grey,
                            size: 28,
                          ),
                        ),
                        Positioned(
                          right: 20,
                          top: 20,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => const FirstPage()),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "معكرونه بالصوص و قطع بانية حار",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "وصف مختصر يوضح تفاصيل الوجبة والمكونات الأساسية بشكل بسيط.",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // السعر + الكمية (Bloc)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: BlocBuilder<DetailsCubit, DetailsState>(
                        builder: (context, state) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${state.totalPrice.toStringAsFixed(2)} د.ك",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () => context.read<DetailsCubit>().decrement(),
                                      icon: const Icon(Icons.remove, color: Colors.orange),
                                      constraints: const BoxConstraints(),
                                    ),
                                    Text(
                                      "${state.quantity}",
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    IconButton(
                                      onPressed: () => context.read<DetailsCubit>().increment(),
                                      icon: const Icon(Icons.add, color: Colors.orange),
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 25),

                    // الحجم (Bloc)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: BlocBuilder<DetailsCubit, DetailsState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "الحجم",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      "إلزامي",
                                      style: TextStyle(
                                        color: Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...state.sizePrices.keys.map((key) {
                                final selected = state.selectedSize == key;
                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () => context.read<DetailsCubit>().selectSize(key),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        child: Row(
                                          children: [
                                            Text("${state.sizePrices[key]!.toStringAsFixed(2)} د.ك"),
                                            const Spacer(),
                                            Text(key),
                                            const SizedBox(width: 10),
                                            Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: selected ? Colors.orange : Colors.grey,
                                                ),
                                              ),
                                              child: selected
                                                  ? const Icon(Icons.circle, size: 12, color: Colors.orange)
                                                  : null,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Divider(color: Colors.grey.shade300),
                                  ],
                                );
                              }).toList(),
                            ],
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    // الإضافات (Bloc)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: BlocBuilder<DetailsCubit, DetailsState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "الإضافات",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      "اختياري",
                                      style: TextStyle(
                                        color: Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...state.extras.keys.map((key) {
                                final selected = state.extras[key] ?? false;
                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () => context.read<DetailsCubit>().toggleExtra(key),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        child: Row(
                                          children: [
                                            Text("${state.extrasPrices[key]!.toStringAsFixed(2)} د.ك"),
                                            const Spacer(),
                                            Text(key),
                                            const SizedBox(width: 10),
                                            Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: selected ? Colors.orange : Colors.grey,
                                                ),
                                              ),
                                              child: selected
                                                  ? const Icon(Icons.check, size: 14, color: Colors.orange)
                                                  : null,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Divider(color: Colors.grey.shade300),
                                  ],
                                );
                              }).toList(),
                            ],
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),

              // Bottom Bar (Bloc)
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: BlocBuilder<DetailsCubit, DetailsState>(
                    builder: (context, state) {
                      return GestureDetector(
                        onTap: () {
                          // TODO: هنا تربط إضافة للسلة + تروح على Cart أو تعمل SnackBar
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${state.totalPrice.toStringAsFixed(2)} د.ك",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                "إضافة إلى السلة",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}