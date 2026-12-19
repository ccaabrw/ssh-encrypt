# ssh-encrypt

Encrypt a message for someone using their SSH public key; only someone with
the corresponding private key can decrypt it. Both scripts use the
[age](https://github.com/FiloSottile/age) encryption format and are
interoperable.

## Requirements

Install `age` and make sure it is on `PATH` on both machines. For example,
use `apt install age`, `brew install age`, or `winget install --id FiloSottile.age`.
See the [age installation instructions](https://github.com/FiloSottile/age#installation)
for other platforms.

Use an `ssh-ed25519` or `ssh-rsa` public key and its corresponding SSH
private key. Other SSH key types, including hardware-backed keys, are not
supported by age. Protect the private key and verify the recipient's public
key through a trusted channel before encrypting.

## Usage

Save the message in a file. Encrypt it with the recipient's public key and
send the resulting text file to them:

```bash
./ssh-encrypt.sh encrypt recipient_id_ed25519.pub message.txt message.age
```

```powershell
./ssh-encrypt.ps1 encrypt recipient_id_ed25519.pub message.txt message.age
```

The recipient decrypts it with their private key:

```bash
./ssh-encrypt.sh decrypt ~/.ssh/id_ed25519 message.age decrypted.txt
```

```powershell
./ssh-encrypt.ps1 decrypt "$HOME/.ssh/id_ed25519" message.age decrypted.txt
```

The scripts accept `encrypt|decrypt KEY INPUT OUTPUT`. Paths containing
spaces should be quoted. The output file is overwritten if it already exists,
so use a different path from the input and keys. Input and output can contain
arbitrary bytes; encrypted output is ASCII-armored for easy sharing. For an
encrypted private key, age prompts for the passphrase.

Encryption protects confidentiality and detects tampering, but does not
authenticate the sender. Anyone with the public key can encrypt a message.
