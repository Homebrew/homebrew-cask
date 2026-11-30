cask "font-srisakdi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/srisakdi"
  name "Srisakdi"
  desc "Handwritten display typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Srisakdi"

  font "Srisakdi-Bold.ttf"
  font "Srisakdi-Regular.ttf"

  zap :not_required
end
