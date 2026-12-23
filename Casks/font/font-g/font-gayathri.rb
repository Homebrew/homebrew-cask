cask "font-gayathri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gayathri"
  name "Gayathri"
  desc "Rounded sans serif typeface for Malayalam and Latin"
  homepage "https://fonts.google.com/specimen/Gayathri"

  font "Gayathri-Bold.ttf"
  font "Gayathri-Regular.ttf"
  font "Gayathri-Thin.ttf"

  zap :not_required
end
