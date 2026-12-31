class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/8c/2a/8e66fc9c09c177c7c82f1cd9302bb6a6040b70d638f58869493fa1b44611/hotfix_coder-0.18.6.tar.gz"
  sha256 "76c63b6f5a66956a0e86b540c338fade90084d27f299a8d239f462b6da1f7266"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
  end

  test do
    assert_match "0.18.6", shell_output("#{bin}/hotfix --version")
  end
end
