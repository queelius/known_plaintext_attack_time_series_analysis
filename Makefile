# Makefile for Time Series Analysis of Confidentiality Degradation paper

# Directories
PAPER_DIR = paper
SRC_DIR = src
DATA_DIR = data

# Main targets
.PHONY: all paper simulation clean clean-all help

all: paper

# Build the paper (PDF)
paper:
	cd $(PAPER_DIR) && pdflatex -interaction=nonstopmode paper.tex
	cd $(PAPER_DIR) && bibtex paper
	cd $(PAPER_DIR) && pdflatex -interaction=nonstopmode paper.tex
	cd $(PAPER_DIR) && pdflatex -interaction=nonstopmode paper.tex

# Build C++ simulation
simulation: src/cpp/simulator

src/cpp/simulator: src/cpp/Source.cpp src/cpp/*.h
	cd $(SRC_DIR)/cpp && g++ -std=c++11 -O2 Source.cpp -o simulator

# Run simulation (generates data)
run-simulation: simulation
	cd $(SRC_DIR)/cpp && ./simulator > ../../$(DATA_DIR)/output.dat

# Run R analysis
analysis:
	cd $(SRC_DIR)/R && Rscript experiment.R

# Clean LaTeX intermediate files
clean:
	cd $(PAPER_DIR) && rm -f *.aux *.bbl *.blg *.log *.out *.toc *.fdb_latexmk *.fls *.synctex.gz

# Clean all generated files
clean-all: clean
	rm -f $(PAPER_DIR)/paper.pdf
	rm -f $(SRC_DIR)/cpp/simulator
	rm -f $(DATA_DIR)/output.dat

# Help
help:
	@echo "Available targets:"
	@echo "  all            - Build the paper (default)"
	@echo "  paper          - Compile paper.tex to PDF"
	@echo "  simulation     - Build C++ simulator"
	@echo "  run-simulation - Run simulation and generate data"
	@echo "  analysis       - Run R analysis scripts"
	@echo "  clean          - Remove LaTeX intermediate files"
	@echo "  clean-all      - Remove all generated files"
	@echo "  help           - Show this help message"
