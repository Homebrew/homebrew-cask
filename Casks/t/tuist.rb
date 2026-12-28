cask "tuist" do
  version "4.221.0"
  sha256 "21cd01842b5a63f082c84f3ba1b33a3c340b46b1d878ffbf7efb3fabcf7f1cbb"

  url "https://github.com/tuist/tuist/releases/download/#{version}/tuist.zip"
  name "Tuist"
  desc "Build caching and analytics tool"
  homepage "https://tuist.dev/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on :macos

  binary "tuist"

  zap trash: "~/.tuist"
end
