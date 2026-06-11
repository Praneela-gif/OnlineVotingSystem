<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<!-- Main Hero Section -->
<div class="content d-flex justify-content-center align-items-center py-5">
    <div class="container py-4">
        <div class="row align-items-center g-5">
            <!-- Hero Left Side: Pitch and Call to Action -->
            <div class="col-lg-6 text-start animate-fade-in-up">
                <span class="badge bg-indigo-soft text-primary px-3 py-2 rounded-pill fw-bold mb-3 shadow-sm border border-primary-subtle" style="background: rgba(79, 70, 229, 0.09);">
                    <i class="bi bi-shield-fill-check me-1"></i> Next-Gen Voting System
                </span>
                <h1 class="display-3 fw-black mb-3 text-slate-900" style="letter-spacing: -1.5px; line-height: 1.1; font-weight: 850;">
                    Your Vote, <br/>Your <span class="bg-gradient-text" style="background: var(--gradient-brand); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Future</span>.
                </h1>
                <p class="lead text-secondary mb-4 fs-5" style="line-height: 1.6;">
                    Empowering democracy with secure, decentralized, and state-of-the-art cryptographic voting technology. Register today to cast your digital ballot with absolute peace of mind.
                </p>
                <div class="d-flex flex-row flex-wrap gap-3">
                    <a href="UserLogin.jsp" class="btn-brand-primary btn-lg"><i class="bi bi-box-arrow-in-right me-1"></i> Access Voting Booth</a>
                    <a href="UserRegistration.jsp" class="btn-brand-outline btn-lg"><i class="bi bi-pencil-square me-1"></i> Register as Voter</a>
                </div>
            </div>
            
            <!-- Hero Right Side: Floating Interactive Graphics Panel -->
            <div class="col-lg-6 d-flex justify-content-center align-items-center animate-fade-in-up" style="animation-delay: 0.1s;">
                <div class="glass-panel p-5 text-center animate-float" style="max-width: 480px; width: 100%; border-radius: var(--radius-xl); background: rgba(255,255,255,0.9);">
                    <div class="welcome-icon-container mb-4 d-inline-flex justify-content-center align-items-center rounded-circle" style="width: 80px; height: 80px; background: linear-gradient(135deg, rgba(79, 70, 229, 0.15) 0%, rgba(14, 165, 233, 0.15) 100%);">
                        <i class="bi bi-person-check-fill fs-1" style="background: var(--gradient-brand); -webkit-background-clip: text; -webkit-text-fill-color: transparent;"></i>
                    </div>
                    <h3 class="fw-bold mb-2">Secure Voter ID</h3>
                    <p class="text-secondary mb-4">Your digital identity is verified and locked using zero-knowledge encryption protocols.</p>
                    
                    <hr class="my-4" style="opacity: 0.08;" />
                    
                    <div class="row g-3 text-start">
                        <div class="col-6">
                            <div class="p-3 border rounded-3 bg-light-subtle d-flex align-items-center gap-2">
                                <i class="bi bi-fingerprint text-indigo fs-3"></i>
                                <div>
                                    <h6 class="mb-0 fw-bold">100%</h6>
                                    <small class="text-muted">Biometric / OTP</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="p-3 border rounded-3 bg-light-subtle d-flex align-items-center gap-2">
                                <i class="bi bi-cpu text-info fs-3"></i>
                                <div>
                                    <h6 class="mb-0 fw-bold">Immutable</h6>
                                    <small class="text-muted">Data Ledger</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Features Section -->
<section class="py-5 bg-white border-top border-bottom border-light-subtle">
    <div class="container py-4">
        <div class="text-center mb-5 max-width-md mx-auto">
            <h2 class="fw-extrabold text-slate-900 display-5" style="letter-spacing: -1px; font-weight: 800;">Why vote digitally with us?</h2>
            <p class="text-secondary fs-5 mt-2">Every step is engineered to maximize safety, anonymity, and auditable authenticity.</p>
        </div>
        
        <div class="row g-4 justify-content-center">
            <!-- Feature 1 -->
            <div class="col-md-4">
                <div class="feature-card h-100">
                    <div class="feature-icon-wrapper">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                    <h4 class="fw-bold text-slate-800 mb-3">End-to-End Cryptography</h4>
                    <p class="text-secondary mb-0">Your vote is sealed immediately upon casting. No middleman, database administrator, or third party can tamper with or view your record.</p>
                </div>
            </div>
            
            <!-- Feature 2 -->
            <div class="col-md-4">
                <div class="feature-card h-100">
                    <div class="feature-icon-wrapper" style="background: rgba(14, 165, 233, 0.1); color: var(--secondary);">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <h4 class="fw-bold text-slate-800 mb-3">Real-Time Auditing</h4>
                    <p class="text-secondary mb-0">Track exact candidate poll results live as soon as the voting window ends. Absolute transparency is maintained across all constituencies.</p>
                </div>
            </div>
            
            <!-- Feature 3 -->
            <div class="col-md-4">
                <div class="feature-card h-100">
                    <div class="feature-icon-wrapper" style="background: rgba(245, 158, 11, 0.1); color: var(--accent);">
                        <i class="bi bi-universal-access-circle"></i>
                    </div>
                    <h4 class="fw-bold text-slate-800 mb-3">Universal Accessibility</h4>
                    <p class="text-secondary mb-0">Cast your ballot from anywhere, on any device. Fully responsive designs enable optimized mobile, tablet, and desktop navigation.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- General Statistics Banner -->
<section class="py-5" style="background: radial-gradient(circle at top right, rgba(226, 232, 240, 0.8) 0%, rgba(241, 245, 249, 0.8) 100%);">
    <div class="container py-3">
        <div class="row text-center g-4">
            <div class="col-6 col-lg-3">
                <h2 class="display-5 fw-extrabold text-primary mb-1" style="font-weight: 800;">100%</h2>
                <p class="text-secondary fw-semibold mb-0">Secured Database</p>
            </div>
            <div class="col-6 col-lg-3">
                <h2 class="display-5 fw-extrabold text-info mb-1" style="font-weight: 800;">Real-Time</h2>
                <p class="text-secondary fw-semibold mb-0">Tallies & Auditing</p>
            </div>
            <div class="col-6 col-lg-3">
                <h2 class="display-5 fw-extrabold text-warning mb-1" style="font-weight: 800;">24/7</h2>
                <p class="text-secondary fw-semibold mb-0">Voter Support</p>
            </div>
            <div class="col-6 col-lg-3">
                <h2 class="display-5 fw-extrabold text-success mb-1" style="font-weight: 800;">E-Sign</h2>
                <p class="text-secondary fw-semibold mb-0">Voter Authentication</p>
            </div>
        </div>
    </div>
</section>

<%@ include file="Footer.jsp" %>
