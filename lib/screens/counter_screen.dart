import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  // Load counter from SharedPreferences
  Future<void> _loadCounter() async {
    final value = await StorageService.getCounter();
    if (mounted) {
      setState(() {
        _counter = value;
        _isLoading = false;
      });
    }
  }

  // Save counter to SharedPreferences
  Future<void> _updateCounter(int newValue) async {
    setState(() {
      _counter = newValue;
      _isSaving = true;
    });

    await StorageService.saveCounter(newValue);

    // Add a short delay for smooth visual feedback
    await Future.delayed(const Duration(milliseconds: 300));
    
    if (mounted) {
      setState(() {
        _isSaving = false;
      });
    }
  }

  void _increment() => _updateCounter(_counter + 1);
  void _decrement() => _updateCounter(_counter - 1);
  void _reset() => _updateCounter(0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: Colors.transparent, // Let main dashboard handle gradient background
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Header text
                    Text(
                      'ZEN COUNTER',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4.0,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'State Management & Local Storage',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white38,
                      ),
                    ),
                    const Spacer(),

                    // Large circular display with glow/glassmorphism effect
                    Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.06),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                          width: 2.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withValues(alpha: 0.15),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$_counter',
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w200,
                          fontSize: 84,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Storage Status Indicator
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: _isSaving 
                            ? theme.colorScheme.primary.withValues(alpha: 0.15) 
                            : Colors.white.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _isSaving 
                              ? theme.colorScheme.primary.withValues(alpha: 0.3) 
                              : Colors.white.withValues(alpha: 0.05),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isSaving ? Icons.sync : Icons.cloud_done_outlined,
                            size: 16,
                            color: _isSaving ? theme.colorScheme.primary : Colors.tealAccent,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _isSaving ? 'Syncing storage...' : 'Synced to local storage',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: _isSaving ? theme.colorScheme.primary : Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Decrement Button
                        _buildRoundButton(
                          icon: Icons.remove,
                          onPressed: _decrement,
                          color: Colors.redAccent.withValues(alpha: 0.8),
                          heroTag: 'dec_btn',
                        ),
                        const SizedBox(width: 24),
                        
                        // Reset Button
                        _buildRoundButton(
                          icon: Icons.refresh,
                          onPressed: _reset,
                          color: Colors.amberAccent.withValues(alpha: 0.8),
                          heroTag: 'reset_btn',
                        ),
                        const SizedBox(width: 24),

                        // Increment Button
                        _buildRoundButton(
                          icon: Icons.add,
                          onPressed: _increment,
                          color: Colors.tealAccent.withValues(alpha: 0.8),
                          heroTag: 'inc_btn',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildRoundButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    required String heroTag,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: FloatingActionButton(
        heroTag: heroTag,
        onPressed: onPressed,
        backgroundColor: Colors.white.withValues(alpha: 0.07),
        elevation: 0,
        shape: CircleBorder(
          side: BorderSide(
            color: color.withValues(alpha: 0.4),
            width: 1.5,
          ),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}
