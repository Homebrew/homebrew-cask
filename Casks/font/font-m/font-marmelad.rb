cask "font-marmelad" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/marmelad/Marmelad-Regular.ttf"
  name "Marmelad"
  desc "Rounded sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Marmelad"

  font "Marmelad-Regular.ttf"

  zap :not_required
end
