class StageContent {
  /// stageIndex: 0..3
  static Map<String, dynamic> get(int stageIndex) {
    switch (stageIndex) {
      case 0:
        return {
          "titleAr": "تعريف الإنفوجرافيك",
          "titleEn": "Infographic Definition",
          "pointsAr": const [
            "الإنفوجرافيك هو تمثيل بصري للمعلومات والبيانات.",
            "يجمع بين النصوص المختصرة والرسوم والأيقونات والصور.",
            "يساعد على تبسيط البيانات المعقدة وعرضها بشكل سريع.",
            "يستخدم في التعليم والتسويق والإعلام لشرح الأفكار بوضوح.",
            "كلما كان التصميم منظمًا وألوانه مناسبة كان أكثر فاعلية."
          ],
          "pointsEn": const [
            "An infographic is a visual representation of information and data.",
            "It combines short text with graphics, icons, and images.",
            "It helps simplify complex data and present it quickly.",
            "Used in education, marketing, and media to explain ideas clearly.",
            "Good structure and colors make it more effective."
          ],
        };


      case 1:
        return {
          "titleAr": "أهمية الإنفوجرافيك",
          "titleEn": "Importance of Infographics",
          "pointsAr": const [
            "يبسط المعلومات المعقدة ويجعلها أسهل للفهم.",
            "يجذب الانتباه بسرعة مقارنة بالنصوص الطويلة.",
            "يساعد على التذكر لأن الدماغ يتعامل مع الصور بسرعة.",
            "يسهل المقارنة بين الأرقام والبيانات.",
            "يدعم التعلم الذاتي ويزيد من تفاعل المتعلم."
          ],
          "pointsEn": const [
            "Simplifies complex information and makes it easier to understand.",
            "Grabs attention faster than long text.",
            "Improves recall because the brain processes visuals quickly.",
            "Helps compare numbers and data effectively.",
            "Supports self-learning and increases learner engagement."
          ],
        };


      case 2:
        return {
          "titleAr": "مزايا الإنفوجرافيك",
          "titleEn": "Advantages of Infographics",
          "pointsAr": const [
            "سرعة إيصال الفكرة في وقت قصير.",
            "زيادة التفاعل والمشاركة خصوصًا على السوشيال ميديا.",
            "تلخيص كمية كبيرة من المعلومات في مساحة صغيرة.",
            "تحسين الاستيعاب عبر الألوان والرموز والرسوم.",
            "مرن: يمكن طباعته أو نشره رقميًا بسهولة."
          ],
          "pointsEn": const [
            "Delivers the idea quickly in a short time.",
            "Boosts engagement and sharing, especially on social media.",
            "Summarizes a lot of information in a small space.",
            "Improves comprehension using colors, icons, and graphics.",
            "Flexible: easy to print or publish digitally."
          ],
        };


      default:
        return {
          "titleAr": "أدوات تصميم الإنفوجرافيك",
          "titleEn": "Infographic Design Tools",
          "pointsAr": const [
            "Canva: سهلة وبها قوالب جاهزة للمبتدئين.",
            "Piktochart: ممتازة للإنفوجرافيك والقوالب.",
            "Adobe Illustrator: احترافية للرسوم المتجهة والشعارات.",
            "PowerPoint: يمكن تصميم إنفوجرافيك بسيط بالأشكال والأيقونات.",
            "اختيار الأداة يعتمد على الهدف ومستوى المصمم."
          ],
          "pointsEn": const [
            "Canva: easy with ready templates for beginners.",
            "Piktochart: great for infographics and templates.",
            "Adobe Illustrator: professional for vector graphics and logos.",
            "PowerPoint: can create simple infographics using shapes and icons.",
            "Tool choice depends on your goal and design level."
          ],
        };
    }
  }
}
