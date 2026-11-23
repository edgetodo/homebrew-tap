cask "edgetodo" do
  version "2026.11.2"
  sha256 "210359cc5fa898ef3bdd87948808b8e6886d377087ffc1114072175761d9bb53"

  # The tap's own releases while dcvonb/EdgeTodo is private, that repo's once it is public.
  url "https://github.com/dcvonb/homebrew-tap/releases/download/v#{version}/EdgeTodo-#{version}.dmg"
  name "EdgeTodo"
  desc "Todo panel that slides in from a screen edge, with GitHub issue sync"
  homepage "https://modest-apps.com/" # placeholder until the product page exists (#24)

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
