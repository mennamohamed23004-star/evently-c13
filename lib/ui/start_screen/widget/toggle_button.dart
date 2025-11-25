import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/assets_manager.dart';

class ToggleButton extends StatefulWidget {
  const ToggleButton({super.key});

  @override
  State<ToggleButton> createState() => _ToggleButtonState();
}

class _ToggleButtonState extends State<ToggleButton> {
  bool isArabic = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary,
            width: 4,
          )),
      child: Row(
        children: [
          InkWell(
            onTap: (){
              setState(() {
                isArabic = false;
              });
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: !isArabic?Theme.of(context).colorScheme.primary
                  :Colors.transparent,
              child: SvgPicture.asset(
                AssetsManager.englishIcon,
                height:30,
                width: 30,
              ),),
          ),
          SizedBox(width: 16.28,),
          InkWell(
            onTap: (){
              setState(() {
                isArabic = true;
              });
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: isArabic?Theme.of(context).colorScheme.primary
                  :Colors.transparent,
              child: SvgPicture.asset(
                AssetsManager.arabicIcon,
                height:30,
                width:30 ,
              ),),
          ),
        ],
      ),
    );
  }
}
