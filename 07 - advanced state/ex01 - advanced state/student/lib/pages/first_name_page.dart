import 'package:flutter/material.dart';

import '../models/user.dart';

import 'package:provider/provider.dart';

class FirstNamePage extends StatelessWidget {
  const FirstNamePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Consumer<User>(
      builder: (context, user, child) => Scaffold(
        appBar: AppBar(title: const Text('First Name Page')),
        body: Center(
          child: Column(
            children: <Widget>[
              SizedBox(height: 24.0),
              // make this listens from the ListenableBuilder
              ListenableBuilder(
                listenable: user, // The class instance that holds your data is exteneded from ChangeNotifier fires notify
                builder: (BuildContext context, Widget? child) =>
                    Text('User name: ${user.firstName} ${user.lastName}'),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          // Update our user firs name here
          onPressed: () {
            user.firstName = 'Test';
            //noop;
          },
          child: const Icon(Icons.update),
        ),
      ),
    );
  }
}
