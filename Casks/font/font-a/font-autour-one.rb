cask "font-autour-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/autourone/AutourOne-Regular.ttf"
  name "Autour One"
  desc "Handwritten display typeface by Sorkin Type"
  homepage "https://fonts.google.com/specimen/Autour+One"

  font "AutourOne-Regular.ttf"

  zap :not_required
end
