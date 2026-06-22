import 'package:flutter/material.dart';
import '../../../../core/services/conversion_history_service.dart';
import '../../../temperature/domain/usecases/convert_temperature.dart';

class QuickConvertPage extends StatefulWidget {
  const QuickConvertPage({super.key});

  @override
  State<QuickConvertPage> createState() => _QuickConvertPageState();
}

class _QuickConvertPageState extends State<QuickConvertPage> {
  final TextEditingController controller = TextEditingController();
  final ConvertTemperature converter = ConvertTemperature();
  final List<String> presets = ['0', '10', '25', '37', '100'];
  String selected = 'CtoF';
  double result = 0;
  double secondary = 0;

  void applyPreset(String value) {
    controller.text = value;
    convert();
  }

  void convert() {
    double input = double.tryParse(controller.text) ?? 0;
    double output;
    double output2;
    String inputUnit;
    String outputUnit;
    String secondaryUnit;

    if (selected == 'CtoF') {
      inputUnit = '°C';
      outputUnit = '°F';
      secondaryUnit = 'K';
      output = converter.convertToFahrenheit(input);
      output2 = converter.convertToKelvin(input);
    } else if (selected == 'FtoC') {
      inputUnit = '°F';
      outputUnit = '°C';
      secondaryUnit = 'K';
      output = converter.convertToCelsius(input);
      output2 = converter.convertToKelvin(output);
    } else {
      inputUnit = 'K';
      outputUnit = '°C';
      secondaryUnit = '°F';
      output = converter.convertFromKelvin(input);
      output2 = converter.convertToFahrenheit(output);
    }

    setState(() {
      result = output;
      secondary = output2;
      ConversionHistoryService.addEntry(
        ConversionEntry(
          input: input,
          inputUnit: inputUnit,
          outputLabel: outputUnit,
          outputValue: output,
          secondaryLabel: secondaryUnit,
          secondaryValue: output2,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Convert',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Pick a preset and convert instantly.',
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: presets.map((preset) {
                return ActionChip(
                  label: Text(preset),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold),
                  onPressed: () => applyPreset(preset),
                );
              }).toList(),
            ),
            SizedBox(height: 24),
            Text(
              'Conversion Type',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: DropdownButton<String>(
                value: selected,
                isExpanded: true,
                underline: SizedBox(),
                iconEnabledColor: Colors.white,
                dropdownColor: Color(0xFF4C1D95),
                items: [
                  DropdownMenuItem(value: 'CtoF', child: Text('Celsius → Fahrenheit', style: TextStyle(color: Colors.white))),
                  DropdownMenuItem(value: 'FtoC', child: Text('Fahrenheit → Celsius', style: TextStyle(color: Colors.white))),
                  DropdownMenuItem(value: 'KtoC', child: Text('Kelvin → Celsius', style: TextStyle(color: Colors.white))),
                ],
                onChanged: (value) {
                  setState(() {
                    selected = value!;
                  });
                },
              ),
            ),
            SizedBox(height: 24),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.white, fontSize: 22),
              decoration: InputDecoration(
                hintText: 'Enter value',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
              onSubmitted: (_) => convert(),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: convert,
              style: ElevatedButton.styleFrom(minimumSize: Size.fromHeight(52)),
              child: Text('Convert'),
            ),
            SizedBox(height: 24),
            if (result != 0)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Result', style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 12),
                    Text(result.toStringAsFixed(2), style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text('Secondary: ${secondary.toStringAsFixed(2)}', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
