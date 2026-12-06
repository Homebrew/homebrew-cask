cask "font-elsie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/elsie"
  name "Elsie"
  desc "Didone serif display typeface by Alejandro Inler"
  homepage "https://fonts.google.com/specimen/Elsie"

  font "Elsie-Black.ttf"
  font "Elsie-Regular.ttf"

  zap :not_required
end
