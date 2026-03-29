class SurveyModel {
  Map<String, bool> hobbies = {
    'Phim ảnh': false, 'Thể thao': false, 'Âm nhạc': false, 'Du lịch': false
  };
  String satisfaction = 'Bình thường';
  String note = '';

  bool get hasHobby => hobbies.values.any((element) => element == true);
}