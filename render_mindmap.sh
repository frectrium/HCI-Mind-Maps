#!/bin/bash

# This script combines the main.dot file with all lecture_*.dot files,
# renders the mind map using Graphviz, and saves it as a PNG.

echo "Rendering HCI Mind Map with a balanced layout..."

# Check if main.dot exists
if [ ! -f main.dot ]; then
    echo "Error: main.dot not found!"
    exit 1
fi

# Combine files and generate the mind map using the 'dot' engine for hierarchical layout
(cat main.dot lecture_*.dot 2>/dev/null && echo "}") | dot -Tpng -o hci_mindmap.png -Gdpi=300

echo "Done! Mind map saved as hci_mindmap.png"