#!/bin/zsh

# This script synchronizes your local addon folders with Minecraft's
# development folders for rapid testing without needing to repackage.

# --- Configuration ---
# Your project's pack folder names
BP_FOLDER_NAME="petros_face_bp"
RP_FOLDER_NAME="petros_face_rp"

# Minecraft Bedrock folder on macOS
MC_DEV_DIR="$HOME/Library/Application Support/minecraftpe/games/com.mojang"

# --- Destination Paths ---
DEST_BP_PATH="$MC_DEV_DIR/development_behavior_packs/$BP_FOLDER_NAME"
DEST_RP_PATH="$MC_DEV_DIR/development_resource_packs/$RP_FOLDER_NAME"

# --- Execution ---
echo "Starting synchronization..."

# Ensure the development pack directories exist in Minecraft's folder
echo "Ensuring destination directories exist..."
mkdir -p "$MC_DEV_DIR/development_behavior_packs"
mkdir -p "$MC_DEV_DIR/development_resource_packs"

# Sync the behavior pack
echo "Syncing Behavior Pack to development folder..."
rsync -av --delete "./$BP_FOLDER_NAME/" "$DEST_BP_PATH"

# Sync the resource pack
echo "Syncing Resource Pack to development folder..."
rsync -av --delete "./$RP_FOLDER_NAME/" "$DEST_RP_PATH"

echo "Synchronization complete."
echo "Tip: If Minecraft is running, fully quit and relaunch to reload development packs."