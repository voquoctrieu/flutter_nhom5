import 'package:flutter/material.dart';
import 'dart:async'; 

class CountdownApp extends StatefulWidget {
  const CountdownApp({super.key});

  @override
  State<CountdownApp> createState() => _CountdownAppState();
}

class _CountdownAppState extends State<CountdownApp> {

  int _countdown = 0; 
  Timer? _timer; 
  String _message = "";


  final TextEditingController _controller = TextEditingController();


  void _startTimer() {

    _timer?.cancel();

    int? initialSeconds = int.tryParse(_controller.text);

   
    if (initialSeconds != null && initialSeconds > 0) {
      setState(() {
        _countdown = initialSeconds;
        _message = ""; 
      });

 
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_countdown > 0) {
            _countdown--; 
          } else {
            
            _timer?.cancel(); 
            _message = "Hết thời gian!"; 
          }
        });
      });
    }
  }
  void _stopTimer() {
    setState(() {
      _timer?.cancel();
      _countdown = 0;
      _message = "";
      _controller.text = ""; 
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose(); 
    super.dispose();
  }


  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60; 
    int remainingSeconds = seconds % 60; 
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    return "$minutesStr:$secondsStr";
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bộ đếm thời gian"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [  
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number, 
                decoration: const InputDecoration(
                  labelText: "Nhập số giây cần đếm:",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

           
              Text(
                _formatTime(_countdown),
                style: const TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                ),
              ),

         
              if (_message.isNotEmpty)
                Text(
                  _message,
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const SizedBox(height: 30),

             
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
           
                  ElevatedButton(
                    onPressed: _startTimer,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text("Bắt đầu"),
                  ),
                  const SizedBox(width: 20),
             
                  ElevatedButton(
                    onPressed: _stopTimer,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text("Dừng/Đặt lại"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}