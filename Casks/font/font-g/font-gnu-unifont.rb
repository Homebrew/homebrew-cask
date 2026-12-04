cask "font-gnu-unifont" do
  version "18.0.02"
  sha256 "a36f000d6f465880a285c0b9aa45bcbed66fb9a217e9d593efc81e8b7066f8c7"

  url "https://ftpmirror.gnu.org/gnu/unifont/unifont-#{version}/unifont-#{version}.tar.gz"
  name "GNU Unifont"
  desc "Bitmap font covering the Unicode Basic Multilingual Plane"
  homepage "https://unifoundry.com/unifont.html"

  font "unifont-#{version}/font/precompiled/unifont-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_csur-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_jp-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_jp_sample-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_sample-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_t-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_t_sample-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_upper-#{version}.otf"
  font "unifont-#{version}/font/precompiled/unifont_upper_sample-#{version}.otf"

  zap :not_required
end
