
import 'package:evently_c13/core/assets_manager.dart';
import 'package:evently_c13/core/strings_manager.dart';
import 'package:evently_c13/ui/start_screen/widget/language_toggle.dart';
import 'package:flutter/material.dart';

import '../../../core/resuable_components/CustomButton.dart';
import '../widget/theme_toggle.dart';

class StartScreen extends StatelessWidget {
  static const String routeName ="start";
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AssetsManager.logo),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: 28,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
           Expanded(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Expanded(child: Align(
                   alignment: Alignment.center,
                   child: Image.asset(AssetsManager.beingCreative))),
                 Text(StringsManager.personalizeExp,style: Theme.of(context).textTheme.titleMedium,),
                 SizedBox(height: 28,),
                 Text(StringsManager.startDesc,style: Theme.of(context).textTheme.titleSmall,),
                 SizedBox(height: 28,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text(StringsManager.language, style: Theme.of(context).textTheme.titleMedium?.copyWith(
                         fontWeight: FontWeight.w500
                     )),
                     LanguageToggle()
                   ],
                 ),
                 SizedBox(height: 16,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text(StringsManager.theme, style: Theme.of(context).textTheme.titleMedium?.copyWith(
                         fontWeight: FontWeight.w500
                     )),
                     ThemeToggle()



                   ],
                 ),
               ],
             ),
           ),
            SizedBox(height: 28,),
            CustomButton(
              title: StringsManager.letsStart,
              onPressed: (){},
            )



              ],
            ),
      )

    );
  }
}