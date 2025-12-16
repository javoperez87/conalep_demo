// ========================================
// Inicialización y Variables Globales
// ========================================
let selectedPlantel = null;

// ========================================
// Animación de Partículas en Hero
// ========================================
function createParticles() {
    const particlesContainer = document.getElementById('particles');
    const particleCount = 50;

    for (let i = 0; i < particleCount; i++) {
        const particle = document.createElement('div');
        particle.className = 'particle';
        
        const size = Math.random() * 4 + 2;
        const startX = Math.random() * 100;
        const startY = Math.random() * 100;
        const duration = Math.random() * 20 + 10;
        const delay = Math.random() * 5;
        
        particle.style.cssText = `
            position: absolute;
            width: ${size}px;
            height: ${size}px;
            background: rgba(255, 255, 255, 0.6);
            border-radius: 50%;
            left: ${startX}%;
            top: ${startY}%;
            animation: float-particle ${duration}s ${delay}s infinite ease-in-out;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.5);
        `;
        
        particlesContainer.appendChild(particle);
    }
}

// Agregar animación CSS para partículas
const style = document.createElement('style');
style.textContent = `
    @keyframes float-particle {
        0%, 100% {
            transform: translate(0, 0) scale(1);
            opacity: 0;
        }
        10% {
            opacity: 1;
        }
        90% {
            opacity: 1;
        }
        50% {
            transform: translate(${Math.random() * 100 - 50}px, ${Math.random() * 100 - 50}px) scale(1.5);
            opacity: 0.8;
        }
    }
`;
document.head.appendChild(style);

// ========================================
// Scroll suave al mapa
// ========================================
function scrollToMap() {
    const mapSection = document.getElementById('planteles');
    mapSection.scrollIntoView({ behavior: 'smooth', block: 'center' });
    
    // Animación de atención en el selector
    const selectorCard = document.querySelector('.selector-card');
    selectorCard.style.animation = 'none';
    setTimeout(() => {
        selectorCard.style.animation = 'attention-pulse 0.6s ease';
    }, 100);
}

// Agregar animación de atención
const attentionStyle = document.createElement('style');
attentionStyle.textContent = `
    @keyframes attention-pulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.05); }
    }
`;
document.head.appendChild(attentionStyle);

// ========================================
// Funcionalidad del Selector de Planteles
// ========================================
function initializeSelector() {
    const selector = document.getElementById('plantelSelector');
    const visitButton = document.getElementById('visitButton');
    const searchInput = document.getElementById('searchInput');

    // Evento de cambio en el selector
    selector.addEventListener('change', function() {
        selectedPlantel = this.value;
        
        if (selectedPlantel) {
            visitButton.disabled = false;
            visitButton.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
            
            // Animación del botón
            visitButton.style.animation = 'button-appear 0.5s ease';
            
            // Obtener el texto seleccionado
            const selectedText = this.options[this.selectedIndex].text;
            console.log('Plantel seleccionado:', selectedText);
            
            // Efecto visual en el mapa
            animateMapSelection();
        } else {
            visitButton.disabled = true;
            visitButton.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
        }
    });

    // Evento del botón visitar
    visitButton.addEventListener('click', function() {
        if (selectedPlantel) {
            // Animación antes de redireccionar
            this.innerHTML = '<span class="button-text">Redirigiendo...</span> <span class="button-icon">↻</span>';
            this.style.animation = 'spin 1s linear';
            
            setTimeout(() => {
                window.open(selectedPlantel, '_blank');
                
                // Restaurar botón
                this.innerHTML = '<span class="button-text">Visitar Plantel</span> <span class="button-icon">→</span>';
                this.style.animation = '';
            }, 800);
        }
    });

    // Búsqueda en tiempo real
    searchInput.addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const options = selector.querySelectorAll('option');
        let firstMatch = null;

        options.forEach(option => {
            if (option.value === '') return;
            
            const text = option.text.toLowerCase();
            if (text.includes(searchTerm)) {
                option.style.display = '';
                if (!firstMatch && searchTerm !== '') {
                    firstMatch = option;
                }
            } else if (searchTerm !== '') {
                option.style.display = 'none';
            } else {
                option.style.display = '';
            }
        });

        // Si hay una coincidencia exacta o única, resaltarla
        if (firstMatch && searchTerm.length > 2) {
            selector.value = firstMatch.value;
            selector.dispatchEvent(new Event('change'));
        }
    });
}

// Agregar animación de botón
const buttonStyle = document.createElement('style');
buttonStyle.textContent = `
    @keyframes button-appear {
        0% { transform: scale(0.9); opacity: 0.7; }
        100% { transform: scale(1); opacity: 1; }
    }
    @keyframes spin {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }
`;
document.head.appendChild(buttonStyle);

