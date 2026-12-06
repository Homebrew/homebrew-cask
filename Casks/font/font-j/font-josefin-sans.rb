cask "font-josefin-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/josefinsans"
  name "Josefin Sans"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Josefin+Sans"

  font "JosefinSans-Italic[wght].ttf"
  font "JosefinSans[wght].ttf"

  zap :not_required
end
