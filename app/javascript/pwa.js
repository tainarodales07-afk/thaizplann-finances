let deferredPrompt;

window.addEventListener('beforeinstallprompt', (e) => {
  e.preventDefault();
  deferredPrompt = e;
  showInstallButton();
});

function showInstallButton() {
  const installButton = document.createElement('button');
  installButton.textContent = '📱 Instalar App';
  installButton.className = 'install-button';
  installButton.onclick = installApp;
  
  document.body.appendChild(installButton);
}

async function installApp() {
  if (!deferredPrompt) return;
  
  deferredPrompt.prompt();
  const { outcome } = await deferredPrompt.userChoice;
  
  console.log(`Usuário ${outcome === 'accepted' ? 'aceitou' : 'recusou'} instalar`);
  deferredPrompt = null;
  
  document.querySelector('.install-button')?.remove();
}

window.addEventListener('appinstalled', () => {
  console.log('PWA foi instalado com sucesso!');
});