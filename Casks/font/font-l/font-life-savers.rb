cask "font-life-savers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lifesavers"
  name "Life Savers"
  desc "Display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Life+Savers"

  font "LifeSavers-Bold.ttf"
  font "LifeSavers-ExtraBold.ttf"
  font "LifeSavers-Regular.ttf"

  zap :not_required
end
