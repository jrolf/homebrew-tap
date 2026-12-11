class Hotfix < Formula
  desc "Terminal coding agent, Slate and Warm Paper TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/ac/ca/e9af605fffacb2ccb3f1f29e09103871b7d312a23590c51c19775eb68550/hotfix_coder-0.14.1.tar.gz"
  sha256 "6f60d31ec355ea881bdf80ee5ab0b3b23fa3b10601c6dde2986f6a5f1855ef4a"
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
    assert_match "0.14.1", shell_output("#{bin}/hotfix --version")
  end
end
