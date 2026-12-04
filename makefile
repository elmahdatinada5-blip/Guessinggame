.PHONY: all FORCE

all: README.md

README.md: FORCE guessinggame.sh makefile
	@printf "# Guessing Game\n\n" > README.md
	@printf "A Bash program that makes users guess the number of files in the current directory.\n\n" >> README.md
	@printf "## Build Information\n\n" >> README.md
	@printf -- "- **Date and time of make:** %s\n" "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@printf -- "- **Lines of code in guessinggame.sh:** %s\n" "$$(wc -l < guessinggame.sh)" >> README.md

FORCE:
