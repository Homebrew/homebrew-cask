cask "font-ga-maamli" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gamaamli/GaMaamli-Regular.ttf"
  name "Ga Maamli"
  desc "Handwritten display typeface"
  homepage "https://fonts.google.com/specimen/Ga+Maamli"

  font "GaMaamli-Regular.ttf"

  zap :not_required
end
