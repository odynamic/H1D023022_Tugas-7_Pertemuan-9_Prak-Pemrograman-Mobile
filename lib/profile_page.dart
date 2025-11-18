import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'sidemenu.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String storedUsername = 'Loading...';
  String budgetLimit = 'Rp 0';
  String expenseTotal = 'Rp 0';
  String incomeTotal = 'Rp 0';
  
  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _expenseController = TextEditingController();
  final TextEditingController _incomeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  void _loadProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString('username');
    String? savedBudget = prefs.getString('monthlyBudgetLimit');
    String? savedExpense = prefs.getString('totalMonthlyExpense');
    String? savedIncome = prefs.getString('totalMonthlyIncome');

    if (mounted) {
      setState(() {
        storedUsername = username ?? 'Budget User';
        budgetLimit = savedBudget ?? 'Rp 0';
        expenseTotal = savedExpense ?? 'Rp 0';
        incomeTotal = savedIncome ?? 'Rp 0';
      });
    }
  }

  Future<void> _showSetAmountDialog({
    required String title,
    required TextEditingController controller,
    required String preferenceKey,
    required String label,
  }) async {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: label,
            prefixText: 'Rp ',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Batal'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ElevatedButton(
            onPressed: () async {
              final rawInput = controller.text.trim();
              final amount = double.tryParse(rawInput) ?? 0.0;

              if (amount >= 0) {
                final formattedAmount = 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
                
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setString(preferenceKey, formattedAmount);
                
                if (mounted) {
                  setState(() {
                    if (preferenceKey == 'monthlyBudgetLimit') {
                      budgetLimit = formattedAmount;
                    } else if (preferenceKey == 'totalMonthlyExpense') {
                      expenseTotal = formattedAmount;
                    } else if (preferenceKey == 'totalMonthlyIncome') {
                      incomeTotal = formattedAmount;
                    }
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$title berhasil diatur ke $formattedAmount.')),
                  );
                }
              }

              controller.clear();
              Navigator.of(context).pop();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileInfo(String label, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(value, style: const TextStyle(fontSize: 15)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil & Anggaran'),
      ),
      drawer: const Sidemenu(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.8),
              child: Text(
                storedUsername[0].toUpperCase(),
                style: const TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              storedUsername,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Status Akun: Aktif Penuh',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const Divider(height: 40),
            
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, top: 8.0),
                      child: Text('Pengaturan Keuangan Bulanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                    ),
                    
                    _buildProfileInfo('Total Pemasukan Bulan Ini', incomeTotal, Icons.monetization_on),
                    ListTile(
                      leading: const Icon(Icons.call_made, color: Colors.green),
                      title: const Text('Input Total Pemasukan'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => _showSetAmountDialog(
                        title: 'Input Total Pemasukan Bulan Ini',
                        controller: _incomeController,
                        preferenceKey: 'totalMonthlyIncome',
                        label: 'Jumlah Pemasukan (contoh: 5000000)',
                      ),
                    ),
                    const Divider(indent: 16, endIndent: 16),
                    
                    _buildProfileInfo('Batas Anggaran Bulanan', budgetLimit, Icons.credit_card_off),
                    ListTile(
                      leading: const Icon(Icons.edit, color: Colors.blue),
                      title: const Text('Ubah Batas Anggaran'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => _showSetAmountDialog(
                        title: 'Atur Batas Anggaran Bulanan',
                        controller: _budgetController,
                        preferenceKey: 'monthlyBudgetLimit',
                        label: 'Jumlah Anggaran (contoh: 4000000)',
                      ),
                    ),
                    const Divider(indent: 16, endIndent: 16),
                    
                    _buildProfileInfo('Total Pengeluaran Bulan Ini', expenseTotal, Icons.money_off),
                    ListTile(
                      leading: const Icon(Icons.add_shopping_cart, color: Colors.red),
                      title: const Text('Input Total Pengeluaran'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => _showSetAmountDialog(
                        title: 'Input Total Pengeluaran Bulan Ini',
                        controller: _expenseController,
                        preferenceKey: 'totalMonthlyExpense',
                        label: 'Jumlah Pengeluaran (contoh: 1250000)',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    _buildProfileInfo('ID Pengguna', 'H1D023022_ID', Icons.fingerprint),
                    _buildProfileInfo('Username Tersimpan', storedUsername, Icons.person),
                    _buildProfileInfo('Mata Uang Default', 'IDR (Rupiah)', Icons.attach_money),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
            Text(
              'Data Keuangan dipertahankan menggunakan Local Storage (Shared Preferences).',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}