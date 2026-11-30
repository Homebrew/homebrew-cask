cask "font-short-stack" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shortstack/ShortStack-Regular.ttf"
  name "Short Stack"
  desc "Handwritten typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Short+Stack"

  font "ShortStack-Regular.ttf"

  zap :not_required
end
