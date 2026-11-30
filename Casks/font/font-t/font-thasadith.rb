cask "font-thasadith" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/thasadith"
  name "Thasadith"
  desc "Humanist sans serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Thasadith"

  font "Thasadith-Bold.ttf"
  font "Thasadith-BoldItalic.ttf"
  font "Thasadith-Italic.ttf"
  font "Thasadith-Regular.ttf"

  zap :not_required
end
