import 'package:flutter/material.dart';

void main() {
  runApp(EcoScannerApp());
}

class EcoScannerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoScanner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: ProductListScreen(),
    );
  }
}


class ProductListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> demoProducts = [
    {
      "productName": "Eco-Friendly Cereal Box",
      "ecoScore": 0.82,
      "packagingType": "Cardboard",
      "recyclability": "Fully Recyclable",
      "ecoLabels": ["Organic", "Fair Trade", "EcoCert"],
    },
    {
      "productName": "Plastic Water Bottle",
      "ecoScore": 0.35,
      "packagingType": "PET Plastic",
      "recyclability": "Partially Recyclable",
      "ecoLabels": ["Recyclable"],
    },
    {
      "productName": "Vegetable Oil Pouch",
      "ecoScore": 0.58,
      "packagingType": "Plastic Pouch",
      "recyclability": "Low Recyclability",
      "ecoLabels": ["Eco-Friendly"],
    },
    {
      "productName": "Reusable Cloth Bag",
      "ecoScore": 0.92,
      "packagingType": "Cotton Fabric",
      "recyclability": "Highly Reusable",
      "ecoLabels": ["Organic Cotton", "Sustainable", "Reusable"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      appBar: AppBar(
        title: const Text("EcoScanner Products"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: demoProducts.length,
        itemBuilder: (context, index) {
          final product = demoProducts[index];
          final ecoScore = product["ecoScore"] as double;
          final label = getEcoScoreLabel(ecoScore);
          final color = getEcoColor(label);

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: color,
                child: Text(
                  label[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(product["productName"]),
              subtitle: Text("Eco-Score: ${label.toUpperCase()}"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SustainabilityDetailsScreen(
                      productName: product["productName"],
                      ecoScore: ecoScore,
                      packagingType: product["packagingType"],
                      recyclability: product["recyclability"],
                      ecoLabels: List<String>.from(product["ecoLabels"] ?? []),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  
  String getEcoScoreLabel(double score) {
    if (score >= 0.75) return "Green";
    if (score >= 0.4) return "Moderate";
    return "Red";
  }

  Color getEcoColor(String label) {
    switch (label) {
      case "Green":
        return Colors.green;
      case "Moderate":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }
}


class SustainabilityDetailsScreen extends StatelessWidget {
  final String productName;
  final double ecoScore;
  final String packagingType;
  final String recyclability;
  final List<String> ecoLabels;

  const SustainabilityDetailsScreen({
    super.key,
    required this.productName,
    required this.ecoScore,
    required this.packagingType,
    required this.recyclability,
    required this.ecoLabels,
  });

  String getEcoScoreLabel(double score) {
    if (score >= 0.75) return "Green";
    if (score >= 0.4) return "Moderate";
    return "Red";
  }

  String getEcoScoreReason(double score) {
    if (score >= 0.75) return "This product has low environmental impact.";
    if (score >= 0.4) return "This product has moderate environmental impact.";
    return "This product has high environmental impact.";
  }

  String getRecommendation(double score) {
    if (score >= 0.75) return "Good choice! Keep buying sustainable options.";
    if (score >= 0.4) return "Can be improved! Look for recyclable packaging.";
    return "Consider greener alternatives with eco-labels.";
  }

  Color getEcoColor(String label) {
    switch (label) {
      case "Green":
        return Colors.green;
      case "Moderate":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = getEcoScoreLabel(ecoScore);
    final reason = getEcoScoreReason(ecoScore);
    final recommendation = getRecommendation(ecoScore);
    final color = getEcoColor(label);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sustainability Details"),
        backgroundColor: color,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: color,
                        child: Text(
                          label[0],
                          style: const TextStyle(
                            fontSize: 22,
                            color: Color.fromARGB(255, 10, 68, 25),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          reason,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  const Divider(),

                  const Text(
                    "Packaging & Recyclability",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(221, 252, 248, 248),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Packaging Type: $packagingType",
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Recyclability: $recyclability",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 15),

                  if (ecoLabels.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: ecoLabels
                          .map(
                            (label) => Chip(
                              label: Text(label),
                              backgroundColor: const Color.fromARGB(
                                255,
                                164,
                                169,
                                164,
                              ),
                              side: BorderSide(color: Colors.green.shade300),
                            ),
                          )
                          .toList(),
                    ),

                  const SizedBox(height: 25),
                  const Divider(),

                  const Text(
                    "Recommendation",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(221, 239, 236, 236),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    recommendation,
                    style: TextStyle(
                      fontSize: 16,
                      color: color.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
