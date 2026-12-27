cask "font-iosevka-curly" do
  version "34.10.0"
  sha256 "5deb89181100896b8220b86c0f48d9af8febc3ac6b88c66c085c8cb5657d2c23"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaCurly-#{version}.zip"
  name "Iosevka Curly"
  desc "Narrow monospaced coding face with curved letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaCurly.ttc"

  zap :not_required
end
