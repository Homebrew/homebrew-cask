cask "tuist" do
  version "4.218.6"
  sha256 "96faf3d79fb2aba72c17eec04c0bbf8ab3f8ae3cf43323f48791ad7d1d0f48ee"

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
