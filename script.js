const $ = (s) => document.querySelector(s);

const toast = (message) => {
  const el = $("#toast");
  el.textContent = message;
  el.classList.add("show");
  clearTimeout(window.toastTimer);
  window.toastTimer = setTimeout(() => el.classList.remove("show"), 3200);
};

// Mobile menu
$("#menuToggle").addEventListener("click", () => $("#navLinks").classList.toggle("open"));
document.querySelectorAll(".nav-links a").forEach(a =>
  a.addEventListener("click", () => $("#navLinks").classList.remove("open"))
);

// Login modal
const modal = $("#loginModal");
const openModal = () => {
  modal.classList.remove("hidden");
  modal.setAttribute("aria-hidden", "false");
  $("#loginEmail").focus();
};
const closeModal = () => {
  modal.classList.add("hidden");
  modal.setAttribute("aria-hidden", "true");
};
$("#loginBtn").addEventListener("click", openModal);
$("#closeModal").addEventListener("click", closeModal);
$("#modalBackdrop").addEventListener("click", closeModal);
document.addEventListener("keydown", e => { if (e.key === "Escape") closeModal(); });

// Demo authentication: front-end only.
function updateAuthUI() {
  const user = localStorage.getItem("smilecareUser");
  $("#loginBtn").classList.toggle("hidden", !!user);
  $("#logoutBtn").classList.toggle("hidden", !user);
  if (user) toast(`Bun venit, ${user}!`);
}
$("#loginForm").addEventListener("submit", e => {
  e.preventDefault();
  const email = $("#loginEmail").value.trim();
  localStorage.setItem("smilecareUser", email);
  closeModal();
  e.target.reset();
  toast("Autentificare reușită. Cont demo activ.");
  updateAuthUI();
});
$("#logoutBtn").addEventListener("click", () => {
  localStorage.removeItem("smilecareUser");
  toast("Ai fost deconectat.");
  updateAuthUI();
});

// Appointment form
const dateInput = $("#date");
dateInput.min = new Date().toISOString().split("T")[0];

$("#appointmentForm").addEventListener("submit", e => {
  e.preventDefault();
  const data = {
    name: $("#name").value.trim(),
    email: $("#email").value.trim(),
    phone: $("#phone").value.trim(),
    date: $("#date").value,
    service: $("#service").value,
    message: $("#message").value.trim(),
    createdAt: new Date().toISOString()
  };
  const appointments = JSON.parse(localStorage.getItem("smilecareAppointments") || "[]");
  appointments.push(data);
  localStorage.setItem("smilecareAppointments", JSON.stringify(appointments));
  e.target.reset();
  dateInput.min = new Date().toISOString().split("T")[0];
  toast("Solicitarea a fost înregistrată în modul demo. Te vom contacta pentru confirmare.");
});

// Reveal-on-scroll
const observer = new IntersectionObserver(entries => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add("visible");
      observer.unobserve(entry.target);
    }
  });
}, {threshold: .12});
document.querySelectorAll(".card,.team-card,.about-panel,.form-card,.price-table").forEach(el => {
  el.style.opacity = "0";
  el.style.transform = "translateY(16px)";
  el.style.transition = "opacity .55s ease, transform .55s ease";
  observer.observe(el);
});
const style = document.createElement("style");
style.textContent = ".visible{opacity:1!important;transform:none!important}";
document.head.appendChild(style);

updateAuthUI();
