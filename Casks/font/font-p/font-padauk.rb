cask "font-padauk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/padauk"
  name "Padauk"
  desc "Grotesque sans serif typeface for Myanmar and Latin"
  homepage "https://fonts.google.com/specimen/Padauk"

  font "Padauk-Bold.ttf"
  font "Padauk-Regular.ttf"

  zap :not_required
end
