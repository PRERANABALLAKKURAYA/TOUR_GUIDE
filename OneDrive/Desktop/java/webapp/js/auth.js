// Login/Register logic

// Login form handler
document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            
            if (!username || !password) {
                utils.showAlert('Please fill in all fields', 'error');
                return;
            }

            // Show loading state
            const submitBtn = loginForm.querySelector('button[type="submit"]');
            const originalText = submitBtn.textContent;
            submitBtn.textContent = 'Logging in...';
            submitBtn.disabled = true;

            try {
                // Send login request to servlet
                const formData = new FormData();
                formData.append('username', username);
                formData.append('password', password);

                const response = await fetch('LoginServlet', {
                    method: 'POST',
                    body: formData
                });

                if (response.redirected) {
                    // Login successful - redirect
                    window.location.href = response.url;
                } else {
                    const result = await response.text();
                    if (result.includes('error')) {
                        utils.showAlert('Invalid username or password', 'error');
                    } else {
                        // Store user info in session storage
                        sessionStorage.setItem('username', username);
                        // Redirect based on user type (handled by servlet)
                        window.location.reload();
                    }
                }
            } catch (error) {
                console.error('Login error:', error);
                utils.showAlert('An error occurred. Please try again.', 'error');
            } finally {
                submitBtn.textContent = originalText;
                submitBtn.disabled = false;
            }
        });
    }

    // Register form handler
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const userType = document.querySelector('input[name="userType"]:checked')?.value;

            if (!username || !password || !confirmPassword || !userType) {
                utils.showAlert('Please fill in all fields', 'error');
                return;
            }

            if (password !== confirmPassword) {
                utils.showAlert('Passwords do not match', 'error');
                return;
            }

            // Show loading state
            const submitBtn = registerForm.querySelector('button[type="submit"]');
            const originalText = submitBtn.textContent;
            submitBtn.textContent = 'Registering...';
            submitBtn.disabled = true;

            try {
                // Send registration request to servlet
                const formData = new FormData();
                formData.append('username', username);
                formData.append('password', password);
                formData.append('userType', userType);

                const response = await fetch('RegisterServlet', {
                    method: 'POST',
                    body: formData
                });

                if (response.redirected) {
                    // Registration successful - redirect
                    window.location.href = response.url;
                } else {
                    const result = await response.text();
                    if (result.includes('error')) {
                        utils.showAlert('Registration failed. Username may already exist.', 'error');
                    } else {
                        // Store user info
                        sessionStorage.setItem('username', username);
                        sessionStorage.setItem('userType', userType);
                        window.location.reload();
                    }
                }
            } catch (error) {
                console.error('Registration error:', error);
                utils.showAlert('An error occurred. Please try again.', 'error');
            } finally {
                submitBtn.textContent = originalText;
                submitBtn.disabled = false;
            }
        });

        // User type selector
        const userTypeOptions = document.querySelectorAll('.user-type-option');
        userTypeOptions.forEach(option => {
            // Click on the entire option div
            option.addEventListener('click', function(e) {
                e.preventDefault();
                userTypeOptions.forEach(opt => opt.classList.remove('selected'));
                this.classList.add('selected');
                const radio = this.querySelector('input[type="radio"]');
                if (radio) {
                    radio.checked = true;
                }
            });
            
            // Also handle radio change
            const radio = option.querySelector('input[type="radio"]');
            if (radio) {
                radio.addEventListener('change', function() {
                    if (this.checked) {
                        userTypeOptions.forEach(opt => opt.classList.remove('selected'));
                        option.classList.add('selected');
                    }
                });
            }
        });
    }
});

