cask "font-kreon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kreon/Kreon%5Bwght%5D.ttf"
  name "Kreon"
  desc "Serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Kreon"

  font "Kreon[wght].ttf"

  zap :not_required
end
