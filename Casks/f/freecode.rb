cask "freecode" do
  version "0.1.0-rc.1981"
  sha256 "a849b1ad1e1b707404d4c0e92bf036f3abf57378b1470ad42c52f372ef7be657"

  url "https://releases.freecode.sh/native/terminal/releases/v#{version}/freecode-terminal-#{version}-darwin-arm64.zip"
  name "Freecode"
  desc "Terminal-based AI coding agent"
  homepage "https://freecode.sh/"

  livecheck do
    url "https://freecode.sh/download/terminal-darwin-arm64"
    regex(/freecode-terminal[._-]v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)-darwin-arm64\.zip/i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "terminal/bin/freecode"

  zap trash: "~/.freecode/native/terminal"
end
