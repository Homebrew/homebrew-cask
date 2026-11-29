cask "font-prosto-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/prostoone/ProstoOne-Regular.ttf"
  name "Prosto One"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Prosto+One"

  font "ProstoOne-Regular.ttf"

  zap :not_required
end
