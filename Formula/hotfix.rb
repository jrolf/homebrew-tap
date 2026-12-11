class Hotfix < Formula
  desc "Terminal coding agent, Slate and Warm Paper TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/63/77/7d310040fc04267c571598fb0c85fe62a243222c30201c597fe253f21891/hotfix_coder-0.14.0.tar.gz"
  sha256 "0448806f5c8886546c328f1372938c748fa87e59bec4bd25bad8c473ff668c11"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
    tool_python = libexec/"hotfix-coder/bin/python"
    system "uv", "pip", "install", "--python", tool_python, "tzdata"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/hotfix --version")
  end
end
