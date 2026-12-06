cask "font-wendy-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wendyone/WendyOne-Regular.ttf"
  name "Wendy One"
  desc "Humanist sans serif typeface by Alejandro Inler"
  homepage "https://fonts.google.com/specimen/Wendy+One"

  font "WendyOne-Regular.ttf"

  zap :not_required
end
