cask "font-cactus-classical-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cactusclassicalserif/CactusClassicalSerif-Regular.ttf"
  name "Cactus Classical Serif"
  desc "Modern-face serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Cactus+Classical+Serif"

  font "CactusClassicalSerif-Regular.ttf"

  zap :not_required
end
