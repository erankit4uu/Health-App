import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class OfflineIndicator extends StatelessWidget {
  const OfflineIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ConnectivityResult>(
      stream: Connectivity().onConnectivityChanged,
      builder: (context, snapshot) {
        final isOffline = snapshot.data == ConnectivityResult.none;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: isOffline ? 30 : 0,
          color: Colors.orange.shade800,
          child: isOffline
              ? const Center(
            child: Text(
              "Offline Mode: Changes will sync when online",
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          )
              : const SizedBox.shrink(),
        );
      },
    );
  }
}