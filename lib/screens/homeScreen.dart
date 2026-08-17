import 'package:flutter/material.dart';
import 'package:quizapp/model/question.dart';
import 'package:quizapp/utils/app_color.dart';
import 'package:quizapp/utils/app_routes.dart';
import 'package:quizapp/utils/app_style.dart';
import 'dart:async';
import '../model/score_Screen.dart';
import '../reusableWidget/chooseAnNswer.dart';
import '../reusableWidget/generalbutton.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = -1;
  int currentIndex = 0;
  int seconds =600;
  Timer? timer;
  bool isTimerStarted = false;

  @override
  void initState() {
    super.initState();
    Question.questions.shuffle();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.beigeColor2,
        title: Text(
          "👋مرحبًا با عودتك \nبدأ الآن اختبار علوماتمك",
          style: AppStyle.blackBrown18Bold,
        ),
      ),
      backgroundColor: AppColor.beigeColor2,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * .03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: height * .01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "⏱️ $minutes : $secs",
                  style: minutes < 5
                      ? AppStyle.blackBrown15Bold.copyWith(color: Colors.red)
                      : AppStyle.blackBrown15Bold,
                ),
                Text(
                  "  السؤال رقم ${currentIndex + 1} من اصل ${Question.questions.length}",
                  style: AppStyle.blackBrown15Bold,
                ),
              ],
            ),
            SizedBox(height: height * .01),
            Text(
              "ملحوظه: الوقت يبدء عند تاكيد اول اجابه",
              style: AppStyle.blackBrown15Bold.copyWith(fontSize: 20),
            ),
            SizedBox(height: height * .01),
            Container(
              alignment: Alignment.centerRight,
              width: width * 1,
              height: height * .08,
              padding: EdgeInsets.symmetric(
                horizontal: width * .03,
                vertical: height * .02,
              ),
              decoration: BoxDecoration(
                color: AppColor.beigeColor1,
                borderRadius: BorderRadiusGeometry.circular(15),
                border: Border.all(width: 1, color: AppColor.cafeBrown),
              ),
              child: Text(
                Question.questions[currentIndex].question,
                style: AppStyle.blackBrown18Bold,
              ),
            ),
            SizedBox(height: height * .01),
            Text(" : اختر اجابه الصحيحه", style: AppStyle.blackBrown15Bold),
            SizedBox(height: height * .01),
            Container(
              decoration: BoxDecoration(
                color: AppColor.beigeColor1,
                borderRadius: BorderRadiusGeometry.circular(30),
                border: Border.all(width: 1, color: AppColor.cafeBrown),
              ),
              child: ChooseAnswerState(
                key: ValueKey(currentIndex),
                maxLines: 2,
                onSelect: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                text1: Question.questions[currentIndex].options[0],
                text2: Question.questions[currentIndex].options[1],
                text3: Question.questions[currentIndex].options[2],
                text4: Question.questions[currentIndex].options[3],
              ),
            ),
            SizedBox(height: height * .02),
            Text(": اكد اجابتك", style: AppStyle.blackBrown15Bold),
            SizedBox(height: height * .01),
            GeneralButton(
              width: 1,
              sideColor: AppColor.whiteColor,
              onPressed:
                  AnswerResult.answers.length != Question.questions.length &&
                      minutes != 0
                  ? () {
                      if (!isTimerStarted) {
                        startTimer();
                        isTimerStarted = true;
                      }
                      AnswerResult.answers.add(
                        AnswerResult(
                          question: Question.questions[currentIndex],
                          userAnswer: Question
                              .questions[currentIndex]
                              .options[selectedIndex],
                          correctAnswer:
                              Question.questions[currentIndex].options[Question
                                  .questions[currentIndex]
                                  .correctIndex],
                        ),
                      );
                      setState(() {
                        if (currentIndex < Question.questions.length - 1) {
                          currentIndex++;
                        }else{
                         timer?.cancel();
                        }

                          selectedIndex = -1;
                      });
                    }
                  : null,
              radiusCircular: 15,
              backgroundColor: AppColor.cafeBrown,
              child: Text(
                AnswerResult.answers.length != Question.questions.length &&
                        minutes != 0
                    ? "تأكيد الإجابة"
                    : "انتهى الوقت",
                style: AppStyle.whiteColorBold.copyWith(
                  color:
                      AnswerResult.answers.length !=
                              Question.questions.length &&
                          minutes != 0
                      ? Colors.white
                      : Colors.red,
                ),
              ),
            ),
            SizedBox(height: height * .02),
            Text(": معرفة النتيجة", style: AppStyle.blackBrown15Bold),
            SizedBox(height: height * .01),
            GeneralButton(
              width: 1,
              sideColor: AppColor.whiteColor,
              onPressed:
                  AnswerResult.answers.length == Question.questions.length ||
                      minutes == 0
                  ? () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.scoreScreen,
                        arguments: AnswerResult.answers,
                      );
                    }
                  : null,
              radiusCircular: 15,
              backgroundColor: AppColor.cafeBrown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width: width * .15),
                  Text(
                    AnswerResult.answers.length != Question.questions.length &&
                        minutes != 0 ?"عند انتهاء الوقت": "معرفة النتيجة",
                    style: AppStyle.whiteColorBold,
                  ),
                  Icon(
                    AnswerResult.answers.isNotEmpty
                        ? Icons.arrow_forward_ios
                        : null,
                    size: 30,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (seconds > 0) {
          seconds--;
        } else {
          timer?.cancel();
        }
      });
    });
  }
}
