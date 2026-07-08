import subprocess

# Define the exact shell command
command = 'echo -e "poweroff\nreboot" | fuzzel --dmenu '

try:
    # Run the command, wait for completion, and capture the text output
    result = subprocess.run(
        command, 
        shell=True,      # Required to interpret the "|" pipeline
        check=True,      # Raises an error if the process fails
        text=True,       # Returns a string instead of raw bytes
        capture_output=True # Redirects stdout and stderr to the result object
    )
    
    selected_option = result.stdout.strip()

    if selected_option in ["poweroff", "reboot"]:
        subprocess.run(selected_option); 
except subprocess.CalledProcessError as e:
    # Fuzzel returns a non-zero exit code (usually 1) if the user presses Escape
    print("Selection cancelled or command failed.")
