# Justfile for resume management

# List available commands
default:
    @just --list

# Build the resume PDF
build:
    nix build

# Save resume with a version tag
save-version VERSION:
    @./save-version.sh {{VERSION}}

# Build and save in one command
release VERSION:
    just build
    just save-version {{VERSION}}

# Copy versioned PDF to fileshare (defaults to latest version)
share VERSION="v1":
    @if [ -f versions/resume-{{VERSION}}.pdf ]; then \
        sudo cp versions/resume-{{VERSION}}.pdf /var/lib/filebrowser/files/Resources/Personal/; \
        echo "✅ Copied resume-{{VERSION}}.pdf to fileshare"; \
    else \
        echo "Error: versions/resume-{{VERSION}}.pdf not found. Run 'just save-version {{VERSION}}' first."; \
    fi

# Build, save version, and push to fileshare
publish VERSION:
    just build
    just save-version {{VERSION}}
    just share {{VERSION}}

# Clean build artifacts
clean:
    rm -rf result

# View the built PDF (requires a PDF viewer)
view:
    @if [ -f result/resume.pdf ]; then \
        xdg-open result/resume.pdf 2>/dev/null || open result/resume.pdf; \
    else \
        echo "Error: result/resume.pdf not found. Run 'just build' first."; \
    fi
