cask "font-fruktur" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/fruktur"
  name "Fruktur"
  desc "Upright script display typeface by Viktoriya Grabowska and Eben Sorkin"
  homepage "https://fonts.google.com/specimen/Fruktur"

  font "Fruktur-Italic.ttf"
  font "Fruktur-Regular.ttf"

  zap :not_required
end
