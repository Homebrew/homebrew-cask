cask "font-share" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/share"
  name "Share"
  desc "Humanist sans serif typeface by Carrois Apostrophe"
  homepage "https://fonts.google.com/specimen/Share"

  font "Share-Bold.ttf"
  font "Share-BoldItalic.ttf"
  font "Share-Italic.ttf"
  font "Share-Regular.ttf"

  zap :not_required
end
