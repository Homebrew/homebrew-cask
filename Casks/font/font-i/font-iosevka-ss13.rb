cask "font-iosevka-ss13" do
  version "34.10.0"
  sha256 "dfb04c47be30174a22e5c7fd2ad910a35bec394d0bb48c96dbd2836fa80b343b"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS13-#{version}.zip"
  name "Iosevka SS13"
  desc "Monospaced coding typeface with Lucida letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS13.ttc"

  zap :not_required
end
