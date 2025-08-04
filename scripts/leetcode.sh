#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Main menu
show_main_menu() {
    clear
    echo -e "${BLUE}🚀 LeetCode Solutions Manager${NC}"
    echo "------------------------"
    echo -e "${YELLOW}1${NC}. Create new solution"
    echo -e "${YELLOW}2${NC}. Run solution"
    echo -e "${YELLOW}3${NC}. Run tests"
    echo -e "${YELLOW}4${NC}. Run all tests"
    echo -e "${YELLOW}5${NC}. Setup environment"
    echo -e "${YELLOW}q${NC}. Quit"
    echo
    read -p "Choose an option: " choice
    
    case $choice in
        1) create_solution ;;
        2) run_solution ;;
        3) test_solution ;;
        4) test_all ;;
        5) setup_env ;;
        q) exit 0 ;;
        *) 
            echo -e "${RED}Invalid option${NC}"
            sleep 1
            show_main_menu
            ;;
    esac
}

# Select language
select_language() {
    while true; do
        echo -e "\n${BLUE}Select Language:${NC}" >&2
        echo -e "${YELLOW}1${NC}. TypeScript" >&2
        echo -e "${YELLOW}2${NC}. Python" >&2
        echo -e "${YELLOW}3${NC}. Java" >&2
        echo -e "${YELLOW}4${NC}. Rust" >&2
        echo -e "${YELLOW}5${NC}. Go" >&2
        echo -e "${YELLOW}b${NC}. Back to main menu" >&2
        echo >&2
        read -p "Choose language (1-5 or b): " lang_choice
        case $lang_choice in
            1) echo "typescript" && return 0 ;;
            2) echo "python" && return 0 ;;
            3) echo "java" && return 0 ;;
            4) echo "rust" && return 0 ;;
            5) echo "go" && return 0 ;;
            b) return 1 ;;
            *)
                echo -e "${RED}Invalid choice. Please select 1-5 or b${NC}" >&2
                sleep 1
                ;;
        esac
    done
}

# Create new solution
create_solution() {
    clear
    echo -e "${BLUE}Create New Solution${NC}"
    echo "-------------------"
    
    read -p "Enter problem number: " problem_num
    
    language=""
    while [ -z "$language" ]; do
        language=$(select_language)
        if [ $? -ne 0 ]; then
            show_main_menu
            return
        fi
    done
    
    read -p "Enter problem name (e.g., two sum): " problem_name
    
    ./scripts/new-problem.sh "$problem_num" "$language" "$problem_name"
    
    echo
    read -p "Press Enter to continue..."
    show_main_menu
}

# Run solution
run_solution() {
    clear
    echo -e "${BLUE}Run Solution${NC}"
    echo "------------"
    
    read -p "Enter problem number: " problem_num
    
    language=""
    while [ -z "$language" ]; do
        language=$(select_language)
        if [ $? -ne 0 ]; then
            show_main_menu
            return
        fi
    done
    
    read -p "Enter problem name: " problem_name
    
    ./scripts/run.sh "$problem_num" "$language" "$problem_name"
    
    echo
    read -p "Press Enter to continue..."
    show_main_menu
}

# Test solution
test_solution() {
    clear
    echo -e "${BLUE}Test Solution${NC}"
    echo "-------------"
    
    read -p "Enter problem number: " problem_num
    
    language=""
    while [ -z "$language" ]; do
        language=$(select_language)
        if [ $? -ne 0 ]; then
            show_main_menu
            return
        fi
    done
    
    read -p "Enter problem name: " problem_name
    
    ./scripts/test.sh "$problem_num" "$language" "$problem_name"
    
    echo
    read -p "Press Enter to continue..."
    show_main_menu
}

# Test all solutions
test_all() {
    clear
    echo -e "${BLUE}Test All Solutions${NC}"
    echo "-----------------"
    
    language=""
    while [ -z "$language" ]; do
        language=$(select_language)
        if [ $? -ne 0 ]; then
            show_main_menu
            return
        fi
    done
    
    ./scripts/test-all.sh "$language"
    
    echo
    read -p "Press Enter to continue..."
    show_main_menu
}

# Setup environment
setup_env() {
    clear
    echo -e "${BLUE}Setup Environment${NC}"
    echo "----------------"
    
    # Execute setup script
    ./scripts/setup.sh
    
    echo
    read -p "Press Enter to continue..."
    show_main_menu
}

# Make sure we're in the project root
cd "$(dirname "$0")/.."

# Start the menu
show_main_menu