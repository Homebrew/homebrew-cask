cask "font-khyay" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/khyay/Khyay-Regular.ttf"
  name "Khyay"
  desc "Myanmar display typeface for titles and headlines"
  homepage "https://fonts.google.com/earlyaccess"

  font "Khyay-Regular.ttf"

  zap :not_required
end
