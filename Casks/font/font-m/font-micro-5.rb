cask "font-micro-5" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/micro5/Micro5-Regular.ttf"
  name "Micro 5"
  desc "Block letters on a 5-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Micro+5"

  font "Micro5-Regular.ttf"

  zap :not_required
end
