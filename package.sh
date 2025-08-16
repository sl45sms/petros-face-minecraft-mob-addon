#!/bin/zsh

# This script packages the behavior and resource packs into .mcpack files.
# It ensures that the contents of the directories are zipped, not the parent folder itself.

# Get the absolute path of the script's directory
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

echo "Navigating to workspace root: $SCRIPT_DIR"
cd "$SCRIPT_DIR"

echo "Packaging Behavior Pack..."
(cd petros_face_bp && zip -r ../PetrosFace_Behavior.mcpack .)

echo "Packaging Resource Pack..."
(cd petros_face_rp && zip -r ../PetrosFace_Resources.mcpack .)

echo "Done! Created PetrosFace_Behavior.mcpack and PetrosFace_Resources.mcpack"

# create a .mcaddon also
echo "Packaging .mcaddon file..."
zip -r ../PetrosFace.mcaddon PetrosFace_Behavior.mcpack PetrosFace_Resources.mcpack
echo "Done! Created PetrosFace.mcaddon"
