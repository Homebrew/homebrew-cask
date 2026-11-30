cask "font-charm" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/charm"
  name "Charm"
  desc "Formal script typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Charm"

  font "Charm-Bold.ttf"
  font "Charm-Regular.ttf"

  zap :not_required
end
