cask "font-pigmo01" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/pigmo01.zip"
  name "Pigmo 01"
  desc "Japanese display font with redrawn kana and Latin letters from Pigmo00"
  homepage "https://moji-waku.com/pigmo01/index.html"

  font "pigmo01/Pigmo-01.otf"

  zap :not_required
end
