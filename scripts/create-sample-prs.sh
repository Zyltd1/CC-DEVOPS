#!/bin/bash

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$REPO_ROOT/codebase/rdicidr-0.1.0"

echo "=========================================="
echo "Sample PR Creation Script"
echo "=========================================="
echo ""

check_git_repo() {
    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo "Error: Not a git repository"
        exit 1
    fi
}


ensure_main_branch() {
    CURRENT_BRANCH=$(git branch --show-current)
    if [[ "$CURRENT_BRANCH" != "main" && "$CURRENT_BRANCH" != "master" ]]; then
        echo "Warning: Not on main/master branch. Current branch: $CURRENT_BRANCH"
        read -p "Do you want to continue? (y/n) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 1
        fi
    fi
}


create_success_pr() {
    echo "Creating PR #1: Successful CI Run"
    echo "-----------------------------------"

    BRANCH_NAME="feature/add-comment-$(date +%s)"
    git checkout -b "$BRANCH_NAME"

  
    cat >> "$APP_DIR/src/App.js" << 'EOF'

// CI/CD Pipeline: This project includes automated testing and linting
EOF

    git add "$APP_DIR/src/App.js"
    git commit -m "chore: Add CI/CD comment

This commit adds a simple comment.
All tests should pass and the build should succeed."

    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo " Expected: This PR will PASS all CI steps"
    echo ""
}


create_lint_failure_pr() {
    echo "Creating PR #2: Linting Failure"
    echo "--------------------------------"
    
    BRANCH_NAME="feature/linting-error-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Create a file with intentional linting errors
    cat > "$APP_DIR/src/BadLintingExample.js" << 'EOF'
import React from "react";

// This file contains intentional ESLint violations
const BadLintingExample = () => {
  var x = 1;  // ESLint error: Unexpected var, use let or const instead
  const unusedVariable = 2;  // ESLint error: 'unusedVariable' is assigned a value but never used
  
  console.log(x)  // ESLint error: Missing semicolon
  
  return (
    <div>
      <h1>This component has linting errors</h1>
      <p>The CI pipeline should fail at the linting step.</p>
    </div>
  )
}  // ESLint error: Missing semicolon

export default BadLintingExample
EOF
    
    git add "$APP_DIR/src/BadLintingExample.js"
    git commit -m "feat: Add component with linting errors

This commit intentionally introduces ESLint violations:
- Use of 'var' instead of 'const'/'let'
- Unused variables
- Missing semicolons

Expected: CI pipeline should FAIL at linting step"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo "  Expected: This PR will FAIL at the linting step"
    echo ""
}

# Function to create PR #3: Test Failure
create_test_failure_pr() {
    echo "Creating PR #3: Test Failure"
    echo "-----------------------------"
    
    BRANCH_NAME="feature/failing-test-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Backup original App.js
    cp "$APP_DIR/src/App.js" "$APP_DIR/src/App.js.backup"
    
    # Modify App.js to break the existing test
    cat > "$APP_DIR/src/App.js" << 'EOF'
import IPv4Addr from "./IPv4Addr";
import "./App.css";

function App() {
  return (
    <div className="App">
      <header className="App-header">
        <div>IP Address Calculator</div>
      </header>
      <IPv4Addr />
      <footer>
        <hr />
        If you find this tool useful, you might enjoy reading my blog:{" "}
        <a href="https://rderik.com">rderik.com</a>
      </footer>
    </div>
  );
}

export default App;
EOF
    
    git add "$APP_DIR/src/App.js"
    git commit -m "feat: Update application header text

Changed header from 'CIDR Calculator' to 'IP Address Calculator'

Expected: CI pipeline should FAIL at test step
The existing test expects 'CIDR Calculator' text"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo "  Expected: This PR will FAIL at the test step"
    echo " To restore: mv $APP_DIR/src/App.js.backup $APP_DIR/src/App.js"
    echo ""
}

