import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NetworkConnectivityStatus {
  online,
  offline,
  checking;

  bool get isOnline => this == NetworkConnectivityStatus.online;
  bool get isOffline => this == NetworkConnectivityStatus.offline;
}

class NetworkConnectivityNotifier extends Notifier<NetworkConnectivityStatus> {
  @override
  NetworkConnectivityStatus build() {
    return NetworkConnectivityStatus.online;
  }

  void setStatus(NetworkConnectivityStatus status) {
    if (state != status) {
      state = status;
    }
  }

  void setOffline() => setStatus(NetworkConnectivityStatus.offline);

  void setOnline() => setStatus(NetworkConnectivityStatus.online);
}

final networkConnectivityProvider =
    NotifierProvider<NetworkConnectivityNotifier, NetworkConnectivityStatus>(
      NetworkConnectivityNotifier.new,
    );
