document.addEventListener("turbo:load", () => {
  const alerts = document.querySelectorAll(".alert");

  alerts.forEach((alert) => {
    setTimeout(() => {
      // Bootstrap ke fade out ke sath hide karega
      alert.classList.remove("show");
      alert.classList.add("hide");

      setTimeout(() => {
        alert.remove();
      }, 400);
    }, 3000);
  });
});
