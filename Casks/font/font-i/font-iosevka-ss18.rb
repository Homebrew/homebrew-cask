cask "font-iosevka-ss18" do
  version "34.10.0"
  sha256 "4e1291af028213da05a1a5c06f5ad54ad60f5e47605cd8b498ea226658e174cd"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS18-#{version}.zip"
  name "Iosevka SS18"
  desc "Monospaced coding typeface with Input Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS18.ttc"

  zap :not_required
end
