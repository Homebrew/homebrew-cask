cask "font-atma" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/atma"
  name "Atma"
  desc "Display typeface for Bengali and Latin"
  homepage "https://fonts.google.com/specimen/Atma"

  font "Atma-Bold.ttf"
  font "Atma-Light.ttf"
  font "Atma-Medium.ttf"
  font "Atma-Regular.ttf"
  font "Atma-SemiBold.ttf"

  zap :not_required
end
