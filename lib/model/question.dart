class Question {
  final String question;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  static List<Question> questions = [
    /// 🕌 السيرة النبوية والصحابة (20)


    Question(
      question: "من هو أول نبي؟",
      options: ["آدم", "نوح", "إبراهيم", "موسى"],
      correctIndex: 0,
    ),
    Question(
      question: "من هو خاتم الأنبياء؟",
      options: ["عيسى", "موسى", "محمد ﷺ", "إبراهيم"],
      correctIndex: 2,
    ),
    Question(
      question: "كم عدد الصلوات؟",
      options: ["3", "5", "6", "4"],
      correctIndex: 1,
    ),
    Question(
      question: "من هو أول خليفة؟",
      options: ["علي", "عثمان", "أبو بكر", "عمر"],
      correctIndex: 2,
    ),
    Question(
      question: "من هو الفاروق؟",
      options: ["عثمان", "علي", "عمر بن الخطاب", "أبو بكر"],
      correctIndex: 2,
    ),
    Question(
      question: "أين ولد النبي ﷺ؟",
      options: ["المدينة", "الشام", "مكة", "الطائف"],
      correctIndex: 2,
    ),
    Question(
      question: "عدد لاعبي كرة القدم؟",
      options: ["10", "11", "12", "9"],
      correctIndex: 1,
    ),
    Question(
      question: "من فاز بكأس العالم 2022؟",
      options: ["فرنسا", "البرازيل", "الأرجنتين", "ألمانيا"],
      correctIndex: 2,
    ),
    Question(
      question: "مدة المباراة؟",
      options: ["80", "90", "100", "70"],
      correctIndex: 1,
    ),
    Question(
      question: "رياضة المضرب؟",
      options: ["كرة قدم", "تنس", "سباحة", "جري"],
      correctIndex: 1,
    ),
    Question(
      question: "عدد لاعبي السلة؟",
      options: ["4", "5", "6", "7"],
      correctIndex: 1,
    ),
    Question(
      question: "رياضة السباحة؟",
      options: ["برية", "جبلية", "مائية", "هوائية"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي غزوة بدر؟",
      options: ["صلح", "هجرة", "أول معركة", "فتح مكة"],
      correctIndex: 2,
    ),
    Question(
      question: "ما اسم زوجة النبي الأولى؟",
      options: ["خديجة", "عائشة", "حفصة", "سودة"],
      correctIndex: 0,
    ),
    Question(
      question: "كم عدد سور القرآن؟",
      options: ["114", "100", "120", "90"],
      correctIndex: 0,
    ),
    Question(
      question: "من هو نبي الله الذي ابتلعه الحوت؟",
      options: ["يونس", "موسى", "إبراهيم", "نوح"],
      correctIndex: 0,
    ),
    Question(
      question: "في أي شهر رمضان؟",
      options: ["7", "8", "9", "10"],
      correctIndex: 2,
    ),
    Question(
      question: "أكبر كوكب؟",
      options: ["زحل", "المشتري", "المريخ", "الأرض"],
      correctIndex: 1,
    ),
    Question(
      question: "وحدة الطاقة؟",
      options: ["وات", "أمبير", "جول", "نيوتن"],
      correctIndex: 2,
    ),
    Question(
      question: "الغاز الذي نتنفسه؟",
      options: ["CO2", "نيتروجين", "أكسجين", "هيدروجين"],
      correctIndex: 2,
    ),
    Question(
      question: "مركز الخلية؟",
      options: ["غشاء", "نواة", "سيتوبلازم", "عضية"],
      correctIndex: 1,
    ),
    Question(
      question: "سرعة الضوء؟",
      options: ["200 ألف", "150 ألف", "300 ألف", "100 ألف"],
      correctIndex: 2,
    ),
    Question(
      question: "من هو أول من أسلم من الرجال؟",
      options: ["عمر", "عثمان", "أبو بكر", "علي"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي غزوة أحد؟",
      options: ["هزيمة", "معركة", "صلح", "فتح"],
      correctIndex: 1,
    ),

    /// ⚽ رياضة (10)

    Question(
      question: "من أول مؤذن؟",
      options: ["بلال", "عمر", "علي", "سعد"],
      correctIndex: 0,
    ),
    Question(
      question: "ما هي الهجرة؟",
      options: ["حرب", "انتقال للمدينة", "عبادة", "صلح"],
      correctIndex: 1,
    ),
    Question(
      question: "من هو صاحب الهجرة مع النبي؟",
      options: ["علي", "عثمان", "أبو بكر", "عمر"],
      correctIndex: 2,
    ),
    Question(
      question: "من هو أول شهيد في الإسلام؟",
      options: ["سمية", "خديجة", "عائشة", "فاطمة"],
      correctIndex: 0,
    ),
    Question(
      question: "رياضة الجري؟",
      options: ["قتال", "سباق", "ماء", "كرة"],
      correctIndex: 1,
    ),
    Question(
      question: "ميسي يلعب في؟",
      options: ["تنس", "سلة", "كرة قدم", "سباحة"],
      correctIndex: 2,
    ),
    Question(
      question: "الأولمبياد تقام؟",
      options: ["دولة واحدة", "مدينة", "دول مختلفة", "قارة"],
      correctIndex: 2,
    ),
    Question(
      question: "التنس يعتمد على؟",
      options: ["قدم", "يد", "مضرب", "جري"],
      correctIndex: 2,
    ),

    /// 🔬 فيزياء
    Question(
      question: "أسرع شيء؟",
      options: ["الصوت", "الماء", "الضوء", "الهواء"],
      correctIndex: 2,
    ),
    Question(
      question: "وحدة القوة؟",
      options: ["جول", "نيوتن", "وات", "أمبير"],
      correctIndex: 1,
    ),
    Question(
      question: "رمز الماء؟",
      options: ["CO2", "O2", "H2O", "NaCl"],
      correctIndex: 2,
    ),
    Question(
      question: "عدد الكواكب؟",
      options: ["7", "9", "8", "10"],
      correctIndex: 2,
    ),
    Question(
      question: "الجهاز التنفسي؟",
      options: ["هضمي", "تنفسي", "دوري", "عصبي"],
      correctIndex: 1,
    ),
    Question(
      question: "أين تقع الكعبة؟",
      options: ["المدينة", "مكة", "الشام", "اليمن"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي غزوة حنين؟",
      options: ["هجرة", "فتح", "معركة", "صلح"],
      correctIndex: 2,
    ),
    Question(
      question: "من هو حمزة بن عبد المطلب؟",
      options: ["أسد الله", "الفاروق", "الصديق", "الخليفة"],
      correctIndex: 0,
    ),
    Question(
      question: "في أي شهر رمضان؟",
      options: ["7", "8", "9", "10"],
      correctIndex: 2,
    ),
    Question(
      question: "أكبر كوكب؟",
      options: ["زحل", "المشتري", "المريخ", "الأرض"],
      correctIndex: 1,
    ),
    Question(
      question: "وحدة الطاقة؟",
      options: ["وات", "أمبير", "جول", "نيوتن"],
      correctIndex: 2,
    ),
    Question(
      question: "الغاز الذي نتنفسه؟",
      options: ["CO2", "نيتروجين", "أكسجين", "هيدروجين"],
      correctIndex: 2,
    ),
    Question(
      question: "مركز الخلية؟",
      options: ["غشاء", "نواة", "سيتوبلازم", "عضية"],
      correctIndex: 1,
    ),
    Question(
      question: "سرعة الضوء؟",
      options: ["200 ألف", "150 ألف", "300 ألف", "100 ألف"],
      correctIndex: 2,
    ),

    /// 🌍 جغرافيا
    Question(
      question: "عاصمة مصر؟",
      options: ["الإسكندرية", "القاهرة", "أسوان", "المنصورة"],
      correctIndex: 1,
    ),
    Question(
      question: "أكبر قارة؟",
      options: ["أفريقيا", "آسيا", "أوروبا", "أمريكا"],
      correctIndex: 1,
    ),
    Question(
      question: "أكبر محيط؟",
      options: ["الأطلسي", "الهندي", "الهادئ", "المتجمد"],
      correctIndex: 2,
    ),
    Question(
      question: "عاصمة فرنسا؟",
      options: ["روما", "مدريد", "باريس", "برلين"],
      correctIndex: 2,
    ),
    Question(
      question: "أكبر دولة؟",
      options: ["روسيا", "الصين", "كندا", "أمريكا"],
      correctIndex: 0,
    ),
    Question(
      question: "نهر النيل في؟",
      options: ["أفريقيا", "آسيا", "أوروبا", "أمريكا"],
      correctIndex: 0,
    ),
    Question(
      question: "عاصمة اليابان؟",
      options: ["سيول", "طوكيو", "بكين", "بانكوك"],
      correctIndex: 1,
    ),
    Question(
      question: "الصحراء الكبرى؟",
      options: ["أفريقيا", "آسيا", "أوروبا", "أمريكا"],
      correctIndex: 0,
    ),
    Question(
      question: "أصغر قارة؟",
      options: ["أوروبا", "أستراليا", "أفريقيا", "آسيا"],
      correctIndex: 1,
    ),
    Question(
      question: "أين تقع السعودية؟",
      options: ["أفريقيا", "آسيا", "أوروبا", "أمريكا"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة مصر؟",
      options: ["الإسكندرية", "القاهرة", "الجيزة", "أسوان"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة فرنسا؟",
      options: ["ليون", "مارسيليا", "باريس", "نيس"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة ألمانيا؟",
      options: ["برلين", "ميونخ", "فرانكفورت", "هامبورغ"],
      correctIndex: 0,
    ),
    Question(
      question: "ما هي عاصمة إيطاليا؟",
      options: ["ميلانو", "نابولي", "روما", "تورينو"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة إنجلترا؟",
      options: ["مانشستر", "ليفربول", "برمنغهام", "لندن"],
      correctIndex: 3,
    ),
    Question(
      question: "ما هي عاصمة السعودية؟",
      options: ["جدة", "الرياض", "مكة", "المدينة"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة تركيا؟",
      options: ["إسطنبول", "أنقرة", "إزمير", "أنطاليا"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة اليابان؟",
      options: ["كيوتو", "أوساكا", "طوكيو", "هيروشيما"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة كندا؟",
      options: ["تورونتو", "مونتريال", "أوتاوا", "فانكوفر"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة الولايات المتحدة؟",
      options: ["نيويورك", "واشنطن", "لوس أنجلوس", "شيكاغو"],
      correctIndex: 1,
    ),

    Question(
      question: "ما هي عاصمة ألبانيا؟",
      options: ["تيرانا", "أثينا", "بلغراد", "صوفيا"],
      correctIndex: 0,
    ),
    Question(
      question: "ما هي عاصمة أيسلندا؟",
      options: ["أوسلو", "ريكيافيك", "هلسنكي", "كوبنهاجن"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة سلوفينيا؟",
      options: ["زغرب", "ليوبليانا", "بلغراد", "بودغوريتسا"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة لوكسمبورغ؟",
      options: ["بروكسل", "باريس", "لوكسمبورغ", "برن"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة جورجيا؟",
      options: ["تبليسي", "يريفان", "باكو", "أنقرة"],
      correctIndex: 0,
    ),
    Question(
      question: "ما هي عاصمة أرمينيا؟",
      options: ["تبليسي", "بغداد", "يريفان", "دمشق"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة كوسوفو؟",
      options: ["سكوبيه", "بلغراد", "تيرانا", "بريشتينا"],
      correctIndex: 3,
    ),
    Question(
      question: "ما هي عاصمة مالطا؟",
      options: ["روما", "فاليتا", "أثينا", "نيقوسيا"],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي عاصمة أندورا؟",
      options: ["مدريد", "باريس", "أندورا لا فيلا", "برشلونة"],
      correctIndex: 2,
    ),
    Question(
      question: "ما هي عاصمة مونتينيغرو؟",
      options: ["سراييفو", "بلغراد", "بودغوريتسا", "تيرانا"],
      correctIndex: 2,
    ),


    Question(
  question: "ما هو علم النفس؟",
  options: [
  "علم الفلك",
  "علم دراسة السلوك والعقل",
  "علم الصخور",
  "علم النبات"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "من هو مؤسس التحليل النفسي؟",
  options: [
  "داروين",
  "فرويد",
  "أينشتاين",
  "بافلوف"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو تعريف الذاكرة؟",
  options: [
  "تنفس الجسم",
  "تخزين واسترجاع المعلومات",
  "هضم الطعام",
  "حركة العضلات"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو الإدراك؟",
  options: [
  "تفسير الدماغ للمثيرات",
  "النوم",
  "الحركة",
  "التنفس"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو الشعور بالخوف؟",
  options: [
  "ذاكرة",
  "انفعال",
  "تفكير منطقي",
  "مهارة"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو التعلم؟",
  options: [
  "تغير في السلوك نتيجة الخبرة",
  "النوم",
  "التنفس",
  "الهضم"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو الانتباه؟",
  options: [
  "تركيز العقل على شيء معين",
  "الحركة",
  "التنفس",
  "الهضم"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو السلوك؟",
  options: [
  "لون الشعر",
  "تصرفات الإنسان الظاهرة",
  "الطول",
  "شكل الجسم"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو الذكاء؟",
  options: [
  "قدرة على الفهم والتفكير",
  "قوة العضلات",
  "سرعة الجري",
  "طول القامة"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو القلق؟",
  options: [
  "انفعال سلبي",
  "نوم عميق",
  "فرح شديد",
  "ذاكرة قوية"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو الاكتئاب؟",
  options: [
  "كسور عظام",
  "اضطراب مزاجي",
  "مرض جلدي",
  "ضعف نظر"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو الإدراك الحسي؟",
  options: [
  "الهضم",
  "استقبال وتفسير الحواس",
  "النوم",
  "الجري"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو التعزيز؟",
  options: [
  "الأكل",
  "تقوية السلوك",
  "النوم",
  "كسر العظام"
  ],
  correctIndex: 1,
  ),
    Question(
  question: "ما هو التفكير؟",
  options: [
  "نشاط عقلي",
  "تنفس",
  "هضم",
  "نشاط جسدي"
  ],
  correctIndex: 0,
  ),
    Question(
  question: "ما هو علم النفس؟",
  options: [
  "علم المعادن",
  "علم السلوك والعقل",
  "علم النجوم",
  "علم الجبال"
  ],
  correctIndex: 1,
  ),


    Question(
      question: "ما هو الدافع (Motivation)؟",
      options: [
        "عملية تنفس",
        "قوة داخلية تدفع السلوك",
        "هضم الطعام",
        "حركة العضلات"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هو مفهوم الشخصية؟",
      options: [
        "شكل الجسم",
        "مجموعة صفات وسلوكيات الفرد",
        "لون العين",
        "الطول"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هو الانفعال؟",
      options: [
        "استجابة نفسية وجسدية",
        "هضم الطعام",
        "تنفس",
        "نوم"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو الوعي؟",
      options: [
        "فقدان الإدراك",
        "إدراك الإنسان لذاته وبيئته",
        "النوم",
        "النسيان"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هو اللاوعي عند فرويد؟",
      options: [
        "أفكار مكبوتة غير مدركة",
        "حركة العضلات",
        "عملية الهضم",
        "النوم العميق فقط"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو التعلم الشرطي الكلاسيكي؟",
      options: [
        "تعلم بالمكافأة",
        "ارتباط مثير باستجابة",
        "حفظ بدون فهم",
        "النوم"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "من هو بافلوف؟",
      options: [
        "عالم فيزياء",
        "عالم نفس",
        "عالم أحياء اكتشف التعلم الشرطي",
        "عالم فلك"
      ],
      correctIndex: 2,
    ),
    Question(
      question: "ما هو القلق النفسي؟",
      options: [
        "راحة نفسية",
        "توتر وخوف مستمر",
        "سعادة",
        "نوم"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هي الدافعية الداخلية؟",
      options: [
        "نوم",
        "دافع من داخل الفرد",
        "أكل",
        "رياضة"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هو الإدراك الاجتماعي؟",
      options: [
        "تفسير سلوك الآخرين",
        "السباحة",
        "الجري",
        "الأكل"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو التكيف النفسي؟",
      options: [
        "التأقلم مع البيئة",
        "النوم",
        "الأكل",
        "الجري"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو الغضب؟",
      options: [
        "انفعال سلبي قوي",
        "نوم",
        "هضم",
        "ذاكرة"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو التحليل النفسي؟",
      options: [
        "نظرية فرويد لفهم النفس",
        "علم الفلك",
        "علم النبات",
        "علم الصخور"
      ],
      correctIndex: 0,
    ),
    Question(
      question: "ما هو السلوك المكتسب؟",
      options: [
        "سلوك يولد به الإنسان",
        "سلوك يتم تعلمه من البيئة",
        "لون العين",
        "الطول"
      ],
      correctIndex: 1,
    ),
    Question(
      question: "ما هو الإدراك الحسي؟",
      options: [
        "تفسير الدماغ للمعلومات الحسية",
        "النوم",
        "الأكل",
        "الجري"
      ],
      correctIndex: 0,
    ),





  ];
}
