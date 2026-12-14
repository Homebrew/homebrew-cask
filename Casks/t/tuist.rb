cask "tuist" do
  version "4.220.0"
  sha256 "3a045932a93aaf4e328e0bc0a5f6a3b475d76bb5736f8e7f86a5983bef83bfa0"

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
