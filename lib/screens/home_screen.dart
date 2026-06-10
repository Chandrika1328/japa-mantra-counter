import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mantracounterapp/provider/counter_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_android_volume_keydown/flutter_android_volume_keydown.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  StreamSubscription? _subscription;
  final TextEditingController _targetController = TextEditingController();
 

  // 🌙 Moonlight Silver Colors
  static const Color moonWhite = Color(0xFFE8E8E8);
  static const Color moonSilver = Color(0xFFB0B8C1);
  static const Color moonGlow = Color(0xFFD6E0EA);
  static const Color overlayDark = Color(0x99000000);

  @override
  void initState() {
    super.initState();
    _subscription = FlutterAndroidVolumeKeydown.stream.listen((event) {
      if (!mounted) return;
      if (event == HardwareButton.volume_up) {
        context.read<CounterProvider>().increment();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _targetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterProvider>().count;
    final target = context.watch<CounterProvider>().target;
  final bg = context.watch<CounterProvider>().bgImage;  
    return Scaffold(
      resizeToAvoidBottomInset: true, 
      backgroundColor: Colors.black,
      body: Stack(
        children: [

          // 🖼️ Background Image
          Positioned.fill(
            child: Image.asset(
            bg,
              fit: BoxFit.cover,
            ),
          ),

          // 🌑 Dark Overlay
          Positioned.fill(
            child: Container(
              color: overlayDark,
            ),
          ),

          // 🌙 Main UI
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  const SizedBox(height: 40),
                    // 🪷 Title
                    Text(
                      'Hare Krishna',
                      style: TextStyle(
                        color: moonWhite,
                        fontSize: 26,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 6,
                        shadows: [
                          Shadow(
                            color: moonGlow.withOpacity(0.8),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
              
                    const SizedBox(height: 8),
              
                    // subtle divider
                    Container(
                      width: 60,
                      height: 1,
                      color: moonSilver.withOpacity(0.5),
                    ),
              
                    const SizedBox(height: 50),
              
                    // 🔢 Count Circle
                    Container(
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: moonSilver.withOpacity(0.6),
                          width: 1.5,
                        ),
                        color: Colors.black.withOpacity(0.35),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$count',
                            style: TextStyle(
                              color: moonWhite,
                              fontSize: 68,
                              fontWeight: FontWeight.w200,
                              letterSpacing: 2,
                              shadows: [
                                Shadow(
                                  color: moonGlow.withOpacity(0.6),
                                  blurRadius: 16,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'of $target',
                            style: TextStyle(
                              color: moonSilver.withOpacity(0.8),
                              fontSize: 14,
                              letterSpacing: 2,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(height: 6),
                             Text(
                              '🙏 Mala: ${context.watch<CounterProvider>().malacount}',
                              style: TextStyle(
                               color: moonSilver.withOpacity(0.7),
                               fontSize: 12,
                                letterSpacing: 1,
                                fontWeight: FontWeight.w300,
                                 ),
                              ),
                        ],
                      ),
                    ),
              
                    const SizedBox(height: 50),
              
                    // 👆 Increment Button — smaller, frosted
                    GestureDetector(
                      onTap: () => context.read<CounterProvider>().increment(),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: moonWhite.withOpacity(0.15),
                          border: Border.all(
                            color: moonSilver.withOpacity(0.6),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: moonGlow.withOpacity(0.2),
                              blurRadius: 16,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.add,
                          size: 36,
                          color: moonWhite.withOpacity(0.9),
                        ),
                      ),
                    ),
              
                    const SizedBox(height: 50),
              
                    // 🎯 Target Row
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _targetController,
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              color: moonWhite,
                              fontWeight: FontWeight.w300,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Set target (default 108)',
                              hintStyle: TextStyle(
                                color: moonSilver.withOpacity(0.5),
                                fontSize: 13,
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.08),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: moonSilver.withOpacity(0.4),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: moonWhite.withOpacity(0.7),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: moonWhite.withOpacity(0.15),
                            foregroundColor: moonWhite,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: moonSilver.withOpacity(0.4),
                              ),
                            ),
                          ),
                          onPressed: () {
                            final val = int.tryParse(_targetController.text);
                            if (val != null && val > 0) {
                              context.read<CounterProvider>().setTarget(val);
                              _targetController.clear();
                            }
                          },
                          child: const Text(
                            'Set',
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
              
                    const SizedBox(height: 16),
              
                    // 🔄 Reset
                    TextButton(
                      onPressed: () => context.read<CounterProvider>().reset(),
                      child: Text(
                        'Reset',
                        style: TextStyle(
                          color: moonSilver.withOpacity(0.7),
                          fontSize: 14,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
              
                    const SizedBox(height: 20),
              
                    // 🖼️ Background Selector
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _bgThumb('assets/images/krishna.png',bg),
                        const SizedBox(width: 10),
                        _bgThumb('assets/images/universe.jpg',bg),
                        const SizedBox(width: 10),
                        _bgThumb('assets/images/krishna.png',bg),
                      ],
                    ),
                 const SizedBox(height: 40)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🖼️ Background thumbnail widget
  Widget _bgThumb(String path, String currentBg) {
    
    final isSelected = currentBg == path;
    return GestureDetector(
      onTap: () => context.read<CounterProvider>().setBgImage(path),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? moonWhite
                : moonSilver.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: Image.asset(
            path,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}