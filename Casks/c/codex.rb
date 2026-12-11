cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0"
  sha256 arm:          "6b3b461bb5f22ed40491b25ff20c5b46c7b9d51d78e53f018efcf235cdc193a1",
         intel:        "9004701f47007574f09eafc9cb1fc042c060a8d5dd4af2f951ac1dd5e0088cb2",
         arm64_linux:  "470157800043d61edb7f411a006143ac0950c8bc3cae2204e727df8e5b65deed",
         x86_64_linux: "7bf8e24fce34ac461b4b4feb99030831ed083ee39c3a326faadf57b75eefae14"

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
