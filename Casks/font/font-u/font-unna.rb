cask "font-unna" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/unna"
  name "Unna"
  desc "Modern-face serif typeface by Omnibus-Type"
  homepage "https://fonts.google.com/specimen/Unna"

  font "Unna-Bold.ttf"
  font "Unna-BoldItalic.ttf"
  font "Unna-Italic.ttf"
  font "Unna-Regular.ttf"

  zap :not_required
end
