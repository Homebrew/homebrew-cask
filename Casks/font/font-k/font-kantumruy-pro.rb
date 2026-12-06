cask "font-kantumruy-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kantumruypro"
  name "Kantumruy Pro"
  desc "Grotesque sans serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Kantumruy+Pro"

  font "KantumruyPro-Italic[wght].ttf"
  font "KantumruyPro[wght].ttf"

  zap :not_required
end
