cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.01-2cce722"
  sha256 arm:          "10c3ec878292238b41ed8830b571b2a53e299e9ef14be8297c58954996b4ff6a",
         intel:        "fc6164bf17032ed672bbf0b260a4632b2915325492e4cb47e20a9756a1e29923",
         arm64_linux:  "b0e67e5c4d0c3f21b2d3971be5eec0bb48b8ef8bb1dfd40b88160988c30c4be1",
         x86_64_linux: "c4eb58806b21affc0e84f52501f3429c5acc3c7d9307282e7924f16975396cb6"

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
