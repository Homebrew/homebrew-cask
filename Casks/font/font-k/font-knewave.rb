cask "font-knewave" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/knewave/Knewave-Regular.ttf"
  name "Knewave"
  desc "Brush script display typeface by Tyler Finck"
  homepage "https://fonts.google.com/specimen/Knewave"

  font "Knewave-Regular.ttf"

  zap :not_required
end
