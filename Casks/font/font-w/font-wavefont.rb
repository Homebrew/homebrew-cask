cask "font-wavefont" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wavefont/Wavefont%5BROND%2CYELA%2Cwght%5D.ttf"
  name "Wavefont"
  desc "Font for plotting waveforms, bars and sparklines from text"
  homepage "https://fonts.google.com/specimen/Wavefont"

  font "Wavefont[ROND,YELA,wght].ttf"

  zap :not_required
end
