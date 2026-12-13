// ==============================================================
// assets/js/script.js
// script javascript interaktif buat animasi, menu mobile & accordion FAQ
// ==============================================================

document.addEventListener('DOMContentLoaded', () => {
    // ----------------------------------------------------------
    // 1. Menu Mobile Hamburger Toggle
    // ----------------------------------------------------------
    const mobileToggle = document.querySelector('.mobile-toggle');
    const navLinks = document.querySelector('.nav-links');

    if (mobileToggle && navLinks) {
        mobileToggle.addEventListener('click', () => {
            navLinks.classList.toggle('show');
            const isOpen = navLinks.classList.contains('show');
            mobileToggle.setAttribute('aria-expanded', isOpen);
            mobileToggle.innerHTML = isOpen ? '✕' : '☰';
        });
    }

    // ----------------------------------------------------------
    // 2. FAQ Accordion (buka satu, tutup yang lain)
    // ----------------------------------------------------------
    const faqItems = document.querySelectorAll('.faq-item');

    faqItems.forEach(item => {
        const questionBtn = item.querySelector('.faq-question');
        if (questionBtn) {
            questionBtn.addEventListener('click', () => {
                const isActive = item.classList.contains('active');
                
                // tutup semua faq lain yang kebuka
                faqItems.forEach(other => {
                    if (other !== item) {
                        other.classList.remove('active');
                    }
                });

                // toggle item yang lagi diklik
                item.classList.toggle('active', !isActive);
            });
        }
    });

    // ----------------------------------------------------------
    // 3. Animasi Chip Barter di Hero (berganti pasangan skill tiap 3 detik)
    // ----------------------------------------------------------
    const swapChip = document.getElementById('hero-swap-text');
    if (swapChip) {
        const swapPairs = [
            '🎨 UI/UX Design ⇄ 💻 Web Dev PHP',
            '🗣️ TOEFL English ⇄ 🐍 Python Scripting',
            '🎬 Video Editing ⇄ 📊 Data Analysis',
            '🎤 Public Speaking ⇄ 📸 Fotografi Studio',
            '✨ Saling Belajar ⇄ 🚀 Nol Biaya Kursus'
        ];
        let pairIndex = 0;

        setInterval(() => {
            pairIndex = (pairIndex + 1) % swapPairs.length;
            swapChip.style.opacity = '0';
            swapChip.style.transform = 'translateY(6px)';
            
            setTimeout(() => {
                swapChip.textContent = swapPairs[pairIndex];
                swapChip.style.opacity = '1';
                swapChip.style.transform = 'translateY(0)';
            }, 250);
        }, 3000);
    }

    // ----------------------------------------------------------
    // 4. Auto-Dismiss Toast Flash Message
    // ----------------------------------------------------------
    const toasts = document.querySelectorAll('.toast');
    toasts.forEach(toast => {
        setTimeout(() => {
            toast.style.transition = 'all 0.4s ease';
            toast.style.opacity = '0';
            toast.style.transform = 'translateX(100%)';
            setTimeout(() => toast.remove(), 400);
        }, 4000);
    });

    // ----------------------------------------------------------
    // 5. Filter Kategori di Beranda (Skill Paling Dicari)
    // ----------------------------------------------------------
    const filterPills = document.querySelectorAll('.filter-pill');
    const skillCards = document.querySelectorAll('.skill-card');

    filterPills.forEach(pill => {
        pill.addEventListener('click', () => {
            filterPills.forEach(p => p.classList.remove('active'));
            pill.classList.add('active');

            const category = pill.getAttribute('data-category');

            skillCards.forEach(card => {
                if (category === 'all' || card.getAttribute('data-category') === category) {
                    card.style.display = 'flex';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });
});


// ----------------------------------------------------------
// 6. Scroll Progress Bar, Navbar Glassmorphism & Back-to-Top
// ----------------------------------------------------------
document.addEventListener('DOMContentLoaded', () => {
    const progressBar = document.getElementById('scroll-progress');
    const navbar = document.querySelector('.navbar');
    const backToTop = document.getElementById('back-to-top');

    const updateScrollUI = () => {
        const scrollTop = window.scrollY || document.documentElement.scrollTop;
        const docHeight = document.documentElement.scrollHeight - window.innerHeight;

        if (progressBar && docHeight > 0) {
            const pct = Math.min(100, Math.max(0, (scrollTop / docHeight) * 100));
            progressBar.style.width = pct + '%';
        }
        if (navbar) {
            navbar.classList.toggle('scrolled', scrollTop > 24);
        }
        if (backToTop) {
            backToTop.classList.toggle('visible', scrollTop > 320);
        }
    };

    window.addEventListener('scroll', updateScrollUI, { passive: true });
    updateScrollUI();

    if (backToTop) {
        backToTop.addEventListener('click', () => {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // ----------------------------------------------------------
    // 7. Smooth Scroll-Reveal via IntersectionObserver (Below-the-fold)
    // ----------------------------------------------------------
    if ('IntersectionObserver' in window) {
        const revealTargets = document.querySelectorAll('.skill-card, .bento-card, .sdg-slot-item, .faq-item, .stat-card');
        const observer = new IntersectionObserver((entries, obs) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('reveal-visible');
                    entry.target.classList.remove('reveal-ready');
                    obs.unobserve(entry.target);
                }
            });
        }, { threshold: 0.08, rootMargin: '0px 0px -24px 0px' });

        revealTargets.forEach(el => {
            const rect = el.getBoundingClientRect();
            if (rect.top > window.innerHeight * 0.92) {
                el.classList.add('reveal-ready');
                observer.observe(el);
            }
        });
    }

    // ----------------------------------------------------------
    // 8. Password Show/Hide Toggle
    // ----------------------------------------------------------
    document.querySelectorAll('[data-toggle-password]').forEach(btn => {
        btn.addEventListener('click', () => {
            const targetId = btn.getAttribute('data-toggle-password');
            const input = document.getElementById(targetId);
            if (!input) return;
            const isHidden = input.type === 'password';
            input.type = isHidden ? 'text' : 'password';
            btn.classList.toggle('is-active', isHidden);
            btn.setAttribute('aria-label', isHidden ? 'Sembunyikan password' : 'Tampilkan password');
        });
    });

    // ----------------------------------------------------------
    // 9. Live Password Strength Meter (Register Page)
    // ----------------------------------------------------------
    const regPassword = document.getElementById('reg-password');
    const strengthBars = document.querySelectorAll('#pw-strength-meter .pw-strength-bar');
    const strengthLabel = document.getElementById('pw-strength-label');

    if (regPassword && strengthBars.length && strengthLabel) {
        const labels = [
            'Minimal 8 karakter',
            'Lemah — tambahkan huruf besar atau angka',
            'Cukup — kombinasikan angka & simbol',
            'Bagus — hampir maksimal',
            'Kuat — password sangat aman'
        ];
        regPassword.addEventListener('input', () => {
            const val = regPassword.value;
            let score = 0;
            if (val.length >= 8) score++;
            if (/[A-Z]/.test(val) && /[a-z]/.test(val)) score++;
            if (/[0-9]/.test(val)) score++;
            if (/[^A-Za-z0-9]/.test(val)) score++;
            if (val.length > 0 && score === 0) score = 1;

            strengthBars.forEach((bar, idx) => {
                bar.className = 'pw-strength-bar';
                if (idx < score) {
                    bar.classList.add('level-' + score);
                }
            });
            strengthLabel.textContent = val.length === 0 ? labels[0] : labels[score];
        });
    }

    // ----------------------------------------------------------
    // 10. Quick-Fill Demo Credentials (Login Page)
    // ----------------------------------------------------------
    document.querySelectorAll('.demo-fill-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            const idInput = document.querySelector('input[name="identifier"]');
            const pwInput = document.getElementById('login-password');
            if (idInput && pwInput) {
                idInput.value = btn.getAttribute('data-demo-email') || '';
                pwInput.value = btn.getAttribute('data-demo-pass') || '';
                idInput.focus();
            }
        });
    });

    // ----------------------------------------------------------
    // 11. Keyboard Shortcut "/" untuk Fokus Kolom Cari di Discover
    // ----------------------------------------------------------
    const discoverSearch = document.querySelector('input[name="q"]');
    if (discoverSearch) {
        document.addEventListener('keydown', (e) => {
            if (e.key === '/' && !['INPUT', 'TEXTAREA', 'SELECT'].includes(document.activeElement.tagName)) {
                e.preventDefault();
                discoverSearch.focus();
            }
        });
    }
});
