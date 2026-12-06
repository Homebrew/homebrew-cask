cask "font-gruppo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gruppo/Gruppo-Regular.ttf"
  name "Gruppo"
  desc "Rounded sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Gruppo"

  font "Gruppo-Regular.ttf"

  zap :not_required
end
