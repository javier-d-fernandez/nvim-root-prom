local path = arg[1] or "bookmarks.yaml"
local max_lines, n, roots = 200, 0, 0
for line in io.lines(path) do
  n = n + 1
  if n > max_lines then break end
  if line:match("^%s*root:%s*") then roots = roots + 1 end
end
print("# TYPE nvim_project_roots gauge")
print("nvim_project_roots " .. tostring(roots))