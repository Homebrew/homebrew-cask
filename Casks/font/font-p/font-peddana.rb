cask "font-peddana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/peddana/Peddana-Regular.ttf"
  name "Peddana"
  desc "Transitional serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Peddana"

  font "Peddana-Regular.ttf"

  zap :not_required
end
