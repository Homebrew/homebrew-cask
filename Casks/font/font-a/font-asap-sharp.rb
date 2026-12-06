cask "font-asap-sharp" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/asapsharp"
  name "Asap Sharp"
  desc "Sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Asap+Sharp"

  font "AsapSharp-Italic[wdth,wght].ttf"
  font "AsapSharp[wdth,wght].ttf"

  zap :not_required
end
