cask "font-overlock" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/overlock"
  name "Overlock"
  desc "Humanist sans serif display typeface by Dario Manuel Muhafara"
  homepage "https://fonts.google.com/specimen/Overlock"

  font "Overlock-Black.ttf"
  font "Overlock-BlackItalic.ttf"
  font "Overlock-Bold.ttf"
  font "Overlock-BoldItalic.ttf"
  font "Overlock-Italic.ttf"
  font "Overlock-Regular.ttf"

  zap :not_required
end
