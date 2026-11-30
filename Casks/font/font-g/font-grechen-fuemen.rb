cask "font-grechen-fuemen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/grechenfuemen/GrechenFuemen-Regular.ttf"
  name "Grechen Fuemen"
  desc "Hand-lettered typeface with irregular thick and thin strokes"
  homepage "https://fonts.google.com/specimen/Grechen+Fuemen"

  font "GrechenFuemen-Regular.ttf"

  zap :not_required
end
