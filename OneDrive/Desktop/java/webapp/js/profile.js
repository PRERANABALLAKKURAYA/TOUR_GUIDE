// Profile management functionality

let currentProfile = null;

// Initialize profile page
document.addEventListener('DOMContentLoaded', function() {
    loadProfile();
    setupEditForm();
});

// Load user profile
async function loadProfile() {
    const params = utils.getUrlParams();
    const username = params.username || params.guide || utils.getCurrentUser()?.username;

    if (!username) {
        utils.showAlert('No user specified', 'error');
        return;
    }

    try {
        // Fetch profile from backend
        // This would call a servlet to get profile data
        // For guides, use GuideServlet or a ProfileServlet
        
        // For now, use mock data structure
        currentProfile = {
            username: username,
            name: 'User Name',
            location: 'Location',
            language: 'English',
            cost: '100',
            phone: '123-456-7890',
            userType: utils.getCurrentUser()?.userType || 'tourist'
        };

        displayProfile(currentProfile);
    } catch (error) {
        console.error('Error loading profile:', error);
        utils.showAlert('Failed to load profile', 'error');
    }
}

// Display profile information
function displayProfile(profile) {
    // Update header
    const profileHeader = document.querySelector('.profile-header');
    if (profileHeader) {
        profileHeader.innerHTML = `
            <img src="images/default-avatar.png" alt="${profile.name}" class="profile-avatar"
                 onerror="this.src='images/default-avatar.png'">
            <div class="profile-info">
                <h1>${profile.name || 'N/A'}</h1>
                <p>📍 ${profile.location || 'N/A'}</p>
                ${profile.userType === 'guide' ? 
                    `<span class="profile-badge">Tour Guide</span>` : 
                    `<span class="profile-badge">Tourist</span>`
                }
            </div>
        `;
    }

    // Update profile fields
    updateProfileField('name', profile.name);
    updateProfileField('location', profile.location);
    updateProfileField('language', profile.language);
    updateProfileField('cost', profile.cost ? utils.formatCurrency(parseFloat(profile.cost)) : 'N/A');
    updateProfileField('phone', profile.phone);
}

// Update a profile field
function updateProfileField(fieldName, value) {
    const field = document.querySelector(`[data-field="${fieldName}"]`);
    if (field) {
        const valueElement = field.querySelector('.profile-field-value');
        if (valueElement) {
            valueElement.textContent = value || 'N/A';
        }
    }
}

// Setup edit form
function setupEditForm() {
    const editBtn = document.getElementById('editProfileBtn');
    const saveBtn = document.getElementById('saveProfileBtn');
    const cancelBtn = document.getElementById('cancelEditBtn');
    const editForm = document.getElementById('profileEditForm');

    if (editBtn) {
        editBtn.addEventListener('click', function() {
            switchToEditMode();
        });
    }

    if (saveBtn) {
        saveBtn.addEventListener('click', async function(e) {
            e.preventDefault();
            await saveProfile();
        });
    }

    if (cancelBtn) {
        cancelBtn.addEventListener('click', function() {
            switchToViewMode();
        });
    }
}

// Switch to edit mode
function switchToEditMode() {
    const viewMode = document.querySelector('.profile-view-mode');
    const editMode = document.querySelector('.profile-edit-mode');

    if (viewMode) viewMode.classList.add('hidden');
    if (editMode) editMode.classList.remove('hidden');

    // Populate form with current data
    if (currentProfile) {
        document.getElementById('editName')?.value = currentProfile.name || '';
        document.getElementById('editLocation')?.value = currentProfile.location || '';
        document.getElementById('editLanguage')?.value = currentProfile.language || '';
        document.getElementById('editCost')?.value = currentProfile.cost || '';
        document.getElementById('editPhone')?.value = currentProfile.phone || '';
    }
}

// Switch to view mode
function switchToViewMode() {
    const viewMode = document.querySelector('.profile-view-mode');
    const editMode = document.querySelector('.profile-edit-mode');

    if (viewMode) viewMode.classList.remove('hidden');
    if (editMode) editMode.classList.add('hidden');
}

// Save profile
async function saveProfile() {
    const name = document.getElementById('editName')?.value;
    const location = document.getElementById('editLocation')?.value;
    const language = document.getElementById('editLanguage')?.value;
    const cost = document.getElementById('editCost')?.value;
    const phone = document.getElementById('editPhone')?.value;

    if (!name || !location || !language || !phone) {
        utils.showAlert('Please fill in all required fields', 'error');
        return;
    }

    // Show loading
    const saveBtn = document.getElementById('saveProfileBtn');
    const originalText = saveBtn.textContent;
    saveBtn.textContent = 'Saving...';
    saveBtn.disabled = true;

    try {
        // Send update to GuideServlet
        const formData = new FormData();
        formData.append('name', name);
        formData.append('location', location);
        formData.append('language', language);
        formData.append('cost', cost);
        formData.append('phone', phone);

        const response = await fetch('GuideServlet', {
            method: 'POST',
            body: formData
        });

        if (response.ok || response.redirected) {
            utils.showAlert('Profile updated successfully', 'success');
            
            // Update current profile
            currentProfile = {
                ...currentProfile,
                name,
                location,
                language,
                cost,
                phone
            };

            displayProfile(currentProfile);
            switchToViewMode();
        } else {
            utils.showAlert('Failed to update profile', 'error');
        }
    } catch (error) {
        console.error('Error saving profile:', error);
        utils.showAlert('An error occurred while saving', 'error');
    } finally {
        saveBtn.textContent = originalText;
        saveBtn.disabled = false;
    }
}

