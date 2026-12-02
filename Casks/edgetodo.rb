cask "edgetodo" do
  version "2026.11.3"
  sha256 "4d9196f19840baaca9bf920d9fa2d950da625ea68ff1d3b041a9c89de70a9cb6"

  # The tap's own releases while dcvonb/EdgeTodo is private, that repo's once it is public.
  url "https://github.com/edgetodo/homebrew-tap/releases/download/v#{version}/EdgeTodo-#{version}.dmg"
  name "EdgeTodo"
  desc "Todo panel that slides in from a screen edge, with GitHub issue sync"
  homepage "https://edgetodo.com/"

  depends_on macos: :sonoma

  app "EdgeTodo.app"

  # A menu-bar app: running it would otherwise block removal.
  uninstall quit: "com.modest-apps.EdgeTodo"

  # The GitHub token lives in the login Keychain (service com.modest-apps.EdgeTodo.github); zap can't remove it,
  # delete that item in Keychain Access.
  zap trash: [
    "~/Library/Application Support/EdgeTodo",
    "~/Library/Caches/com.modest-apps.EdgeTodo",
    "~/Library/Preferences/com.modest-apps.EdgeTodo.plist",
  ]
end
