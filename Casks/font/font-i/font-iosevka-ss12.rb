cask "font-iosevka-ss12" do
  version "34.10.0"
  sha256 "8061954a2e0ba91803c7bc8c0311e8b8c70996cc836931ab64639324b844ef08"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS12-#{version}.zip"
  name "Iosevka SS12"
  desc "Monospaced coding typeface with Ubuntu Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS12.ttc"

  zap :not_required
end
