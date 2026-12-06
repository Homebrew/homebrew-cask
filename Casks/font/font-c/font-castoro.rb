cask "font-castoro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/castoro"
  name "Castoro"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Castoro"

  font "Castoro-Italic[wght].ttf"
  font "Castoro[wght].ttf"

  zap :not_required
end
