cask "font-escumasia" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/escumasia.zip"
  name "Escumasia"
  desc "Latin display typeface from Moji-Waku’s prehistoric life series"
  homepage "https://moji-waku.com/escumasia/index.html"

  font "escumasia/Escumasia-Regular.otf"

  zap :not_required
end
