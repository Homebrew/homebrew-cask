cask "font-hanken-grotesk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hankengrotesk"
  name "Hanken Grotesk"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Hanken+Grotesk"

  font "HankenGrotesk-Italic[wght].ttf"
  font "HankenGrotesk[wght].ttf"

  zap :not_required
end
