cask "font-new-amsterdam" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/newamsterdam/NewAmsterdam-Regular.ttf"
  name "New Amsterdam"
  desc "Squarish sans serif typeface by Vladimir Nikolic"
  homepage "https://fonts.google.com/specimen/New+Amsterdam"

  font "NewAmsterdam-Regular.ttf"

  zap :not_required
end
