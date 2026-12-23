cask "font-the-girl-next-door" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/thegirlnextdoor/TheGirlNextDoor.ttf"
  name "The Girl Next Door"
  desc "Handwritten typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/The+Girl+Next+Door"

  font "TheGirlNextDoor.ttf"

  zap :not_required
end
