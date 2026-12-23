cask "font-lalezar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lalezar/Lalezar-Regular.ttf"
  name "Lalezar"
  desc "Humanist sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Lalezar"

  font "Lalezar-Regular.ttf"

  zap :not_required
end
