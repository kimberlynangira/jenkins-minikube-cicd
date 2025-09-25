import os

# Define the directory path to check (your home directory)
# The os.path.expanduser('~') function gets the path to the current user's home directory.
target_dir = os.path.expanduser('~')

print(f"--- Running system check on: {target_dir} ---")

# Get a list of all files and directories in the target path
contents = os.listdir(target_dir)

print("\nContents found (Top 10):")
for item in contents[:10]: # Print only the first 10 items for brevity
    if os.path.isdir(os.path.join(target_dir, item)):
        print(f"  [DIR] {item}")
    else:
        print(f"  [FILE] {item}")

print("\nSystem check complete.")
