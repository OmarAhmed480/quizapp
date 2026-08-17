import 'package:flutter/material.dart';
import 'package:quizapp/utils/app_color.dart';
import 'package:quizapp/utils/app_style.dart';

class ChooseAnswerState extends StatefulWidget {
  ChooseAnswerState({
    super.key,
    this.text1,
    this.text2,
    this.text3,
    this.text4,
    this.maxLines,
    required this.onSelect,


  });

  final String? text1;
  final String? text2;
  final String? text3;
  final String? text4;
 int? maxLines;
  final Function(int index) onSelect;
  @override
  State<ChooseAnswerState> createState() => _ChooseAnswerStateState();
}

class _ChooseAnswerStateState extends State<ChooseAnswerState> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: height * .02,
        horizontal: width * .02,
      ),
      child: Column(
        spacing: height*.01,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
              widget.onSelect(0);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width:width*.05 ,
                  height:height*.05,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.blackColor),
                  ),
                  child: selectedIndex == 0
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black87,
                          ),
                        )
                      : null,
                ),
                SizedBox(width: width * .02),
                widget.text1 != null
                    ? Text(widget.text1!,
                    style: AppStyle.semibold18blackColor,
                  maxLines:widget.maxLines?? 1,)
                    : SizedBox(),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
              widget.onSelect(1);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width:width*.05 ,
                  height:height*.05,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.blackColor),
                  ),
                  child: selectedIndex == 1
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black87,
                          ),
                        )
                      : null,
                ),
                SizedBox(width: width * .02),
                widget.text2 != null
                    ? Text(widget.text2!,
                    style: AppStyle.semibold18blackColor,maxLines:widget.maxLines?? 1,)
                    : SizedBox(),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                selectedIndex = 2;
              });
              widget.onSelect(2);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width:width*.05 ,
                  height:height*.05,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.blackColor),
                  ),
                  child: selectedIndex == 2
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black87,
                          ),
                        )
                      : null,
                ),
                SizedBox(width: width * .02),
                widget.text3 != null
                    ? Text(widget.text3!,
                    style: AppStyle.semibold18blackColor,
                  maxLines:widget.maxLines?? 1,)
                    : SizedBox(),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                selectedIndex = 3;
              });
              widget.onSelect(3);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width:width*.05 ,
                  height:height*.05,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.blackColor),
                  ),
                  child: selectedIndex == 3
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black87,
                          ),
                        )
                      : null,
                ),
                SizedBox(width: width * .02),
                widget.text4 != null
                    ? Text(widget.text4!,
                    style: AppStyle.semibold18blackColor,
                  maxLines:widget.maxLines?? 1,)
                    : SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
