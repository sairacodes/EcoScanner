
import 'package:flutter/material.dart';
import 'sustainability_details_screen.dart';

class MockScannerScreen extends StatefulWidget {
  const MockScannerScreen({super.key});

  @override
  State<MockScannerScreen> createState() => _MockScannerScreenState();
}

class _MockScannerScreenState extends State<MockScannerScreen> {
  final TextEditingController _controller = TextEditingController();

  
  final Map<String, Map<String, dynamic>> mockDatabase = {
    '1111111111111': {
      "productName": "Eco-Friendly Cereal Box",
      "ecoScore": 0.82,
      "packagingType": "Cardboard",
      "recyclability": "Fully Recyclable",
      "ecoLabels": ["Organic", "Fair Trade", "EcoCert"],
    },
    '2222222222222': {
      "productName": "Plastic Water Bottle",
      "ecoScore": 0.35,
      "packagingType": "PET Plastic",
      "recyclability": "Partially Recyclable",
      "ecoLabels": ["Recyclable"],
    },
    '3333333333333': {
      "productName": "Vegetable Oil Pouch",
      "ecoScore": 0.58,
      "packagingType": "Plastic Pouch",
      "recyclability": "Low Recyclability",
      "ecoLabels": ["Eco-Friendly"],
    },
    '4444444444444': {
      "productName": "Reusable Cloth Bag",
      "ecoScore": 0.92,
      "packagingType": "Cotton Fabric",
      "recyclability": "Highly Reusable",
      "ecoLabels": ["Organic Cotton", "Sustainable", "Reusable"],
    },
  };

  void lookupProduct(String code) {
    final data = mockDatabase[code];
    if (data != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SustainabilityDetailsScreen(
            productName: data["productName"],
            ecoScore: data["ecoScore"],
            packagingType: data["packagingType"],
            recyclability: data["recyclability"],
            ecoLabels: List<String>.from(data["ecoLabels"]),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product not found in database')),
      );
    }
  }

  void reset() {
    setState(() => _controller.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoScanner (Mock Scanner)'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Enter Barcode to Simulate Scan:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter or paste barcode here',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () => lookupProduct(_controller.text.trim()),
              icon: const Icon(Icons.search),
              label: const Text('Search'),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
