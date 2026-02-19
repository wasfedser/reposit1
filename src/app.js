document.getElementById('contactForm').addEventListener('submit', async (e) => {
  e.preventDefault();
  const result = document.getElementById('formResult');
  const data = Object.fromEntries(new FormData(e.target));

  try {
    const res = await fetch('/api/contact', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(data),
    });

    if (res.ok) {
      result.textContent = 'Заявка отправлена! Мы скоро свяжемся с вами.';
      e.target.reset();
    } else {
      result.textContent = 'Ошибка при отправке. Попробуйте ещё раз.';
    }
  } catch {
    result.textContent = 'Сервер недоступен. Попробуйте позже.';
  }
});
