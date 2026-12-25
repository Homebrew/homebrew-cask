cask "kotlin-lsp" do
  arch arm: "-aarch64"
  os macos: "sit", linux: "tar.gz"

  version "271.6135.0"
  sha256 arm:          "12292300886d9c796b7fa85aebf9d20ad48817777f5e236c287f0a3bb092cb9e",
         intel:        "cce783ac0fc597393cbe50b5fc932be447ce08416f7e128ab966d55b3bf9cc5f",
         arm64_linux:  "275753f169c46c596d09caae44858077b625a57e164ddea5273441b7fd783353",
         x86_64_linux: "e0407b58bd94622dad6ceb8752cb146b970fdaa12ee6ea8d34d36a1b1f9fd08d"

  url "https://download.jetbrains.com/language-server/kotlin-server/#{version}/kotlin-server-#{version}#{arch}.#{os}"
  name "Kotlin LSP"
  desc "Official Kotlin Language Server"
  homepage "https://github.com/Kotlin/kotlin-lsp"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  binary "kotlin-server-#{version}/kotlin-lsp.sh", target: "kotlin-lsp"

  zap :not_required
end
