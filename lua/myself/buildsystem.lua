-- 向上递归查找项目根目录的构建文件
local function get_project_type()
  -- 查找 CMakeLists.txt
  local cmake_files = vim.fs.find("CMakeLists.txt", { upward = true, limit = 1 })
  if #cmake_files > 0 then
    return "cmake"
  end

  -- 查找 Cargo.toml
  local cargo_files = vim.fs.find("Cargo.toml", { upward = true, limit = 1 })
  if #cargo_files > 0 then
    return "cargo"
  end
  
    -- 使用 vim.fs.find 查找常见的 C# 标志文件
   local csproj_files = vim.fs.find(function(name)
		return name:match("%.csproj$") ~= nil or name:match("%.sln$") ~= nil
	end, { upward = true, limit = 1 })
  if #csproj_files > 0 then
    return "csharp"
  end

  return nil
end

local project_type = get_project_type()

local function run_in_snacks_terminal(command)
  Snacks.terminal(command, {
    cwd = vim.fn.getcwd(),
    auto_close = false,
  })
end

if project_type == "cmake" then
  vim.keymap.set("n", "<leader><leader>s", function()
    run_in_snacks_terminal("cmake -S . -B build")
  end, { noremap = true, silent = true, desc = "CMake Configure" })

  vim.keymap.set("n", "<leader><leader>b", function()
    run_in_snacks_terminal("cmake --build build -j2")
  end, { noremap = true, silent = true, desc = "CMake Build" })

  vim.keymap.set("n", "<leader><leader>t", function()
    run_in_snacks_terminal("cmake --build build -j2 --target test")
  end, { noremap = true, silent = true, desc = "CMake Test" })

elseif project_type == "cargo" then
  vim.keymap.set("n", "<leader><leader>r", function()
    run_in_snacks_terminal("cargo run")
  end, { noremap = true, silent = true, desc = "Cargo Run" })

  vim.keymap.set("n", "<leader><leader>b", function()
    run_in_snacks_terminal("cargo build")
  end, { noremap = true, silent = true, desc = "Cargo Build" })

  vim.keymap.set("n", "<leader><leader>t", function()
    run_in_snacks_terminal("cargo test")
  end, { noremap = true, silent = true, desc = "Cargo Test" })
  
elseif project_type == "csharp" then
  vim.keymap.set("n", "<leader><leader>r", function()
    run_in_snacks_terminal("dotnet run")
  end, { noremap = true, silent = true, desc = "Dotnet Run" })

  vim.keymap.set("n", "<leader><leader>b", function()
    run_in_snacks_terminal("dotnet build")
  end, { noremap = true, silent = true, desc = "Dotnet Build" })

  vim.keymap.set("n", "<leader><leader>t", function()
    run_in_snacks_terminal("dotnet test")
  end, { noremap = true, silent = true, desc = "Dotnet Test" })

end