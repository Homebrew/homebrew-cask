cask "font-mooli" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mooli/Mooli-Regular.ttf"
  name "Mooli"
  desc "Humanist sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Mooli"

  font "Mooli-Regular.ttf"

  zap :not_required
end
