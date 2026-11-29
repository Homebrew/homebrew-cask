cask "font-antonio" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/antonio/Antonio%5Bwght%5D.ttf"
  name "Antonio"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Antonio"

  font "Antonio[wght].ttf"

  zap :not_required
end
