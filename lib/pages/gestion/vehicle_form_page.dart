import 'package:flutter/material.dart';
import '../../models/vehicle.dart';
import '../../services/vehicle_service.dart';
import '../../utils/validators.dart';

class VehicleFormPage extends StatefulWidget {
  final Vehicle? initialVehicle;

  const VehicleFormPage({super.key, this.initialVehicle});

  @override
  State<VehicleFormPage> createState() => _VehicleFormPageState();
}

class _VehicleFormPageState extends State<VehicleFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _brandController;
  late final TextEditingController _modelController;
  late final TextEditingController _yearController;
  late final TextEditingController _priceController;
  late final TextEditingController _mileageController;
  late final TextEditingController _plateController;
  late final TextEditingController _fuelController;
  late final TextEditingController _transmissionController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _imageUrlController;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final vehicle = widget.initialVehicle;

    _brandController = TextEditingController(text: vehicle?.brand ?? '');
    _modelController = TextEditingController(text: vehicle?.model ?? '');
    _yearController =
        TextEditingController(text: vehicle?.year.toString() ?? '');
    _priceController = TextEditingController(
      text: vehicle?.price.replaceAll('.', '') ?? '',
    );
    _mileageController = TextEditingController(
      text: vehicle?.mileage.replaceAll('.', '') ?? '',
    );
    _plateController = TextEditingController(text: vehicle?.plate ?? '');
    _fuelController = TextEditingController(text: vehicle?.fuel ?? '');
    _transmissionController =
        TextEditingController(text: vehicle?.transmission ?? '');
    _descriptionController =
        TextEditingController(text: vehicle?.description ?? '');
    _imageUrlController = TextEditingController(text: vehicle?.imageUrl ?? '');
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _priceController.dispose();
    _mileageController.dispose();
    _plateController.dispose();
    _fuelController.dispose();
    _transmissionController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _saveVehicle() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    final vehicle = Vehicle(
      id: widget.initialVehicle?.id ?? '',
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      price: FormValidators.formatThousands(_priceController.text.trim()),
      mileage: FormValidators.formatThousands(_mileageController.text.trim()),
      plate: _plateController.text.trim().toUpperCase(),
      fuel: _fuelController.text.trim(),
      transmission: _transmissionController.text.trim(),
      description: _descriptionController.text.trim(),
      imageUrl: _imageUrlController.text.trim(),
    );

    await VehicleService.instance.saveVehicle(vehicle);

    if (!mounted) return;

    setState(() => _saving = false);
    Navigator.pop(context, true);
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool capitalizedWords = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textCapitalization:
          capitalizedWords ? TextCapitalization.words : TextCapitalization.none,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialVehicle != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar vehículo' : 'Nuevo vehículo'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildField(
                      controller: _brandController,
                      label: 'Marca',
                      hintText: 'Ej: Toyota',
                      validator: (value) =>
                          FormValidators.requiredField(value, label: 'Marca'),
                      capitalizedWords: true,
                    ),
                    const SizedBox(height: 12),
                    _buildField(
                      controller: _modelController,
                      label: 'Modelo',
                      hintText: 'Ej: Corolla',
                      validator: (value) =>
                          FormValidators.requiredField(value, label: 'Modelo'),
                      capitalizedWords: true,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: 160,
                          child: _buildField(
                            controller: _yearController,
                            label: 'Año',
                            hintText: '2022',
                            keyboardType: TextInputType.number,
                            validator: FormValidators.year,
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          child: _buildField(
                            controller: _priceController,
                            label: 'Precio',
                            hintText: '78000000',
                            keyboardType: TextInputType.number,
                            validator: (value) =>
                                FormValidators.numeric(value, label: 'Precio'),
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          child: _buildField(
                            controller: _mileageController,
                            label: 'Kilometraje',
                            hintText: '24000',
                            keyboardType: TextInputType.number,
                            validator: (value) => FormValidators.numeric(
                              value,
                              label: 'Kilometraje',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildField(
                      controller: _plateController,
                      label: 'Placa',
                      hintText: 'ABC123',
                      validator: FormValidators.plate,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: 160,
                          child: _buildField(
                            controller: _fuelController,
                            label: 'Combustible',
                            hintText: 'Gasolina',
                            validator: (value) => FormValidators.requiredField(
                              value,
                              label: 'Combustible',
                            ),
                            capitalizedWords: true,
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          child: _buildField(
                            controller: _transmissionController,
                            label: 'Transmisión',
                            hintText: 'Automática',
                            validator: (value) => FormValidators.requiredField(
                              value,
                              label: 'Transmisión',
                            ),
                            capitalizedWords: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildField(
                      controller: _imageUrlController,
                      label: 'URL de la imagen',
                      hintText: 'https://...',
                      validator: FormValidators.imageUrl,
                    ),
                    const SizedBox(height: 12),
                    _buildField(
                      controller: _descriptionController,
                      label: 'Descripción',
                      hintText: 'Escribe una descripción corta del vehículo',
                      maxLines: 4,
                      validator: (value) => FormValidators.minLength(
                        value,
                        label: 'Descripción',
                        min: 10,
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveVehicle,
                        child: Text(isEdit ? 'Actualizar' : 'Guardar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_saving)
            Container(
              color: const Color(0x40000000),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
