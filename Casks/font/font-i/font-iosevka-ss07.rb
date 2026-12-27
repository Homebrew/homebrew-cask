cask "font-iosevka-ss07" do
  version "34.10.0"
  sha256 "139c7d774754257ffb84bf37e6fde29fef983fd336432446ffd542c3fc3dd9cb"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS07-#{version}.zip"
  name "Iosevka SS07"
  desc "Monospaced coding typeface with Monaco letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS07.ttc"

  zap :not_required
end
