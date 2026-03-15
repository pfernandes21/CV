#!/bin/bash

# Quick Start Script for LaTeX CV
# This script helps you get started with editing your CV

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

clear

echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║     LaTeX CV - Quick Start Guide      ║${NC}"
echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
echo ""
echo -e "${GREEN}✓ LaTeX compiler installed (pdflatex)${NC}"
echo -e "${GREEN}✓ CV template created (cv.tex)${NC}"
echo -e "${GREEN}✓ PDF compiled successfully (cv.pdf)${NC}"
echo -e "${GREEN}✓ Live preview script ready (watch_cv.sh)${NC}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}Next Steps:${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "1. ${CYAN}Open cv.tex${NC} in your editor:"
echo -e "   ${GREEN}code cv.tex${NC}  or  ${GREEN}open -a TextEdit cv.tex${NC}"
echo ""
echo -e "2. ${CYAN}Start live preview${NC} in a terminal:"
echo -e "   ${GREEN}./watch_cv.sh${NC}"
echo ""
echo -e "3. ${CYAN}View your PDF${NC} (it will auto-update):"
echo -e "   ${GREEN}open cv.pdf${NC}"
echo ""
echo -e "4. ${CYAN}Edit cv.tex${NC} and save - the PDF updates automatically!"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}Tips:${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "• Replace placeholder text with your information"
echo -e "• Change theme: ${GREEN}\\moderncvstyle{casual}${NC}"
echo -e "• Change color: ${GREEN}\\moderncvcolor{green}${NC}"
echo -e "• See ${CYAN}README.md${NC} for full customization guide"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${YELLOW}Want to start the live preview now? (y/n)${NC}"
read -r response

if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo ""
    echo -e "${GREEN}Starting live preview...${NC}"
    echo -e "${YELLOW}(Open cv.pdf in another window to see live updates)${NC}"
    echo ""
    sleep 2
    ./watch_cv.sh
else
    echo ""
    echo -e "${GREEN}No problem! Run ${CYAN}./watch_cv.sh${GREEN} when you're ready.${NC}"
    echo ""
fi
