// Search functionality for guides

let allGuides = [];

// Initialize search page
document.addEventListener('DOMContentLoaded', function() {
    loadGuides();
    setupSearchFilters();
});

// Load all guides from backend
async function loadGuides() {
    try {
        // Fetch guides from servlet
        const response = await fetch('ViewGuideServlet');
        
        if (response.ok) {
            // If servlet returns HTML with guides, parse it
            // Or if it returns JSON, parse JSON
            const contentType = response.headers.get('content-type');
            
            if (contentType && contentType.includes('application/json')) {
                const data = await response.json();
                allGuides = data.guides || [];
            } else {
                // Parse from page if servlet forwards to JSP
                // For now, we'll fetch from a JSON endpoint or parse the page
                allGuides = await parseGuidesFromPage();
            }
            
            displayGuides(allGuides);
        } else {
            utils.showAlert('Failed to load guides', 'error');
        }
    } catch (error) {
        console.error('Error loading guides:', error);
        utils.showAlert('An error occurred while loading guides', 'error');
    }
}

// Parse guides from current page (if servlet forwards to JSP)
async function parseGuidesFromPage() {
    const guides = [];
    // This would parse guides if they're already on the page
    // For now, return empty array - implement based on your JSP structure
    return guides;
}

// Setup search filters
function setupSearchFilters() {
    const searchInput = document.getElementById('searchInput');
    const locationFilter = document.getElementById('locationFilter');
    const languageFilter = document.getElementById('languageFilter');
    const priceFilter = document.getElementById('priceFilter');

    if (searchInput) {
        searchInput.addEventListener('input', filterGuides);
    }

    if (locationFilter) {
        locationFilter.addEventListener('change', filterGuides);
    }

    if (languageFilter) {
        languageFilter.addEventListener('change', filterGuides);
    }

    if (priceFilter) {
        priceFilter.addEventListener('change', filterGuides);
    }
}

// Filter guides based on search criteria
function filterGuides() {
    const searchTerm = document.getElementById('searchInput')?.value.toLowerCase() || '';
    const location = document.getElementById('locationFilter')?.value || '';
    const language = document.getElementById('languageFilter')?.value || '';
    const maxPrice = document.getElementById('priceFilter')?.value || '';

    const filtered = allGuides.filter(guide => {
        const matchesSearch = !searchTerm || 
            guide.name?.toLowerCase().includes(searchTerm) ||
            guide.location?.toLowerCase().includes(searchTerm);
        
        const matchesLocation = !location || guide.location === location;
        const matchesLanguage = !language || guide.language?.includes(language);
        const matchesPrice = !maxPrice || parseFloat(guide.cost) <= parseFloat(maxPrice);

        return matchesSearch && matchesLocation && matchesLanguage && matchesPrice;
    });

    displayGuides(filtered);
}

// Display guides in the grid
function displayGuides(guides) {
    const guidesGrid = document.getElementById('guidesGrid');
    if (!guidesGrid) return;

    if (guides.length === 0) {
        guidesGrid.innerHTML = `
            <div class="no-results">
                <div class="no-results-icon">🔍</div>
                <h3>No guides found</h3>
                <p>Try adjusting your search filters</p>
            </div>
        `;
        return;
    }

    guidesGrid.innerHTML = guides.map(guide => `
        <div class="guide-card">
            <img src="images/default-avatar.png" alt="${guide.name}" class="guide-card-image" 
                 onerror="this.src='images/default-avatar.png'">
            <div class="guide-card-content">
                <div class="guide-card-header">
                    <h3 class="guide-name">${guide.name || 'N/A'}</h3>
                    <div class="guide-rating">⭐ 4.5</div>
                </div>
                <div class="guide-location">
                    📍 ${guide.location || 'N/A'}
                </div>
                <div class="guide-languages">
                    ${(guide.language || '').split(',').map(lang => 
                        `<span class="language-tag">${lang.trim()}</span>`
                    ).join('')}
                </div>
                <div class="guide-price">${utils.formatCurrency(parseFloat(guide.cost || 0))}/day</div>
                <div class="guide-card-actions">
                    <a href="pages/profile.html?guide=${guide.username}" class="btn btn-primary btn-view-profile">
                        View Profile
                    </a>
                    <a href="pages/booking-confirmation.html?guide=${guide.username}" class="btn btn-secondary">
                        Book Now
                    </a>
                </div>
            </div>
        </div>
    `).join('');
}

// Export functions
window.searchModule = {
    loadGuides,
    filterGuides,
    displayGuides
};

