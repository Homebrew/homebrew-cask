cask "font-karantina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/karantina"
  name "Karantina"
  desc "Display typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Karantina"

  font "Karantina-Bold.ttf"
  font "Karantina-Light.ttf"
  font "Karantina-Regular.ttf"

  zap :not_required
end
