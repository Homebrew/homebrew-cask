cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.179.0"
  sha256 arm:          "f5ddaf7d46079c0129c96a7f338aaa45720dc01ff0c27354c211e7beeecc9333",
         intel:        "5010d99ff76640592280ef1a9af4b784ea7dd035baddca03894bc32892c03f61",
         arm64_linux:  "2e03124a73bd05e332fca1d82beccdcdc05890ec3629fba919aa4044bec7d179",
         x86_64_linux: "415bdd1152999b6d54c36986fb8f0b6fcf0ed6dfd1fdeab6f3137273cf1eb3cf"

  url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-#{arch}-#{os}.tar.gz"
  name "Codex"
  desc "OpenAI's coding agent that runs in your terminal"
  homepage "https://github.com/openai/codex"

  livecheck do
    url :url
    regex(/^rust[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  binary "bin/codex"
  generate_completions_from_executable "bin/codex", "completion"

  zap rmdir: "~/.codex"
end
