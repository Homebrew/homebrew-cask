cask "font-alumni-sans-collegiate-one-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisanscollegiateonesc"
  name "Alumni Sans Collegiate One SC"
  desc "Collegiate display lettering with small capitals"
  homepage "https://github.com/googlefonts/alumni-sans-collegiate"

  font "AlumniSansCollegiateOneSC-Italic.ttf"
  font "AlumniSansCollegiateOneSC-Regular.ttf"

  zap :not_required
end
