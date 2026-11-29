cask "font-babylonica" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/babylonica/Babylonica-Regular.ttf"
  name "Babylonica"
  desc "Dry-brush script mixing slanted and upright letterforms"
  homepage "https://fonts.google.com/specimen/Babylonica"

  font "Babylonica-Regular.ttf"

  zap :not_required
end
