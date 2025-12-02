class Specializations {
  static List<String> specializations = [
    'جراحة عامة',
    "دكتور قلب",
    "دكتور أطفال",
    "دكتور عظام",
    'جراجة عيون',
    "دكتور النساء والتوليد",
    "دكتور باطنه",
    "دكتور أسنان",
    'انف واذن وحنجرة',
    "التجميلية والترميمية",
  ];

  static Map<String, dynamic> toJson() {
    return {"specializations": specializations};
  }

  static Specializations fromJson(Map<String, dynamic> json) {
    specializations = List<String>.from(json['specializations']);
    return Specializations();
  }
}
