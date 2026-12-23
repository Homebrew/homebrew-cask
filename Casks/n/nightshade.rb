cask "nightshade" do
  version "1.1.1"
  sha256 "bc2f84ac34f4401705a3fe410c7cc663c368d166b98633a29af26c52bd1672e8"

  url "https://webvault.cs.uchicago.edu/sandlab/fawkes/files/nightshade/Nightshade-#{version}-m1.dmg"
  name "Nightshade"
  desc "Tool that makes images unsuitable for AI model training"
  homepage "https://nightshade.cs.uchicago.edu/"

  livecheck do
    url "https://nightshade.cs.uchicago.edu/downloads.html"
    regex(/Nightshade[._-]v?(\d+(?:\.\d+)+)[._-]m1\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Nightshade.app"

  # This is shared with the glaze cask
  zap trash: "~/.glaze"
end
