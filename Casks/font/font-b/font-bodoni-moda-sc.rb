cask "font-bodoni-moda-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bodonimodasc"
  name "Bodoni Moda SC"
  desc "Modern-face serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Bodoni+Moda+SC"

  font "BodoniModaSC-Italic[opsz,wght].ttf"
  font "BodoniModaSC[opsz,wght].ttf"

  zap :not_required
end
