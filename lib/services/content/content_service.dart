import '../../models/gov_service.dart';
import '../../models/lesson.dart';
import '../../models/quiz_question.dart';

abstract class ContentService {
  List<Lesson> lessons();
  Lesson lessonById(String id);

  List<GovServiceInfo> services();
  GovServiceInfo serviceById(String id);

  List<QuizQuestion> quizQuestions();
}

