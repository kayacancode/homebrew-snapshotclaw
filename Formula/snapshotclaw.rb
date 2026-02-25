class Snapshotclaw < Formula
  desc "Content-addressed versioning for AI agent state"
  homepage "https://github.com/kayacancode/snapshotclaw"
  url "https://github.com/kayacancode/snapshotclaw/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "203109089533ab7d3dcfb5307c7dfe0588eecdc551d35618e47d925451020961"
  license "MIT"
  head "https://github.com/kayacancode/snapshotclaw.git", branch: "main"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "snapshotclaw", shell_output("#{bin}/snapshotclaw --help")
  end
end
