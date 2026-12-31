class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/49/be/95c258806672d9e8af242243d14a3b959f7a205ce77f7daa09b650e07bee/hotfix_coder-0.18.5.tar.gz"
  sha256 "72d306aa30dc6260a2a0bc105f81aea259683af3f044e099f0d39fd4b8614f59"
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
    assert_match "0.18.5", shell_output("#{bin}/hotfix --version")
  end
end
