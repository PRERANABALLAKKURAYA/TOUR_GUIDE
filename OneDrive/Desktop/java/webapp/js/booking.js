// Booking logic

let selectedGuide = null;
let bookingData = {};

// Initialize booking page
document.addEventListener('DOMContentLoaded', function() {
    loadGuideInfo();
    setupBookingForm();
    calculateTotal();
});

// Load guide information
async function loadGuideInfo() {
    const params = utils.getUrlParams();
    const guideUsername = params.guide || params.id;

    if (!guideUsername) {
        utils.showAlert('No guide selected', 'error');
        window.location.href = 'pages/guide-listing.html';
        return;
    }

    try {
        // Fetch guide details from backend
        // This would call a servlet to get guide details
        // For now, we'll use the guide data from the URL or session
        
        selectedGuide = {
            username: guideUsername,
            name: params.name || 'Guide Name',
            location: params.location || 'Location',
            cost: params.cost || '0'
        };

        displayGuideSummary(selectedGuide);
    } catch (error) {
        console.error('Error loading guide info:', error);
        utils.showAlert('Failed to load guide information', 'error');
    }
}

// Display guide summary
function displayGuideSummary(guide) {
    const summaryContainer = document.querySelector('.guide-summary');
    if (summaryContainer) {
        summaryContainer.innerHTML = `
            <img src="images/default-avatar.png" alt="${guide.name}" class="guide-summary-avatar"
                 onerror="this.src='images/default-avatar.png'">
            <div class="guide-summary-info">
                <h3>${guide.name}</h3>
                <p>📍 ${guide.location}</p>
                <p>💰 ${utils.formatCurrency(parseFloat(guide.cost))}/day</p>
            </div>
        `;
    }
}

// Setup booking form
function setupBookingForm() {
    const bookingForm = document.getElementById('bookingForm');
    if (bookingForm) {
        bookingForm.addEventListener('submit', handleBookingSubmit);
    }

    // Date and time inputs
    const dateInput = document.getElementById('bookingDate');
    const timeInput = document.getElementById('bookingTime');

    if (dateInput) {
        dateInput.addEventListener('change', calculateTotal);
        // Set minimum date to today
        const today = new Date().toISOString().split('T')[0];
        dateInput.setAttribute('min', today);
    }

    if (timeInput) {
        timeInput.addEventListener('change', calculateTotal);
    }

    // Duration input
    const durationInput = document.getElementById('duration');
    if (durationInput) {
        durationInput.addEventListener('change', calculateTotal);
    }

    // Payment method selection
    const paymentMethods = document.querySelectorAll('.payment-method');
    paymentMethods.forEach(method => {
        method.addEventListener('click', function() {
            paymentMethods.forEach(m => m.classList.remove('selected'));
            this.classList.add('selected');
        });
    });
}

// Calculate total price
function calculateTotal() {
    if (!selectedGuide) return;

    const date = document.getElementById('bookingDate')?.value;
    const duration = parseInt(document.getElementById('duration')?.value || 1);
    const costPerDay = parseFloat(selectedGuide.cost || 0);

    bookingData.date = date;
    bookingData.duration = duration;
    bookingData.costPerDay = costPerDay;
    bookingData.total = costPerDay * duration;

    // Update summary
    updateBookingSummary();
}

// Update booking summary
function updateBookingSummary() {
    const summaryRows = document.querySelectorAll('.summary-row');
    
    // Update date
    const dateRow = Array.from(summaryRows).find(row => 
        row.querySelector('.summary-label')?.textContent.includes('Date')
    );
    if (dateRow && bookingData.date) {
        dateRow.querySelector('.summary-value').textContent = utils.formatDate(bookingData.date);
    }

    // Update duration
    const durationRow = Array.from(summaryRows).find(row => 
        row.querySelector('.summary-label')?.textContent.includes('Duration')
    );
    if (durationRow) {
        durationRow.querySelector('.summary-value').textContent = 
            `${bookingData.duration} day${bookingData.duration > 1 ? 's' : ''}`;
    }

    // Update total
    const totalRow = Array.from(summaryRows).find(row => 
        row.querySelector('.summary-label')?.textContent.includes('Total')
    );
    if (totalRow) {
        totalRow.querySelector('.summary-value').textContent = 
            utils.formatCurrency(bookingData.total || 0);
    }
}

// Handle booking submission
async function handleBookingSubmit(e) {
    e.preventDefault();

    if (!selectedGuide) {
        utils.showAlert('No guide selected', 'error');
        return;
    }

    const date = document.getElementById('bookingDate')?.value;
    const time = document.getElementById('bookingTime')?.value;
    const duration = document.getElementById('duration')?.value;
    const specialRequests = document.getElementById('specialRequests')?.value;
    const paymentMethod = document.querySelector('.payment-method.selected input')?.value;

    if (!date || !time || !duration || !paymentMethod) {
        utils.showAlert('Please fill in all required fields', 'error');
        return;
    }

    // Show loading
    const submitBtn = e.target.querySelector('button[type="submit"]');
    const originalText = submitBtn.textContent;
    submitBtn.textContent = 'Processing...';
    submitBtn.disabled = true;

    try {
        // Send booking request to backend servlet
        // This would be a new BookingServlet
        const bookingData = {
            guideUsername: selectedGuide.username,
            date,
            time,
            duration,
            specialRequests,
            paymentMethod,
            total: bookingData.total
        };

        // For now, simulate success
        // In production, this would call a servlet
        setTimeout(() => {
            window.location.href = 'pages/booking-confirmation.html?booking=success';
        }, 1000);

    } catch (error) {
        console.error('Booking error:', error);
        utils.showAlert('Failed to process booking', 'error');
        submitBtn.textContent = originalText;
        submitBtn.disabled = false;
    }
}

