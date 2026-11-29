cask "font-marcellus" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/marcellus/Marcellus-Regular.ttf"
  name "Marcellus"
  desc "Serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Marcellus"

  font "Marcellus-Regular.ttf"

  zap :not_required
end
