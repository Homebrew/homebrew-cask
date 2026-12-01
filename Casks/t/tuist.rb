cask "tuist" do
  version "4.218.8"
  sha256 "c6b3a1e67526dcfe9ffd9429347c2f9d196d29cd6c55b135bedfd8879d8011d5"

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
