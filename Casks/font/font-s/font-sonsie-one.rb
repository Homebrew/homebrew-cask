cask "font-sonsie-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sonsieone/SonsieOne-Regular.ttf"
  name "Sonsie One"
  desc "Display typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Sonsie+One"

  font "SonsieOne-Regular.ttf"

  zap :not_required
end
