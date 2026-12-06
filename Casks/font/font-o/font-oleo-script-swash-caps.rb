cask "font-oleo-script-swash-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oleoscriptswashcaps"
  name "Oleo Script Swash Caps"
  desc "Display typeface by soytutype fonts"
  homepage "https://fonts.google.com/specimen/Oleo+Script+Swash+Caps"

  font "OleoScriptSwashCaps-Bold.ttf"
  font "OleoScriptSwashCaps-Regular.ttf"

  zap :not_required
end
