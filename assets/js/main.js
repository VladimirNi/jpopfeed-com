// Ждем, пока вся страница загрузится
document.addEventListener("DOMContentLoaded", function () {
  // 1. Код для меню (оставляем только рабочую логику "умной" шапки)

  // 2. НОВЫЙ КОД для "умной" шапки
  const header = document.querySelector(".site-header");
  let lastScrollY = window.scrollY; // Позиция последней прокрутки

  if (header) {
    window.addEventListener("scroll", () => {
      const currentScrollY = window.scrollY;

      // Если прокрутка вниз И мы прокрутили больше 150px от верха
      if (currentScrollY > lastScrollY && currentScrollY > 150) {
        header.classList.add("site-header--hidden");
      }
      // Если прокрутка вверх ИЛИ мы вернулись в самое начало
      else {
        header.classList.remove("site-header--hidden");
      }

      // Обновляем последнюю позицию
      lastScrollY = currentScrollY;
    });
  }
});
