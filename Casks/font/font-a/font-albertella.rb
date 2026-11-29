cask "font-albertella" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/albertella.zip"
  name "Albertella"
  desc "Lightweight Latin display typeface from Moji-Waku"
  homepage "https://moji-waku.com/albertella/index.html"

  font "albertella/Albertella-Light.otf"

  zap :not_required
end
