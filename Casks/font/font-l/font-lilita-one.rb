cask "font-lilita-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lilitaone/LilitaOne-Regular.ttf"
  name "Lilita One"
  desc "Humanist sans serif display typeface by Juan Montoreano"
  homepage "https://fonts.google.com/specimen/Lilita+One"

  font "LilitaOne-Regular.ttf"

  zap :not_required
end
