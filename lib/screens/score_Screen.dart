import 'package:flutter/material.dart';
import '../model/question.dart';
import '../model/scoreResult.dart';
import '../model/score_Screen.dart';
import '../utils/app_color.dart';
import '../utils/app_style.dart';

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {

  @override
  Widget build(BuildContext context) {
    List<AnswerResult> answers =
        ModalRoute.of(context)!.settings.arguments as List<AnswerResult>;
    List<AnswerResult> wrongAnswers =
    answers.where((a) => a.userAnswer != a.correctAnswer).toList();
    var result = score(answers);
    var size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("النتيجة"),
        centerTitle: true,
        backgroundColor: AppColor.beigeColor2,
      ),
      backgroundColor: AppColor.beigeColor2,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * .03,
          vertical: size.height * .03,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * .03,
                  vertical: size.height * .02,
                ),
                decoration: BoxDecoration(
                  color: AppColor.beigeColor1,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(width: 1, color: AppColor.cafeBrown),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("✔️ صح: ${result.correct}"),
                    Text("❌ غلط: ${result.wrong}"),
                  ],
                ),
              ),
              SizedBox(height: size.height * .02),
              SizedBox(
                height: size.height * .4,
                child: ListView.builder(
                  itemCount: wrongAnswers.length,
                  itemBuilder: (context, index) {
                    var ans = wrongAnswers[index];
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: size.height * .01),
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * .03,
                        vertical: size.height * .02,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.beigeColor1,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(width: 1, color: AppColor.cafeBrown),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(": السؤال", style: AppStyle.blackBrown15Bold),
                          Text(ans.question.question),
                          SizedBox(height: size.height * .01),
                          Text(": اختيارك", style: AppStyle.blackBrown15Bold),
                          Text(ans.userAnswer),
                          SizedBox(height: size.height * .01),
                          Text(
                            ": الاجابة الصحيحة",
                            style: AppStyle.blackBrown15Bold,
                          ),
                          Text(ans.correctAnswer),
                        ],
                      ),
                    );
                  },
                ),
              ),
             Container(height: size.height*.002,color: AppColor.cafeBrown,),
              SizedBox(height: size.height * .03),
              Container(
                width: size.width * .95,
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * .04,
                  vertical: size.height * .02,
                ),
                decoration: BoxDecoration(
                  color: AppColor.beigeColor1,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(width: 1, color: AppColor.cafeBrown),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "النتيجة",
                          style: AppStyle.blackBrown15Bold.copyWith(
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(width: size.width * .02),
                        const Icon(Icons.emoji_events, color: Colors.amber),
                      ],
                    ),
                    SizedBox(height: size.height * .02),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(size.width * .03),
                      decoration: BoxDecoration(

                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("📊 النسبة", style: AppStyle.blackBrown15Bold),
                          Text(
                            "${result.percent.toStringAsFixed(1)}%",
                            style: AppStyle.blackBrown18Bold.copyWith(
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: size.height * .015),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(size.width * .03),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("🏆 التقييم", style: AppStyle.blackBrown15Bold),
                          Text(
                            result.grade,
                            style: AppStyle.white18Bold.copyWith(
                              color: result.grade == "ممتاز"
                                  ? Colors.green
                                  : result.grade == "جيد"
                                  ? Colors.orange
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ScoreResult score(List<AnswerResult> answers) {
    int correct = 0;
    int wrong = 0;
    String grade;
    for (var answer in answers) {
      if (answer.userAnswer == answer.correctAnswer) {
        correct++;
      } else {
        wrong++;
      }
    }
    double percent = answers.isEmpty ? 0 : (correct / Question.questions.length) * 100;
    if (percent >= 80) {
      grade = "ممتاز";
    } else if (percent >= 50) {
      grade = "جيد";
    } else {
      grade = "ضعيف";
    }
    return ScoreResult(
      correct: correct,
      wrong: wrong,
      percent: percent,
      grade: grade,
    );
  }
}
