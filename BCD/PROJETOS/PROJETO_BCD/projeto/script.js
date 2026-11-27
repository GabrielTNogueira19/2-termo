
const tabs = document.querySelectorAll('.container .tab');
const perfilInput = document.getElementById('perfilSelecionado');

tabs.forEach(tab => {
tab.addEventListener('click', () => {
    tabs.forEach(t => t.classList.remove('active'));
    tab.classList.add('active');
    perfilInput.value = tab.textContent.trim().toLowerCase();
});
});
