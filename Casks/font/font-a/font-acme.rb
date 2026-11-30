cask "font-acme" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/acme/Acme-Regular.ttf"
  name "Acme"
  desc "Humanist sans serif typeface by Juan Pablo del Peral and HT Fonts"
  homepage "https://fonts.google.com/specimen/Acme"

  font "Acme-Regular.ttf"

  zap :not_required
end
