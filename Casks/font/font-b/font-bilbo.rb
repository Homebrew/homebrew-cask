cask "font-bilbo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bilbo/Bilbo-Regular.ttf"
  name "Bilbo"
  desc "Handwritten typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Bilbo"

  font "Bilbo-Regular.ttf"

  zap :not_required
end
