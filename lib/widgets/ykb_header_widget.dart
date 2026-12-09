import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class YkbTopHeader extends StatelessWidget {
  final String userName;
  const YkbTopHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEDF2F7))),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // شعار YKB الرسمي
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/ykb_logo.jpg',
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'محفظة بنكي',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لا توجد إشعارات جديدة حالياً')),
                  );
                },
                icon: const Badge(
                  child: Icon(Icons.notifications_outlined, color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // رسالة الترحيب بمالك الحساب
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.lightBlue,
                child: Icon(Icons.person, color: AppColors.primaryBlue, size: 22),
              ),
              const SizedBox(width: 10),
              Text(
                'مرحباً، $userName',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
