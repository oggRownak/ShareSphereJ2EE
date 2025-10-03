// ==================== DOM Elements ====================
const sidebar = document.getElementById("sidebar");
const overlay = document.getElementById("overlay");
const headerToggle = document.getElementById("headerToggle");
const mainContent = document.getElementById("mainContent");
const navLinks = document.querySelectorAll(".nav-link");
const loginBtn = document.getElementById("loginBtn");
const profileImg = document.getElementById("profileImg");
const usernameSpan = document.getElementById("username");

// ==================== Sidebar Toggle ====================
headerToggle.addEventListener("click", () => {
    const isActive = sidebar.classList.toggle("active");
    overlay.style.display = isActive && window.innerWidth < 768 ? "block" : "none";

    if (window.innerWidth >= 768) {
        mainContent.classList.toggle("shifted", isActive);
    }
});

// ==================== Overlay Close ====================
overlay.addEventListener("click", () => {
    sidebar.classList.remove("active");
    overlay.style.display = "none";
    if (window.innerWidth >= 768) {
        mainContent.classList.remove("shifted");
    }
});

// ==================== Section Switching ====================
function showSection(sectionId) {
    document.querySelectorAll(".section").forEach(sec => sec.classList.remove("active"));
    document.getElementById(sectionId).classList.add("active");

    navLinks.forEach(link => {
        link.classList.remove("active");
        if (link.dataset.section === sectionId) {
            link.classList.add("active");
        }
    });

    if (window.innerWidth < 768) {
        sidebar.classList.remove("active");
        overlay.style.display = "none";
    }
}

navLinks.forEach(link => {
    link.addEventListener("click", function() {
        showSection(this.dataset.section);
    });
});

// ==================== Window Resize ====================
window.addEventListener("resize", () => {
    if (window.innerWidth >= 768) {
        overlay.style.display = "none";
        mainContent.classList.toggle("shifted", sidebar.classList.contains("active"));
    } else {
        mainContent.classList.remove("shifted");
    }
});

// ==================== Initial Sidebar State ====================
if (window.innerWidth >= 992) {
    sidebar.classList.add("active");
    mainContent.classList.add("shifted");
}

// ==================== Authentication Handling ====================
document.addEventListener("DOMContentLoaded", () => {
    // JSP will inject session attributes into DOM
    const loggedIn = document.body.dataset.loggedIn === "true"; 
    const userName = document.body.dataset.username || "";
    const userProfile = document.body.dataset.profileimg || (window.contextPath + "/assets/images/profile.webp");

    if (loggedIn) {
        if (loginBtn) loginBtn.style.display = "none";
        if (profileImg) {
            profileImg.style.display = "inline-block";
            profileImg.src = userProfile;
            profileImg.alt = "Profile Image";
            profileImg.style.width = "40px";
            profileImg.style.height = "40px";
            profileImg.style.borderRadius = "50%";
            profileImg.style.objectFit = "cover";
        }
        if (usernameSpan) usernameSpan.textContent = userName;
    } else {
        if (loginBtn) loginBtn.style.display = "inline-block";
        if (profileImg) profileImg.style.display = "none";
    }
});


document.querySelectorAll('.write-effect').forEach(el => {
        // measure text width
	const span = document.createElement('span');
	span.style.visibility = 'hidden';
	span.style.whiteSpace = 'nowrap';
	span.style.font = getComputedStyle(el).font;
	span.textContent = el.textContent;
	document.body.appendChild(span);
	
	const textWidth = span.offsetWidth + 'px';
	el.style.setProperty('--text-width', textWidth);
	el.style.animation = `typing 5s steps(${el.textContent.length}, end) infinite`;
	
	document.body.removeChild(span);
	});
	
	
	
	

/**
 * 
 */