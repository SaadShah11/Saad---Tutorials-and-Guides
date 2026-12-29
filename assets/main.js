// Theme Toggle Logic
function toggleTheme() {
    const html = document.documentElement;
    const currentTheme = html.getAttribute('data-theme');
    const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
    
    html.setAttribute('data-theme', newTheme);
    localStorage.setItem('theme', newTheme);
    updateThemeUI(newTheme);
}

function updateThemeUI(theme) {
    const icon = document.getElementById('theme-icon');
    const text = document.getElementById('theme-text');
    
    if (theme === 'dark') {
        icon.textContent = '🌙';
        text.textContent = 'Dark';
    } else {
        icon.textContent = '☀️';
        text.textContent = 'Light';
    }
}

// Load saved theme on page load
function loadTheme() {
    const savedTheme = localStorage.getItem('theme') || 'dark';
    document.documentElement.setAttribute('data-theme', savedTheme);
    updateThemeUI(savedTheme);
}

// Copy code function
function copyCode(button) {
    const pre = button.parentElement;
    const code = pre.querySelector('code');
    const text = code.innerText;
    
    navigator.clipboard.writeText(text).then(() => {
        button.textContent = 'Copied!';
        button.style.backgroundColor = '#2ea043';
        setTimeout(() => {
            button.textContent = 'Copy';
            button.style.backgroundColor = '';
        }, 2000);
    });
}

// Add a Copy button to every code block
document.querySelectorAll('pre').forEach(pre => {
    const button = document.createElement('button');
    button.className = 'copy-btn';
    button.textContent = 'Copy';
    button.addEventListener('click', () => copyCode(button));
    pre.prepend(button);
});

loadTheme();
