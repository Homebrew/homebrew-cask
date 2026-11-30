cask "font-dosis" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dosis/Dosis%5Bwght%5D.ttf"
  name "Dosis"
  desc "Rounded sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Dosis"

  font "Dosis[wght].ttf"

  zap :not_required
end
