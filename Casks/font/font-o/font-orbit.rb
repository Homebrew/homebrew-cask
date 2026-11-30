cask "font-orbit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/orbit/Orbit-Regular.ttf"
  name "Orbit"
  desc "Geometric sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Orbit"

  font "Orbit-Regular.ttf"

  zap :not_required
end
