cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0"
  sha256 arm:          "2118ebda64edd3b57c28e49c8179bebce62706f79881dd66cfd83fc5b2455655",
         intel:        "307a132e16b7e097b307c2ebbfd8f250c87efda1bd90e0a3cac0173483573eb0",
         arm64_linux:  "82936ea0fba969859d5e8f44573317f893891aa11d6ee7334116400d4f9b3807",
         x86_64_linux: "e8f305734e438d802d01acf23e05583025c0469b83816fb7012a26fb2bf83c1e"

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
