cask "font-sulphur-point" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sulphurpoint"
  name "Sulphur Point"
  desc "Geometric sans serif typeface by Dale Sattler"
  homepage "https://fonts.google.com/specimen/Sulphur+Point"

  font "SulphurPoint-Bold.ttf"
  font "SulphurPoint-Light.ttf"
  font "SulphurPoint-Regular.ttf"

  zap :not_required
end
