cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.29-c9d2c23"
  sha256 arm:          "b1bccb9e73f40edaf68e7c93fec7a683d3527e0fd02060cc1e77a38459270971",
         intel:        "97e32b10a3f004e13444ce7e66d3c153488253019f26f95a330e96bfb9c8c150",
         arm64_linux:  "6fb4e18801d175ed286fbcaf8fe184f0817ecb9bc39ed621e50eb335be82aa38",
         x86_64_linux: "64a6693919b85003f8af5da9485cd2e6ab1c1ded45f8ba72fa29eee65bebcf56"

  url "https://downloads.cursor.com/lab/#{version}/#{os}/#{arch}/agent-cli-package.tar.gz"
  name "Cursor CLI"
  desc "Command-line agent for Cursor"
  homepage "https://cursor.com/"

  livecheck do
    url "https://cursor.com/install"
    regex(%r{downloads\.cursor\.com/lab/v?(\d+(?:[.-]\d+)+(?:[._-]\h+)?)/}i)
  end

  binary "#{staged_path}/dist-package/cursor-agent", target: "cursor-agent"

  zap trash: [
    "~/.config/cursor-agent",
    "~/.local/share/cursor-agent",
    "~/Library/Logs/CursorAgent",
  ]
end
