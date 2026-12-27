cask "font-iosevka-ss06" do
  version "34.10.0"
  sha256 "67cf1bfa1f4e57b4394bb934cc0ea49d434e1efdbe0afb9f5b5d4d9f9ed713c0"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS06-#{version}.zip"
  name "Iosevka SS06"
  desc "Monospaced coding typeface with Liberation Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS06.ttc"

  zap :not_required
end
