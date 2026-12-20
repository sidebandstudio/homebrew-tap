cask "clawtrate" do
  arch arm: "arm64", intel: "x64"

  version "0.2.148"
  sha256 arm:   "c79b258deb8dc66d1288b4145ba96b539fcfc43b4c5727e03e1169d8aae71ba2",
         intel: "42eda4f92107b48bc5bbead9f68ceea9f4f75f1310f7c6c525bb49f7d7856e0a"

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
