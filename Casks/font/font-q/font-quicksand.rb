cask "font-quicksand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/quicksand/Quicksand%5Bwght%5D.ttf"
  name "Quicksand"
  desc "Rounded sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Quicksand"

  font "Quicksand[wght].ttf"

  zap :not_required
end
