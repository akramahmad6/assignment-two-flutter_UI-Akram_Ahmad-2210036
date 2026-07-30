import 'package:flutter/material.dart';
import '../widgets/top_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      _Transaction("Netflix Subscription", "Entertainment • Today", "-\$19.99",
          Icons.movie_creation_outlined, false),
      _Transaction("Coffee Shop", "Food & Drink • Today", "-\$4.50",
          Icons.coffee_outlined, false),
      _Transaction("Salary Deposit", "Income • Yesterday", "+\$3500.00",
          Icons.attach_money, true),
      _Transaction("Grocery Store", "Shopping • Yesterday", "-\$55.80",
          Icons.shopping_cart_outlined, false),
      _Transaction("Amazon Purchase", "Shopping • 2 days ago", "-\$120.45",
          Icons.shopping_bag_outlined, false),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopBar(studentName: "AKRAM AHMAD"),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF5B57F2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Balance",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Icon(Icons.account_balance_wallet_outlined,
                            color: Colors.white70),
                      ],
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "\$8,945",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ".32",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Savings: \$5,500",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Row(
                          children: [
                            Text(
                              "Last 30 days: +\$300",
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 13),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.arrow_forward,
                                color: Colors.white70, size: 16),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _ActionButton(
                    icon: Icons.sync_alt,
                    label: "Transfer",
                    onTap: () => _showSnack(context, "Transfer tapped"),
                  ),
                  _ActionButton(
                    icon: Icons.receipt_long_outlined,
                    label: "Pay Bills",
                    onTap: () => _showSnack(context, "Pay Bills tapped"),
                  ),
                  _ActionButton(
                    icon: Icons.trending_up,
                    label: "Invest",
                    onTap: () => _showSnack(context, "Invest tapped"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Recent Transactions",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () =>
                        _showSnack(context, "Viewing all transactions"),
                    child: const Text(
                      "View All",
                      style: TextStyle(
                          color: Color(0xFF5B57F2),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ...transactions.map((t) => _TransactionTile(t)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 1)),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFEDECFE),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF5B57F2)),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}

class _Transaction {
  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final bool isIncome;

  _Transaction(
      this.title, this.subtitle, this.amount, this.icon, this.isIncome);
}

class _TransactionTile extends StatelessWidget {
  final _Transaction transaction;

  const _TransactionTile(this.transaction);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(transaction.icon, color: Colors.black54, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  transaction.subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            transaction.amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: transaction.isIncome ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
