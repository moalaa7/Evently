// import 'package:eventapp/Utilis/app_color.dart';
// import 'package:eventapp/Utilis/app_style.dart';
// import 'package:flutter/material.dart';


import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading(
      {required BuildContext context, required String loadingText}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(
              color: AppColor.primaryLightColor,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                loadingText,
                style: AppStyle.bold16black,
              ),
            )
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage(
      {required BuildContext context,
        required String message,
        String? title,
        String? posActionName,
        Function? posAction,
        String? negActionName,
        Function? negAction,
        bool barrierDismissible = true}) {
    List<Widget> actions = [];
    if (posActionName != null) {
      actions.add(TextButton(
          onPressed: () {
            Navigator.pop(context);
            // if(posAction != null){
            //   posAction.call();
            // }
            posAction?.call();
          },
          child: Text(
            posActionName,
            style: AppStyle.bold16black,
          )));
      if (negActionName != null) {
        actions.add(TextButton(
            onPressed: () {
              Navigator.pop(context);
              negAction?.call();
            },
            child: Text(
              negActionName,
              style: AppStyle.bold16black,
            )));
      }
    }

    showDialog(
      barrierDismissible: barrierDismissible,
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          message,
          style: AppStyle.bold16black,
        ),
        title: Text(
          title ?? '',
          style: AppStyle.bold16black,
        ),
        actions: actions,
      ),
    );
  }
}


// class DialogUtilis {
//   static void hideLoading({required BuildContext context}) {
//     Navigator.pop(context);
//   }
//
//   static void showMessage(
//       {required BuildContext context,
//       required String message,
//       String? postActionName,
//       Function? posAction}) {
//     List<Widget>? actions = [];
//     if (postActionName != null) {
//       actions.add(TextButton(
//           onPressed: () {
//             Navigator.pop(context);
//             posAction?.call();
//           },
//           child: Text(postActionName)));
//     }
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         actions: actions,
//         backgroundColor: AppColor.whiteColor,
//         content: Text(
//           message,
//           style: AppStyle.bold18gray,
//         ),
//       ),
//     );
//   }
//
//   static void showLoading(
//       {required BuildContext context, required String loadingText}) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) => AlertDialog(
//         backgroundColor: AppColor.whiteColor,
//         content: Row(
//           children: [
//             CircularProgressIndicator(
//               color: AppColor.primaryLightColor,
//             ),
//             Text(
//               loadingText,
//               style: AppStyle.bold18gray,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
