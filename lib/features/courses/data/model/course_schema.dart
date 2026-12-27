import 'package:firebase_ai/firebase_ai.dart';

/// Schema given to the generative model. Keep this in sync with
/// CourseModel.fromJson / LessonModel.fromJson: every field the model
/// is NOT asked for here will simply never appear in the JSON those
/// factories parse.
final courseSchema = Schema.object(
  properties: {
    'name': Schema.string(description: 'Course title'),
    'article': Schema.string(description: 'Short course summary'),
    'lessons': Schema.array(
      items: Schema.object(
        properties: {
          'title': Schema.string(description: 'Lesson title'),
          'article': Schema.string(description: 'Full lesson text'),
          'links': Schema.array(
            items: Schema.string(),
            description: 'Optional reference links for the lesson',
          ),
        },
        optionalProperties: ['links'],
      ),
    ),
  },
);