// ========================================
// Animación del Mapa al Seleccionar
// ========================================
function animateMapSelection() {
    const mexicoGroup = document.getElementById('mexico-group');
    const mexico = document.getElementById('mexico');
    
    // Efecto de destello
    mexico.style.filter = 'drop-shadow(0 0 30px rgba(30, 136, 229, 1))';
    
    setTimeout(() => {
        mexico.style.filter = '';
    }, 1000);
    
    // Crear ondas expansivas
    createRippleEffect(400, 335);
}

function createRippleEffect(cx, cy) {
    const svg = document.querySelector('.americas-map');
    const rippleCount = 3;
    
    for (let i = 0; i < rippleCount; i++) {
        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle');
        circle.setAttribute('cx', cx);
        circle.setAttribute('cy', cy);
        circle.setAttribute('r', 10);
        circle.setAttribute('fill', 'none');
        circle.setAttribute('stroke', '#ff6b6b');
        circle.setAttribute('stroke-width', '2');
        circle.style.opacity = '1';
        
        const animationDelay = i * 200;
        
        svg.appendChild(circle);
        
        setTimeout(() => {
            animateRipple(circle);
        }, animationDelay);
    }
}

function animateRipple(circle) {
    let radius = 10;
    let opacity = 1;
    
    const animation = setInterval(() => {
        radius += 2;
        opacity -= 0.02;
        
        circle.setAttribute('r', radius);
        circle.style.opacity = opacity;
        
        if (opacity <= 0) {
            clearInterval(animation);
            circle.remove();
        }
    }, 20);
}

// ========================================
// Interactividad del Mapa
// ========================================
function initializeMapInteractions() {
    const mexico = document.getElementById('mexico');
    const countries = document.querySelectorAll('.country');
    
    // Interacción con México
    mexico.addEventListener('click', function() {
        scrollToSelector();
        highlightSelector();
    });
    
    mexico.addEventListener('mouseenter', function() {
        this.style.cursor = 'pointer';
        this.style.transform = 'scale(1.05)';
        this.style.transformOrigin = 'center';
        this.style.transition = 'all 0.3s ease';
    });
    
    mexico.addEventListener('mouseleave', function() {
        this.style.transform = 'scale(1)';
    });
    
    // Tooltip para otros países
    countries.forEach(country => {
        if (!country.classList.contains('mexico-highlight')) {
            country.addEventListener('mouseenter', function(e) {
                showTooltip(e, 'Disponible solo en México');
            });
            
            country.addEventListener('mouseleave', function() {
                hideTooltip();
            });
        }
    });
}

function scrollToSelector() {
    const selector = document.querySelector('.selector-card');
    selector.scrollIntoView({ behavior: 'smooth', block: 'center' });
}

function highlightSelector() {
    const selector = document.getElementById('plantelSelector');
    selector.style.animation = 'highlight-pulse 1s ease';
    
    setTimeout(() => {
        selector.focus();
        selector.style.animation = '';
    }, 1000);
}

// Agregar animación de resaltado
const highlightStyle = document.createElement('style');
highlightStyle.textContent = `
    @keyframes highlight-pulse {
        0%, 100% { 
            box-shadow: 0 0 0 0 rgba(30, 136, 229, 0.4);
        }
        50% { 
            box-shadow: 0 0 0 15px rgba(30, 136, 229, 0);
        }
    }
`;
document.head.appendChild(highlightStyle);

// ========================================
// Tooltip
// ========================================
let tooltipElement = null;

function showTooltip(event, text) {
    hideTooltip();
    
    tooltipElement = document.createElement('div');
    tooltipElement.className = 'custom-tooltip';
    tooltipElement.textContent = text;
    tooltipElement.style.cssText = `
        position: fixed;
        background: rgba(0, 0, 0, 0.85);
        color: white;
        padding: 0.5rem 1rem;
        border-radius: 8px;
        font-size: 0.9rem;
        pointer-events: none;
        z-index: 10000;
        animation: tooltip-appear 0.3s ease;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    `;
    
    document.body.appendChild(tooltipElement);
    
    const rect = tooltipElement.getBoundingClientRect();
    tooltipElement.style.left = `${event.clientX - rect.width / 2}px`;
    tooltipElement.style.top = `${event.clientY - rect.height - 10}px`;
}

function hideTooltip() {
    if (tooltipElement) {
        tooltipElement.remove();
        tooltipElement = null;
    }
}

// Agregar animación de tooltip
const tooltipStyle = document.createElement('style');
tooltipStyle.textContent = `
    @keyframes tooltip-appear {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
`;
document.head.appendChild(tooltipStyle);

