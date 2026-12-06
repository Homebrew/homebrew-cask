cask "font-asul" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/asul"
  name "Asul"
  desc "Serif typeface by Mariela Monsalve"
  homepage "https://fonts.google.com/specimen/Asul"

  font "Asul-Bold.ttf"
  font "Asul-Regular.ttf"

  zap :not_required
end
