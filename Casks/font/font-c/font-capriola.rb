cask "font-capriola" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/capriola/Capriola%5Bwght%5D.ttf"
  name "Capriola"
  desc "Rounded sans serif typeface by Viktoriya Grabowska"
  homepage "https://fonts.google.com/specimen/Capriola"

  font "Capriola[wght].ttf"

  zap :not_required
end
