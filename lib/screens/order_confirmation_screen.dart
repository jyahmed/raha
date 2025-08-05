import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';

class OrderConfirmationScreen extends StatefulWidget {
  const OrderConfirmationScreen({super.key});

  @override
  State<OrderConfirmationScreen> createState() => _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> {
  String selectedPaymentMethod = 'cash_on_delivery';
  String selectedDeliveryTime = 'now';
  String selectedDigitalWallet = ''; // إضافة متغير للمحفظة المختارة
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  double deliveryFee = 5.0;
  double serviceFee = 3.0;

  @override
  void initState() {
    super.initState();
    _addressController.text = 'اختر العنوان...';
  }

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _showDigitalWalletDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'اختر المحفظة الإلكترونية',
            style: GoogleFonts.cairo(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF153A6B),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildWalletOption('Apple Pay', 'apple_pay', Icons.phone_iphone),
              _buildWalletOption('Google Pay', 'google_pay', Icons.android),
              _buildWalletOption('Samsung Pay', 'samsung_pay', Icons.smartphone),
              _buildWalletOption('STC Pay', 'stc_pay', Icons.payment),
              _buildWalletOption('مدى', 'mada', Icons.credit_card),
              _buildWalletOption('فيزا', 'visa', Icons.credit_card),
              _buildWalletOption('ماستركارد', 'mastercard', Icons.credit_card),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'إلغاء',
                style: GoogleFonts.cairo(color: Colors.grey),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWalletOption(String title, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF153A6B)),
      title: Text(
        title,
        style: GoogleFonts.cairo(),
      ),
      onTap: () {
        setState(() {
          selectedDigitalWallet = value;
          selectedPaymentMethod = 'digital_wallet';
        });
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'تم اختيار $title',
              style: GoogleFonts.cairo(),
            ),
            backgroundColor: const Color(0xFF153A6B),
          ),
        );
      },
    );
  }

  String _getWalletDisplayName(String walletValue) {
    switch (walletValue) {
      case 'apple_pay':
        return 'Apple Pay';
      case 'google_pay':
        return 'Google Pay';
      case 'samsung_pay':
        return 'Samsung Pay';
      case 'stc_pay':
        return 'STC Pay';
      case 'mada':
        return 'مدى';
      case 'visa':
        return 'فيزا';
      case 'mastercard':
        return 'ماستركارد';
      default:
        return 'غير محدد';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'تأكيد الطلب',
          style: GoogleFonts.cairo(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF153A6B),
          ),
        ),
        backgroundColor: const Color(0xFF7EE6F3),
        foregroundColor: const Color(0xFF153A6B),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF153A6B)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Color(0xFF153A6B)),
            onPressed: () {
              // إضافة وظيفة حذف السلة
            },
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.isEmpty) {
            return const Center(
              child: Text('السلة فارغة'),
            );
          }

          final subtotal = cart.totalAmount;
          final total = subtotal + deliveryFee + serviceFee;

          return SingleChildScrollView(
            child: Column(
              children: [
                // قسم العنوان
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFF153A6B),
                        child: Icon(Icons.location_on, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'اختر العنوان...',
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'لا يوجد عنوان محدد',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // إضافة وظيفة اختيار العنوان
                        },
                        child: Text(
                          'إضافة',
                          style: GoogleFonts.cairo(
                            color: const Color(0xFF7EE6F3),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // قسم ملاحظات الطلب
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFF153A6B),
                        child: Icon(Icons.note_add, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ملاحظات الطلب',
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'لا يوجد ملاحظة',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // إضافة وظيفة إضافة ملاحظات
                        },
                        child: Text(
                          'إضافة',
                          style: GoogleFonts.cairo(
                            color: const Color(0xFF7EE6F3),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // قسم تحديد وقت الطلب
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFF153A6B),
                            child: Icon(Icons.access_time, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'تحديد وقت الطلب',
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: selectedDeliveryTime == 'now' 
                                    ? const Color(0xFF153A6B) 
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedDeliveryTime = 'now';
                                  });
                                },
                                child: Text(
                                  'الآن',
                                  style: GoogleFonts.cairo(
                                    color: selectedDeliveryTime == 'now' 
                                        ? Colors.white 
                                        : Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: selectedDeliveryTime == 'later' 
                                    ? const Color(0xFF153A6B) 
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedDeliveryTime = 'later';
                                  });
                                },
                                child: Text(
                                  'في وقت لاحق',
                                  style: GoogleFonts.cairo(
                                    color: selectedDeliveryTime == 'later' 
                                        ? Colors.white 
                                        : Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (selectedDeliveryTime == 'later')
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(
                            'وقت تنفيذ الطلب',
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // قسم طرق الدفع
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFF153A6B),
                            child: Icon(Icons.payment, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'الدفع (الدفع عند الاستلام)',
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // الدفع عند الاستلام
                      RadioListTile<String>(
                        title: Text(
                          'الدفع عند الاستلام',
                          style: GoogleFonts.cairo(),
                        ),
                        value: 'cash_on_delivery',
                        groupValue: selectedPaymentMethod,
                        onChanged: (value) {
                          setState(() {
                            selectedPaymentMethod = value!;
                          });
                        },
                        activeColor: const Color(0xFF153A6B),
                      ),
                      
                      // المحفظة الإلكترونية
                      ListTile(
                        leading: Radio<String>(
                          value: 'digital_wallet',
                          groupValue: selectedPaymentMethod,
                          onChanged: (value) {
                            _showDigitalWalletDialog();
                          },
                          activeColor: const Color(0xFF153A6B),
                        ),
                        title: Text(
                          selectedDigitalWallet.isEmpty 
                              ? 'الدفع باستخدام المحفظة الإلكترونية'
                              : 'المحفظة المختارة: ${_getWalletDisplayName(selectedDigitalWallet)}',
                          style: GoogleFonts.cairo(),
                        ),
                        onTap: () {
                          _showDigitalWalletDialog();
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // قسم الإجمالي والتوصيل
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${subtotal.toStringAsFixed(0)} ر.س',
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'الإجمالي',
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${deliveryFee.toStringAsFixed(0)} ر.س',
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            'التوصيل',
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${serviceFee.toStringAsFixed(0)} ر.س',
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            'رسوم الخدمة',
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${total.toStringAsFixed(0)} ر.س',
                            style: GoogleFonts.cairo(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFE53E3E),
                            ),
                          ),
                          Text(
                            'الإجمالي الكلي',
                            style: GoogleFonts.cairo(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // قائمة المنتجات
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF8F9FA),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'الإجمالي',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'الكمية',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'السعر',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'المنتج',
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ...cart.items.map((item) => _buildOrderItem(item)),
                    ],
                  ),
                ),

                const SizedBox(height: 100), // مساحة للزر السفلي
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF7EE6F3), // تغيير لون الخلفية ليتماشى مع التصميم
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // العودة إلى صفحة السلة للتعديل
                Navigator.pushNamed(context, '/cart');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF153A6B), // تغيير اللون ليتماشى مع التصميم
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'تعديل السلة',
                style: GoogleFonts.cairo(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderItem(CartItem item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFF0F0F0), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${item.totalPrice.toStringAsFixed(0)} ر.س',
            style: GoogleFonts.cairo(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            item.quantity.toString(),
            style: GoogleFonts.cairo(
              fontSize: 14,
            ),
          ),
          Text(
            '${item.product.finalPrice.toStringAsFixed(0)} ر.س',
            style: GoogleFonts.cairo(
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Text(
              item.product.name,
              style: GoogleFonts.cairo(
                fontSize: 14,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmOrder(BuildContext context) {
    // هنا يمكن إضافة منطق تأكيد الطلب
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'تأكيد الطلب',
          style: GoogleFonts.cairo(),
        ),
        content: Text(
          'هل أنت متأكد من تأكيد هذا الطلب؟',
          style: GoogleFonts.cairo(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: GoogleFonts.cairo(),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // إضافة منطق تأكيد الطلب هنا
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'تم تأكيد الطلب بنجاح!',
                    style: GoogleFonts.cairo(),
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text(
              'تأكيد',
              style: GoogleFonts.cairo(),
            ),
          ),
        ],
      ),
    );
  }
}

