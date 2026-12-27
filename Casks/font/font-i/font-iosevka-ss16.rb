cask "font-iosevka-ss16" do
  version "34.10.0"
  sha256 "2fa1a730df7db337b5a299fb7b7bc7af3ab8e4dc6661b8488dd341909770bf06"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS16-#{version}.zip"
  name "Iosevka SS16"
  desc "Monospaced coding typeface with PT Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS16.ttc"

  zap :not_required
end
