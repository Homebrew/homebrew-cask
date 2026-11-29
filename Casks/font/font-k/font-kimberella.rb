cask "font-kimberella" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/kimberella.zip"
  name "Kimberella"
  desc "Latin display typeface from Moji-Waku’s prehistoric life series"
  homepage "https://moji-waku.com/kimberella/index.html"

  font "kimberella/Kimberella-Regular.otf"

  zap :not_required
end
