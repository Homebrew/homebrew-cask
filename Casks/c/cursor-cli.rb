cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.23-045d656"
  sha256 arm:          "9bc6d9a99fe771015175a198dc2fd727d5d782ebc12cb1b4642ad3a2ec74189a",
         intel:        "0299749f699ec2ad2f72f269c205e071cbad51696e09e8e2012fdb716ca5a59a",
         arm64_linux:  "9e4036633c7f34754a335156876a5bd257c97387e8f2de39277205ecbaaa004d",
         x86_64_linux: "a3e30342107d18925ec8f0caaddfdaea187ea05b7d8498259c34e3bbb5635094"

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
