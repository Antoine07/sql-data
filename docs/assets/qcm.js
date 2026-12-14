const quiz = document.getElementById('chapter-quiz');
const quizStatus = document.getElementById('quiz-status');

quiz.addEventListener('submit', event => {
  event.preventDefault();
  quizStatus.textContent = 'Toutes les questions ont une réponse.';
});

quiz.addEventListener('change', () => {
  quizStatus.textContent = '';
});
