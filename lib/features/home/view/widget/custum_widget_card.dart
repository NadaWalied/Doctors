import 'package:flutter/material.dart';
import '../../model/model.dart';

class CustomWidgetCard extends StatelessWidget {
  final Model model;

  const CustomWidgetCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.asset(
                      model.image,
                      height: 87,
                      width: 92,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Next Available",
                    style: TextStyle(color: Color(0xFF0EBE7F), fontSize: 13),
                  ),
                  Text(
                    model.nextAvailable,
                    style: const TextStyle(color: Color(0xFF677294), fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 10),

              // العمود الثاني: باقي البيانات
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // اسم الدكتور + أيقونة المفضلة
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            model.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(
                          model.isFav ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                        ),
                      ],
                    ),
                    Text(
                      model.dse,
                      style: const TextStyle(
                        color: Color(0xFF0EBE7F),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      model.experience,
                      style: const TextStyle(color: Color(0xFF677294)),
                    ),
                    const SizedBox(height: 4),
                    // التقييم + القصص مع دائرة خضرا
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF0EBE7F),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "${model.rating}%",
                          style: const TextStyle(color: Color(0xFF677294)),
                        ),
                        const SizedBox(width: 15),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF0EBE7F),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "${model.stories} Patient Stories",
                          style: const TextStyle(color: Color(0xFF677294)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0EBE7F),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),)
                        ),
                        child: const Text(
                          "Book Now",
                          style: TextStyle(color: Colors.white),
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
    );
  }
}
