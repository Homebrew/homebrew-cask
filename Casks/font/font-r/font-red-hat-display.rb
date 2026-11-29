cask "font-red-hat-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/redhatdisplay"
  name "Red Hat Display"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Red+Hat+Display"

  font "RedHatDisplay-Italic[wght].ttf"
  font "RedHatDisplay[wght].ttf"

  zap :not_required
end
