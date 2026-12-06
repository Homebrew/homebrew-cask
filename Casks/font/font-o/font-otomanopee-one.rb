cask "font-otomanopee-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/otomanopeeone/OtomanopeeOne-Regular.ttf"
  name "Otomanopee One"
  desc "Japanese display face inspired by hand-drawn sound effects in manga"
  homepage "https://fonts.google.com/specimen/Otomanopee+One"

  font "OtomanopeeOne-Regular.ttf"

  zap :not_required
end