// ========================================
// Scroll Effects para Header
// ========================================
function initializeScrollEffects() {
    const header = document.querySelector('.header');
    let lastScroll = 0;
    
    window.addEventListener('scroll', () => {
        const currentScroll = window.pageYOffset;
        
        if (currentScroll > 100) {
            header.style.boxShadow = '0 4px 20px rgba(0, 0, 0, 0.1)';
            header.style.padding = '0.5rem 0';
        } else {
            header.style.boxShadow = '0 2px 8px rgba(0, 0, 0, 0.1)';
            header.style.padding = '1rem 0';
        }
        
        // Ocultar/mostrar header al hacer scroll
        if (currentScroll > lastScroll && currentScroll > 500) {
            header.style.transform = 'translateY(-100%)';
        } else {
            header.style.transform = 'translateY(0)';
        }
        
        lastScroll = currentScroll;
    });
}

// ========================================
// Navegación Activa
// ========================================
function initializeNavigation() {
    const navLinks = document.querySelectorAll('.nav-link');
    const sections = document.querySelectorAll('section[id]');
    
    window.addEventListener('scroll', () => {
        let current = '';
        
        sections.forEach(section => {
            const sectionTop = section.offsetTop;
            const sectionHeight = section.clientHeight;
            
            if (window.pageYOffset >= sectionTop - 200) {
                current = section.getAttribute('id');
            }
        });
        
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === `#${current}`) {
                link.classList.add('active');
            }
        });
    });
    
    // Scroll suave para navegación
    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            const href = link.getAttribute('href');
            if (href.startsWith('#')) {
                e.preventDefault();
                const targetId = href.substring(1);
                const target = document.getElementById(targetId);
                
                if (target) {
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            }
        });
    });
}

// ========================================
// Contador Animado para Estadísticas
// ========================================
function animateCounters() {
    const counters = document.querySelectorAll('.stat-number');
    const speed = 200;
    let animated = false;
    
    const animateCounter = (counter) => {
        const target = counter.textContent;
        const isNumber = /^\d+$/.test(target.replace(/[K+,]/g, ''));
        
        if (!isNumber) return;
        
        const value = parseInt(target.replace(/[K+,]/g, ''));
        const increment = value / speed;
        let current = 0;
        
        const updateCounter = () => {
            current += increment;
            
            if (current < value) {
                if (target.includes('K')) {
                    counter.textContent = Math.floor(current / 1000) + 'K' + (target.includes('+') ? '+' : '');
                } else {
                    counter.textContent = Math.floor(current);
                }
                requestAnimationFrame(updateCounter);
            } else {
                counter.textContent = target;
            }
        };
        
        updateCounter();
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting && !animated) {
                animated = true;
                counters.forEach(counter => animateCounter(counter));
            }
        });
    }, { threshold: 0.5 });
    
    const statsGrid = document.querySelector('.stats-grid');
    if (statsGrid) {
        observer.observe(statsGrid);
    }
}

// ========================================
// Efecto Parallax Suave
// ========================================
function initializeParallax() {
    const mapWrapper = document.getElementById('mapWrapper');
    
    window.addEventListener('scroll', () => {
        const scrolled = window.pageYOffset;
        const mapSection = document.querySelector('.map-section');
        
        if (mapSection) {
            const sectionTop = mapSection.offsetTop;
            const sectionHeight = mapSection.clientHeight;
            
            if (scrolled > sectionTop - window.innerHeight && scrolled < sectionTop + sectionHeight) {
                const offset = (scrolled - sectionTop) * 0.1;
                mapWrapper.style.transform = `translateY(${offset}px)`;
            }
        }
    });
}

// ========================================
// Inicialización al Cargar la Página
// ========================================
document.addEventListener('DOMContentLoaded', function() {
    console.log('🎓 Página CONALEP cargada exitosamente');
    
    // Inicializar todas las funcionalidades
    createParticles();
    initializeSelector();
    initializeMapInteractions();
    initializeScrollEffects();
    initializeNavigation();
    animateCounters();
    initializeParallax();
    
    // Animación de entrada para elementos
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.animation = 'fadeInUp 0.8s ease forwards';
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);
    
    // Observar elementos para animación
    document.querySelectorAll('.selector-card, .map-container').forEach(el => {
        el.style.opacity = '0';
        observer.observe(el);
    });
    
    console.log('✅ Todas las funcionalidades inicializadas');
});

// ========================================
// Manejo de Resize
// ========================================
let resizeTimer;
window.addEventListener('resize', function() {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function() {
        console.log('📐 Ventana redimensionada');
        // Reajustar elementos si es necesario
    }, 250);
});

// ========================================
// Prevenir comportamiento por defecto en algunos elementos
// ========================================
document.addEventListener('dragstart', (e) => {
    if (e.target.tagName === 'IMG' || e.target.tagName === 'svg') {
        e.preventDefault();
    }
});

// ========================================
// Mensaje de Bienvenida en Consola
// ========================================
console.log('%c🎓 CONALEP - Sistema de Planteles', 'font-size: 20px; font-weight: bold; color: #1e88e5;');
console.log('%c✨ Diseñado con tecnología moderna', 'font-size: 14px; color: #666;');
console.log('%c📍 Encuentra tu plantel ideal', 'font-size: 14px; color: #666;');
