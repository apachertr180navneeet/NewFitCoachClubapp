import 'dart:io';

import 'package:fitcoachclub/ui/ProductListScreen.dart'; // Reusing the CartItem and Product classes
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

import '../apiModel/PurchaseProductDetailsResponseModel/PurchaseProductDetailsResponseModel.dart';
import '../network/ApiHelper.dart';

class Invoicescreen extends StatefulWidget {
   Invoicescreen({super.key,required this.productHistoryId});

   int productHistoryId = -1;
  @override
  State<Invoicescreen> createState() => _InvoicescreenState();
}

class _InvoicescreenState extends State<Invoicescreen> {
  // Dummy data based on the screenshot
  final List<CartItem> _items = [];
  String orderID = "";
   DateTime? date;
  @override
  void initState() {
    super.initState();
    getProductHistory();
  }

  Future<void> _downloadInvoice() async {
    final pdf = pw.Document();

    // 1. Build the PDF content
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          final subtotal = _items.fold(
              0.0, (sum, item) => sum + (item.product.price * item.quantity));
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Invoice/Order Summary',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 16),
              pw.Text(orderID,
                  style: pw.TextStyle(
                      fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 4),
              pw.Text('Date: ${date == null ? '' : DateFormat('MMM').format(date!)}/${date?.day ?? ''}/${date?.year ?? ''}'),
              pw.SizedBox(height: 24),
              pw.Text('Items:',
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.Divider(),
              for (var item in _items)
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 8.0),
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Expanded(
                        child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(item.product.name),
                              pw.Text('Qty: ${item.quantity}'),
                            ]),
                      ),
                      pw.Text(
                          'â‚¹${(item.product.price * item.quantity).toStringAsFixed(2)}'),
                    ],
                  ),
                ),
              pw.Divider(),
              pw.SizedBox(height: 24),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Text('Total: â‚¹${subtotal.toStringAsFixed(2)}',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold)),
                ],
              ),
            ],
          );
        },
      ),
    );

    // 2. Get temporary directory and save the file
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/invoice_ORD-$orderID.pdf');
    await file.writeAsBytes(await pdf.save());

    // 3. Open the file
    final result = await OpenFile.open(file.path);

    // 4. Optional: Show a message based on the result
    if (result.type != ResultType.done) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open file: ${result.message}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double subtotal =
        _items.fold(0, (total, current) => total + (current.product.price * current.quantity));

    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: Color(0xFFF2FFFD),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'Invoice',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invoice/Order Summary',
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Order #$orderID',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Date: ${date == null ? '' : DateFormat('MMM').format(date!)}/${date?.day ?? ''}/${date?.year ?? ''}',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildItemList(),
                  ],
                ),
              ),
            ),
            _buildBottomBar(subtotal),
          ],
        ),
      ),
    );
  }

  Widget _buildItemList() {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.grey.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                item.product.imageUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              item.product.name,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, fontSize: 16),
            ),
            subtitle: Text('Qty: ${item.quantity}'),
            trailing: Text(
              'â‚¹${(item.product.price * item.quantity).toStringAsFixed(2)}',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500, fontSize: 16),
            ),
          );
        },
        separatorBuilder: (context, index) =>
            const Divider(indent: 80, endIndent: 16),
      ),
    );
  }

  Widget _buildPriceSummary(double subtotal) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Subtotal:',
                style: GoogleFonts.poppins(
                    fontSize: 16, color: Colors.grey[600])),
            Text('\$${subtotal.toStringAsFixed(2)}',
                style: GoogleFonts.roboto(
                    fontSize: 16, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 8),
        // Tax and Shipping ignored as requested
      ],
    );
  }

  Widget _buildBottomBar(double total) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.1),
              blurRadius: 10,
              offset: Offset(0, -5)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total:',
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text(
                'â‚¹${total.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _downloadInvoice,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff2F9D8E),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Download Invoice',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> getProductHistory() async {
    Map<String, dynamic> body = {
      "id": widget.productHistoryId
    };
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/orders/details",
      body: body,
      fromJson: (json) => PurchaseProductDetailsResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          _items.clear();
          orderID = response.data?.data?.orderNumber ?? "";
          date = response.data?.data?.orderDate ?? DateTime.now();
          response.data?.data?.orderDetails?.forEach((item) {
            _items.add(
                CartItem(
                  product: Product(
                    productId: item.productId ?? 0,
                    imageUrl: 'https://fitcoachclub.com/storage/app/uploads/images/products/${item.image ?? ""}',
                    name: item.name ?? '',
                    description: '',
                    price: double.parse(item.price ?? "0.0"),
                  ),
                  quantity: item.quantity ?? 0,
                )
            );
          });
        });
      }
    }
  }
}
