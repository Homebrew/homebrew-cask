cask "font-iosevka-ss14" do
  version "34.10.0"
  sha256 "23220c098de64ef289c38b5c2e47fdfeb5b61136ae04506e5ea2d0011a0d3989"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS14-#{version}.zip"
  name "Iosevka SS14"
  desc "Monospaced coding typeface with JetBrains Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS14.ttc"

  zap :not_required
end
