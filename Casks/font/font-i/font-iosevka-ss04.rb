cask "font-iosevka-ss04" do
  version "34.10.0"
  sha256 "1deb082e6c746f771b0a74ebbadda68be2c903af79f8ffe4f27febf1e7f88684"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS04-#{version}.zip"
  name "Iosevka SS04"
  desc "Monospaced coding typeface with Menlo letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS04.ttc"

  zap :not_required
end
