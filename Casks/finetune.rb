cask "finetune" do
  version "1.9.3"
  sha256 "8b4751e3f82a864253f19654a453fc195811b9dc74517312c272a357e6aca408"

  url "https://github.com/amichaelyu/FineTune/releases/download/#{version}/FineTune.zip"
  name "FineTune"
  desc "Per-app volume mixer fork that switches to disconnected AirPods"
  homepage "https://github.com/amichaelyu/FineTune"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "FineTune.app"

  uninstall quit: "com.finetuneapp.FineTune"

  zap trash: [
    "~/Library/Application Scripts/com.finetuneapp.FineTune",
    "~/Library/Application Support/FineTune",
    "~/Library/Caches/com.finetuneapp.FineTune",
    "~/Library/Containers/com.finetuneapp.FineTune",
    "~/Library/HTTPStorages/com.finetuneapp.FineTune",
    "~/Library/Preferences/com.finetuneapp.FineTune.plist",
  ]
end
