cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0"
  sha256 arm:          "a039520624ee9051173c11d88c46a3623d8820e17315176586573b2d3b651f8a",
         intel:        "6350e06b4d66e6a93bd88eb47db88a8f2081a325a67d3a76763513c8431d1870",
         arm64_linux:  "bff839b7a3e92e73b3258f3edf5c518ce2c14d25541430f1e74f8bbb2fcaeb5c",
         x86_64_linux: "493626d618ba486c9322d273f475d28ab55d45301c4827f148b702a39377a84d"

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
