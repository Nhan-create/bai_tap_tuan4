import 'package:flutter/material.dart';
import '../widgets/calc_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';

  void _onButton(String label) {
    setState(() {
      if (_display == '0') {
        _display = label;
      } else {
        _display += label;
      }
    });
  }

  void _clear() => setState(() => _display = '0');

  Widget _buildRow(List<Map<String, dynamic>> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons.map((b) {
        return CalcButton(
          label: b['label'],
          bgColor: b['bg'] ?? const Color(0xFFE0E0E0),
          textColor: b['fg'] ?? Colors.black,
          onPressed: b['action'] == 'clear'
              ? _clear
              : () => _onButton(b['label']),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ══ AppBar ══
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const Text(
          'Standard',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      // ══ Drawer ══
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.white),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text('Calculator', style: TextStyle(fontSize: 20)),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(left: 16, top: 8, bottom: 4),
              child: Text('Calculator',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),

            ListTile(
              selected: true,
              selectedTileColor: Colors.blue.shade50,
              leading: const Icon(Icons.grid_view),
              title: const Text('Standard'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.science_outlined),
              title: const Text('Scientific'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.show_chart),
              title: const Text('Graphing'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.code),
              title: const Text('Programmer'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today_outlined),
              title: const Text('Date calculation'),
              onTap: () => Navigator.pop(context),
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.only(left: 16, top: 4, bottom: 4),
              child: Text('Converter',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),

            ListTile(
              leading: const Icon(Icons.currency_exchange),
              title: const Text('Currency'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.water_outlined),
              title: const Text('Volume'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.straighten),
              title: const Text('Length'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.fitness_center),
              title: const Text('Weight and mass'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.thermostat_outlined),
              title: const Text('Temperature'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.bolt_outlined),
              title: const Text('Energy'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.crop_square),
              title: const Text('Area'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.speed),
              title: const Text('Speed'),
              onTap: () => Navigator.pop(context),
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),

          ],
        ),
      ),

      // ══ Body ══
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // 1. Màn hình số
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            alignment: Alignment.centerRight,
            child: Text(
              _display,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
            ),
          ),
          const SizedBox(height: 8),

          // 2. Hàng nhớ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['MC', 'MR', 'M+', 'M−', 'MS', 'M~'].map((e) {
              return TextButton(
                onPressed: () {},
                child: Text(e, style: const TextStyle(color: Colors.black54)),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),

          // 3. Lưới nút bấm
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                _buildRow([
                  {'label': '%'},
                  {'label': 'CE'},
                  {'label': 'C', 'action': 'clear'},  // ← bấm C xoá màn hình
                  {'label': '⌫'},
                ]),

                _buildRow([
                  {'label': '1/x'},
                  {'label': 'x²'},
                  {'label': '√x'},
                  {'label': '÷'},
                ]),

                _buildRow([
                  {'label': '7'},
                  {'label': '8'},
                  {'label': '9'},
                  {'label': '×'},
                ]),

                _buildRow([
                  {'label': '4'},
                  {'label': '5'},
                  {'label': '6'},
                  {'label': '−'},
                ]),

                _buildRow([
                  {'label': '1'},
                  {'label': '2'},
                  {'label': '3'},
                  {'label': '+'},
                ]),

                // Hàng cuối — nút = màu xanh
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CalcButton(label: '+/−', onPressed: () {}),
                    CalcButton(label: '0',   onPressed: () => _onButton('0')),
                    CalcButton(label: '.',   onPressed: () => _onButton('.')),
                    CalcButton(
                      label: '=',
                      bgColor: Colors.blue,
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                  ],
                ),

              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}