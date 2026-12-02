cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.02-5c6ebdc"
  sha256 arm:          "6b96bc56d27652673462397e17c977db6560405646c226335e1c2a4d3694cfb9",
         intel:        "0161953c2ac66f04201254b8595331c061b6cf0ed01a93ce0967213a6a419e53",
         arm64_linux:  "5b1ec6f3b3653ff71e69e4ad835bbee44dac839ec229e6160c97687bbb38e2ff",
         x86_64_linux: "1c862771d9ca8e9a41c6837f72f442d829a3883b97432100b4615ea4495ee0a0"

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
