cask "font-metal-mania" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/metalmania/MetalMania-Regular.ttf"
  name "Metal Mania"
  desc "Distressed display typeface by Open Window"
  homepage "https://fonts.google.com/specimen/Metal+Mania"

  font "MetalMania-Regular.ttf"

  zap :not_required
end
