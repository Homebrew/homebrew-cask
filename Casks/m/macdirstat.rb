cask "macdirstat" do
  version "0.5.1"
  sha256 "f2bce53b63615bf89a9c646d91915b058d54c7f60a7e7e9fa6f02b9aa9f7cae3"

  url "https://github.com/phalladar/MacDirStat/releases/download/v#{version}/MacDirStat.zip"
  name "MacDirStat"
  desc "Disk space analyser"
  homepage "https://github.com/phalladar/MacDirStat"

  depends_on macos: :sequoia

  app "MacDirStat.app"

  zap trash: "~/Library/Preferences/io.github.phalladar.MacDirStat.plist"
end
