cask "font-iosevka" do
  version "34.10.0"
  sha256 "c9104730d0bd22ad50a996bcb8e4110c2ce17b4e768f874f71c685e9141177b8"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-Iosevka-#{version}.zip"
  name "Iosevka"
  desc "Narrow monospaced coding typeface with configurable character shapes"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "Iosevka.ttc"

  zap :not_required
end
