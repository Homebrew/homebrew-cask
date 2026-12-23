cask "font-strait" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/strait/Strait-Regular.ttf"
  name "Strait"
  desc "Squarish sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Strait"

  font "Strait-Regular.ttf"

  zap :not_required
end
