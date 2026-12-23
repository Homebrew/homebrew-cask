cask "font-uoqmunthenkhung" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/uoqmunthenkhung/UoqMunThenKhung-Regular.ttf"
  name "UoqMunThenKhung"
  desc "Transitional serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/UoqMunThenKhung"

  font "UoqMunThenKhung-Regular.ttf"

  zap :not_required
end
