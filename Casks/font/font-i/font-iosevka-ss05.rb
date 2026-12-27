cask "font-iosevka-ss05" do
  version "34.10.0"
  sha256 "d027a6534a12c31bbda735a8ab1b62ec71756452abf46b1ff359c8a7009d08d3"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS05-#{version}.zip"
  name "Iosevka SS05"
  desc "Monospaced coding typeface with Fira Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS05.ttc"

  zap :not_required
end
