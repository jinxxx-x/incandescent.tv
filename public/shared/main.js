document.addEventListener('DOMContentLoaded', () => {
    // Cursor glow
    const glow = document.getElementById('cursor-glow');
    if (glow) {
        document.addEventListener('mousemove', (e) => {
            requestAnimationFrame(() => {
                glow.style.left = e.clientX + 'px';
                glow.style.top = e.clientY + 'px';
            });
        });
    }

    // Posters fade in once loaded (each <img> also does this itself via onload;
    // this catches any that finished before the handler ran).
    document.querySelectorAll('.poster-grid img').forEach(img => {
        const show = () => img.classList.add('is-loaded');
        if (img.complete && img.naturalWidth) show();
        else img.addEventListener('load', show, { once: true });
    });

    // Scroll-triggered fade-in
    const fadeEls = document.querySelectorAll('.fade-in');
    if (fadeEls.length > 0) {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0, rootMargin: '0px 0px -40px 0px' }); // trigger as soon as a section's top edge appears, even for very tall sections

        fadeEls.forEach(el => observer.observe(el));
    }
});
