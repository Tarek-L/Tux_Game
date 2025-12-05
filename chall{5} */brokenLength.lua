-- A list of tasks
local tasks = {
    [1] = "Login",
    [2] = "Process",
    [5] = "Logout" -- We skipped index 3, 4
}

print("Number of tasks: " .. #tasks)

-- Let's try to print them
for i = 1, #tasks do
    print("index = " .. i .. " task = " .. tasks[i])
end
