cask "font-ranchers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ranchers/Ranchers-Regular.ttf"
  name "Ranchers"
  desc "Brush script display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Ranchers"

  font "Ranchers-Regular.ttf"

  zap :not_required
end
