cask "clawtrate" do
  arch arm: "arm64", intel: "x64"

  version "0.2.250"
  sha256 arm:   "3bf8d399f5e3fbdce37da6c3e61a90a31f46fc741c1c58726d21233a79ca2ff5",
         intel: "0c95fc85a4d607a86850fae3988b6f0c8f6951a65d3b2ef5e5afe8666c19fd93"

  url "https://github.com/sidebandstudio/clawtrate/releases/download/v#{version}/Clawtrate-#{version}-mac-#{arch}.zip"
  name "Clawtrate"
  desc "Run bots with the AI agents you already use"
  homepage "https://clawtrate.dev/"

  # Clawtrate ships as GitHub prereleases for now, so they count here; drafts do not.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+(?:\.\d+)*)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Clawtrate.app"

  zap trash: [
    "~/Library/Application Support/Clawtrate",
    "~/Library/Preferences/dev.clawtrate.desktop.plist",
  ]
end
