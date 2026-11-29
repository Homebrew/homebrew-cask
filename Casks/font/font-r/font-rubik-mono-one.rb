cask "font-rubik-mono-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmonoone/RubikMonoOne-Regular.ttf"
  name "Rubik Mono One"
  desc "Heavy monospaced display typeface with rounded corners"
  homepage "https://fonts.google.com/specimen/Rubik+Mono+One"

  font "RubikMonoOne-Regular.ttf"

  zap :not_required
end
