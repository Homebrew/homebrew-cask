cask "font-silkscreen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/silkscreen"
  name "Silkscreen"
  desc "Pixel typeface designed for small text on screens"
  homepage "https://fonts.google.com/specimen/Silkscreen"

  font "Silkscreen-Bold.ttf"
  font "Silkscreen-Regular.ttf"

  zap :not_required
end
