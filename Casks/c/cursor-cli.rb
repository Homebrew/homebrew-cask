cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.11.30-6facbbb"
  sha256 arm:          "f694c436d56b767a11bd5ccbc2055be19b046a13bccb4c1d99407a73cfff0e65",
         intel:        "e7a65265b56a7c85d22247ff95a6e16f48855435980d0e01a6337fd096beb54e",
         arm64_linux:  "b45db829bac5bdcf1acd3db4b9b7fbfe96780166edc209f3b602f1e61d6028e6",
         x86_64_linux: "71c552ab0c5cc543fdd4121fa356bb07b8362ffc2f2b948c8a536f3cfcbc8753"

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
