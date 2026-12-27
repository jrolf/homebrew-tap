class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/ad/8c/13a01d3e4fcf632014fd2658a0d845fc8526813a9f833876f60e3e38cbd5/hotfix_coder-0.17.0.tar.gz"
  sha256 "3776e0dc00cb54c9bd4ffc3f85d7c6fa205e14f56f3c79178b0ef6fd61ec16eb"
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
    assert_match "0.17.0", shell_output("#{bin}/hotfix --version")
  end
end
