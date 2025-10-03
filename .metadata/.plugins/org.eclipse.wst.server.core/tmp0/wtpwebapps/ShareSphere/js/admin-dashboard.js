document.addEventListener("DOMContentLoaded", () => {
    const sidebarLinks = document.querySelectorAll("aside a");
    const sections = document.querySelectorAll(".section");

    // Show Section Function
    function showSection(sectionId) {
        // Hide all sections
        sections.forEach(sec => sec.classList.remove("active"));
        
        // Remove active from all links
        sidebarLinks.forEach(link => link.classList.remove("active"));

        // Show clicked section
        const targetSection = document.getElementById(sectionId);
        if (targetSection) targetSection.classList.add("active");

        // Highlight menu link
        sidebarLinks.forEach(link => {
            if (link.getAttribute("data-section") === sectionId) {
                link.classList.add("active");
            }
        });
    }

    // Attach click listeners
    sidebarLinks.forEach(link => {
        link.addEventListener("click", (e) => {
            e.preventDefault();
            const sectionId = link.getAttribute("data-section");
            showSection(sectionId);
        });
    });

    // Default open dashboard
    showSection("dashboard");

    // ==========================
    // Only useful Admin UI helper
    // ==========================

    // Toggle Add Admin form
    window.toggleAddAdmin = function() {
        const addSection = document.getElementById("addAdminSection");
        if (addSection) {
            addSection.style.display = 
                (addSection.style.display === "none" || addSection.style.display === "") 
                ? "block" : "none";
        }
    };
});
