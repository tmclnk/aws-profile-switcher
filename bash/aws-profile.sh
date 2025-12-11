# AWS Profile Switcher for Bash
# Usage: aws-profile [name] - list profiles or switch to one

aws-profile() {
    local green=$'\e[32m' reset=$'\e[0m'

    if [[ -z "$1" ]]; then
        # No argument: list profiles with current highlighted
        local current="${AWS_PROFILE:-default}"
        local profiles=()

        while IFS= read -r line; do
            [[ $line =~ ^[[:space:]]*[#\;] ]] && continue
            if [[ $line =~ \[profile\ (.+)\] ]]; then
                profiles+=("${BASH_REMATCH[1]}")
            fi
        done < ~/.aws/config

        # Sort and display
        IFS=$'\n' sorted=($(sort <<<"${profiles[*]}")); unset IFS
        for name in "${sorted[@]}"; do
            if [[ "$name" == "$current" ]]; then
                echo "${green}* $name${reset}"
            else
                echo "  $name"
            fi
        done
    elif [[ "$1" == "clear" ]]; then
        unset AWS_PROFILE
        echo "Cleared AWS profile"
    else
        # Switch to specified profile
        export AWS_PROFILE="$1"
        echo "Switched to: ${green}$AWS_PROFILE${reset}"
    fi
}

# Tab completion
_aws_profile_complete() {
    local cur profiles
    cur="${COMP_WORDS[COMP_CWORD]}"
    profiles=$(grep -v '^\s*[#;]' ~/.aws/config 2>/dev/null | grep '\[profile ' | sed 's/\[profile \(.*\)\]/\1/')
    COMPREPLY=($(compgen -W "$profiles" -- "$cur"))
}
complete -F _aws_profile_complete aws-profile
