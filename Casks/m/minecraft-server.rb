cask "minecraft-server" do
  version "26.4.1,20079a472e74225dc17f924ae69eb7710b372f58"
  sha256 "ca9ff6a1b27e603d4abb3660eb00884019675471f8cfe99a4f4659d2c79ffa96"

  url "https://piston-data.mojang.com/v1/objects/#{version.csv.second}/server.jar"
  name "Minecraft Server"
  desc "Run a Minecraft multiplayer server"
  homepage "https://www.minecraft.net/en-us/"

  # The server download page (https://www.minecraft.net/en-us/download/server)
  # HTML does not contain version information or a download link, as they are
  # fetched using separate JavaScript requests.
  livecheck do
    url "https://net-secondary.web.minecraft-services.net/api/v1.0/download/latest"
    regex(%r{/objects/(\h+)/server\.jar}i)
    strategy :json do |json, regex|
      latest_version = json["result"]
      next unless latest_version

      # Only fetch the download links JSON if the upstream version is newer than
      # the current cask version
      next version if latest_version == version.csv.first

      links_content = Homebrew::Livecheck::Strategy.page_content(
        "https://net-secondary.web.minecraft-services.net/api/v1.0/download/links",
      )[:content]
      next latest_version if links_content.blank?

      links_json = Homebrew::Livecheck::Strategy::Json.parse_json(links_content)
      link_hash = nil
      links_json.dig("result", "links")&.each do |link|
        next if link["downloadType"] != "serverJar"

        match = link["downloadUrl"]&.match(regex)
        next if match.blank?

        link_hash = match[1]
        break
      end

      link_hash ? "#{latest_version},#{link_hash}" : latest_version
    end
  end

  container type: :naked

  config_dir = HOMEBREW_PREFIX.join("etc", "minecraft-server")

  command_wrapper "minecraft-server", content: <<~EOS
    #!/bin/sh
    cd '#{config_dir}' && \
      exec /usr/bin/java ${@:--Xms1024M -Xmx1024M} -jar '#{staged_path}/server.jar' nogui
  EOS

  preflight_steps do
    mkdir_p "{{HOMEBREW_PREFIX}}/etc/minecraft-server"
  end

  eula_file = config_dir.join("eula.txt")

  postflight_steps do
    write_file "{{HOMEBREW_PREFIX}}/etc/minecraft-server/eula.txt", "eula=TRUE\n"
  end

  uninstall delete: eula_file

  zap trash: config_dir

  caveats do
    depends_on_java "16+"
    <<~EOS
      Configuration files are located in

        #{config_dir}
    EOS
  end
end
