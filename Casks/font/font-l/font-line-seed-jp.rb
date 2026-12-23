cask "font-line-seed-jp" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lineseedjp"
  name "LINE Seed JP"
  desc "Geometric sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/LINE+Seed+JP"

  font "LINESeedJP-Bold.ttf"
  font "LINESeedJP-ExtraBold.ttf"
  font "LINESeedJP-Regular.ttf"
  font "LINESeedJP-Thin.ttf"

  zap :not_required
end
