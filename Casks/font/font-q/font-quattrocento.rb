cask "font-quattrocento" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/quattrocento"
  name "Quattrocento"
  desc "Old-style serif typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Quattrocento"

  font "Quattrocento-Bold.ttf"
  font "Quattrocento-Regular.ttf"

  zap :not_required
end
