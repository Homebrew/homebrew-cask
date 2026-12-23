# typed: strict
# frozen_string_literal: true

cask "android-commandlinetools" do
  arch arm:   on_system_conditional(macos: "_arm64"),
       intel: on_system_conditional(macos: "_x86_64")
  os macos: "mac", linux: "linux"

  version "17093898"
  sha256 arm:          "ad8b5eb52d4c3138caa7cc23533d6ac2fb2768276c4c2ccf903965e89a39bb9a",
         intel:        "68fff08b9029a454da85def3ecba2063853e59ec68895734ab64bee222d83bda",
         arm64_linux:  "c71a5ad028f8cd0ed744b0876beb0007f93d082a7ba3e215685bb2b6420da9d3",
         x86_64_linux: "c71a5ad028f8cd0ed744b0876beb0007f93d082a7ba3e215685bb2b6420da9d3"

  url "https://dl.google.com/android/repository/commandlinetools-#{os}#{arch}-#{version}_latest.zip"
  name "Android SDK Command-line Tools"
  desc "Command-line tools for building and debugging Android apps"
  homepage "https://developer.android.com/studio"

  livecheck do
    url "https://dl.google.com/android/repository/repository2-4.xml"
    regex(/commandlinetools[._-]#{os}#{arch}[._-](\d+)[._-]latest\.zip/i)
    strategy :xml do |xml, regex|
      xml.get_elements("//remotePackage[@path='cmdline-tools;latest']//url").map { |item| item.text&.[](regex, 1) }
    end
  end

  conflicts_with cask: "android-cli"

  android_sdk_root = "#{HOMEBREW_PREFIX}/share/android-commandlinetools"
  android_clt_dir = "#{android_sdk_root}/cmdline-tools/latest"

  binary "#{android_clt_dir}/bin/android"
  binary "#{android_clt_dir}/bin/apkanalyzer"
  binary "#{android_clt_dir}/bin/avdmanager"
  binary "#{android_clt_dir}/bin/d8"
  binary "#{android_clt_dir}/bin/lint"
  binary "#{android_clt_dir}/bin/profgen"
  binary "#{android_clt_dir}/bin/r8"
  binary "#{android_clt_dir}/bin/resourceshrinker"
  binary "#{android_clt_dir}/bin/retrace"
  binary "#{android_clt_dir}/bin/screenshot2"
  binary "#{android_clt_dir}/bin/sdkmanager"
  artifact "cmdline-tools", target: android_clt_dir

  zap trash: [
    "~/.android",
    android_sdk_root,
  ]

  caveats do
    depends_on_java
    <<~EOS
      Default Android SDK root is #{android_sdk_root}
    EOS
  end
end
