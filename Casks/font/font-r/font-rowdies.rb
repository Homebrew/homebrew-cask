cask "font-rowdies" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rowdies"
  name "Rowdies"
  desc "Humanist sans serif display typeface by Jaikishan Patel"
  homepage "https://fonts.google.com/specimen/Rowdies"

  font "Rowdies-Bold.ttf"
  font "Rowdies-Light.ttf"
  font "Rowdies-Regular.ttf"

  zap :not_required
end
