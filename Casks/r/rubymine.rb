cask "rubymine" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.80"
  sha256 arm:   "d58c684502b55fa8e3760b3573f84a2ebefaff3db2dedb501baf42e4b5d98ea4",
         intel: "f2bf9616b0b0b0a2eb7933234c787a03914a9d5c765d15b8f0433c7441eb15f4"

  url "https://download.jetbrains.com/ruby/RubyMine-#{version.csv.first}#{arch}.dmg"
  name "RubyMine"
  desc "Ruby on Rails IDE"
  homepage "https://www.jetbrains.com/ruby/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=RM&latest=true&type=release"
    strategy :json do |json|
      json["RM"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "RubyMine.app"
  command_wrapper "rubymine",
                  executable: "/usr/bin/open",
                  args:       ["-na", "RubyMine.app", "--args"]

  uninstall launchctl: "application.com.jetbrains.app.daemon.*",
            quit:      "com.jetbrains.rubymine"

  zap trash: [
    "~/Library/Application Support/RubyMine#{version.major_minor}",
    "~/Library/Caches/RubyMine#{version.major_minor}",
    "~/Library/Logs/RubyMine#{version.major_minor}",
    "~/Library/Preferences/com.jetbrains.rubymine.plist",
    "~/Library/Preferences/RubyMine#{version.major_minor}",
  ]
end
