cask "font-chiron-sung-hk" do
  version "1.025"
  sha256 "4dcbf533ee36ef4205a6afc783b12e2276b66b7a961ab228dc2683e27ba345a0"

  url "https://github.com/chiron-fonts/chiron-sung-hk/archive/refs/tags/v#{version}.tar.gz"
  name "Chiron Sung HK"
  name "昭源宋體"
  desc "Transitional serif typeface for Traditional Chinese and Latin"
  homepage "https://github.com/chiron-fonts/chiron-sung-hk"

  font "chiron-sung-hk-#{version}/VAR_OTF/ChironSungHKItVF.otf"
  font "chiron-sung-hk-#{version}/VAR_OTF/ChironSungHKVF.otf"

  zap :not_required
end
