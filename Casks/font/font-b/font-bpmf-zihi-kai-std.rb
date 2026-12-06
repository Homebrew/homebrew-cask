cask "font-bpmf-zihi-kai-std" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bpmfzihikaistd/BpmfZihiKaiStd-Regular.ttf"
  name "Bpmf Zihi Kai Std"
  desc "Chinese regular-script typeface annotated with Bopomofo pronunciations"
  homepage "https://fonts.google.com/specimen/Bpmf+Zihi+Kai+Std"

  font "BpmfZihiKaiStd-Regular.ttf"

  zap :not_required
end
