cask "font-rem" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rem"
  name "REM"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/REM"

  font "REM-Italic[wght].ttf"
  font "REM[wght].ttf"

  zap :not_required
end
