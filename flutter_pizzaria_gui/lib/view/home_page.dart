import 'dart:io';
import 'package:flutter/material.dart';
import '../helpers/pizzaria_helper.dart';
import '../model/pizzaria.dart';
import 'pizzaria_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PizzariaHelper helper = PizzariaHelper();
  List<Pizzaria> pizzarias = [];

  @override
  void initState() {
    super.initState();
    _loadPizzarias();
  }

  void _loadPizzarias() {
    helper.getAllPizzarias().then((list) {
      setState(() {
        pizzarias = list;
      });
    }).catchError((e) {
      print("Erro ao carregar: $e");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pizzarias Premiadas"),
        backgroundColor: const Color(0xFFCD212A), 
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
            },
          )
        ],
      ),
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showPizzariaPage();
        },
        child: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF008C45), 
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10.0),
        itemCount: pizzarias.length,
        itemBuilder: (context, index) {
          return _pizzariaCard(context, index);
        },
      ),
    );
  }

  Widget _pizzariaCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        _showOptions(context, index);
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: <Widget>[
              
              Container(
                width: 70.0,
                height: 70.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200], 
                  border: Border.all(color: const Color(0xFF008C45), width: 2), 
                  image: DecorationImage(
                    image: pizzarias[index].img != null && File(pizzarias[index].img!).existsSync()
                        ? FileImage(File(pizzarias[index].img!)) 
                        : const AssetImage("assets/images/logo.png") as ImageProvider, 
                    fit: BoxFit.cover,
                  ),
                ),
                child: (pizzarias[index].img == null || pizzarias[index].img!.isEmpty) 
                   ? const Icon(Icons.local_pizza, color: Color(0xFFCD212A)) 
                   : null,
              ),

              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      pizzarias[index].name,
                      style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Color(0xFFCD212A)),
                    ),
                    Text(
                      "Nota: ${pizzarias[index].rating.toStringAsFixed(1)} • ${pizzarias[index].priceRange}",
                      style: const TextStyle(fontSize: 14.0),
                    ),
                    Text(
                      pizzarias[index].phone,
                      style: const TextStyle(fontSize: 14.0),
                    ),
                     Text(
                      pizzarias[index].hasDelivery ? "Entrega Grátis" : "Retirada",
                      style: TextStyle(
                        fontSize: 12.0, 
                        fontWeight: FontWeight.bold,
                        color: pizzarias[index].hasDelivery ? const Color(0xFF008C45) : Colors.grey
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showOptions(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return BottomSheet(
          onClosing: () {},
          builder: (context) {
            return Container(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TextButton(
                    child: const Text("Editar", style: TextStyle(color: Color(0xFF008C45), fontSize: 20.0)),
                    onPressed: () {
                      Navigator.pop(context); 
                      _showPizzariaPage(pizzaria: pizzarias[index]);
                    },
                  ),
                  TextButton(
                    child: const Text("Excluir", style: TextStyle(color: Color(0xFFCD212A), fontSize: 20.0)),
                    onPressed: () {
                      Navigator.pop(context); 
                      _confirmDelete(index); 
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Excluir Pizzaria?"),
          content: Text("Tem certeza que deseja excluir a pizzaria \"${pizzarias[index].name}\"?"),
          actions: [
            TextButton(
              child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
              onPressed: () {
                Navigator.pop(context); 
              },
            ),
            TextButton(
              child: const Text("Sim, Excluir", style: TextStyle(color: Color(0xFFCD212A), fontWeight: FontWeight.bold)),
              onPressed: () {
                
                helper.deletePizzaria(pizzarias[index].id!);
                
                setState(() {
                  pizzarias.removeAt(index);
                });
                
                Navigator.pop(context); 
              },
            ),
          ],
        );
      },
    );
  }

  void _showPizzariaPage({Pizzaria? pizzaria}) async {
    final recPizzaria = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PizzariaPage(pizzaria: pizzaria),
      ),
    );

    if (recPizzaria != null) {
      if (pizzaria != null) {
        await helper.updatePizzaria(recPizzaria);
      } else {
        await helper.savePizzaria(recPizzaria);
      }
      _loadPizzarias();
    }
  }
}