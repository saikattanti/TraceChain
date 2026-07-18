# Initialize git repository
git init

# Configure local branch
git branch -M main

# Helper function to commit a group of files
function Commit-Files {
    param (
        [string[]]$Files,
        [string]$Message
    )
    foreach ($file in $Files) {
        if (Test-Path $file) {
            git add $file
        }
    }
    # Check if there are staged changes before committing
    $status = git status --porcelain
    if ($status -like "*A  *" -or $status -like "*M  *") {
        git commit -m $Message
        Write-Host "Committed: $Message" -ForegroundColor Green
    } else {
        Write-Host "Skipped (no changes): $Message" -ForegroundColor Yellow
    }
}

# 1
Commit-Files -Files @("package.json", "package-lock.json", "tsconfig.json", "next.config.ts", "postcss.config.mjs", "eslint.config.mjs") -Message "chore: initialize project configuration and workspace configuration files"

# 2
Commit-Files -Files @(".gitignore", ".npmrc") -Message "chore: setup npm registry and ignore patterns"

# 3
Commit-Files -Files @("prisma/schema.prisma", "prisma.config.ts") -Message "feat(database): define Prisma schema models for tracking partners, products, and shipments"

# 4
Commit-Files -Files @("contracts/Cargo.toml") -Message "chore: setup Soroban contracts cargo workspace"

# 5
Commit-Files -Files @("contracts/partner-registry/Cargo.toml") -Message "chore: setup partner registry cargo package"

# 6
Commit-Files -Files @("contracts/partner-registry/src/lib.rs") -Message "feat(contract): implement partner registry role registration and approval checks"

# 7
Commit-Files -Files @("contracts/partner-registry/src/test.rs") -Message "test(contract): add unit tests for partner registry validation"

# 8
Commit-Files -Files @("contracts/product-registry/Cargo.toml") -Message "chore: setup product registry cargo package"

# 9
Commit-Files -Files @("contracts/product-registry/src/lib.rs") -Message "feat(contract): implement product registry batch minting with partner registry checks"

# 10
Commit-Files -Files @("contracts/product-registry/src/test.rs") -Message "test(contract): add unit tests for product registry batch registration"

# 11
Commit-Files -Files @("contracts/ownership/Cargo.toml") -Message "chore: setup ownership cargo package"

# 12
Commit-Files -Files @("contracts/ownership/src/lib.rs") -Message "feat(contract): implement ownership transfer checks and transfer logs tracking"

# 13
Commit-Files -Files @("contracts/ownership/src/test.rs") -Message "test(contract): add unit tests for ownership custody shifts"

# 14
Commit-Files -Files @("contracts/shipment/Cargo.toml") -Message "chore: setup shipment cargo package"

# 15
Commit-Files -Files @("contracts/shipment/src/lib.rs") -Message "feat(contract): implement shipment creation, tracking updates, and delivery callbacks"

# 16
Commit-Files -Files @("contracts/shipment/src/test.rs") -Message "test(contract): add unit tests for shipment delivery workflow"

# 17
Commit-Files -Files @("src/context/ThemeContext.tsx") -Message "feat(ui): implement ThemeContext provider for dark mode preference fallback"

# 18
Commit-Files -Files @("src/context/WalletContext.tsx") -Message "feat(wallet): implement WalletContext provider using StellarWalletsKit"

# 19
Commit-Files -Files @("src/context/ToastContext.tsx") -Message "feat(ui): implement ToastContext provider for transaction status feedback"

# 20
Commit-Files -Files @("src/context/QueryProvider.tsx") -Message "feat(ui): configure React Query provider for cache management"

# 21
Commit-Files -Files @("src/components/shared/Header.tsx") -Message "feat(ui): implement navigation Header with wallet connect button"

# 22
Commit-Files -Files @("src/app/globals.css") -Message "feat(ui): define premium styling, colors, and glassmorphic utility classes"

# 23
Commit-Files -Files @("src/app/layout.tsx") -Message "feat(ui): setup root layout wrapping core providers"

