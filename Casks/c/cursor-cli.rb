cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.10-878bda3"
  sha256 arm:          "e0adaaa0b6b3779036f1350f0de76e4944fe7297b809581df3779ac418476bc9",
         intel:        "1c2b3f8b08ab66bc141a13cc4625592b20010f611ca7a0f6520e1d3f227da7f9",
         arm64_linux:  "7bbcc2c2a3841e71bcab95ea8f209a9ab2b6fd3d6058ec108205b2266eac4e21",
         x86_64_linux: "e825944a69de0fdc769255a6eecd45c59f803b079019113eb8c2384b9ea2fa5b"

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
