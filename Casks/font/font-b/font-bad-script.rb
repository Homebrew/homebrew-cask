cask "font-bad-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/badscript/BadScript-Regular.ttf"
  name "Bad Script"
  desc "Handwritten typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Bad+Script"

  font "BadScript-Regular.ttf"

  zap :not_required
end
