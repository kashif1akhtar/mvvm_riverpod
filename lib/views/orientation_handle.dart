import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class OrientationAwareWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.landscape) {
          return _buildLandscapeLayout();
        } else {
          return _buildPortraitLayout();
        }
      },
    );
  }

  Widget _buildLandscapeLayout() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: _buildAccountList(),
        ),
        Expanded(
          flex: 2,
          child: _buildTransactionDetails(),
        ),
      ],
    );
  }

  Widget _buildPortraitLayout() {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: _buildAccountList(),
        ),
        Expanded(
          flex: 2,
          child: _buildTransactionDetails(),
        ),
      ],
    );
  }

  Widget _buildAccountList() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Text('Account List'),
    );
  }

  Widget _buildTransactionDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Text('Transaction Details'),
    );
  }
}