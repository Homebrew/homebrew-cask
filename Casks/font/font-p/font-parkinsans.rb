cask "font-parkinsans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/parkinsans/Parkinsans%5Bwght%5D.ttf"
  name "Parkinsans"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Parkinsans"

  font "Parkinsans[wght].ttf"

  zap :not_required
end
