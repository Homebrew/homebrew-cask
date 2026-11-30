cask "font-source-code-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sourcecodepro"
  name "Source Code Pro"
  desc "Monospaced Adobe typeface designed for coding"
  homepage "https://fonts.google.com/specimen/Source+Code+Pro"

  font "SourceCodePro-Italic[wght].ttf"
  font "SourceCodePro[wght].ttf"

  zap :not_required
end
