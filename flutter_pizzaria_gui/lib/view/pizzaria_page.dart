import 'dart:io'; 
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart'; 
import '../model/pizzaria.dart';

class PizzariaPage extends StatefulWidget {
  final Pizzaria? pizzaria;
  const PizzariaPage({Key? key, this.pizzaria}) : super(key: key);

  @override
  _PizzariaPageState createState() => _PizzariaPageState();
}

class _PizzariaPageState extends State<PizzariaPage> {

  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _openTimeController = TextEditingController();
  final _closeTimeController = TextEditingController();
  
  final _formKey = GlobalKey<FormState>();

  final phoneMaskFormatter = MaskTextInputFormatter(
    mask: '(##) #####-####', 
    filter: { "#": RegExp(r'[0-9]') },
    type: MaskAutoCompletionType.lazy
  );

  late Pizzaria _editedPizzaria;
  bool _userEdited = false;
  
  final List<String> _ovenTypes = ['Lenha', 'Elétrico', 'Gás'];
  final List<String> _priceRanges = ['Econômico', 'Padrão', 'Premium'];

  @override
  void initState() {
    super.initState();
    if (widget.pizzaria == null) {
      _editedPizzaria = Pizzaria(
        name: "", address: "", phone: "", openTime: "", closeTime: "",
        hasDelivery: false, rating: 0.0, ovenType: 'Lenha', priceRange: 'Padrão', img: null
      );
    } else {
      _editedPizzaria = Pizzaria(
        id: widget.pizzaria!.id,
        name: widget.pizzaria!.name,
        address: widget.pizzaria!.address,
        phone: widget.pizzaria!.phone,
        openTime: widget.pizzaria!.openTime,
        closeTime: widget.pizzaria!.closeTime,
        hasDelivery: widget.pizzaria!.hasDelivery,
        rating: widget.pizzaria!.rating,
        ovenType: widget.pizzaria!.ovenType,
        priceRange: widget.pizzaria!.priceRange,
        img: widget.pizzaria!.img,
      );
      _nameController.text = _editedPizzaria.name;
      _addressController.text = _editedPizzaria.address;
      _phoneController.text = _editedPizzaria.phone;
      _openTimeController.text = _editedPizzaria.openTime;
      _closeTimeController.text = _editedPizzaria.closeTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _requestPop,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFCD212A),
          title: Text(_editedPizzaria.name.isEmpty ? "Nova Pizzaria" : _editedPizzaria.name),
          centerTitle: true,
        ),
        
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15.0),
          child: Form(
            key: _formKey, 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                
                Center(
                  child: GestureDetector(
                    onTap: _showImagePickerOptions, 
                    child: Container(
                      width: 140.0,
                      height: 140.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF008C45), width: 3),
                        image: DecorationImage(
                          image: _editedPizzaria.img != null
                              ? FileImage(File(_editedPizzaria.img!))
                              : const AssetImage("assets/images/logo.png") as ImageProvider, 
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                           if (_editedPizzaria.img == null)
                              const Center(child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey)),
                           Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: const BoxDecoration(color: Color(0xFFCD212A), shape: BoxShape.circle),
                              child: const Icon(Icons.edit, color: Colors.white, size: 20),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Nome da Pizzaria",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.local_pizza, color: Color(0xFFCD212A))
                  ),
                  onChanged: (text) { _userEdited = true; setState(() { _editedPizzaria.name = text; }); },
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Insira o nome";
                    if (value.length < 3) return "Nome muito curto";
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: "Endereço",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on, color: Color(0xFF008C45))
                  ),
                  onChanged: (text) { _userEdited = true; _editedPizzaria.address = text; },
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Insira o endereço";
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: "Telefone",
                    hintText: "(99) 99999-9999",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone)
                  ),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [phoneMaskFormatter], 
                  onChanged: (text) { _userEdited = true; _editedPizzaria.phone = text; },
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Insira o telefone";
                    if (value.length < 14) return "Telefone inválido";
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _openTimeController,
                        decoration: const InputDecoration(
                          labelText: "Abertura",
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time)
                        ),
                        readOnly: true,
                        onTap: () => _selectTime(context, _openTimeController, true),
                        validator: (value) => (value == null || value.isEmpty) ? "Obrigatório" : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _closeTimeController,
                        decoration: const InputDecoration(
                          labelText: "Fechamento",
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time)
                        ),
                        readOnly: true,
                        onTap: () => _selectTime(context, _closeTimeController, false),
                        validator: (value) => (value == null || value.isEmpty) ? "Obrigatório" : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                SwitchListTile(
                  title: const Text("Faz Entrega?"),
                  value: _editedPizzaria.hasDelivery,
                  activeColor: const Color(0xFF008C45),
                  contentPadding: EdgeInsets.zero,
                  onChanged: (bool value) {
                    setState(() { _userEdited = true; _editedPizzaria.hasDelivery = value; });
                  },
                ),
                
                const Divider(),

                Row(
                  children: [
                    const Text("Nota: ", style: TextStyle(fontSize: 16)),
                    Text(_editedPizzaria.rating.toStringAsFixed(1), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFCD212A))),
                  ],
                ),
                Slider(
                  value: _editedPizzaria.rating, min: 0, max: 5, divisions: 10,
                  activeColor: const Color(0xFFCD212A),
                  onChanged: (value) { setState(() { _userEdited = true; _editedPizzaria.rating = value; }); },
                ),
                
                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  value: _ovenTypes.contains(_editedPizzaria.ovenType) ? _editedPizzaria.ovenType : _ovenTypes[0],
                  decoration: const InputDecoration(labelText: "Tipo de Forno", border: OutlineInputBorder()),
                  items: _ovenTypes.map((String type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                  onChanged: (v) { setState(() { _userEdited = true; _editedPizzaria.ovenType = v!; }); },
                ),
                
                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  value: _priceRanges.contains(_editedPizzaria.priceRange) ? _editedPizzaria.priceRange : _priceRanges[1],
                  decoration: const InputDecoration(labelText: "Faixa de Preço", border: OutlineInputBorder()),
                  items: _priceRanges.map((String range) => DropdownMenuItem(value: range, child: Text(range))).toList(),
                  onChanged: (v) { setState(() { _userEdited = true; _editedPizzaria.priceRange = v!; }); },
                ),

                const SizedBox(height: 40),

                SizedBox(
                  height: 55, 
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008C45), 
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 5,
                    ),
                    onPressed: _savePizzaria,
                    child: const Text(
                      "SALVAR PIZZARIA",
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showImagePickerOptions() {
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
                      child: const Text("Câmera", style: TextStyle(color: Color(0xFFCD212A), fontSize: 20.0)),
                      onPressed: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.camera);
                      },
                    ),
                    TextButton(
                      child: const Text("Galeria", style: TextStyle(color: Color(0xFF008C45), fontSize: 20.0)),
                      onPressed: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.gallery);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        });
  }

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: source);
    if (file != null) {
      setState(() {
        _userEdited = true;
        _editedPizzaria.img = file.path;
      });
    }
  }

  Future<void> _selectTime(BuildContext context, TextEditingController controller, bool isOpenTime) async {
    final TimeOfDay? picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) {
      setState(() {
        final localizations = MaterialLocalizations.of(context);
        final formattedTime = localizations.formatTimeOfDay(picked, alwaysUse24HourFormat: true);
        controller.text = formattedTime;
        _userEdited = true;
        isOpenTime ? _editedPizzaria.openTime = formattedTime : _editedPizzaria.closeTime = formattedTime;
      });
    }
  }

  void _savePizzaria() {
    
    if (_formKey.currentState!.validate()) {
       Navigator.pop(context, _editedPizzaria);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha os campos obrigatórios!"), backgroundColor: Colors.red),
      );
    }
  }

  Future<bool> _requestPop() {
    if (_userEdited) {
      showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: const Text("Descartar Alterações?"),
          content: const Text("Se sair, as alterações serão perdidas."),
          actions: <Widget>[
            TextButton(child: const Text("Cancelar"), onPressed: () => Navigator.pop(context)),
            TextButton(child: const Text("Sim"), onPressed: () { Navigator.pop(context); Navigator.pop(context); }),
          ],
        );
      });
      return Future.value(false);
    }
    return Future.value(true);
  }
}