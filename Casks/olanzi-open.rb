cask "olanzi-open" do
  version "0.1.1"
  sha256 "ee8937bf985792d92eaef47539fdf8f50bf76258b2d94daf5a554d2cb73d9430"

  url "https://github.com/kccarlos/olanzi/releases/download/v#{version}/Olanzi-Open-#{version}-arm64.dmg"
  name "Olanzi Open"
  desc "Open-source driver and keymap editor for the Ulanzi Vibe Key (AU05)"
  homepage "https://github.com/kccarlos/olanzi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Olanzi Open.app"

  uninstall quit: "com.github.kccarlos.olanzi-open"

  zap trash: [
    "~/Library/Application Support/Olanzi",
    "~/Library/Preferences/com.github.kccarlos.olanzi-open.plist",
  ]
end
