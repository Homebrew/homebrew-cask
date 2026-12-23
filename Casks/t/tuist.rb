cask "tuist" do
  version "4.220.2"
  sha256 "7677ec2c19dad3f1366eb5ebbb77dfa97f0f0e131297888e711aa23b7ca043a5"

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
