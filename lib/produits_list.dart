import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  // Liste des produits
  List liste = [
    ["1 Produit", false],
    ["2 Produit", true],
    ["3 Produit", false],
    ["4 Produit", false],
    ["5 Produit", false]
  ];

  // Controller pour le TextField
  final nomController = TextEditingController();

  // Fonction pour gérer le changement de sélection
  void onChanged(bool? value, int index) {
    setState(() {
      liste[index][1] = value;
    });
  }

  // Fonction pour afficher le dialogue d'ajout
  void addProduit() {
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          nomController: nomController,
          onAdd: () {
            setState(() {
              liste.add([nomController.text, false]);
              nomController.clear();
            });
            Navigator.pop(context);
          },
          onCancel: () {
            nomController.clear();
            Navigator.pop(context);
          },
        );
      },
    );
  }

  // Fonction pour supprimer un produit
  void delProduit(int index) {
    setState(() {
      liste.removeAt(index);
    });
  }

  // Fonction pour supprimer les produits sélectionnés
  void deleteSelected() {
    setState(() {
      liste.removeWhere((element) => element[1] == true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produits"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: deleteSelected,
            tooltip: 'Supprimer la sélection',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index][0],
            selProduit: liste[index][1],
            onChanged: (value) => onChanged(value, index),
            delProduit: (context) => delProduit(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addProduit,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }
}