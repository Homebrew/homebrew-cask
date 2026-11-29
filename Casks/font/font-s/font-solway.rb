cask "font-solway" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/solway"
  name "Solway"
  desc "Humanist slab serif typeface by Mariya Lish and The Northern Block"
  homepage "https://fonts.google.com/specimen/Solway"

  font "Solway-Bold.ttf"
  font "Solway-ExtraBold.ttf"
  font "Solway-Light.ttf"
  font "Solway-Medium.ttf"
  font "Solway-Regular.ttf"

  zap :not_required
end
