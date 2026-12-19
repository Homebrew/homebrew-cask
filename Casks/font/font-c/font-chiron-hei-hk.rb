cask "font-chiron-hei-hk" do
  version "2.610"
  sha256 "d896a714d92e21f5960b17acd7477aa67c0522b345a1d83672749e4e3301b710"

  url "https://github.com/chiron-fonts/chiron-hei-hk/archive/refs/tags/v#{version}.tar.gz"
  name "Chiron Hei HK"
  name "昭源黑體"
  desc "Humanist sans serif typeface for Traditional Chinese and Latin"
  homepage "https://github.com/chiron-fonts/chiron-hei-hk"

  font "chiron-hei-hk-#{version}/VAR_OTF/ChironHeiHKItVF.otf"
  font "chiron-hei-hk-#{version}/VAR_OTF/ChironHeiHKVF.otf"

  zap :not_required
end
