import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/main.dart';

void main() {
  group('HomeScreen Tests', () {
    testWidgets('HomeScreen displays list of quizzes and random quiz button', (tester) async {
      await tester.pumpWidget(MaterialApp(home: HomeScreen()));

      // Verify that the app bar is displayed
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Quiz Master'), findsOneWidget);

      // Verify that the "Available Quizzes" heading is displayed
      expect(find.text('Available Quizzes'), findsOneWidget);

      // Verify that there are quiz items in the list
      expect(find.byType(ListView), findsOneWidget);
      expect(find.byType(Card), findsWidgets);
      
      // Updated to match new UI structure
      expect(find.byType(InkWell), findsWidgets);

      // Verify that the random quiz button is displayed
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.text('Start Random Quiz'), findsOneWidget);
    });

    testWidgets('Tapping on a quiz navigates to QuizScreen', (tester) async {
      await tester.pumpWidget(MaterialApp(home: HomeScreen()));

      // Find the first quiz item in the list
      final quizItem = find.byType(Card).first;

      // Simulate a tap on the quiz item
      await tester.tap(quizItem);
      await tester.pumpAndSettle();

      // Verify that we've navigated to the QuizScreen
      expect(find.byType(QuizScreen), findsOneWidget);
    });

    testWidgets('Tapping random quiz button navigates to QuizScreen', (tester) async {
      await tester.pumpWidget(MaterialApp(home: HomeScreen()));

      // Find the random quiz button
      final randomButton = find.byType(ElevatedButton);

      // Simulate a tap on the random quiz button
      await tester.tap(randomButton);
      await tester.pumpAndSettle();

      // Verify that we've navigated to the QuizScreen
      expect(find.byType(QuizScreen), findsOneWidget);
    });
  });

  group('QuizScreen Tests', () {
    testWidgets('QuizScreen displays question and options', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(MaterialApp(home: QuizScreen(quiz: quiz)));

      // Verify that the app bar is displayed with the quiz title
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Test Quiz'), findsOneWidget);

      // Verify that the score is displayed
      expect(find.text('Score: 0'), findsOneWidget);

      // Verify that the question number is displayed
      expect(find.text('Question 1 of 5'), findsOneWidget);

      // Verify that the question text is displayed
      expect(find.text('What is the capital of France?'), findsOneWidget);

      // Verify that the answer options are displayed
      expect(find.text('London'), findsOneWidget);
      expect(find.text('Berlin'), findsOneWidget);
      expect(find.text('Paris'), findsOneWidget);
      expect(find.text('Madrid'), findsOneWidget);
    });

    testWidgets('Selecting correct answer updates score and shows feedback', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(MaterialApp(home: QuizScreen(quiz: quiz)));

      // Find the correct answer option (Paris)
      final correctOption = find.widgetWithText(InkWell, 'Paris');

      // Simulate selecting the correct answer
      await tester.tap(correctOption);
      await tester.pumpAndSettle();

      // Verify that feedback is shown
      expect(find.text('Correct! Well done!'), findsOneWidget);

      // Verify that the score has increased
      expect(find.text('Score: 1'), findsOneWidget);
    });

    testWidgets('Selecting incorrect answer shows feedback', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(MaterialApp(home: QuizScreen(quiz: quiz)));

      // Find an incorrect answer option
      final incorrectOption = find.widgetWithText(InkWell, 'London');

      // Simulate selecting the incorrect answer
      await tester.tap(incorrectOption);
      await tester.pumpAndSettle();

      // Verify that feedback is shown with correct answer
      expect(find.text('The correct answer is: Paris'), findsOneWidget);
    });

    testWidgets('Completing quiz navigates to ResultsScreen', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(MaterialApp(home: QuizScreen(quiz: quiz)));

      // Answer all questions
      for (int i = 0; i < 5; i++) {
        // Find the correct answer for each question
        String correctAnswer;
        switch (i) {
          case 0:
            correctAnswer = 'Paris';
            break;
          case 1:
            correctAnswer = 'Mars';
            break;
          case 2:
            correctAnswer = 'Blue Whale';
            break;
          case 3:
            correctAnswer = 'Leonardo da Vinci';
            break;
          case 4:
            correctAnswer = 'Au';
            break;
          default:
            correctAnswer = '';
        }
        
        // Find and tap the correct answer
        final correctOption = find.widgetWithText(InkWell, correctAnswer);
        await tester.tap(correctOption);
        await tester.pumpAndSettle();

        // Proceed to next question
        final nextButton = find.byType(ElevatedButton);
        await tester.tap(nextButton);
        await tester.pumpAndSettle();
      }

      // Verify that we've navigated to the ResultsScreen
      expect(find.byType(ResultsScreen), findsOneWidget);
    });
  });

  group('ResultsScreen Tests', () {
    testWidgets('ResultsScreen displays score and feedback', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(
        MaterialApp(
          home: ResultsScreen(
            score: 3,
            totalQuestions: 5,
            quiz: quiz,
          ),
        ),
      );

      // Verify that the app bar is displayed
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Quiz Results'), findsOneWidget);

      // Verify that the quiz title is displayed
      expect(find.text('Test Quiz'), findsOneWidget);

      // Verify that the score is displayed
      expect(find.text('3/5'), findsOneWidget);
      expect(find.text('60%'), findsOneWidget);

      // Verify that the feedback message is displayed
      expect(find.text('Not bad! Keep learning!'), findsOneWidget);
    });

    testWidgets('Retake quiz button navigates back to QuizScreen', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(
        MaterialApp(
          home: ResultsScreen(
            score: 3,
            totalQuestions: 5,
            quiz: quiz,
          ),
        ),
      );

      // Find the retake quiz button
      final retakeButton = find.widgetWithText(ElevatedButton, 'Retake Quiz');

      // Simulate a tap on the retake button
      await tester.tap(retakeButton);
      await tester.pumpAndSettle();

      // Verify that we've navigated back to the QuizScreen
      expect(find.byType(QuizScreen), findsOneWidget);
    });

    testWidgets('Home button navigates back to HomeScreen', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(
        MaterialApp(
          home: ResultsScreen(
            score: 3,
            totalQuestions: 5,
            quiz: quiz,
          ),
        ),
      );

      // Find the home button
      final homeButton = find.widgetWithText(ElevatedButton, 'Home');

      // Simulate a tap on the home button
      await tester.tap(homeButton);
      await tester.pumpAndSettle();

      // Verify that we've navigated back to the HomeScreen
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });

  // Add tests for the new AnswerReviewScreen
  group('AnswerReviewScreen Tests', () {
    testWidgets('AnswerReviewScreen displays questions and answers', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(
        MaterialApp(
          home: AnswerReviewScreen(
            score: 3,
            totalQuestions: 5,
            quiz: quiz,
          ),
        ),
      );

      // Verify that the app bar is displayed
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Answer Review'), findsOneWidget);

      // Verify that the quiz title is displayed
      expect(find.text('Test Quiz'), findsOneWidget);

      // Verify that the score is displayed
      expect(find.text('Your Score: 3/5'), findsOneWidget);

      // Verify that question items are displayed
      expect(find.byType(Card), findsWidgets);
      expect(find.byType(AnswerReviewItem), findsWidgets);
    });

    testWidgets('Back to Home button navigates to HomeScreen', (tester) async {
      final quiz = Quiz(id: 1, title: 'Test Quiz', difficulty: 'Easy');
      await tester.pumpWidget(
        MaterialApp(
          home: AnswerReviewScreen(
            score: 3,
            totalQuestions: 5,
            quiz: quiz,
          ),
        ),
      );

      // Find the back to home button
      final homeButton = find.widgetWithText(ElevatedButton, 'Back to Home');

      // Simulate a tap on the home button
      await tester.tap(homeButton);
      await tester.pumpAndSettle();

      // Verify that we've navigated back to the HomeScreen
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });

  // Add tests for the Question class
  group('Question Class Tests', () {
    test('Question initializes correctly', () {
      final question = Question(
        text: 'Test Question',
        options: ['Option 1', 'Option 2', 'Option 3', 'Option 4'],
        correctAnswer: 'Option 2',
        index: 0,
      );

      expect(question.text, 'Test Question');
      expect(question.options.length, 4);
      expect(question.correctAnswer, 'Option 2');
      expect(question.index, 0);
      expect(question.userAnswer, null);
    });

    test('Question can set user answer', () {
      final question = Question(
        text: 'Test Question',
        options: ['Option 1', 'Option 2', 'Option 3', 'Option 4'],
        correctAnswer: 'Option 2',
        index: 0,
      );

      question.userAnswer = 'Option 3';
      expect(question.userAnswer, 'Option 3');
    });
  });

  // Add tests for the Quiz class
  group('Quiz Class Tests', () {
    test('Quiz initializes correctly', () {
      final quiz = Quiz(
        id: 1,
        title: 'Test Quiz',
        difficulty: 'Medium',
      );

      expect(quiz.id, 1);
      expect(quiz.title, 'Test Quiz');
      expect(quiz.difficulty, 'Medium');
    });
  });
}

Quiz({required int id, required String title, required String difficulty}) {
}
