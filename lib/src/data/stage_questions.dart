import '../models/difficulty.dart';
import '../models/question.dart';

class StageQuestions {
  // =========================
  // STAGE 1: Definition
  // =========================
  static List<Question> s1() => [
    _q(
      id: "s1_q1",
      ar: "ما المقصود بالإنفوجرافيك؟",
      en: "What is an infographic?",
      correctAr: "تمثيل بصري للمعلومات والبيانات",
      correctEn: "A visual representation of information and data",
      distractorsAr: const ["لغة برمجة", "ملف صوتي", "نظام تشغيل"],
      distractorsEn: const ["A programming language", "An audio file", "An operating system"],
      tfAr: const [
        "يعرض المعلومات بصريًا",
        "قد يستخدم أيقونات ورسوم",
        "لا يحتوي أي نص أبدًا"
      ],
      tfEn: const [
        "Presents information visually",
        "May use icons and graphics",
        "Never contains any text"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s1_q2",
      ar: "أي العناصر التالية قد يتكون منها الإنفوجرافيك؟",
      en: "Which elements can an infographic include?",
      correctAr: "نصوص + صور + رسوم",
      correctEn: "Text + images + graphics",
      distractorsAr: const ["كود فقط", "صوت فقط", "فيديو فقط"],
      distractorsEn: const ["Only code", "Only audio", "Only video"],
      tfAr: const [
        "قد يحتوي مخططات بيانية",
        "يمكن أن يستخدم ألوانًا",
        "يمنع عرض الأرقام"
      ],
      tfEn: const [
        "Can include charts",
        "Can use colors",
        "Prevents showing numbers"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s1_q3",
      ar: "الهدف الأساسي من الإنفوجرافيك هو…",
      en: "The main goal of an infographic is…",
      correctAr: "توصيل الفكرة بسرعة وبوضوح",
      correctEn: "Deliver ideas quickly and clearly",
      distractorsAr: const ["زيادة التعقيد", "إخفاء البيانات", "إلغاء الصور"],
      distractorsEn: const ["Increase complexity", "Hide data", "Remove images"],
      tfAr: const [
        "يساعد على الفهم السريع",
        "يجذب الانتباه",
        "يجعل القراءة أبطأ دائمًا"
      ],
      tfEn: const [
        "Helps quick understanding",
        "Attracts attention",
        "Always makes reading slower"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s1_q4",
      ar: "الإنفوجرافيك يُستخدم عادةً لعرض…",
      en: "Infographics are usually used to present…",
      correctAr: "معلومات وبيانات",
      correctEn: "Information and data",
      distractorsAr: const ["موسيقى فقط", "ألعاب فقط", "أوامر نظام فقط"],
      distractorsEn: const ["Only music", "Only games", "Only system commands"],
      tfAr: const [
        "قد يعرض أرقامًا وإحصاءات",
        "يختصر المعلومات",
        "يمنع مشاركة المحتوى"
      ],
      tfEn: const [
        "May show numbers and statistics",
        "Summarizes information",
        "Prevents sharing content"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s1_q5",
      ar: "ميزة الإنفوجرافيك أنه يساعد على…",
      en: "A key benefit of infographics is that they help…",
      correctAr: "تبسيط المعلومات المعقدة",
      correctEn: "Simplify complex information",
      distractorsAr: const ["تعقيد المحتوى", "إلغاء الصور", "تقليل الفهم"],
      distractorsEn: const ["Complicate content", "Remove images", "Reduce understanding"],
      tfAr: const [
        "يسهل استيعاب الفكرة",
        "يمكن استخدامه في التعليم",
        "لا يصلح إلا للتسلية"
      ],
      tfEn: const [
        "Makes ideas easier to grasp",
        "Can be used in education",
        "Only works for entertainment"
      ],
      tfAns: const [true, true, false],
    ),
  ];

  // =========================
  // STAGE 2: Importance
  // =========================
  static List<Question> s2() => [
    _q(
      id: "s2_q1",
      ar: "لماذا يُعد الإنفوجرافيك مهمًا؟",
      en: "Why are infographics important?",
      correctAr: "يبسط البيانات ويجعلها أسهل للفهم",
      correctEn: "They simplify data and make it easier to understand",
      distractorsAr: const ["يزيد التعقيد", "يمنع التذكر", "يقلل التفاعل"],
      distractorsEn: const ["They add complexity", "They prevent recall", "They reduce engagement"],
      tfAr: const [
        "يساعد على الفهم",
        "يجذب الانتباه",
        "لا يفيد في التعليم"
      ],
      tfEn: const [
        "Helps understanding",
        "Attracts attention",
        "Not useful in education"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s2_q2",
      ar: "أهمية الإنفوجرافيك تظهر عندما…",
      en: "Infographics are especially useful when…",
      correctAr: "توجد بيانات كثيرة تحتاج تلخيصًا",
      correctEn: "There is lots of data that needs summarizing",
      distractorsAr: const ["لا توجد بيانات", "لا يوجد جمهور", "لا توجد صور"],
      distractorsEn: const ["There is no data", "There is no audience", "No images exist"],
      tfAr: const [
        "يسهل المقارنة بين المعلومات",
        "يساعد على التذكر",
        "يمنع التعلم الذاتي"
      ],
      tfEn: const [
        "Helps compare information",
        "Improves recall",
        "Prevents self-learning"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s2_q3",
      ar: "يساعد الإنفوجرافيك في…",
      en: "Infographics help in…",
      correctAr: "جذب الانتباه للمعلومة بسرعة",
      correctEn: "Grabbing attention to information quickly",
      distractorsAr: const ["إخفاء الرسالة", "إلغاء الألوان", "تعقيد النص"],
      distractorsEn: const ["Hiding the message", "Removing colors", "Complicating text"],
      tfAr: const [
        "يجعل المحتوى جذابًا",
        "يساعد على توصيل الرسالة",
        "يجعل الفهم أصعب دائمًا"
      ],
      tfEn: const [
        "Makes content engaging",
        "Helps deliver the message",
        "Always makes understanding harder"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s2_q4",
      ar: "من فوائد الإنفوجرافيك في التعلم أنه…",
      en: "In learning, infographics are useful because they…",
      correctAr: "تحسن الاستيعاب وتساعد على التذكر",
      correctEn: "Improve comprehension and help memory",
      distractorsAr: const ["تمنع التذكر", "تطيل وقت الفهم", "تلغي الأمثلة"],
      distractorsEn: const ["Prevent memory", "Increase time to understand", "Remove examples"],
      tfAr: const [
        "قد يدعم التعلم الذاتي",
        "مفيد للطلاب",
        "لا يستخدم في التعليم"
      ],
      tfEn: const [
        "Can support self-learning",
        "Helpful for students",
        "Not used in education"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s2_q5",
      ar: "الإنفوجرافيك مهم لأنه…",
      en: "Infographics are important because they…",
      correctAr: "تعرض المعلومة بسرعة وبشكل منظم",
      correctEn: "Present information quickly and in an organized way",
      distractorsAr: const ["تزيد العشوائية", "تحذف الصور", "تمنع المشاركة"],
      distractorsEn: const ["Increase randomness", "Delete images", "Prevent sharing"],
      tfAr: const [
        "يسهل قراءة البيانات",
        "يختصر الوقت",
        "يقلل الوضوح دائمًا"
      ],
      tfEn: const [
        "Makes data easier to read",
        "Saves time",
        "Always reduces clarity"
      ],
      tfAns: const [true, true, false],
    ),
  ];

  // =========================
  // STAGE 3: Advantages
  // =========================
  static List<Question> s3() => [
    _q(
      id: "s3_q1",
      ar: "من مزايا الإنفوجرافيك أنه…",
      en: "One advantage of infographics is that they…",
      correctAr: "تساعد على الفهم السريع",
      correctEn: "Support quick understanding",
      distractorsAr: const ["تجعل الفهم أصعب", "تلغي التفاعل", "تمنع التذكر"],
      distractorsEn: const ["Make understanding harder", "Remove engagement", "Prevent recall"],
      tfAr: const [
        "توصل الفكرة بسرعة",
        "قد تكون مناسبة للسوشيال ميديا",
        "لا يمكن مشاركتها"
      ],
      tfEn: const [
        "Deliver ideas quickly",
        "Can be good for social media",
        "Cannot be shared"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s3_q2",
      ar: "ميزة “تلخيص المعلومات” تعني…",
      en: "The advantage of “summarizing information” means…",
      correctAr: "عرض معلومات كثيرة بشكل مختصر",
      correctEn: "Presenting lots of info in a concise way",
      distractorsAr: const ["زيادة صفحات القراءة", "إضافة نصوص طويلة", "إخفاء البيانات"],
      distractorsEn: const ["More pages to read", "Long paragraphs", "Hiding data"],
      tfAr: const [
        "تقلل وقت القراءة",
        "تساعد على التركيز",
        "تزيد التشتيت دائمًا"
      ],
      tfEn: const [
        "Reduce reading time",
        "Help focus",
        "Always increase distraction"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s3_q3",
      ar: "ميزة “جذب الانتباه” تحدث بسبب…",
      en: "The “attention-grabbing” benefit happens because of…",
      correctAr: "الألوان والرسوم والعناصر البصرية",
      correctEn: "Colors, graphics, and visual elements",
      distractorsAr: const ["غياب الصور", "نصوص مملة فقط", "عدم وجود ترتيب"],
      distractorsEn: const ["No images", "Only boring text", "No structure"],
      tfAr: const [
        "الألوان تساعد على الانتباه",
        "التباين يزيد الوضوح",
        "الصور تقلل الفهم دائمًا"
      ],
      tfEn: const [
        "Colors help attention",
        "Contrast improves clarity",
        "Images always reduce understanding"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s3_q4",
      ar: "من مزايا الإنفوجرافيك أنه…",
      en: "A benefit of infographics is that they…",
      correctAr: "تزيد التفاعل والمشاركة",
      correctEn: "Increase engagement and sharing",
      distractorsAr: const ["تمنع المشاركة", "تلغي التصميم", "تقلل الانتباه"],
      distractorsEn: const ["Prevent sharing", "Remove design", "Reduce attention"],
      tfAr: const [
        "قابل للمشاركة",
        "يناسب منصات التواصل",
        "لا يمكن طباعته"
      ],
      tfEn: const [
        "Shareable",
        "Good for social platforms",
        "Cannot be printed"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s3_q5",
      ar: "ميزة “تنظيم المعلومات” تعني…",
      en: "The advantage of “organizing information” means…",
      correctAr: "ترتيب الأفكار بشكل واضح وسهل",
      correctEn: "Arranging ideas clearly and easily",
      distractorsAr: const ["عرض عشوائي", "زيادة أخطاء", "إلغاء العناوين"],
      distractorsEn: const ["Random display", "More errors", "Removing headings"],
      tfAr: const [
        "يسهل المتابعة",
        "يجعل الفكرة أوضح",
        "يزيد الغموض دائمًا"
      ],
      tfEn: const [
        "Makes it easier to follow",
        "Makes the idea clearer",
        "Always increases ambiguity"
      ],
      tfAns: const [true, true, false],
    ),
  ];

  // =========================
  // STAGE 4: Design Tools
  // =========================
  static List<Question> s4() => [
    _q(
      id: "s4_q1",
      ar: "أي أداة تُستخدم لتصميم إنفوجرافيك بسهولة للمبتدئين؟",
      en: "Which tool is easy for beginners to design infographics?",
      correctAr: "Canva",
      correctEn: "Canva",
      distractorsAr: const ["Notepad", "Calculator", "Terminal"],
      distractorsEn: const ["Notepad", "Calculator", "Terminal"],
      tfAr: const [
        "Canva توفر قوالب جاهزة",
        "يمكن تصدير التصميم كصورة",
        "لا تدعم إدراج الصور"
      ],
      tfEn: const [
        "Canva provides templates",
        "You can export the design as an image",
        "It does not support inserting images"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s4_q2",
      ar: "أي أداة مناسبة للتصميم الاحترافي والرسوم المتجهة؟",
      en: "Which tool is suitable for professional vector design?",
      correctAr: "Adobe Illustrator",
      correctEn: "Adobe Illustrator",
      distractorsAr: const ["Video Player", "Text Editor", "Calculator"],
      distractorsEn: const ["Video Player", "Text Editor", "Calculator"],
      tfAr: const [
        "يدعم الرسوم المتجهة Vector",
        "مناسب للشعارات",
        "لا يدعم الطبقات"
      ],
      tfEn: const [
        "Supports vector graphics",
        "Good for logos",
        "Does not support layers"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s4_q3",
      ar: "أداة توفر قوالب متخصصة للإنفوجرافيك هي…",
      en: "A tool with infographic-focused templates is…",
      correctAr: "Piktochart",
      correctEn: "Piktochart",
      distractorsAr: const ["BIOS", "Command Prompt", "Device Manager"],
      distractorsEn: const ["BIOS", "Command Prompt", "Device Manager"],
      tfAr: const [
        "تركز على الإنفوجرافيك",
        "توفر قوالب",
        "لا تسمح بإضافة أيقونات"
      ],
      tfEn: const [
        "Focused on infographics",
        "Provides templates",
        "Does not allow adding icons"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s4_q4",
      ar: "PowerPoint يمكن استخدامه لـ…",
      en: "PowerPoint can be used to…",
      correctAr: "تصميم إنفوجرافيك بسيط بالأشكال",
      correctEn: "Create simple infographics using shapes",
      distractorsAr: const ["تشغيل نظام", "كتابة كود فقط", "حذف الصور من الملفات"],
      distractorsEn: const ["Run an OS", "Only write code", "Delete images from files"],
      tfAr: const [
        "يمكن إدراج أشكال وأيقونات",
        "يمكن ترتيب العناصر",
        "غير مناسب لأي تصميم"
      ],
      tfEn: const [
        "Can insert shapes and icons",
        "Can arrange elements",
        "Not suitable for any design"
      ],
      tfAns: const [true, true, false],
    ),
    _q(
      id: "s4_q5",
      ar: "اختيار أداة التصميم يعتمد على…",
      en: "Choosing a design tool depends on…",
      correctAr: "الهدف ومستوى المهارة ونوع التصميم",
      correctEn: "Goal, skill level, and design type",
      distractorsAr: const ["الصدفة فقط", "حجم الشاشة فقط", "لون الخلفية فقط"],
      distractorsEn: const ["Luck only", "Screen size only", "Background color only"],
      tfAr: const [
        "الأدوات تختلف في سهولة الاستخدام",
        "بعض الأدوات احترافية أكثر",
        "كل الأدوات متطابقة تمامًا"
      ],
      tfEn: const [
        "Tools differ in ease of use",
        "Some tools are more professional",
        "All tools are exactly the same"
      ],
      tfAns: const [true, true, false],
    ),
  ];

  // =========================
  // Helper builder
  // =========================
  // static Question _q({
  //   required String id,
  //   required String ar,
  //   required String en,
  //   required String correctAr,
  //   required String correctEn,
  //   required List<String> distractorsAr,
  //   required List<String> distractorsEn,
  //   required List<String> tfAr,
  //   required List<String> tfEn,
  //   required List<bool> tfAns,
  // }) {
  //   final optionsAr = [correctAr, ...distractorsAr];
  //   final optionsEn = [correctEn, ...distractorsEn];
  //
  //   return Question(
  //     id: id,
  //     variants: {
  //       // مبتدئ: اختيارين فقط
  //       Difficulty.easy: QuestionVariant.mcq(
  //         promptAr: ar,
  //         promptEn: en,
  //         optionsAr: [optionsAr[0], optionsAr[1]],
  //         optionsEn: [optionsEn[0], optionsEn[1]],
  //         correctIndex: 0,
  //       ),
  //
  //       // متوسط: 4 اختيارات
  //       Difficulty.medium: QuestionVariant.mcq(
  //         promptAr: ar,
  //         promptEn: en,
  //         optionsAr: [optionsAr[0], optionsAr[1], optionsAr[2], optionsAr[3]],
  //         optionsEn: [optionsEn[0], optionsEn[1], optionsEn[2], optionsEn[3]],
  //         correctIndex: 0,
  //       ),
  //
  //       // متقدم: صح/غلط (3 عبارات)
  //       Difficulty.hard: QuestionVariant.trueFalseGroup(
  //         promptAr: "حددي صحة العبارات:",
  //         promptEn: "Mark the statements as True/False:",
  //         statementsAr: [tfAr[0], tfAr[1], tfAr[2]],
  //         statementsEn: [tfEn[0], tfEn[1], tfEn[2]],
  //         answers: tfAns,
  //       ),
  //
  //       // متقدم جدًا: MCQ أصعب (4 اختيارات) بنفس correctIndex رقم
  //       Difficulty.expert: QuestionVariant.mcq(
  //         promptAr: "$ar (اختاري الأدق)",
  //         promptEn: "$en (choose the most accurate)",
  //         optionsAr: [optionsAr[0], optionsAr[1], optionsAr[2], optionsAr[3]],
  //         optionsEn: [optionsEn[0], optionsEn[1], optionsEn[2], optionsEn[3]],
  //         correctIndex: 0,
  //       ),
  //     },
  //   );
  // }
  static Question _q({
    required String id,
    required String ar,
    required String en,
    required String correctAr,
    required String correctEn,
    required List<String> distractorsAr,
    required List<String> distractorsEn,
    required List<String> tfAr,
    required List<String> tfEn,
    required List<bool> tfAns,
  }) {
    // -------------------------
    // EASY: correct + 1 distractor
    // -------------------------
    final easyOptionsAr = [correctAr, distractorsAr.first]..shuffle();
    final easyOptionsEn = [correctEn, distractorsEn.first]..shuffle();

    final easyCorrectIndexAr = easyOptionsAr.indexOf(correctAr);
    final easyCorrectIndexEn = easyOptionsEn.indexOf(correctEn);

    // المفروض يكونوا نفس المكان لأن الترتيب لازم يفضل مطابق بين العربي والإنجليزي
    // لذلك نبني shuffle واحد مش اثنين منفصلين
    final easyOrder = [0, 1]..shuffle();
    final easyFinalAr = easyOrder.map((i) {
      if (i == 0) return correctAr;
      return distractorsAr.first;
    }).toList();
    final easyFinalEn = easyOrder.map((i) {
      if (i == 0) return correctEn;
      return distractorsEn.first;
    }).toList();
    final easyCorrectIndex = easyOrder.indexOf(0);

    // -------------------------
    // MEDIUM / EXPERT: correct + 3 distractors
    // -------------------------
    final allAr = [correctAr, ...distractorsAr];
    final allEn = [correctEn, ...distractorsEn];

    final order = List<int>.generate(allAr.length, (i) => i)..shuffle();

    final shuffledAr = order.map((i) => allAr[i]).toList();
    final shuffledEn = order.map((i) => allEn[i]).toList();

    final correctIndex = order.indexOf(0);

    return Question(
      id: id,
      variants: {
        Difficulty.easy: QuestionVariant.mcq(
          promptAr: ar,
          promptEn: en,
          optionsAr: easyFinalAr,
          optionsEn: easyFinalEn,
          correctIndex: easyCorrectIndex,
        ),

        Difficulty.medium: QuestionVariant.mcq(
          promptAr: ar,
          promptEn: en,
          optionsAr: shuffledAr,
          optionsEn: shuffledEn,
          correctIndex: correctIndex,
        ),

        Difficulty.hard: QuestionVariant.trueFalseGroup(
          promptAr: "حددي صحة العبارات:",
          promptEn: "Mark the statements as True/False:",
          statementsAr: [tfAr[0], tfAr[1], tfAr[2]],
          statementsEn: [tfEn[0], tfEn[1], tfEn[2]],
          answers: tfAns,
        ),

        Difficulty.expert: QuestionVariant.mcq(
          promptAr: "$ar (اختاري الأدق)",
          promptEn: "$en (choose the most accurate)",
          optionsAr: shuffledAr,
          optionsEn: shuffledEn,
          correctIndex: correctIndex,
        ),
      },
    );
  }
}