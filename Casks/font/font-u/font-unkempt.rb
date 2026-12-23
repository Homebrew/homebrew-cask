cask "font-unkempt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "apache/unkempt"
  name "Unkempt"
  desc "Informal script display typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Unkempt"

  font "Unkempt-Bold.ttf"
  font "Unkempt-Regular.ttf"

  zap :not_required
end
