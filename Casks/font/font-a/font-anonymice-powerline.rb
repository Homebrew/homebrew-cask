cask "font-anonymice-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "AnonymousPro"
  name "Anonymice Powerline"
  desc "Anonymous Pro with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/AnonymousPro"

  font "Anonymice Powerline Bold Italic.ttf"
  font "Anonymice Powerline Bold.ttf"
  font "Anonymice Powerline Italic.ttf"
  font "Anonymice Powerline.ttf"

  zap :not_required
end
