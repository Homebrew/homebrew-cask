cask "font-jolly-lodger" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jollylodger/JollyLodger-Regular.ttf"
  name "Jolly Lodger"
  desc "Display typeface by Font Diner"
  homepage "https://fonts.google.com/specimen/Jolly+Lodger"

  font "JollyLodger-Regular.ttf"

  zap :not_required
end
