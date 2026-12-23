cask "font-qwigley" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/qwigley/Qwigley-Regular.ttf"
  name "Qwigley"
  desc "Informal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Qwigley"

  font "Qwigley-Regular.ttf"

  zap :not_required
end
