cask "font-marko-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/markoone/MarkoOne-Regular.ttf"
  name "Marko One"
  desc "Serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Marko+One"

  font "MarkoOne-Regular.ttf"

  zap :not_required
end
