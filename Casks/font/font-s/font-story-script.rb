cask "font-story-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/storyscript/StoryScript-Regular.ttf"
  name "Story Script"
  desc "Sans serif typeface by Lana Roulhac and Ben Buysse"
  homepage "https://fonts.google.com/specimen/Story+Script"

  font "StoryScript-Regular.ttf"

  zap :not_required
end
