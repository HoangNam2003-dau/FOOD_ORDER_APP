import 'package:Foododerapp/theme/tokens.dart';
import 'package:flutter/material.dart';

class FrameComponent1111 extends StatelessWidget {
  final double frameContainerPaddingRight;
  final double frameContainerWidth;
  final double frameContainerPaddingRight1;
  final double frameContainerWidth1;
  final ImageProvider<Object>? group110Image;

  const FrameComponent1111({
    super.key,
    this.frameContainerPaddingRight = 72,
    this.frameContainerWidth = 247,
    this.frameContainerPaddingRight1 = 29,
    this.frameContainerWidth1 = 139,
    this.group110Image,
  });

  @override
  Widget build(BuildContext context) {
    onGroupImagePress() {
      // Please sync "Set_location" to the project
    }
    return Container(
      width: frameContainerWidth,
      height: height137,
      padding: EdgeInsets.only(right: frameContainerPaddingRight),
      alignment: AlignmentDirectional.topEnd,
      child: SizedBox(
        width: width175,
        height: height137,
        child: Flex(
          spacing: gap20,
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          direction: Axis.vertical,
          children: [
            Container(
              width: width100,
              height: height22,
              padding: const EdgeInsets.only(right: 70),
              alignment: AlignmentDirectional.topEnd,
              child: const SizedBox(
                width: width30,
                height: height22,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topCenter,
                  child: Text(
                    'OR',
                    style: TextStyle(
                      fontSize: fs15,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.47,
                      color: black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            Container(
              width: frameContainerWidth1,
              height: height20,
              padding: EdgeInsets.only(right: frameContainerPaddingRight1),
              alignment: AlignmentDirectional.topEnd,
              child: RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: fs16,
                    fontFamily: 'Inter',
                    height: 1.25,
                    color: black,
                  ),
                  children: [
                    TextSpan(style: TextStyle(), text: 'sign '),
                    TextSpan(style: TextStyle(), text: 'up'),
                    TextSpan(style: TextStyle(), text: ' '),
                    TextSpan(style: TextStyle(), text: 'u'),
                    TextSpan(style: TextStyle(), text: 'sing'),
                  ],
                ),
              ),
            ),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: onGroupImagePress,
                child: SizedBox(
                  width: width175,
                  height: height55,
                  child:
                      group110Image != null
                          ? Image(image: group110Image!, fit: BoxFit.cover)
                          : SizedBox(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
