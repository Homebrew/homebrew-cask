cask "font-gwendolyn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gwendolyn"
  name "Gwendolyn"
  desc "Formal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Gwendolyn"

  font "Gwendolyn-Bold.ttf"
  font "Gwendolyn-Regular.ttf"

  zap :not_required
end
