// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// ===== SIDEBAR =====
document.addEventListener('turbo:load', initializeSidebar);
document.addEventListener('DOMContentLoaded', initializeSidebar);

function initializeSidebar() {
  // Elementos
  const sidebar = document.getElementById('sidebar');
  const menuToggle = document.querySelector('.hamburger-menu');
  const closeSidebar = document.getElementById('closeSidebar');
  const overlay = document.createElement('div');
  overlay.className = 'sidebar-overlay';
  
  if (!sidebar || !menuToggle) return;

  // Adicionar overlay ao body
  if (!document.querySelector('.sidebar-overlay')) {
    document.body.appendChild(overlay);
  }

  // Abrir sidebar
  menuToggle.addEventListener('click', function(e) {
    e.preventDefault();
    e.stopPropagation();
    sidebar.classList.add('open');
    overlay.classList.add('active');
    document.body.style.overflow = 'hidden';
  });

  // Fechar sidebar (botão X)
  if (closeSidebar) {
    closeSidebar.addEventListener('click', function(e) {
      e.preventDefault();
      e.stopPropagation();
      sidebar.classList.remove('open');
      overlay.classList.remove('active');
      document.body.style.overflow = 'auto';
    });
  }

  // Fechar sidebar (clicar fora)
  overlay.addEventListener('click', function() {
    sidebar.classList.remove('open');
    overlay.classList.remove('active');
    document.body.style.overflow = 'auto';
  });

  // Fechar com ESC
  document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape' && sidebar.classList.contains('open')) {
      sidebar.classList.remove('open');
      overlay.classList.remove('active');
      document.body.style.overflow = 'auto';
    }
  });
}

// ===== TOGGLE CASA VIRTUAL (SUBMENU) =====
window.toggleCasaVirtual = function(event) {
  event.preventDefault();
  const submenu = document.getElementById('submenu-casa-virtual');
  const arrow = document.getElementById('arrow-casa-virtual');
  
  if (submenu && arrow) {
    submenu.classList.toggle('active');
    arrow.classList.toggle('rotated');
  }
}

// Auto-abrir submenu se estiver em uma página de casa
document.addEventListener('turbo:load', function() {
  if (window.location.pathname.includes('/houses/')) {
    const submenu = document.getElementById('submenu-casa-virtual');
    const arrow = document.getElementById('arrow-casa-virtual');
    if (submenu && arrow) {
      submenu.classList.add('active');
      arrow.classList.add('rotated');
    }
  }
});