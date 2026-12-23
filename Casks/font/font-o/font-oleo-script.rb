cask "font-oleo-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oleoscript"
  name "Oleo Script"
  desc "Display typeface by soytutype fonts"
  homepage "https://fonts.google.com/specimen/Oleo+Script"

  font "OleoScript-Bold.ttf"
  font "OleoScript-Regular.ttf"

  zap :not_required
end
