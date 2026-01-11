import 'package:flutter/material.dart';
import 'package:api_test/core/const/design_constants.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';

class PhoneFrame extends StatelessWidget {
  final Widget child;
  final String? label;

  const PhoneFrame({
    Key? key,
    required this.child,
    this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(
              bottom: DesignConstants.spacing8,
            ),
            child: CustomText(
              text: label!,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
            ),
          ),
        // Phone frame
        Container(
          width: 280,
          height: 560,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: DesignConstants.shadowLarge,
            border: Border.all(
              color: Colors.grey[300]!,
              width: 8,
            ),
          ),
          child: Stack(
            children: [
              // Status bar area
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: '9:41',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.signal_cellular_4_bar,
                            size: 12,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.wifi,
                            size: 12,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.battery_full,
                            size: 12,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Content area
              Positioned(
                top: 50,
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
