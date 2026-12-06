cask "font-codystar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/codystar"
  name "Codystar"
  desc "Rounded sans serif display typeface by Neapolitan"
  homepage "https://fonts.google.com/specimen/Codystar"

  font "Codystar-Light.ttf"
  font "Codystar-Regular.ttf"

  zap :not_required
end
