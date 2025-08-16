# Petros Face Add-on (Bedrock)

This repo contains a behavior pack (petros_face_bp) and resource pack (petros_face_rp) for the tameable, passive Petros Face mob (identifier `petros:petros_face`).

## Import steps
1. Replace placeholder PNGs in `petros_face_rp/textures/entity/` and pack icons if desired.
2. Zip the contents of each pack folder (not the folder itself) and rename:
   - `petros_face_bp` -> `PetrosFace_Behavior.mcpack`
   - `petros_face_rp` -> `PetrosFace_Resources.mcpack`
3. Double‑click each `.mcpack` to import into Minecraft Bedrock.
4. Create a world and enable both packs.
5. Test with `/summon petros:petros_face` and tame using a Golden Apple.

## Notes
- Loot uses vanilla items as proxies (porkchop=pepperoni, leather=cheese, wheat=dough).
- Natural spawns are enabled for plains biomes via `spawn_rules`.
