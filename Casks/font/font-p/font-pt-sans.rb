cask "font-pt-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptsans"
  name "PT Sans"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/PT+Sans"

  font "PT_Sans-Web-Bold.ttf"
  font "PT_Sans-Web-BoldItalic.ttf"
  font "PT_Sans-Web-Italic.ttf"
  font "PT_Sans-Web-Regular.ttf"

  zap :not_required
end
