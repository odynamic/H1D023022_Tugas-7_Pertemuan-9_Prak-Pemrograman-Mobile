import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'sidemenu.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String storedUsername = 'Pengguna Budget Tracker';
  String budgetLimitString = 'Rp 0';
  String expenseTotalString = 'Rp 0';
  String incomeTotalString = 'Rp 0';
  String remainingBudget = 'Rp 0';
  bool hasBudgetSet = false;
  
  @override
  void initState() {
    super.initState();
    _loadFinanceData();
  }

  void _loadFinanceData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString('username');
    String? savedBudget = prefs.getString('monthlyBudgetLimit');
    String? savedExpense = prefs.getString('totalMonthlyExpense');
    String? savedIncome = prefs.getString('totalMonthlyIncome');
    
    if (mounted) {
      setState(() {
        storedUsername = username ?? 'Pengguna Budget Tracker';
        
        budgetLimitString = savedBudget ?? 'Rp 0';
        expenseTotalString = savedExpense ?? 'Rp 0';
        incomeTotalString = savedIncome ?? 'Rp 0';

        final limit = double.tryParse(budgetLimitString.replaceAll('Rp', '').replaceAll('.', '').trim()) ?? 0.0;
        final expense = double.tryParse(expenseTotalString.replaceAll('Rp', '').replaceAll('.', '').trim()) ?? 0.0;

        if (limit > 0) {
          hasBudgetSet = true;

          final calculatedRemaining = limit - expense;
          
          if (calculatedRemaining <= 0) {
            remainingBudget = 'Rp 0';
          } else {
            remainingBudget = 'Rp ${calculatedRemaining.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
          }
        } else {
           hasBudgetSet = false;
           budgetLimitString = 'Rp 0';
           remainingBudget = 'Rp 0';
        }
      });
    }
  }

  Widget _buildFinanceCard(BuildContext context, String title, String amount, IconData icon, Color color) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible( 
                  child: Text(
                    title,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]), 
                    overflow: TextOverflow.ellipsis, 
                  ),
                ),
                Icon(icon, size: 24, color: color.withOpacity(0.8)),
              ],
            ),
            
            Text( 
              amount,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87), 
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetPrompt() {
    return Card(
      color: Theme.of(context).primaryColor.withOpacity(0.1),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.orange),
            const SizedBox(height: 10),
            Text(
              'Perhatian: Batas Anggaran Belum Diatur!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
            ),
            const SizedBox(height: 5),
            const Text(
              'Silakan atur batas pengeluaran bulanan Anda untuk mengaktifkan fitur budget tracking.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text('ATUR ANGGARAN SEKARANG'),
              onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Dashboard'),
      ),
      drawer: const Sidemenu(), 
      body: RefreshIndicator(
        onRefresh: () async {
          _loadFinanceData();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ringkasan Keuangan, ${storedUsername.toUpperCase()}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              Text(
                'Pantau dan kelola anggaran Anda bulan ini.',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 25),

              if (!hasBudgetSet) _buildBudgetPrompt() else Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: Theme.of(context).primaryColor,
                    elevation: 8,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SISA ANGGARAN BULAN INI',
                            style: TextStyle(fontSize: 14, color: Colors.white70),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            remainingBudget,
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          const Divider(color: Colors.white38, height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Batas Anggaran', style: TextStyle(color: Colors.white54)),
                                  Text(budgetLimitString, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Total Pengeluaran', style: TextStyle(color: Colors.white54)),
                                  Text(expenseTotalString, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    'Ringkasan Finansial',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Theme.of(context).primaryColor),
                  ),
                  const SizedBox(height: 10),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 1.8,
                    children: [
                      _buildFinanceCard(context, 'Total Pemasukan', incomeTotalString, Icons.attach_money, Colors.green),
                      _buildFinanceCard(context, 'Total Pengeluaran', expenseTotalString, Icons.money_off, Colors.red),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                ],
              ),
              
              const SizedBox(height: 30),
              
              Center(
                child: Text(
                  'Tarik ke bawah untuk menyegarkan data. Data Pemasukan, Anggaran, dan Pengeluaran dimuat dari Local Storage.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}