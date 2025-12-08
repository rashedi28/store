import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/widgets/build_app_bar.dart';

import '../../../../../core/cubits/theme_cubit/theme_cubit.dart';
import '../../../../../core/utils/app_text_styles.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});
  static const routeName = 'about_us_view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, title: 'من نحن', showTheme: false),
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
            child: const Text('''
مرحباً بك في متجرنا!

نحن متجر يهدف إلى توفير تجربة تسوّق سهلة، موثوقة، ومريحة لجميع عملائنا. نسعى لتقديم منتجات عالية الجودة من نفس الفئة مع الاهتمام بأدق التفاصيل لضمان رضاك في كل مرة تتسوّق فيها لدينا.

في متجرنا، نعمل على اختيار المنتجات بعناية، مع الحرص على مطابقة أعلى المعايير من حيث الجودة والسعر المناسب. نؤمن بأن العميل هو أساس نجاحنا، لذلك نحرص دائماً على تقديم خدمة مميزة ودعم متواصل لأي استفسار أو احتياج.

نسعى باستمرار إلى تطوير خدماتنا وتوسيع مجموعتنا من المنتجات لنلبي توقعاتك ونوفر لك كل ما تحتاجه في مكان واحد. هدفنا هو أن نجعل تجربتك معنا ممتعة وسلسة منذ لحظة دخولك للتطبيق وحتى استلام طلبك.

شكراً لثقتك بنا،
ونسعد دائماً بخدمتك.
                ''',
                textAlign: TextAlign.justify, style: TextStyles.semiBold16),
          ),
        ),
      ),
    );
  }
}
