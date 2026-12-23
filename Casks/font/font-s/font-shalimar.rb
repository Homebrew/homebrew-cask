cask "font-shalimar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shalimar/Shalimar-Regular.ttf"
  name "Shalimar"
  desc "Upright flat-nib script with alternate Roman capitals"
  homepage "https://fonts.google.com/specimen/Shalimar"

  font "Shalimar-Regular.ttf"

  zap :not_required
end
