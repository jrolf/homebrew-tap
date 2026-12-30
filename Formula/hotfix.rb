class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/61/05/ea0f9483cf83dbc54a095900d59c808ddaf71fe8ac39f920e2bf0b56da7b/hotfix_coder-0.18.4.tar.gz"
  sha256 "7a7d9511ba9279f8a381eccb3bd0008bb5d14cb3f289392809dfade537157dfd"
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
    assert_match "0.18.4", shell_output("#{bin}/hotfix --version")
  end
end
