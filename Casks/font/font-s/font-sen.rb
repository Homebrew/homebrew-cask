cask "font-sen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sen/Sen%5Bwght%5D.ttf"
  name "Sen"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Sen"

  font "Sen[wght].ttf"

  zap :not_required
end
