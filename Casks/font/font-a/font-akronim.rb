cask "font-akronim" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/akronim/Akronim-Regular.ttf"
  name "Akronim"
  desc "Shaded display typeface by Grzegorz Klimczewski"
  homepage "https://fonts.google.com/specimen/Akronim"

  font "Akronim-Regular.ttf"

  zap :not_required
end
