cask "font-droid-sans-mono-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "DroidSansMono"
  name "Droid Sans Mono for Powerline"
  desc "Droid Sans Mono with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/DroidSansMono"

  font "Droid Sans Mono for Powerline.otf"

  zap :not_required
end