# Function to create PR #4: Successful with New Feature
create_feature_pr() {
    echo "Creating PR #4: Successful Feature Addition"
    echo "--------------------------------------------"
    
    BRANCH_NAME="feature/add-footer-component-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Create a new, properly formatted component
    cat > "$APP_DIR/src/Footer.js" << 'EOF'
import React from "react";
import "./Footer.css";

const Footer = () => {
  return (
    <footer className="app-footer">
      <hr />
      <p>
        If you find this tool useful, you might enjoy reading my blog:{" "}
        <a href="https://rderik.com" target="_blank" rel="noopener noreferrer">
          rderik.com
        </a>
      </p>
      <p className="copyright">
        © 2021 Derik Ramirez. Licensed under MIT.
      </p>
    </footer>
  );
};

export default Footer;
EOF
    
    # Create CSS for the footer
    cat > "$APP_DIR/src/Footer.css" << 'EOF'
.app-footer {
  margin-top: 20px;
  text-align: center;
  font-size: calc(0px + 2vmin);
}
#!/bin/bash

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$REPO_ROOT/codebase/rdicidr-0.1.0"

echo "=========================================="
echo "Sample PR Creation Script"
echo "=========================================="
echo ""

check_git_repo() {
    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo "Error: Not a git repository"
        exit 1
    fi
}


ensure_main_branch() {
    CURRENT_BRANCH=$(git branch --show-current)
    if [[ "$CURRENT_BRANCH" != "main" && "$CURRENT_BRANCH" != "master" ]]; then
        echo "Warning: Not on main/master branch. Current branch: $CURRENT_BRANCH"
        read -p "Do you want to continue? (y/n) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 1
        fi
    fi
}


create_success_pr() {
    echo "Creating PR #1: Successful CI Run"
    echo "-----------------------------------"

    BRANCH_NAME="feature/add-comment-$(date +%s)"
    git checkout -b "$BRANCH_NAME"

  
    cat >> "$APP_DIR/src/App.js" << 'EOF'

// CI/CD Pipeline: This project includes automated testing and linting
EOF

    git add "$APP_DIR/src/App.js"
    git commit -m "chore: Add CI/CD comment

This commit adds a simple comment.
All tests should pass and the build should succeed."

    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo " Expected: This PR will PASS all CI steps"
    echo ""
}


create_lint_failure_pr() {
    echo "Creating PR #2: Linting Failure"
    echo "--------------------------------"
    
    BRANCH_NAME="feature/linting-error-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Create a file with intentional linting errors
    cat > "$APP_DIR/src/BadLintingExample.js" << 'EOF'
import React from "react";

// This file contains intentional ESLint violations
const BadLintingExample = () => {
  var x = 1;  // ESLint error: Unexpected var, use let or const instead
  const unusedVariable = 2;  // ESLint error: 'unusedVariable' is assigned a value but never used
  
  console.log(x)  // ESLint error: Missing semicolon
  
  return (
    <div>
      <h1>This component has linting errors</h1>
      <p>The CI pipeline should fail at the linting step.</p>
    </div>
  )
}  // ESLint error: Missing semicolon

export default BadLintingExample
EOF
    
    git add "$APP_DIR/src/BadLintingExample.js"
    git commit -m "feat: Add component with linting errors

This commit intentionally introduces ESLint violations:
- Use of 'var' instead of 'const'/'let'
- Unused variables
- Missing semicolons

Expected: CI pipeline should FAIL at linting step"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo "  Expected: This PR will FAIL at the linting step"
    echo ""
}

# Function to create PR #3: Test Failure
create_test_failure_pr() {
    echo "Creating PR #3: Test Failure"
    echo "-----------------------------"
    
    BRANCH_NAME="feature/failing-test-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Backup original App.js
    cp "$APP_DIR/src/App.js" "$APP_DIR/src/App.js.backup"
    
    # Modify App.js to break the existing test
    cat > "$APP_DIR/src/App.js" << 'EOF'
import IPv4Addr from "./IPv4Addr";
import "./App.css";

function App() {
  return (
    <div className="App">
      <header className="App-header">
        <div>IP Address Calculator</div>
      </header>
      <IPv4Addr />
      <footer>
        <hr />
        If you find this tool useful, you might enjoy reading my blog:{" "}
        <a href="https://rderik.com">rderik.com</a>
      </footer>
    </div>
  );
}

export default App;
EOF
    
    git add "$APP_DIR/src/App.js"
    git commit -m "feat: Update application header text

Changed header from 'CIDR Calculator' to 'IP Address Calculator'

Expected: CI pipeline should FAIL at test step
The existing test expects 'CIDR Calculator' text"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "   git push origin $BRANCH_NAME"
    echo "  Expected: This PR will FAIL at the test step"
    echo " To restore: mv $APP_DIR/src/App.js.backup $APP_DIR/src/App.js"
    echo ""
}

# Function to create PR #4: Successful with New Feature
create_feature_pr() {
    echo "Creating PR #4: Successful Feature Addition"
    echo "--------------------------------------------"
    
    BRANCH_NAME="feature/add-footer-component-$(date +%s)"
    git checkout -b "$BRANCH_NAME"
    
    # Create a new, properly formatted component
    cat > "$APP_DIR/src/Footer.js" << 'EOF'
import React from "react";
import "./Footer.css";

const Footer = () => {
  return (
    <footer className="app-footer">
      <hr />
      <p>
        If you find this tool useful, you might enjoy reading my blog:{" "}
        <a href="https://rderik.com" target="_blank" rel="noopener noreferrer">
          rderik.com
        </a>
      </p>
      <p className="copyright">
        © 2021 Derik Ramirez. Licensed under MIT.
      </p>
    </footer>
  );
};

export default Footer;
EOF
    
    # Create CSS for the footer
    cat > "$APP_DIR/src/Footer.css" << 'EOF'
.app-footer {
  margin-top: 20px;
  text-align: center;
  font-size: calc(0px + 2vmin);
}

.app-footer hr {
  width: 60%;
}

.app-footer .copyright {
  font-size: 0.8em;
  color: #666;
  margin-top: 10px;
}
EOF
    
    # Create a test for the footer
    cat > "$APP_DIR/src/Footer.test.js" << 'EOF'
import { render, screen } from "@testing-library/react";
import Footer from "./Footer";

test("renders footer with blog link", () => {
  render(<Footer />);
  const linkElement = screen.getByText(/rderik.com/i);
  expect(linkElement).toBeInTheDocument();
});

test("renders copyright text", () => {
  render(<Footer />);
  const copyrightElement = screen.getByText(/MIT/i);
  expect(copyrightElement).toBeInTheDocument();
});
EOF
    
    git add "$APP_DIR/src/Footer.js" "$APP_DIR/src/Footer.css" "$APP_DIR/src/Footer.test.js"
    git commit -m "feat: Extract footer into separate component

- Created new Footer component
- Added Footer.css for styling
- Added comprehensive tests for Footer component
- Improves code organization and reusability

Expected: CI pipeline should PASS all steps"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "  git push origin $BRANCH_NAME"
    echo " Expected: This PR will PASS all CI steps"
    echo ""
}

# Main menu
show_menu() {
    echo "Select which sample PR to create:"
    echo "1) PR #1: Successful CI Run (Simple Comment)"
    echo "2) PR #2: Linting Failure"
    echo "3) PR #3: Test Failure"
    echo "4) PR #4: Successful Feature Addition"
    echo "5) Create ALL sample PRs"
    echo "0) Exit"
    echo ""
    read -p "Enter your choice [0-5]: " choice
    
    case $choice in
        1)
            create_success_pr
            ;;
        2)
            create_lint_failure_pr
            ;;
        3)
            create_test_failure_pr
            ;;
        4)
            create_feature_pr
            ;;
        5)
            create_success_pr
            git checkout main 2>/dev/null || git checkout master
            create_lint_failure_pr
            git checkout main 2>/dev/null || git checkout master
            create_test_failure_pr
            git checkout main 2>/dev/null || git checkout master
            create_feature_pr
            git checkout main 2>/dev/null || git checkout master
            echo ""
            echo "=========================================="
            echo "All sample PRs created!"
            echo "=========================================="
            ;;
        0)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            show_menu
            ;;
    esac
}

