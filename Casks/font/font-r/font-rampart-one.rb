cask "font-rampart-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rampartone/RampartOne-Regular.ttf"
  name "Rampart One"
  desc "Shaded display typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Rampart+One"

  font "RampartOne-Regular.ttf"

  zap :not_required
end
