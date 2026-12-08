cask "coderabbit" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.9.9"
  sha256 arm:          "dd29fab586da0744173efd018680be534268354f8a719b10ba44dba3cac901b5",
         intel:        "3ff40650bfb22d24ea5cd739d4a9c02a4e25d076325f8a79dfe9f84b1867d1e2",
         arm64_linux:  "3e0118d8d73710e5f287ae81e6be38448d79e2dc7c3c5521a2f1d11f708cb03e",
         x86_64_linux: "c3ad77b04571e74ae76649bbd861fb5f74a0167f567365f39ff13f7df09c0e2d"

  url "https://cli.coderabbit.ai/releases/#{version}/coderabbit-#{os}-#{arch}.zip"
  name "CodeRabbit"
  desc "AI code review CLI"
  homepage "https://www.coderabbit.ai/cli"

  livecheck do
    url "https://cli.coderabbit.ai/releases/latest/VERSION"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "coderabbit"

  zap trash: "~/.coderabbit"
end
