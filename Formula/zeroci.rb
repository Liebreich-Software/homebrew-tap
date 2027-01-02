class Zeroci < Formula
  desc "Offline GitHub Actions, Dockerfile & Compose security auditor"
  homepage "https://liebreichsoftware.com/apps/zeroci/"
  url "https://github.com/Liebreich-Software/zeroci/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "c680fe15b6496bdac45ca7332c7b14ba7c3915ffd223598a88d7f473409b22b8"
  license "Apache-2.0"

  depends_on "node"

  def install
    (libexec/"cli").install "cli/zeroci-audit.js"
    (libexec/"vscode/src/core").install Dir["vscode/src/core/*.js"]
    chmod 0755, libexec/"cli/zeroci-audit.js"
    (bin/"zeroci-audit").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli/zeroci-audit.js" "$@"
    EOS
    chmod 0755, bin/"zeroci-audit"
    bin.install_symlink bin/"zeroci-audit" => "zeroci"
  end

  test do
    assert_match "Usage: zeroci-audit", shell_output("#{bin}/zeroci-audit --help")
    assert_match "Usage: zeroci-audit", shell_output("#{bin}/zeroci --help")

    empty_dir = testpath/"empty"
    empty_dir.mkpath
    empty_out = shell_output("#{bin}/zeroci-audit --repo #{empty_dir} --format json 2>&1", 2)
    assert_match "no_supported_files", empty_out

    bad_dir = testpath/"bad"
    bad_dir.mkpath
    (bad_dir/"Dockerfile").write("FROM ubuntu:latest\nRUN curl -sSL https://example.com/install.sh | sh\n")
    bad_out = shell_output("#{bin}/zeroci-audit --repo #{bad_dir} --format json --fail-on error 2>&1", 1)
    assert_match "ZC-DKR-", bad_out
  end
end
