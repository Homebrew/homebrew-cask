cask "font-iosevka-ss03" do
  version "34.10.0"
  sha256 "98be5ae66617c9c4229fd812f414d6faaae27730886754666902ce7693a7987d"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS03-#{version}.zip"
  name "Iosevka SS03"
  desc "Monospaced coding typeface with Consolas letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS03.ttc"

  zap :not_required
end
