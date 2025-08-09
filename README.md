# HCI Mindmap Repository

## Copyright Notice
This code is wholly owned and maintained by the repository owner. Modifying and downloading the code is not only against course policy but also not authorized by the owner. No attempt shall be made to reuse or modify the code.

## Overview
This repository contains files for generating mindmaps for the Human Computer Interaction (HCI) course using Graphviz. The mindmap is defined in DOT format and rendered as a PNG image.

- **main.dot**: Defines the overall graph structure, including edges, nodes, and graph attributes.
- **lecture_* files**: Individual files containing node information for each lecture (e.g., lecture_1.dot, lecture_2.dot).
- **render_mindmap.sh**: A shell script that renders the mindmap by combining the DOT files and saves the output as `hci_mindmap.png`.

## Dependencies
To render the mindmap, you need Graphviz installed on your system.

### Installing Graphviz
- **On macOS** (using Homebrew):  
  ```
  brew install graphviz
  ```

- **On Ubuntu/Debian** (using apt):  
  ```
  sudo apt update
  sudo apt install graphviz
  ```

- **On Windows**: Download and install from the official Graphviz website: https://graphviz.org/download/. Add the Graphviz bin directory to your system's PATH environment variable.

- **On other systems**: Refer to the official Graphviz installation guide: https://graphviz.org/download/.

Verify installation by running `dot -V` in your terminal/command prompt.

## Usage
1. Clone or navigate to the repository directory.
2. Ensure the shell script has executable permissions. If you encounter a permission error (e.g., "Permission denied"), run:  
   ```
   chmod +x render_mindmap.sh
   ```
   This makes the script executable.

3. Run the script to generate the mindmap:  
   ```
   ./render_mindmap.sh
   ```
   This will combine the DOT files, render the graph using Graphviz, and save the output as `hci_mindmap.png` in the repository directory.

## Adding a New Lecture
To add a new lecture to the mindmap:
1. Create a new file named `lecture_N.dot` (where N is the next lecture number, e.g., `lecture_3.dot`).
2. Add the node information for the lecture in this file (following the DOT syntax used in existing lecture files).
3. Update `main.dot` if needed to include edges connecting the new node to the graph.
4. Run the shell script:  
   ```
   ./render_mindmap.sh
   ```
   The updated mindmap will be saved as `hci_mindmap.png`.