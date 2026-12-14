cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.14-b001b4d"
  sha256 arm:          "23c21bdaf34b44f902d3635c0fd0219917327404dc783ee186afe893700ad797",
         intel:        "d8b4bd47b296c5c2ea18f8df0fc2faa323716ab1edfb20c07f17088fec712383",
         arm64_linux:  "4a99db73671746d5d16e57fec9e99dfdbd3ec93b70282006f3aee45316328f7e",
         x86_64_linux: "0459f82c985ffd352d80fcdcfd0bd2eb2e7b6de430a99d18e836d4b8c0581aa0"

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
