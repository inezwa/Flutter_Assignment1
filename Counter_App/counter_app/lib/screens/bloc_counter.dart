import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

class BlocCounterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDAD7CD),
      appBar: AppBar(
        title: Text('BLoC Counter'),
        backgroundColor: Color(0xFF3A5A40),
        centerTitle: true,
      ),
      body: Center(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 36),
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFF1F1ED),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.settings_input_component,
                    size: 60,
                    color: Color(0xFF344E41),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Counter Value',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF344E41),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '${state.count}',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF588157),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () =>
                            context.read<CounterBloc>().add(DecrementEvent()),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFA3B18A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        child: Icon(Icons.remove, color: Colors.white),
                      ),
                      SizedBox(width: 30),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<CounterBloc>().add(IncrementEvent()),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF588157),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
