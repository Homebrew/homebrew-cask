cask "font-londrina-shadow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/londrinashadow/LondrinaShadow-Regular.ttf"
  name "Londrina Shadow"
  desc "Shaded display typeface by Marcelo Magalhães"
  homepage "https://fonts.google.com/specimen/Londrina+Shadow"

  font "LondrinaShadow-Regular.ttf"

  zap :not_required
end
