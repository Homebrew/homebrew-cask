cask "font-danfo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/danfo/Danfo%5BELSH%5D.ttf"
  name "Danfo"
  desc "Serif typeface"
  homepage "https://fonts.google.com/specimen/Danfo"

  font "Danfo[ELSH].ttf"

  zap :not_required
end
