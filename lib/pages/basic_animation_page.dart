import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class BasicAnimationPage extends StatefulWidget {
  const BasicAnimationPage({super.key});

  @override
  State<BasicAnimationPage> createState() => _BasicAnimationPageState();
}

class _BasicAnimationPageState extends State<BasicAnimationPage> {
  RiveAnimationController? _controller;
  bool _isPlaying = false;
  StateMachineController? _stateMachineController;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _stateMachineController?.dispose();
    super.dispose();
  }

  void _onRiveInit(Artboard artboard) {
    _stateMachineController = StateMachineController.fromArtboard(
      artboard,
      'State Machine 1',
    );
    
    if (_stateMachineController != null) {
      artboard.addController(_stateMachineController!);
      _stateMachineController!.isActive = true;
    }
  }

  void _toggleAnimation() {
    if (_stateMachineController != null) {
      setState(() {
        _isPlaying = !_isPlaying;
        if (_isPlaying) {
          _stateMachineController!.isActive = true;
        } else {
          _stateMachineController!.isActive = false;
        }
      });
    }
  }

  void _resetAnimation() {
    if (_stateMachineController != null) {
      setState(() {
        _isPlaying = true;
        _stateMachineController!.isActive = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animación Básica Rive'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _resetAnimation,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reiniciar',
          ),
          IconButton(
            onPressed: _toggleAnimation,
            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
            tooltip: _isPlaying ? 'Pausar' : 'Reproducir',
          ),
        ],
      ),
      body: SizedBox.expand(
        child: RiveAnimation.asset(
          'assets/rive/meditation_avatar.riv',
          onInit: _onRiveInit,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
