(() => {
  const form = document.getElementById('chapter-quiz');
  const questions = [...form.querySelectorAll('fieldset')];
  const progress = document.getElementById('quiz-progress');
  const feedback = document.getElementById('quiz-status');
  const validate = document.getElementById('validate-answer');
  const next = document.getElementById('next-question');
  const result = document.getElementById('quiz-result');
  let index = 0;
  let score = 0;

  function showQuestion() {
    questions.forEach((question, i) => {
      question.hidden = i !== index;
      question.disabled = i !== index;
    });
    feedback.textContent = '';
    progress.textContent = `Question ${index + 1} sur ${questions.length}`;
    validate.hidden = false;
    next.hidden = true;
    next.textContent = index === questions.length - 1 ? 'Voir mon score' : 'Question suivante →';
  }

  form.addEventListener('submit', event => {
    event.preventDefault();
    const question = questions[index];
    if (question.disabled) return;
    const selected = question.querySelector('input:checked');
    if (!selected) return;
    const correct = selected.value === question.dataset.answer;
    if (correct) score++;
    question.disabled = true;
    validate.hidden = true;
    const answer = question.querySelector(`input[value="${question.dataset.answer}"]`).closest('label').textContent.trim();
    feedback.textContent = (correct ? 'Réponse correcte.' : `Réponse incorrecte. Bonne réponse : ${answer}.`) + ' ' + question.dataset.explanation;
    next.hidden = false;
    next.focus();
  });

  next.addEventListener('click', () => {
    if (next.hidden || !questions[index].disabled) return;
    if (index + 1 === questions.length) {
      form.hidden = true;
      result.hidden = false;
      const heading = result.querySelector('h2');
      heading.textContent = `Votre score : ${score} / ${questions.length}`;
      heading.focus();
      return;
    }
    index++;
    showQuestion();
    questions[index].querySelector('legend').focus();
  });

  document.getElementById('retry-quiz').addEventListener('click', () => {
    form.reset();
    index = 0;
    score = 0;
    result.hidden = true;
    form.hidden = false;
    showQuestion();
    questions[0].querySelector('legend').focus();
  });
  showQuestion();
})();
