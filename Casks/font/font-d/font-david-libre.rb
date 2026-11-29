cask "font-david-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/davidlibre"
  name "David Libre"
  desc "Old-style serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/David+Libre"

  font "DavidLibre-Bold.ttf"
  font "DavidLibre-Medium.ttf"
  font "DavidLibre-Regular.ttf"

  zap :not_required
end
