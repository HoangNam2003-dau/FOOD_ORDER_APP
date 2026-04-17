import 'package:Foododerapp/theme/tokens.dart';
import 'package:flutter/material.dart';

class DealsAndOffers extends StatelessWidget {
  final String property1;

  const DealsAndOffers({super.key, this.property1 = "deals and offers"});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          left: 0,
          bottom: -5,
          right: 0,
          child: SizedBox(
            height: 193,
            child: Image(
              image: AssetImage('assets/2-1@2x.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: width360,
          height: 188,
          padding: const EdgeInsets.only(
            top: 173,
            left: 146,
            right: 145.79999999999995,
            bottom: padding8,
          ),
          child: const Flex(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            direction: Axis.horizontal,
            children: [
              SizedBox(
                width: 68.2,
                height: 7,
                child: Image(
                  image: AssetImage('assets/Group-118@2x.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
