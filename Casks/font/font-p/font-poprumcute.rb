cask "font-poprumcute" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/poprumcute.zip"
  name "PopRumCute"
  desc "Japanese display typeface with kana, kanji and Latin lettering"
  homepage "https://moji-waku.com/poprumcute/index.html"

  font "poprumcute/PopRumCute.otf"

  zap :not_required
end
