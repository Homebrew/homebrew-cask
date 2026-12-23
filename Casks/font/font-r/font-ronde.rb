cask "font-ronde" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/ronde_square.zip"
  name "Ronde"
  desc "Japanese display typeface with rounded corners derived from Kaiso"
  homepage "https://moji-waku.com/ronde/index.html"

  font "ronde_square/Ronde-B_square.otf"

  zap :not_required
end
