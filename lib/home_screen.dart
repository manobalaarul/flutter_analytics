import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final FirebaseAnalytics analytics;
  final FirebaseAnalyticsObserver observer;

  const HomeScreen({
    super.key,
    required this.analytics,
    required this.observer,
  });

  Future<void> _logCustomEvent() async {
    await analytics.logEvent(
      name: 'button_clicked',
      parameters: {'button_name': 'test_button', 'screen_name': 'home_screen'},
    );
    print('Custom event logged');
  }
  Future<void> _setUserProperties() async {
    await analytics.setUserProperty(name: 'user_type', value: 'premium');
    print('User property set');
  }

  Future<void> _logScreenView() async {
    await analytics.logScreenView(
      screenName: 'HomeScreen',
      screenClass: 'HomeScreen',
    );
    print('Screen view logged');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Firebase Analytics Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _logCustomEvent,
              child: Text('Log Custom Event'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _setUserProperties,
              child: Text('Set User Property'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _logScreenView,
              child: Text('Log Screen View'),
            ),
          ],
        ),
      ),
    );
  }
}
