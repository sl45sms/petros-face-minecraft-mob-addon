#!/bin/zsh

# This script removes the Petros Face addon from Minecraft's development and main pack folders
# to allow for a clean reinstallation. It also cleans up previously packaged .mcpack files.

# --- Configuration ---
# Your project's pack names
BP_FOLDER_NAME="petros_face_bp"
RP_FOLDER_NAME="petros_face_rp"

# Name used by Minecraft when importing (often based on manifest or a custom name)
# The user suggested "PetrosFace", so we'll check for that too.
USER_BP_NAME="PetrosFace"
USER_RP_NAME="PetrosFace"

# Minecraft Bedrock folder on macOS
MC_DIR="$HOME/Library/Application Support/minecraftpe/games/com.mojang"

# --- Paths to check and delete ---
PATHS_TO_DELETE=(
  # Development folders (best practice for addon creation)
  "$MC_DIR/development_behavior_packs/$BP_FOLDER_NAME"
  "$MC_DIR/development_resource_packs/$RP_FOLDER_NAME"

  # Main pack folders (used after .mcpack import)
  "$MC_DIR/behavior_packs/$USER_BP_NAME"
  "$MC_DIR/resource_packs/$USER_RP_NAME"

  # Previously generated .mcpack files in the project directory
  "./PetrosFace_Behavior.mcpack"
  "./PetrosFace_Resources.mcpack"
)

# --- Execution ---
echo "Starting cleanup..."

for path in "${PATHS_TO_DELETE[@]}"; do
  if [ -e "$path" ]; then
    echo "Removing: $path"
    rm -rf "$path"
    if [ $? -eq 0 ]; then
      echo "Successfully removed."
    else
      echo "Error: Failed to remove $path."
    fi
  else
    echo "Skipping (does not exist): $path"
  fi
done

echo "Cleanup complete. You can now run ./package.sh and reinstall the addon."
