cask "finetune" do
  version "1.9.4"
  sha256 "7e7ee55e907615f8c07c9fb2fc807e9141d3e5b2233ee0f5ed99d20c77708842"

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
