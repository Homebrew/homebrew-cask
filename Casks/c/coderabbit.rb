cask "coderabbit" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.0"
  sha256 arm:          "d0d1341786e0fe3033c512746cc7d9b94e5c3bdf1902387d9505ba1dbc105fa2",
         intel:        "4aec4f8a96f14182123968846ad829b731afb0ded87175d98c9e3bbae4891545",
         arm64_linux:  "9084f58a650243f16d7d3a0edeff5659fddb2f9ecc00ac96460de96a53b25496",
         x86_64_linux: "5cef65a53c6ef95faef2e2f8c667e5dee5a9a5f15c5211ab6b8af4db54305cb7"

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
