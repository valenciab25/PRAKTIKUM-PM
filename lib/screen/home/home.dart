import 'package:flutter/material.dart';
import '/database/db_helper.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> transaksiList = [];

  num totalExpense = 0;
  num totalIncome = 0;

  num monthlyBudget = 4000000; // bebas nanti mau diubah

  @override
  void initState() {
    super.initState();
    _loadTransaksi();
  }

  Future<void> _loadTransaksi() async {
    final data = await DatabaseHelper.instance.getTransaksi();

    num exp = 0;
    num inc = 0;

    for (var item in data) {
      final amount = item['amount'];

      if (item['type'] == "expense") {
        exp += amount;
      } else if (item['type'] == "income") {
        inc += amount;
      }
    }

    // 🔥 SORT terbaru → lama
    data.sort(
      (a, b) => DateTime.parse(b['date']).compareTo(DateTime.parse(a['date'])),
    );

    setState(() {
      transaksiList = data;
      totalExpense = exp;
      totalIncome = inc;
    });
  }

  String formatRupiah(num amount) {
    final format = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return format.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===========================
            //     HEADER / TOP SECTION
            // ===========================
            SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF5338FF), Color(0xFF3C1DFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        const CircleAvatar(radius: 22, backgroundColor: Colors.white),

                        const SizedBox(width: 15),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi, Welcome Back',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                              Text(
                                'Good Morning, Ester!',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(Icons.notifications_none,
                            color: Colors.white, size: 28),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // --- Total Expense & Total Balance ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Total Expense', style: TextStyle(color: Colors.white70)),
                            const SizedBox(height: 5),
                            Text(
                              formatRupiah(totalExpense),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('Total Balance', style: TextStyle(color: Colors.white70)),
                            const SizedBox(height: 5),
                            Text(
                              formatRupiah(totalIncome - totalExpense),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 20),

                    // --- Progress Bar ---
                    Container(
                      width: double.infinity,
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white24,
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: (totalExpense / monthlyBudget).clamp(0, 1),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.greenAccent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Center(
                      child: Text(
                        "${((totalExpense / monthlyBudget) * 100).clamp(0, 100).toStringAsFixed(0)}% Of Your Monthly Budget Used",
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            if (transaksiList.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("Belum ada transaksi"),
                ),
              )
            else
              ..._buildTransaksiDariDB(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTransaksiDariDB() {
    List<Widget> widgets = [];

    String? lastDate;

    for (var item in transaksiList) {
      final date = item['date'];
      final category = item['category'];
      final amount = item['amount'];
      final type = item['type'];

      final parsed = DateTime.tryParse(date);
      final formattedDate = parsed != null
          ? DateFormat("MMM dd, yyyy").format(parsed)
          : date;

      // ---- FORMAT AMOUNT sesuai type ----
      String formattedAmount;

      if (type == "expense") {
        formattedAmount = "-${formatRupiah(amount)}";
      } else {
        formattedAmount = "+${formatRupiah(amount)}";
      }

      // ----- Group Date -----
      if (lastDate != formattedDate) {
        widgets.add(
          _buildTransactionDate(formattedDate),
        );
        lastDate = formattedDate;
      }

      widgets.add(
        _buildTransactionItem(
          Icons.attach_money,
          category,
          formattedAmount,
        ),
      );
    }

    return widgets;
  }

  Widget _buildTransactionDate(String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        date,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTransactionItem(IconData icon, String title, String amount) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 15),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: amount.startsWith('-') ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
