cask "font-pigmo00" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/pigmo00.zip"
  name "Pigmo 00"
  desc "Japanese display font with kana, kanji and Cyrillic letters"
  homepage "https://moji-waku.com/pigmo/index.html"

  font "pigmo00/Pigmo-00.otf"

  zap :not_required
end
