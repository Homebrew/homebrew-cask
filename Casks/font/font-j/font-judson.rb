cask "font-judson" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/judson"
  name "Judson"
  desc "Transitional serif typeface by Daniel Johnson"
  homepage "https://fonts.google.com/specimen/Judson"

  font "Judson-Bold.ttf"
  font "Judson-Italic.ttf"
  font "Judson-Regular.ttf"

  zap :not_required
end
