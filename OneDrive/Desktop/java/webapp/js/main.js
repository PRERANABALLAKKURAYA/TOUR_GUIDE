// Common utilities for Intelligent Tour Guide Finder

// API base URL - update this to match your servlet paths
const API_BASE = '';

// Utility functions
const utils = {
    // Show alert message
    showAlert: function(message, type = 'info') {
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert alert-${type}`;
        alertDiv.textContent = message;
        
        const container = document.querySelector('.container') || document.body;
        container.insertBefore(alertDiv, container.firstChild);
        
        setTimeout(() => {
            alertDiv.remove();
        }, 5000);
    },

    // Format date
    formatDate: function(dateString) {
        const date = new Date(dateString);
        return date.toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });
    },

    // Format currency
    formatCurrency: function(amount) {
        return new Intl.NumberFormat('en-US', {
            style: 'currency',
            currency: 'USD'
        }).format(amount);
    },

    // Get URL parameters
    getUrlParams: function() {
        const params = {};
        const urlParams = new URLSearchParams(window.location.search);
        for (const [key, value] of urlParams) {
            params[key] = value;
        }
        return params;
    },

    // Check if user is logged in (from session)
    isLoggedIn: function() {
        // This should check session - implement based on your backend
        return sessionStorage.getItem('username') !== null;
    },

    // Get current user
    getCurrentUser: function() {
        return {
            username: sessionStorage.getItem('username'),
            userType: sessionStorage.getItem('userType')
        };
    },

    // Logout
    logout: function() {
        sessionStorage.clear();
        window.location.href = 'login.html';
    },

    // Make API request
    apiRequest: async function(url, method = 'GET', data = null) {
        const options = {
            method: method,
            headers: {
                'Content-Type': 'application/json'
            }
        };

        if (data) {
            options.body = JSON.stringify(data);
        }

        try {
            const response = await fetch(API_BASE + url, options);
            const result = await response.json();
            return result;
        } catch (error) {
            console.error('API request failed:', error);
            utils.showAlert('An error occurred. Please try again.', 'error');
            return null;
        }
    }
};

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    // Add logout functionality to logout buttons
    const logoutButtons = document.querySelectorAll('.logout-btn');
    logoutButtons.forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            utils.logout();
        });
    });

    // Check authentication for protected pages
    const protectedPages = ['dashboard', 'profile', 'booking'];
    const currentPage = window.location.pathname.split('/').pop().replace('.html', '');
    
    if (protectedPages.includes(currentPage) && !utils.isLoggedIn()) {
        window.location.href = 'login.html';
    }
});

// Export for use in other files
if (typeof module !== 'undefined' && module.exports) {
    module.exports = utils;
}

