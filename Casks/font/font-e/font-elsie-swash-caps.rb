cask "font-elsie-swash-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/elsieswashcaps"
  name "Elsie Swash Caps"
  desc "Didone serif display typeface by Alejandro Inler"
  homepage "https://fonts.google.com/specimen/Elsie+Swash+Caps"

  font "ElsieSwashCaps-Black.ttf"
  font "ElsieSwashCaps-Regular.ttf"

  zap :not_required
end
