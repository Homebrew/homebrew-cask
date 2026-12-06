cask "font-pt-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptserif"
  name "PT Serif"
  desc "Transitional serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/PT+Serif"

  font "PT_Serif-Web-Bold.ttf"
  font "PT_Serif-Web-BoldItalic.ttf"
  font "PT_Serif-Web-Italic.ttf"
  font "PT_Serif-Web-Regular.ttf"

  zap :not_required
end
