cask "font-iosevka-ss08" do
  version "34.10.0"
  sha256 "786675d261a17ec65c15bc851f936185e31cdcf438c7472dcff66d540c1a6ebc"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS08-#{version}.zip"
  name "Iosevka SS08"
  desc "Monospaced coding typeface with Pragmata Pro letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS08.ttc"

  zap :not_required
end
