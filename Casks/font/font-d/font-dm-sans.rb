cask "font-dm-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/dmsans"
  name "DM Sans"
  desc "Geometric sans serif typeface with variable weight and optical size"
  homepage "https://fonts.google.com/specimen/DM+Sans"

  font "DMSans-Italic[opsz,wght].ttf"
  font "DMSans[opsz,wght].ttf"

  zap :not_required
end
