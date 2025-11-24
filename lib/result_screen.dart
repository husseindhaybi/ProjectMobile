import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final double billAmount;
  final double tipAmount;
  final double totalAmount;
  final double amountPerPerson;
  final int peopleCount;
  final int tipPercentage;

  const ResultScreen({
    Key? key,
    required this.billAmount,
    required this.tipAmount,
    required this.totalAmount,
    required this.amountPerPerson,
    required this.peopleCount,
    required this.tipPercentage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Split Results',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF3498DB),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // Amount Per Person Card (Highlighted)
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF3498DB),
                    Color(0xFF2980B9),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3498DB).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Amount Per Person',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '\$${amountPerPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Bill Details Section
            const Text(
              'Bill Breakdown',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),

            const SizedBox(height: 15),

            // Original Bill Card
            _buildDetailCard(
              icon: Icons.receipt_long,
              title: 'Original Bill',
              value: '\$${billAmount.toStringAsFixed(2)}',
              iconColor: const Color(0xFF3498DB),
            ),

            // Tip Amount Card
            _buildDetailCard(
              icon: Icons.volunteer_activism,
              title: 'Tip ($tipPercentage%)',
              value: '\$${tipAmount.toStringAsFixed(2)}',
              iconColor: const Color(0xFF27AE60),
            ),

            // Total Amount Card
            _buildDetailCard(
              icon: Icons.calculate,
              title: 'Total Amount',
              value: '\$${totalAmount.toStringAsFixed(2)}',
              iconColor: const Color(0xFFE74C3C),
              isTotal: true,
            ),

            // Number of People Card
            _buildDetailCard(
              icon: Icons.groups,
              title: 'Split Between',
              value: '$peopleCount ${peopleCount == 1 ? 'Person' : 'People'}',
              iconColor: const Color(0xFF9B59B6),
            ),

            const SizedBox(height: 30),

            // Recalculate Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Recalculate'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3498DB),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    bool isTotal = false,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: isTotal
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: iconColor.withOpacity(0.3),
                  width: 2,
                ),
              )
            : null,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF7F8C8D),
                  ),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: isTotal ? 20 : 18,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
                  color: isTotal ? iconColor : const Color(0xFF2C3E50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
