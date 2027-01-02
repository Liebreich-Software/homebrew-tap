class LiebreichMcpCompliance < Formula
  desc "Zero-dependency CLI, Ed25519 verifier & stdio MCP bridge for EU compliance"
  homepage "https://liebreichsoftware.com/agents/"
  url "https://github.com/Liebreich-Software/liebreich-mcp-compliance/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "30cf8700e9373231a4399a1e7f2d9eb2b329c270a095e5a8117ba7d7a06a4ff1"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Liebreich Software CLI", shell_output("#{bin}/liebreich-mcp-compliance --help")
    assert_match "Liebreich Software CLI", shell_output("#{bin}/liebreich --help")
    (testpath/"invalid.xml").write("<Invoice><ID>BAD</ID></Invoice>")
    output = shell_output("#{bin}/xrechnung-en16931-check #{testpath}/invalid.xml 2>&1", 1)
    assert_match "BR-03", output
  end
end
