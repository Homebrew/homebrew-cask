cask "font-jeju-hallasan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jejuhallasan/JejuHallasan-Regular.ttf"
  name "Jeju Hallasan"
  desc "Korean display typeface inspired by Jeju Island’s volcanic landscape"
  homepage "https://fonts.google.com/earlyaccess"

  font "JejuHallasan-Regular.ttf"

  zap :not_required
end
