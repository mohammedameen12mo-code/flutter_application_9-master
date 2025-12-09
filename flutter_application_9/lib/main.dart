import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المسبحة الإلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.teal, // لون الثيم
      ),
      home: const TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int _subhanAllahCounter = 0;
  int _alhamdulillahCounter = 0;
  int _allahuAkbarCounter = 0;

  final int _maxCount = 33; // الحد الأقصى لكل تسبيحة

  void _incrementCounter(String tasbeehType) {
    setState(() {
      if (tasbeehType == 'subhanAllah') {
        if (_subhanAllahCounter < _maxCount) {
          _subhanAllahCounter++;
        } else {
          _showCompletionDialog('سبحان الله');
        }
      } else if (tasbeehType == 'alhamdulillah') {
        if (_alhamdulillahCounter < _maxCount) {
          _alhamdulillahCounter++;
        } else {
          _showCompletionDialog('الحمد لله');
        }
      } else if (tasbeehType == 'allahuAkbar') {
        if (_allahuAkbarCounter < _maxCount) {
          _allahuAkbarCounter++;
        } else {
          _showCompletionDialog('الله أكبر');
        }
      }
    });
  }

  void _resetAllCounters() {
    setState(() {
      _subhanAllahCounter = 0;
      _alhamdulillahCounter = 0;
      _allahuAkbarCounter = 0;
    });
  }

  void _showCompletionDialog(String tasbeehName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('أكملت العدد'),
          content: Text('لقد أكملت $_maxCount تسبيحة لـ "$tasbeehName".'),
          actions: <Widget>[
            TextButton(
              child: const Text('حسناً'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTasbeehButton(
      String label, int counter, VoidCallback onPressed) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                counter == _maxCount ? Colors.grey : Theme.of(context).primaryColor,
            padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            // --- التعديل هنا لتغيير لون النص ---
            foregroundColor: Colors.white, // لون النص في الزر
            textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          child: Text(label),
        ),
        const SizedBox(height: 10),
        Text(
          '$counter / $_maxCount',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 30), // مسافة بين الأزرار
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المسبحة الإلكترونية'),
        centerTitle: true,
        // --- يمكن تغيير لون نص شريط التطبيق هنا أيضًا إذا أردت ---
        // titleTextStyle: const TextStyle(color: Colors.white, fontSize: 22),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildTasbeehButton(
              'سبحان الله',
              _subhanAllahCounter,
              () => _incrementCounter('subhanAllah'),
            ),
            _buildTasbeehButton(
              'الحمد لله',
              _alhamdulillahCounter,
              () => _incrementCounter('alhamdulillah'),
            ),
            _buildTasbeehButton(
              'الله أكبر',
              _allahuAkbarCounter,
              () => _incrementCounter('allahuAkbar'),
            ),
            const SizedBox(height: 40),
            OutlinedButton(
              onPressed: _resetAllCounters,
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: const TextStyle(fontSize: 20),
                // --- لون نص زر إعادة التعيين ---
                foregroundColor: Theme.of(context).primaryColor,
              ),
              child: const Text('إعادة تعيين الكل'),
            ),
          ],
        ),
      ),
    );
  }
}