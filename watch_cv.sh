#!/bin/bash

# Live LaTeX CV Compiler
# This script watches for changes to cv.tex and automatically recompiles the PDF

# Add LaTeX to PATH
eval "$(/usr/libexec/path_helper)"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}    LaTeX CV Live Preview Started${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${GREEN}Watching for changes to cv.tex...${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop${NC}"
echo ""

# Initial compilation
echo -e "${BLUE}[$(date '+%H:%M:%S')]${NC} Initial compilation..."
if pdflatex -interaction=nonstopmode cv.tex > /dev/null 2>&1; then
    echo -e "${GREEN}✓ PDF compiled successfully${NC}"
else
    echo -e "${RED}✗ Compilation error - check cv.log for details${NC}"
fi

# Watch for file changes using fswatch (install if not present)
if ! command -v fswatch &> /dev/null; then
    echo -e "${YELLOW}Installing fswatch for file watching...${NC}"
    brew install fswatch
fi

# Watch the cv.tex file and recompile on changes
fswatch -o cv.tex | while read change; do
    echo ""
    echo -e "${BLUE}[$(date '+%H:%M:%S')]${NC} Change detected, recompiling..."
    
    # Clean auxiliary files before compilation
    rm -f cv.aux cv.out cv.log
    
    # Compile the document (suppress output)
    if pdflatex -interaction=nonstopmode cv.tex > /dev/null 2>&1; then
        # Run twice for references
        pdflatex -interaction=nonstopmode cv.tex > /dev/null 2>&1
        echo -e "${GREEN}✓ PDF updated successfully${NC}"
    else
        echo -e "${RED}✗ Compilation error - check cv.log for details${NC}"
        # Show last few lines of error
        tail -20 cv.log | grep -A 5 "!"
    fi
done
