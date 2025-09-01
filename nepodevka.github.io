<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Nepodev | Subscribe Demo</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: Arial, sans-serif;
      background: #ffeb3b;
      color: #333;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      text-align: center;
      background: white;
      padding: 40px;
      border-radius: 16px;
      box-shadow: 0 0 20px rgba(0,0,0,0.2);
      width: 400px;
      position: relative;
      z-index: 1;
    }

    h1 { margin-bottom: 20px; color: #ff9800; }

    .btn {
      display: block;
      margin: 10px auto;
      padding: 12px 20px;
      border: none;
      border-radius: 10px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: 0.2s;
      width: 80%;
    }

    .btn:hover { opacity: 0.85; }
    .telegram { background: #0088cc; color: white; }
    .subscribe { background: #4caf50; color: white; }
    .unsubscribe { background: #f44336; color: white; }
    .disabled { background: gray; color: white; cursor: not-allowed; }

    /* 🍔 Бургер */
    .burger {
      position: fixed;
      top: 20px;
      left: 20px;
      width: 30px;
      height: 25px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      cursor: pointer;
      z-index: 1101;
      transition: 0.4s;
    }

    .burger span {
      height: 4px;
      background: #333;
      border-radius: 2px;
      transition: 0.4s;
    }

    .burger.active span:nth-child(1) {
      transform: rotate(45deg) translate(5px, 6px);
    }

    .burger.active span:nth-child(2) {
      opacity: 0;
    }

    .burger.active span:nth-child(3) {
      transform: rotate(-45deg) translate(6px, -6px);
    }

    /* 🌓 Оверлей */
    .overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0,0,0,0.5);
      opacity: 0;
      visibility: hidden;
      transition: 0.3s;
      z-index: 1090;
    }

    .overlay.active {
      opacity: 1;
      visibility: visible;
    }

    /* 📑 Меню */
    .menu {
      position: fixed;
      top: 0;
      right: 0;
      width: 260px;
      height: 100%;
      background: #111;
      color: white;
      padding: 30px;
      z-index: 1100;

      /* 🔒 скрыто по умолчанию */
      transform: translateX(100%);
      visibility: hidden;

      /* ✨ плавная анимация */
      transition: transform 0.4s ease, visibility 0.4s ease;
    }

    .menu.active {
      transform: translateX(0);
      visibility: visible;
    }

    .menu h2 { margin-top: 0; font-size: 22px; }
    .menu p { margin-top: 20px; opacity: 0.6; }

    .menu ul {
      list-style: none;
      padding: 0;
      margin-top: 20px;
    }

    .menu ul li {
      padding: 12px 0;
      border-bottom: 1px solid rgba(255,255,255,0.1);
      color: rgba(255,255,255,0.6);
      cursor: pointer;
    }

    .menu ul li:hover { color: rgba(255,255,255,0.9); }

    .support-btn {
      margin-top: 20px;
      width: 100%;
      padding: 12px;
      border-radius: 10px;
      background: gray;
      color: white;
      font-weight: bold;
      text-align: center;
      cursor: not-allowed;
    }

    /* 🔔 Уведомления */
    .toast-container {
      position: fixed;
      top: 20px;
      right: 20px;
      display: flex;
      flex-direction: column;
      gap: 10px;
      z-index: 1200;
    }

    .toast {
      position: relative;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      padding: 14px 18px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
      font-weight: bold;
      color: #fff;
      min-width: 280px;
      opacity: 0;
      transform: translateX(120%);
      transition: all 0.6s ease;
      cursor: grab;
      overflow: hidden;
    }

    .toast.show { opacity: 1; transform: translateX(0); }
    .toast.hide { opacity: 0; transform: translateX(120%); }

    .toast-content { display: flex; align-items: center; gap: 10px; }
    .toast-icon {
      width: 28px; height: 28px; border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: 16px; background: rgba(255,255,255,0.2);
    }
    .toast-close { cursor: pointer; font-size: 18px; font-weight: bold; }
    .toast.success { background: #4caf50; }
    .toast.error { background: #f44336; }
    .toast.warning { background: #ff9800; }

    .toast-progress {
      position: absolute; bottom: 0; left: 0; height: 4px;
      background: rgba(255,255,255,0.7); width: 100%;
      transform-origin: left; transform: scaleX(1);
      transition: transform linear;
    }
  </style>
</head>
<body>
  <!-- 🍔 Бургер -->
  <div class="burger" id="burger">
    <span></span><span></span><span></span>
  </div>

  <!-- 🌓 Оверлей -->
  <div class="overlay" id="overlay"></div>

  <!-- 📑 Меню -->
  <div class="menu" id="menu">
    <h2>⚙ Настройки</h2>
    <ul id="menuItems">
      <li>Аккаунт</li>
      <li>Уведомления</li>
      <li>Тема оформления</li>
      <li>О приложении</li>
    </ul>
    <button class="support-btn">Поддержка</button>
    <p>Все пункты пока неактивны 🚧</p>
  </div>

  <!-- 💻 Контент -->
  <div class="container">
    <h1>Nepodev</h1>
    <a href="https://t.me/Nepodevka" target="_blank">
      <button class="btn telegram">Telegram</button>
    </a>
    <button id="subscribeBtn" class="btn subscribe">Subscribe</button>
    <button class="btn disabled">Contact Bot</button>
  </div>

  <!-- 🔔 Уведомления -->
  <div class="toast-container" id="toastContainer"></div>

  <script>
    const subscribeBtn = document.getElementById("subscribeBtn");
    const toastContainer = document.getElementById("toastContainer");

    const burger = document.getElementById("burger");
    const menu = document.getElementById("menu");
    const overlay = document.getElementById("overlay");
    const menuItems = document.querySelectorAll("#menuItems li");

    let subscribed = false;

    function showToast(message, type, duration = 4000) {
      const toast = document.createElement("div");
      toast.className = "toast " + type;

      const content = document.createElement("div");
      content.className = "toast-content";

      const icon = document.createElement("div");
      icon.className = "toast-icon";
      if (type === "success") icon.textContent = "✅";
      if (type === "error") icon.textContent = "❌";
      if (type === "warning") icon.textContent = "⚠️";

      const text = document.createElement("span");
      text.textContent = message;

      const close = document.createElement("div");
      close.className = "toast-close";
      close.textContent = "×";
      close.onclick = () => hideToast(toast);

      const progress = document.createElement("div");
      progress.className = "toast-progress";

      content.appendChild(icon);
      content.appendChild(text);
      toast.appendChild(content);
      toast.appendChild(close);
      toast.appendChild(progress);

      toastContainer.prepend(toast);

      setTimeout(() => {
        toast.classList.add("show");
        progress.style.transition = `transform ${duration}ms linear`;
        progress.style.transform = "scaleX(0)";
      }, 50);

      setTimeout(() => hideToast(toast), duration);
    }

    function hideToast(toast) {
      toast.classList.add("hide");
      setTimeout(() => toast.remove(), 600);
    }

    subscribeBtn.addEventListener("click", () => {
      if (!subscribed) {
        subscribed = true;
        showToast("Подписка активирована ✅", "success");
        subscribeBtn.textContent = "Отписаться ❌";
        subscribeBtn.classList.remove("subscribe");
        subscribeBtn.classList.add("unsubscribe");
      } else {
        subscribed = false;
        showToast("Вы отписались ✅", "error");
        setTimeout(() => {
          showToast("Ваша подписка очень помогает сайту! Подпишись пж 🙏", "warning");
        }, 2000);
        subscribeBtn.textContent = "Subscribe";
        subscribeBtn.classList.remove("unsubscribe");
        subscribeBtn.classList.add("subscribe");
      }
    });

    burger.addEventListener("click", () => {
      burger.classList.toggle("active");
      menu.classList.toggle("active");
      overlay.classList.toggle("active");
    });

    overlay.addEventListener("click", () => {
      burger.classList.remove("active");
      menu.classList.remove("active");
      overlay.classList.remove("active");
    });

    menuItems.forEach(item => {
      item.addEventListener("click", () => {
        showToast("Функция пока недоступна 🚧", "warning");
        burger.classList.remove("active");
        menu.classList.remove("active");
        overlay.classList.remove("active");
      });
    });
  </script>
</body>
</html>