# Main execution
check_git_repo
ensure_main_branch
show_menu


.app-footer hr {
  width: 60%;
}

.app-footer .copyright {
  font-size: 0.8em;
  color: #666;
  margin-top: 10px;
}
EOF
    
    # Create a test for the footer
    cat > "$APP_DIR/src/Footer.test.js" << 'EOF'
import { render, screen } from "@testing-library/react";
import Footer from "./Footer";

test("renders footer with blog link", () => {
  render(<Footer />);
  const linkElement = screen.getByText(/rderik.com/i);
  expect(linkElement).toBeInTheDocument();
});

test("renders copyright text", () => {
  render(<Footer />);
  const copyrightElement = screen.getByText(/MIT/i);
  expect(copyrightElement).toBeInTheDocument();
});
EOF
    
    git add "$APP_DIR/src/Footer.js" "$APP_DIR/src/Footer.css" "$APP_DIR/src/Footer.test.js"
    git commit -m "feat: Extract footer into separate component

- Created new Footer component
- Added Footer.css for styling
- Added comprehensive tests for Footer component
- Improves code organization and reusability

Expected: CI pipeline should PASS all steps"
    
    echo ""
    echo " Branch created: $BRANCH_NAME"
    echo " To push and create PR, run:"
    echo "  git push origin $BRANCH_NAME"
    echo " Expected: This PR will PASS all CI steps"
    echo ""
}

# Main menu
show_menu() {
    echo "Select which sample PR to create:"
    echo "1) PR #1: Successful CI Run (Simple Comment)"
    echo "2) PR #2: Linting Failure"
    echo "3) PR #3: Test Failure"
    echo "4) PR #4: Successful Feature Addition"
    echo "5) Create ALL sample PRs"
    echo "0) Exit"
    echo ""
    read -p "Enter your choice [0-5]: " choice
    
    case $choice in
        1)
            create_success_pr
            ;;
        2)
            create_lint_failure_pr
            ;;
        3)
            create_test_failure_pr
            ;;
        4)
            create_feature_pr
            ;;
        5)
            create_success_pr
            git checkout main 2>/dev/null || git checkout master
            create_lint_failure_pr
            git checkout main 2>/dev/null || git checkout master
            create_test_failure_pr
            git checkout main 2>/dev/null || git checkout master
            create_feature_pr
            git checkout main 2>/dev/null || git checkout master
            echo ""
            echo "=========================================="
            echo "All sample PRs created!"
            echo "=========================================="
            ;;
        0)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            show_menu
            ;;
    esac
}

# Main execution
check_git_repo
ensure_main_branch
show_menu