# 24
Commit-Files -Files @("src/app/page.tsx") -Message "feat(ui): implement landing landing view with search index"

# 25
Commit-Files -Files @("src/services/stellar.ts") -Message "feat(wallet): implement StellarService for simulation and transaction submission"

# 26
Commit-Files -Files @("src/app/api/auth/session/route.ts") -Message "feat(api): implement auth session endpoint to verify wallet addresses"

# 27
Commit-Files -Files @("src/app/api/auth/register/route.ts") -Message "feat(api): implement register endpoint to cache partner registrations"

# 28
Commit-Files -Files @("src/app/(auth)/register/page.tsx") -Message "feat(ui): implement partner register signup form"

# 29
Commit-Files -Files @("src/app/api/products/route.ts") -Message "feat(api): implement products endpoint for search filtering"

# 30
Commit-Files -Files @("src/app/api/products/sync/route.ts") -Message "feat(api): implement products sync endpoint to log batch minting"

# 31
Commit-Files -Files @("src/app/api/products/[id]/route.ts") -Message "feat(api): implement product details endpoint for lookup timelines"

# 32
Commit-Files -Files @("src/app/products/page.tsx") -Message "feat(ui): implement products directory catalog view"

# 33
Commit-Files -Files @("src/app/products/new/page.tsx") -Message "feat(ui): implement product registration form with progress loading"

# 34
Commit-Files -Files @("src/app/api/ownership/transfer/route.ts") -Message "feat(api): implement custody transfer endpoint syncing inventory balances"

# 35
Commit-Files -Files @("src/app/ownership/page.tsx") -Message "feat(ui): implement custody transfer page with validation"

# 36
Commit-Files -Files @("src/app/api/shipments/route.ts") -Message "feat(api): implement shipments lookup and list filtering"

# 37
Commit-Files -Files @("src/app/api/shipments/sync/route.ts") -Message "feat(api): implement shipment synchronization logging"

# 38
Commit-Files -Files @("src/app/api/shipments/update/route.ts") -Message "feat(api): implement shipment updates and delivery inventory shifting"

# 39
Commit-Files -Files @("src/app/shipments/page.tsx") -Message "feat(ui): implement shipment tracking checkpoints dashboard"

# 40
Commit-Files -Files @("src/app/api/inventory/route.ts") -Message "feat(api): implement inventory lookup filtering"

# 41
Commit-Files -Files @("src/app/inventory/page.tsx") -Message "feat(ui): implement inventory vault display"

# 42
Commit-Files -Files @("src/app/api/admin/partners/route.ts") -Message "feat(api): implement admin partners query list"

# 43
Commit-Files -Files @("src/app/api/admin/partners/approve/route.ts") -Message "feat(api): implement admin partner status updates and notifications"

# 44
Commit-Files -Files @("src/app/admin/page.tsx") -Message "feat(ui): implement admin approval control panel"

# 45
Commit-Files -Files @("src/app/api/analytics/route.ts") -Message "feat(api): implement analytics telemetry aggregation"

# 46
Commit-Files -Files @("src/app/dashboard/page.tsx") -Message "feat(ui): implement node analytics dashboard with Recharts"

# 47
Commit-Files -Files @("src/app/api/notifications/route.ts") -Message "feat(api): implement notifications history query"

# 48
Commit-Files -Files @("src/app/product/[id]/page.tsx") -Message "feat(ui): implement public QR verification route with provenance timelines"

# 49
Commit-Files -Files @("src/__tests__/mockUtils.ts", "src/__tests__/frontend.test.tsx") -Message "test: add Vitest setup, utility mocks, and frontend context checks"

# 50
Commit-Files -Files @(".github/workflows/ci.yml") -Message "ci: configure GitHub Actions workflows for test and build validation"

# 51
Commit-Files -Files @("README.md") -Message "docs: finalize README documentation with contract addresses and setup instructions"

# 52
git add -A
git commit -m "docs: complete walkthrough, implementation logs, and audit reports"

# Link remote origin
git remote add origin https://github.com/saikattanti/TraceChain.git
