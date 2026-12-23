cask "font-arsenal-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arsenalsc"
  name "Arsenal SC"
  desc "Humanist sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Arsenal+SC"

  font "ArsenalSC-Bold.ttf"
  font "ArsenalSC-BoldItalic.ttf"
  font "ArsenalSC-Italic.ttf"
  font "ArsenalSC-Regular.ttf"

  zap :not_required
end
