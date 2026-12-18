cask "tuist" do
  version "4.220.1"
  sha256 "aa15f43e635d5cdf0f0f5df818b798ccb29cf2f589b8b9ae96b527ce9a426da4"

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
