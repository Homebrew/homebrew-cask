cask "font-notable" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notable/Notable-Regular.ttf"
  name "Notable"
  desc "Uppercase display typeface based on lettering on US banknotes"
  homepage "https://fonts.google.com/specimen/Notable"

  font "Notable-Regular.ttf"

  zap :not_required
end
