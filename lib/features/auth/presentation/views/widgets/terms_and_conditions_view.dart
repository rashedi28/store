import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/cubits/theme_cubit/theme_cubit.dart';
import '../../../../../core/widgets/build_app_bar.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key});

  static const routeName = 'terms_and_conditions_view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, title: 'الشروط والأحكام', showTheme: false),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: context.watch<ThemeCubit>().state == ThemeMode.light
                  ? Colors.white
                  : Colors.black26,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  spreadRadius: 1,
                  blurRadius: 6,
                ),
              ],
            ),
            child: TermsAndConditionsText(),
          ),
        ),
      ),
    );
  }
}

class TermsAndConditionsText extends StatelessWidget {
  const TermsAndConditionsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "الشروط والأحكام",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        Text(
          "مرحباً بك في تطبيق متجرنا. يرجى قراءة الشروط والأحكام التالية بعناية قبل إنشاء حسابك أو استخدامك للتطبيق، لأن استخدامك له يعني موافقتك الكاملة عليها.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "1. قبول الشروط",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "باستخدامك للتطبيق أو إنشاء حساب جديد، فإنك تقرّ بأنك قرأت وفهمت ووافقت على الالتزام بجميع الشروط والأحكام المذكورة هنا.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "2. إنشاء الحساب",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "- لتتمكن من الاستفادة من خدمات التطبيق، قد نطلب منك إدخال بعض المعلومات الشخصية مثل الاسم، البريد الإلكتروني، رقم الهاتف وغيرها.\n"
          "- أنت تتحمل مسؤولية الحفاظ على سرية معلومات تسجيل الدخول الخاصة بك.\n"
          "- أي استخدام يتم عبر حسابك سيكون على مسؤوليتك وحدك.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "3. استخدام التطبيق",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "- يجب أن يكون استخدامك للتطبيق قانونياً وألا يؤدي إلى إلحاق الضرر بالتطبيق أو المستخدمين الآخرين.\n"
          "- يُمنع استخدام التطبيق في أي أنشطة غير قانونية أو احتيالية.\n"
          "- نحتفظ بحق إيقاف أو تعليق حسابك في حال مخالفة هذه الشروط.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "4. الطلبات والدفع",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "- عند تقديم طلب شراء، يجب التأكد من المعلومات المدخلة وصحة طريقة الدفع المختارة.\n"
          "- قد تختلف الأسعار والعروض من وقت لآخر دون إشعار مسبق.\n"
          "- عند تأكيد الطلب، سيتم التواصل معك لإتمام العملية وفق سياسة المتجر.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "5. سياسة الإرجاع والاستبدال",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "- تخضع عمليات الإرجاع والاستبدال لسياسة المتجر الخاصة.\n"
          "- يجب التواصل معنا خلال الفترة المحددة إن رغبت في إرجاع أو استبدال منتج.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "6. الخصوصية وحماية البيانات",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "- نحن ملتزمون بحماية خصوصيتك والحفاظ على بياناتك الشخصية.\n"
          "- لن نقوم بمشاركة بياناتك مع أي جهة خارجية دون موافقتك، إلا في الحالات التي يفرضها القانون.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "7. حقوق الملكية الفكرية",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "جميع محتويات التطبيق (شعار، تصميمات، نصوص، صور، منتجات…) هي ملك للمتجر ولا يُسمح بنسخها أو استخدامها دون إذن.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "8. تعديل الشروط",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "قد نقوم بتحديث هذه الشروط من وقت لآخر. استمرارك في استخدام التطبيق بعد أي تغيير يعني موافقتكالتلقائية على الشروط المحدثة.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 16),
        Text(
          "9. التواصل",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Text(
          "لأي استفسارات أو شكاوى، يمكنك التواصل معنا عبر قسم الدعم داخل التطبيق أو عبر معلومات الاتصال المتاحة.",
          style: TextStyle(fontSize: 15, height: 1.6),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
