cask "syntax-highlight-plus" do
  version "2.2.3"
  sha256 "4a78640db3ed68a50756a851b2bb31d528e7d5c50c9b9821c5fce29da9cd6a84"

  url "https://github.com/amichaelyu/SourceCodeSyntaxHighlight/releases/download/v#{version}/Syntax-Highlight-#{version}-arm64.zip"
  name "Syntax Highlight Plus"
  desc "Quick Look extension for source code, Markdown and LaTeX"
  homepage "https://github.com/amichaelyu/SourceCodeSyntaxHighlight"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "syntax-highlight"
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Syntax Highlight.app"
  binary "#{appdir}/Syntax Highlight.app/Contents/Resources/syntax_highlight_cli"

  zap trash: [
    "~/Library/Application Support/Syntax Highlight",
    "~/Library/Containers/com.michaelyu.SourceCodeSyntaxHighlight",
    "~/Library/Containers/com.michaelyu.SourceCodeSyntaxHighlight.QuickLookExtension",
    "~/Library/Group Containers/SNC2X5N2CY.com.michaelyu.syntaxhighlight",
    "~/Library/Preferences/com.michaelyu.SourceCodeSyntaxHighlight.plist",
  ]
end
