#!/bin/bash

# secure_file.sh
# Usage:
#   ./secure_file.sh encrypt <file>
#   ./secure_file.sh decrypt <file>.gpg

encrypt_file() {
    local file="$1"
    if [ ! -f "$file" ]; then
        echo "❌ File not found: $file"
        exit 1
    fi

    gpg --symmetric --cipher-algo AES256 "$file"
    echo "✅ Encrypted file saved as: $file.gpg"
}

decrypt_file() {
    local encrypted_file="$1"

    # Check that file ends with .gpg
    if [[ "$encrypted_file" != *.gpg ]]; then
        echo "❌ Please provide a .gpg file to decrypt"
        exit 1
    fi

    if [ ! -f "$encrypted_file" ]; then
        echo "❌ Encrypted file not found: $encrypted_file"
        exit 1
    fi

    mkdir -p decrypted

    local original_file=$(basename "$encrypted_file" .gpg)

    # Kill the agent to ensure it prompts for password again
    gpgconf --kill gpg-agent

    # Decrypt the file and save in decrypted/
    gpg --output "decrypted/$original_file" --decrypt "$encrypted_file"
    echo "✅ Decrypted file saved as: decrypted/$original_file"
}


if [ "$#" -lt 2 ]; then
    echo "Usage:"
    echo "  $0 encrypt <file>"
    echo "  $0 decrypt <file>.gpg"
    exit 1
fi

command="$1"
target_file="$2"

case "$command" in
    encrypt)
        encrypt_file "$target_file"
        ;;
    decrypt)
        decrypt_file "$target_file"
        ;;
    *)
        echo "Unknown command: $command"
        exit 1
        ;;
esac
