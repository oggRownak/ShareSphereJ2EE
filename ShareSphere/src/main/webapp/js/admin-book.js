const BooksModule = (() => {

    // Show the form overlay
    function showForm() {
        document.getElementById("bookOverlay").classList.remove("hidden");
        document.getElementById("bookFormContainer").classList.remove("hidden");
        document.getElementById("bookFormTitle").textContent = "Add New Book";
        document.getElementById("bookForm").reset();
        document.getElementById("bookId").value = "";
    }

    // Hide the form overlay
    function hideForm() {
        document.getElementById("bookOverlay").classList.add("hidden");
        document.getElementById("bookFormContainer").classList.add("hidden");
    }

    return {
        showForm,
        hideForm
    };
})();
