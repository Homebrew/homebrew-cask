cask "font-aldrich" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aldrich/Aldrich-Regular.ttf"
  name "Aldrich"
  desc "Squarish sans serif typeface by MADType"
  homepage "https://fonts.google.com/specimen/Aldrich"

  font "Aldrich-Regular.ttf"

  zap :not_required
end
