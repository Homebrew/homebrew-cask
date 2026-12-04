cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0"
  sha256 arm:          "60613f4f92d319ffc3065b8c07bb1339069eaec7b8e29050c69aed1f59224ef5",
         intel:        "e42d50f29bdc504ea98813f3057a03a56b806b1ad972a389b27bd86a528bfa2b",
         arm64_linux:  "9f1bb312a958178ac3e08a1cadb39a9f1a7eaa8db49de69108e53c4500a5e90a",
         x86_64_linux: "c354d08714521549f1b7f68de00c1eceab1672ef621f421e803ba056a7a51013"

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
