cask "font-pochaevsk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pochaevsk/Pochaevsk-Regular.ttf"
  name "Pochaevsk"
  desc "Old-style serif display typeface for Cyrillic and Latin"
  homepage "https://fonts.google.com/specimen/Pochaevsk"

  font "Pochaevsk-Regular.ttf"

  zap :not_required
end
