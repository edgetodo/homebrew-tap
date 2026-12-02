cask "edgetodo" do
  version "2026.11.4"
  sha256 "c310f0199022356159b49df9dd19a4a15f69656f96421ecefaf19972f72d36ba"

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
