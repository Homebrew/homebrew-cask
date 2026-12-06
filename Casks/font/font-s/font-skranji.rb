cask "font-skranji" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/skranji"
  name "Skranji"
  desc "Display typeface by Neapolitan"
  homepage "https://fonts.google.com/specimen/Skranji"

  font "Skranji-Bold.ttf"
  font "Skranji-Regular.ttf"

  zap :not_required
end
