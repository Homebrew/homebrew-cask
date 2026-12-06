cask "font-mate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mate"
  name "Mate"
  desc "Venetian serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Mate"

  font "Mate-Italic.ttf"
  font "Mate-Regular.ttf"

  zap :not_required
end
