cask "font-redaction-70" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/redaction70"
  name "Redaction 70"
  desc "Court-document serif with level 70 pixelation"
  homepage "https://fonts.google.com/specimen/Redaction+70"

  font "Redaction70-Bold.ttf"
  font "Redaction70-Italic.ttf"
  font "Redaction70-Regular.ttf"

  zap :not_required
end
