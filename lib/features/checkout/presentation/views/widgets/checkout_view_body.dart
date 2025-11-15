import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import '../../../../../core/utils/app_keys.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/error_bar.dart';
import '../../../../../constants.dart';
import '../../../domain/entites/order_entity.dart';
import '../../../domain/entites/paypal_payment_entity/paypal_payment_entity.dart';
import '../../manger/add_order_cubit/add_order_cubit.dart';
import 'checkout_steps.dart';
import 'checkout_steps_page_view.dart';

class CheckoutViewBody extends StatefulWidget {
  const CheckoutViewBody({super.key});

  @override
  State<CheckoutViewBody> createState() => _CheckoutViewBodyState();
}

class _CheckoutViewBodyState extends State<CheckoutViewBody> {
  int currentPageIndex = 0;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late PageController pageController;
  ValueNotifier<AutovalidateMode> valueNotifier =
      ValueNotifier(AutovalidateMode.disabled);

  @override
  void initState() {
    pageController = PageController();
    pageController.addListener(() {
      setState(() {
        currentPageIndex = pageController.page!.toInt();
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    valueNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
      child: Column(
        children: [
          SizedBox(height: 20),
          CheckoutSteps(
            onTap: (index) {
              if (index == 0) {
                pageController.animateToPage(index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn);
              } else if (index == 1) {
                _handleAddressValidation(index);
              } else {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  _handleShippingSectionValidation(context, index);
                } else {
                  valueNotifier.value = AutovalidateMode.always;
                }
              }
            },
            pageController: pageController,
            currentPageIndex: currentPageIndex,
          ),
          Expanded(
            child: CheckoutStepsPageView(
              valueListenable: valueNotifier,
              pageController: pageController,
              formKey: _formKey,
            ),
          ),
          CustomButton(
            onPressed: () {
              if (currentPageIndex == 0) {
                _handleAddressValidation(currentPageIndex + 1);
              } else if (currentPageIndex == 1) {
                _handleShippingSectionValidation(context, currentPageIndex + 1);
              } else {
                if (context.read<OrderEntity>().payWithCash == true) {
                  context
                      .read<AddOrderCubit>()
                      .addOrder(order: context.read<OrderEntity>());
                } else {
                  _processPayment(context);
                }
              }
            },
            text: getNextButtonText(currentPageIndex),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _handleShippingSectionValidation(BuildContext context, int index) {
    if (context.read<OrderEntity>().payWithCash != null) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300), curve: Curves.bounceIn);
    } else {
      errorBar(context, 'يرجي تحديد طريقه الدفع');
    }
  }

  String getNextButtonText(int currentPageIndex) {
    switch (currentPageIndex) {
      case 0:
        return 'التالي';
      case 1:
        return 'التالي';
      case 2:
        if (context.read<OrderEntity>().payWithCash == true) {
          return 'إكمال الطلب';
        } else {
          return 'الدفع عبر PayPal';
        }
      default:
        return 'التالي';
    }
  }

  void _handleAddressValidation(int index) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300), curve: Curves.bounceIn);
    } else {
      valueNotifier.value = AutovalidateMode.always;
    }
  }

  void _processPayment(BuildContext context) {
    var orderEntity = context.read<OrderEntity>();
    PaypalPaymentEntity paypalPaymentEntity =
        PaypalPaymentEntity.fromEntity(orderEntity);
    var addOrderCubit = context.read<AddOrderCubit>();

    Navigator.of(context).push(MaterialPageRoute(
      builder: (BuildContext context) => PaypalCheckoutView(
        sandboxMode: true,
        clientId: paypalClientId,
        secretKey: paypalSecretKey,
        transactions: [
          paypalPaymentEntity.toJson(),
        ],
        note: "Contact us for any questions on your order.",
        onSuccess: (Map params) async {
          Navigator.pop(context);
          addOrderCubit.addOrder(order: orderEntity);
        },
        onError: (error) {
          Navigator.pop(context);
          Navigator.pop(context);
          log(error.toString());
          errorBar(context, 'حدث خطأ في عملية الدفع');
        },
        onCancel: () {
          log('cancelled:');
        },
      ),
    ));
  }
}
