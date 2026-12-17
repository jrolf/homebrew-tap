class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/11/d1/23484645b1af23b9e9c3157df87df9431e1cc50742238e40fbb41fa62a7e/hotfix_coder-0.15.0.tar.gz"
  sha256 "318c33731ca384a0c660e20f80d4d113899e9320391a7b16c7ed1787dd873802"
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
    assert_match "0.15.0", shell_output("#{bin}/hotfix --version")
  end
end
