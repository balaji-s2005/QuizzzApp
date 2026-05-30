import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(
        primaryColor: Colors.indigo,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.light(
          primary: Colors.indigo,
          secondary: Colors.amber,
          surface: Colors.grey[100]!,
          background: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            fontFamily: 'Roboto',
          ),
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 3,
            backgroundColor: Colors.grey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<QuizData> quizzes = [
    QuizData(id: 1, title: 'General Knowledge', difficulty: 'Easy'),
    QuizData(id: 2, title: 'Science & Nature', difficulty: 'Medium'),
    QuizData(id: 3, title: 'History', difficulty: 'Hard'),
    QuizData(id: 4, title: 'Pop Culture', difficulty: 'Easy'),
    QuizData(id: 5, title: 'Geography', difficulty: 'Medium'),
  ];

   HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz Master'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Available Quizzes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: quizzes.length,
                itemBuilder: (context, index) {
                  return QuizItem(
                    quiz: quizzes[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(quiz: quizzes[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.shuffle),
              label: Text('Start Random Quiz'),
              onPressed: () {
                final random = Random();
                final randomQuiz = quizzes[random.nextInt(quizzes.length)];
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(quiz: randomQuiz),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizItem extends StatelessWidget {
  final QuizData quiz;
  final VoidCallback onTap;

  const QuizItem({super.key, required this.quiz, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(
          quiz.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Difficulty: ${quiz.difficulty}'),
        onTap: onTap,
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final QuizData quiz;

  const QuizScreen({super.key, required this.quiz});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0; 
  bool _showAnswer = false;
  late List<Question> _questions;

  @override
  void initState() {
    super.initState();
    _questions = _generateQuestions();
  }

 // ...existing code...

List<Question> _generateQuestions() {
  if (widget.quiz.title == 'General Knowledge') {
    return [
      Question(
        text: 'What is the capital of Japan?',
        options: ['Tokyo', 'Kyoto', 'Osaka', 'Nagoya'],
        correctAnswer: 'Tokyo',
        index: 0,
      ),
      Question(
        text: 'Which planet is known as the Red Planet?',
        options: ['Mars', 'Venus', 'Jupiter', 'Saturn'],
        correctAnswer: 'Mars',
        index: 1,
      ),
      Question(
        text: 'Who wrote "To Kill a Mockingbird"?',
        options: ['Harper Lee', 'Mark Twain', 'Ernest Hemingway', 'F. Scott Fitzgerald'],
        correctAnswer: 'Harper Lee',
        index: 2,
      ),
      Question(
        text: 'What is the largest ocean on Earth?',
        options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
        correctAnswer: 'Pacific',
        index: 3,
      ),
      Question(
        text: 'Which element has the chemical symbol "O"?',
        options: ['Oxygen', 'Gold', 'Osmium', 'Oganesson'],
        correctAnswer: 'Oxygen',
        index: 4,
      ),
    ];
  } else if (widget.quiz.title == 'Science & Nature') {
    return [
      Question(
        text: 'What is the chemical formula for water?',
        options: ['H2O', 'CO2', 'O2', 'H2'],
        correctAnswer: 'H2O',
        index: 0,
      ),
      Question(
        text: 'What is the speed of sound?',
        options: ['343 m/s', '299,792 km/s', '1,225 km/h', '1,080 km/h'],
        correctAnswer: '343 m/s',
        index: 1,
      ),
      Question(
        text: 'What is the powerhouse of the cell?',
        options: ['Nucleus', 'Mitochondria', 'Ribosome', 'Chloroplast'],
        correctAnswer: 'Mitochondria',
        index: 2,
      ),
      Question(
        text: 'What is the hardest known natural material?',
        options: ['Diamond', 'Graphite', 'Iron', 'Quartz'],
        correctAnswer: 'Diamond',
        index: 3,
      ),
      Question(
        text: 'What is the main gas found in the air we breathe?',
        options: ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Hydrogen'],
        correctAnswer: 'Nitrogen',
        index: 4,
      ),
    ];
  } else if (widget.quiz.title == 'History') {
    return [
      Question(
        text: 'Who was the first President of the United States?',
        options: ['George Washington', 'Thomas Jefferson', 'Abraham Lincoln', 'John Adams'],
        correctAnswer: 'George Washington',
        index: 0,
      ),
      Question(
        text: 'In which year did the Titanic sink?',
        options: ['1912', '1905', '1915', '1920'],
        correctAnswer: '1912',
        index: 1,
      ),
      Question(
        text: 'Who discovered America?',
        options: ['Christopher Columbus', 'Leif Erikson', 'Amerigo Vespucci', 'Ferdinand Magellan'],
        correctAnswer: 'Christopher Columbus',
        index: 2,
      ),
      Question(
        text: 'What was the name of the first manned mission to land on the moon?',
        options: ['Apollo 11', 'Apollo 13', 'Gemini 7', 'Mercury 6'],
        correctAnswer: 'Apollo 11',
        index: 3,
      ),
      Question(
        text: 'Who was the first woman to fly solo across the Atlantic Ocean?',
        options: ['Amelia Earhart', 'Harriet Quimby', 'Bessie Coleman', 'Jacqueline Cochran'],
        correctAnswer: 'Amelia Earhart',
        index: 4,
      ),
    ];
  } else if (widget.quiz.title == 'Pop Culture') {
    return [
      Question(
        text: 'Who is known as the "King of Pop"?',
        options: ['Elvis Presley', 'Michael Jackson', 'Prince', 'Madonna'],
        correctAnswer: 'Michael Jackson',
        index: 0,
      ),
      Question(
        text: 'Which movie won the first Academy Award for Best Picture?',
        options: ['Wings', 'Gone with the Wind', 'Casablanca', 'The Godfather'],
        correctAnswer: 'Wings',
        index: 1,
      ),
      Question(
        text: 'Who wrote the Harry Potter series?',
        options: ['J.K. Rowling', 'J.R.R. Tolkien', 'George R.R. Martin', 'C.S. Lewis'],
        correctAnswer: 'J.K. Rowling',
        index: 2,
      ),
      Question(
        text: 'Which band released the album "Abbey Road"?',
        options: ['The Beatles', 'The Rolling Stones', 'Led Zeppelin', 'Pink Floyd'],
        correctAnswer: 'The Beatles',
        index: 3,
      ),
      Question(
        text: 'What is the highest-grossing film of all time?',
        options: ['Avatar', 'Avengers: Endgame', 'Titanic', 'Star Wars: The Force Awakens'],
        correctAnswer: 'Avatar',
        index: 4,
      ),
    ];
  } else if (widget.quiz.title == 'Geography') {
    return [
      Question(
        text: 'What is the longest river in the world?',
        options: ['Amazon', 'Nile', 'Yangtze', 'Mississippi'],
        correctAnswer: 'Nile',
        index: 0,
      ),
      Question(
        text: 'Which country has the most population?',
        options: ['China', 'India', 'United States', 'Indonesia'],
        correctAnswer: 'China',
        index: 1,
      ),
      Question(
        text: 'What is the smallest country in the world?',
        options: ['Vatican City', 'Monaco', 'San Marino', 'Liechtenstein'],
        correctAnswer: 'Vatican City',
        index: 2,
      ),
      Question(
        text: 'Which continent is the Sahara Desert located on?',
        options: ['Africa', 'Asia', 'Australia', 'South America'],
        correctAnswer: 'Africa',
        index: 3,
      ),
      Question(
        text: 'What is the capital of Canada?',
        options: ['Toronto', 'Vancouver', 'Ottawa', 'Montreal'],
        correctAnswer: 'Ottawa',
        index: 4,
      ),
    ];
  } else {
    // Default questions if no specific category matches
    return [
      Question(
        text: 'What is the capital of France?',
        options: ['London', 'Berlin', 'Paris', 'Madrid'],
        correctAnswer: 'Paris',
        index: 0,
      ),
      // ... rest of default questions
    ];
  }
}

// ...existing code...
  void _selectAnswer(String selectedOption) {
    setState(() {
      _questions[_currentIndex].userAnswer = selectedOption;
      if (_questions[_currentIndex].correctAnswer == selectedOption) {
        _score++;
      }
      _showAnswer = true;
    });
  }

  void _nextQuestion() {
    setState(() {
      _showAnswer = false;
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
      } else {
        // Quiz complete, navigate to results
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(
              score: _score,
              totalQuestions: _questions.length, 
              quiz: widget.quiz,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quiz.title),
        actions:  [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Score: $_score',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              currentQuestion.text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            // Replace the direct mapping with a Flexible or Expanded widget
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: currentQuestion.options.map((option) {
                    return AnswerOption(
                      text: option,
                      isSelected: _showAnswer && option == currentQuestion.userAnswer,
                      isCorrect: option == currentQuestion.correctAnswer,
                      onTap: _showAnswer ? null : () => _selectAnswer(option),
                    );
                  }).toList(),
                ),
              ),
            ),
            if (_showAnswer)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: _buildFeedback(currentQuestion),
              ),
            // Remove the Spacer() which can cause overflow issues
            SizedBox(height: 20), // Use fixed height instead
            ElevatedButton(
              onPressed: _showAnswer ? _nextQuestion : null,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey, // Changed to grey
              ),
              child: Text(_currentIndex < _questions.length - 1 ? 'Next Question' : 'See Results'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedback(Question question) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            'Your answer was: ${question.userAnswer ?? 'Not answered'}',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 8),
          if (question.userAnswer != question.correctAnswer)
            Text(
              'The correct answer is: ${question.correctAnswer}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (question.userAnswer == question.correctAnswer)
            Text(
              'Correct! Well done!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }
}

class AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback? onTap;

  const AnswerOption({super.key,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Material(
        elevation: 3,
        borderRadius: BorderRadius.circular(12),
        color: isSelected
            ? isCorrect ? Colors.green : Colors.red
            : Colors.white,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child:  Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? Colors.white.withOpacity(0.9)
                        : Theme.of(context).primaryColor.withOpacity(0.1),
                  ),
                  child: Center(
                    child: isSelected
                        ? Icon(
                            isCorrect ? Icons.check : Icons.close,
                            color: isCorrect ? Colors.green : Colors.red,
                          )
                        : Text(
                            String.fromCharCode(65 + text.codeUnitAt(0) % 4), 
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded( 
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultsScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final QuizData quiz;

  const ResultsScreen({super.key,
    required this.score,
    required this.totalQuestions,
    required this.quiz, 
  });

  String get _resultMessage {
    final percentage = (score / totalQuestions) * 100;
    if (percentage >= 90) {
      return "Excellent! You're a quiz master!";
    } else if (percentage >= 70) {
      return "Good job! You know your stuff!";
    } else if (percentage >= 50) {
      return "Not bad! Keep learning!";
    } else {
      return "You need more practice!";
    }
  }

  Color get _resultColor {
    final percentage = (score / totalQuestions) * 100;
    if (percentage >= 70) {
      return Colors.green;
    } else if (percentage >= 50) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text('Quiz Results'),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Theme.of(context).primaryColor, Colors.white],
            stops: [0.0, 0.3],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                quiz.title, 
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        color: _resultColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _resultColor,
                          width: 8,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$score/$totalQuestions',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: _resultColor,
                            ),
                          ),
                          Text(
                            '${((score / totalQuestions) * 100).toStringAsFixed(0)}%',
                            style: TextStyle(
                              fontSize: 24,
                              color: _resultColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: _resultColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _resultColor),
                  ),
                  child: Text(
                    _resultMessage,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _resultColor,
                    ),
                  ),
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.refresh),
                      label: Text('Retake Quiz'),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuizScreen(quiz: quiz),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.notes),
                      label: Text('Review'),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AnswerReviewScreen(
                              quiz: quiz, 
                              score: score,
                              totalQuestions: totalQuestions,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.home),
                  label: Text('Home'),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey, // Changed to grey
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
// Remove duplicate backgroundColor property
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnswerReviewScreen extends StatelessWidget {
  final QuizData quiz;
  final int score;
  final int totalQuestions;

  const AnswerReviewScreen({super.key,
    required this.quiz, 
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    // In a real app, you would fetch the questions again or pass them from the quiz screen
    final questions = List.generate(5, (index) {
      switch (index) { 
        case 0:
          
          return Question(
            text: 'What is the capital of France?',
            options: ['London', 'Berlin', 'Paris', 'Madrid'],
            correctAnswer: 'Paris',
            userAnswer: 'Paris',
            index: index,
          ); 
        case 1:
          return Question(
            text: 'Which planet is known as the Red Planet?',
            options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
            correctAnswer: 'Mars',
            userAnswer: 'Mars',
            index: index,
          );
        case 2:
          return Question(
            text: 'What is the largest mammal?',
            options: ['Elephant', 'Giraffe', 'Blue Whale', 'Polar Bear'],
            correctAnswer: 'Blue Whale',
            userAnswer: 'Blue Whale',
            index: index,
          );
        case 3:
          return Question(
            text: 'Who painted the Mona Lisa?',
            options: ['Vincent van Gogh', 'Pablo Picasso', 'Leonardo da Vinci', 'Michelangelo'],
            correctAnswer: 'Leonardo da Vinci',
            userAnswer: 'Leonardo da Vinci',
            index: index,
          );
        case 4:
          return Question(
            text: 'What is the chemical symbol for gold?',
            options: ['Go', 'Gd', 'Au', 'Ag'],
            correctAnswer: 'Au',
            userAnswer: 'Au',
            index: index,
          );
        default:
          return Question(
            text: '',
            options: [],
            correctAnswer: '',
            userAnswer: '',
            index: index,
          );
        // ... existing question generation ...
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Answer Review'),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Theme.of(context).primaryColor, Colors.white],
            stops: [0.0, 0.2],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                quiz.title, 
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Your Score: $score/$totalQuestions',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final question = questions[index]; 
                    return AnswerReviewItem(
                      question: question,
                    );
                  },
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.home),
                  label: Text('Back to Home'),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnswerReviewItem extends StatelessWidget {
  final Question question;


  const AnswerReviewItem({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final bool isCorrect = question.userAnswer == question.correctAnswer;
    
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isCorrect ? Colors.green.withOpacity(0.5) : Colors.red.withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isCorrect ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: isCorrect ? Colors.green : Colors.red,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Question ${question.index + 1}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(
              question.text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isCorrect ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isCorrect ? Colors.green.withOpacity(0.5) : Colors.red.withOpacity(0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your answer:',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          question.userAnswer ?? 'Not answered',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isCorrect ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!isCorrect) const SizedBox(width: 12),
                if (!isCorrect) 
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.green.withOpacity(0.5),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Correct answer:',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            question.correctAnswer,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class QuizData {
  final int id;
  final String title;
  final String difficulty;

  const QuizData({
    required this.id,
    required this.title,
    required this.difficulty,
  });
}

class Question {
  final String text;
  final List<String> options;
  final String correctAnswer;
  String? userAnswer;
  final int index;

  Question({
    required this.text,
    required this.options,
    required this.correctAnswer,
    this.userAnswer,
    this.index = 0,
  });
}
