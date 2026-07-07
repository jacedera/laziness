# show evertung, with directories at the top; be sure to unalias and replace the current ll first
alias ll="ls -las --group-directories-first" 
alias hh="history | less"
alias activate="source .venv/bin/activate" # obvi make sure .venv exists first

# Brief: Runs cd then ll so you don't have to keep typing "cd <enter> ll <enter>" like some kind of Neanderthaal.
# Usage: cd <directory name>
cd(){
    builtin cd "$@" && ll
} #cd&&ll

# Brief: Recursive nm; finds isntances of symbols in all child directories. Useful for very large directories of binaries. 
# Usage: rnm <"symbol name"> (must include quotations)
# Note: prefix asterisks with periods (".*") when attempting to wildcard search, otherwise it will be treated as whitespace wildcard
# Note: case insensitive
rnm(){
    find -iname "*" -exec nm -AD {} + | grep -i "$1"
} #rnm
