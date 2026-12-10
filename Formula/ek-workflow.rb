class EkWorkflow < Formula
  desc "Vendor-neutral agent workflow skills with an interactive installer"
  homepage "https://gitlab.com/eklaassen/ek-workflow"
  url "https://github.com/eklaassen/ek-workflow/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "dd53c03f380973c38fde9cc051b5d065db2765a891e6a895b69e72c7096dcbdb"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "skills", "link.sh", "package.json"
    (bin/"ek-workflow").write_env_script libexec/"bin/install.mjs",
                                         EK_WORKFLOW_SOURCE_DIR: opt_libexec
  end

  test do
    assert_match "brainstorm", shell_output("#{bin}/ek-workflow --list")
  end
end
