
document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // 1. NAVBAR SCROLL EFFECT
    // ==========================================

    const navbar = document.querySelector(".navbar");

    if (navbar) {
        window.addEventListener("scroll", function () {
            if (window.scrollY > 40) {
                navbar.classList.add("shadow-sm");
            } else {
                navbar.classList.remove("shadow-sm");
            }
        });
    }


    // ==========================================
    // 2. FADE-IN ANIMATIONS
    // ==========================================

    const animatedElements = document.querySelectorAll(".fade-in");

    if ("IntersectionObserver" in window) {

        const observer = new IntersectionObserver(
            function (entries, observerInstance) {

                entries.forEach(function (entry) {

                    if (entry.isIntersecting) {
                        entry.target.classList.add("visible");
                        observerInstance.unobserve(entry.target);
                    }

                });

            },
            {
                threshold: 0.1
            }
        );

        animatedElements.forEach(function (element) {
            observer.observe(element);
        });

    } else {

        animatedElements.forEach(function (element) {
            element.classList.add("visible");
        });

    }


    // ==========================================
    // 3. BOOTSTRAP FORM VALIDATION
    // ==========================================

    const forms = document.querySelectorAll(".needs-validation");

    forms.forEach(function (form) {

        form.addEventListener("submit", function (event) {

            if (!form.checkValidity()) {

                event.preventDefault();
                event.stopPropagation();

            }

            form.classList.add("was-validated");

        }, false);

    });


    // ==========================================
    // 4. PASSWORD VISIBILITY
    // ==========================================

    window.togglePassword = function (inputId, iconId) {

        const passwordInput = document.getElementById(inputId);
        const icon = document.getElementById(iconId);

        if (!passwordInput) return;

        if (passwordInput.type === "password") {

            passwordInput.type = "text";

            if (icon) {
                icon.classList.remove("bi-eye");
                icon.classList.add("bi-eye-slash");
            }

        } else {

            passwordInput.type = "password";

            if (icon) {
                icon.classList.remove("bi-eye-slash");
                icon.classList.add("bi-eye");
            }

        }

    };


    // ==========================================
    // 5. CHATBOT MESSAGE INTERFACE
    // ==========================================

    const chatForm = document.getElementById("chatForm");
    const chatInput = document.getElementById("chatInput");
    const chatMessages = document.getElementById("chatMessages");

    if (chatForm && chatInput && chatMessages) {

        chatForm.addEventListener("submit", function (event) {

            event.preventDefault();

            const message = chatInput.value.trim();

            if (!message) return;

            // Display user message safely.

            const userMessage = document.createElement("div");

            userMessage.className = "chat-message user-message";
            userMessage.textContent = message;

            chatMessages.appendChild(userMessage);

            chatInput.value = "";

            chatMessages.scrollTop = chatMessages.scrollHeight;

            // Show temporary status.
            // Real AI response must come from the Flask backend.

            const typingMessage = document.createElement("div");

            typingMessage.className = "chat-message bot-message";
            typingMessage.textContent = "Connecting to health assistant...";

            chatMessages.appendChild(typingMessage);

            chatMessages.scrollTop = chatMessages.scrollHeight;

            // Replace this placeholder with your real backend API.
            // Do not display a fabricated medical answer.

            window.setTimeout(function () {

                typingMessage.textContent =
                    "The AI service is not connected yet. Please try again after the backend integration is complete.";

                chatMessages.scrollTop = chatMessages.scrollHeight;

            }, 700);

        });

    }


    // ==========================================
    // 6. BACK-TO-TOP BUTTON
    // ==========================================

    const backToTop = document.getElementById("backToTop");

    if (backToTop) {

        window.addEventListener("scroll", function () {

            if (window.scrollY > 300) {
                backToTop.style.display = "flex";
            } else {
                backToTop.style.display = "none";
            }

        });

        backToTop.addEventListener("click", function () {

            window.scrollTo({
                top: 0,
                behavior: "smooth"
            });

        });

    }


    // ==========================================
    // 7. CURRENT YEAR IN FOOTER
    // ==========================================

    const yearElement = document.getElementById("currentYear");

    if (yearElement) {
        yearElement.textContent = new Date().getFullYear();
    }


    // ==========================================
    // 8. CONTACT FORM APPOINTMENT VALIDATION
    // ==========================================

    const enquiryType = document.getElementById("enquiry_type");

    const appointmentDate = document.getElementById("appointment_date");

    if (enquiryType && appointmentDate) {

        enquiryType.addEventListener("change", function () {

            const isAppointment =
                enquiryType.value === "Appointment Request";

            appointmentDate.required = isAppointment;

        });

    }


    // ==========================================
    // 9. MEDICINE SEARCH VALIDATION
    // ==========================================

    const medicineSearch = document.querySelector(
        'form[action*="medicine"] input[name="search"]'
    );

    if (medicineSearch) {

        medicineSearch.addEventListener("input", function () {

            this.value = this.value.replace(/^\s+/, "");

        });

    }


    // ==========================================
    // 10. DISEASE PREDICTION VALIDATION
    // ==========================================

    const predictionForm = document.getElementById("predictionForm");

    if (predictionForm) {

        predictionForm.addEventListener("submit", function (event) {

            const selectedSymptoms = predictionForm.querySelectorAll(
                'input[name="symptoms"]:checked'
            );

            if (selectedSymptoms.length === 0) {

                event.preventDefault();

                alert("Please select at least one symptom.");

            }

        });

    }


    // ==========================================
    // 11. MOBILE NAVBAR AUTO CLOSE
    // ==========================================

    const navLinks = document.querySelectorAll(
        ".navbar-collapse .nav-link"
    );

    const navbarCollapse = document.querySelector(".navbar-collapse");

    navLinks.forEach(function (link) {

        link.addEventListener("click", function () {

            if (
                navbarCollapse &&
                navbarCollapse.classList.contains("show") &&
                window.bootstrap
            ) {

                const collapseInstance =
                    bootstrap.Collapse.getOrCreateInstance(navbarCollapse);

                collapseInstance.hide();

            }

        });

    });


    // ==========================================
    // 12. CONSOLE MESSAGE
    // ==========================================

    console.log("MedNeura Frontend Loaded Successfully!");

});
