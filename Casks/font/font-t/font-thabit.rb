cask "font-thabit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/thabit"
  name "Thabit"
  desc "Monospaced typeface for Arabic and Latin"
  homepage "https://fonts.google.com/earlyaccess"

  font "Thabit-Bold.ttf"
  font "Thabit-BoldOblique.ttf"
  font "Thabit-Oblique.ttf"
  font "Thabit.ttf"

  zap :not_required
end
