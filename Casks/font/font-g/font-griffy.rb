cask "font-griffy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/griffy/Griffy-Regular.ttf"
  name "Griffy"
  desc "Distressed display typeface by Neapolitan"
  homepage "https://fonts.google.com/specimen/Griffy"

  font "Griffy-Regular.ttf"

  zap :not_required
end
