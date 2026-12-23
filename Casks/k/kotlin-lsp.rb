cask "kotlin-lsp" do
  arch arm: "-aarch64"
  os macos: "sit", linux: "tar.gz"

  version "271.4960.0"
  sha256 arm:          "075d383fb5401de7c57e71599ea141b83e242f1cf73280676bf742ced5169c7e",
         intel:        "e82dea84a057592512e4073b396a483dbaf98846fe007d27d0a4dd6d82e82a18",
         arm64_linux:  "d65821b18221e2bcdcc6a482d0567ac178c3e3047d3491f2fead9fc23e55bb56",
         x86_64_linux: "97f7b150f2e5fa99ef6839f9aa6c1d2a66a9abcce04b1a6d5ba1379f9ee5ebaf"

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
