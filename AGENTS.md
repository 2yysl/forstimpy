# ForStimpy repository workflow

## Repository and workspace

- Use the current Git repository root as the single working
  repository on each device.
- Always use yassine-game/project.godot as the active project.
- Godot, Codex and GitHub Desktop must operate on the same
  working directory.
- Never create additional clones, worktrees, duplicate projects
  or numbered version folders without explicit permission.
- Use ordinary Git branches for version management.
- Use repository-relative paths wherever possible.

## Git workflow

- Check the current branch and working tree before editing.
- Fetch remote updates before starting new development.
- Continue from the current accepted working version.
- Verify branch contents instead of relying on historical
  assumptions about feature availability.
- Preserve all existing user changes.
- Flag conflicting or ambiguous changes.
- Use feature branches for substantial features.
- Keep related changes on the existing feature branch.
- Create checkpoint tags before major restructuring.
- Commit completed and tested changes locally.
- Push only when explicitly requested.
- Never merge into main without explicit permission.
- Never force-push, reset or discard user changes without
  explicit permission.

## Godot project integrity

- Preserve the existing project.godot file.
- Preserve existing .import files and import settings.
- Preserve existing .uid files and resource identifiers.
- Allow Godot to generate metadata for newly added assets.
- Avoid unnecessary reimports and cache regeneration.
- Never delete the .godot directory without permission.
- Keep the .godot directory excluded from Git.
- Preserve existing resource paths, node names and scene
  references wherever possible.
- Maintain normal F5 launch compatibility.

## Development workflow

- Inspect existing systems before implementing features.
- Prefer extending existing scripts and scenes.
- Create new files only when justified by functionality,
  modularity or maintainability.
- Avoid duplicating existing assets, scripts and systems.
- Preserve unrelated functionality and visual behaviour.
- Avoid unrelated formatting and restructuring.
- Prefer reusable and inspector-configurable systems.
- Keep responsive browser scaling functional.

## Asset management

- Keep original external artwork and audio files intact.
- Copy required runtime assets into the Godot project once.
- Reuse existing project assets whenever possible.
- Store chess-specific assets in features/chess/assets/.
- Store shared assets in assets/.
- Keep third-party plugins in addons/.
- Keep editable source artwork outside the runtime project
  unless explicitly requested.
- Preserve transparent backgrounds and intended proportions.

## Testing and builds

- Test changes through the normal game entry point.
- Verify affected interactions and existing functionality.
- Test browser compatibility when relevant.
- Check desktop, widescreen and portrait layouts for UI changes.
- Keep generated builds and testing evidence in builds/.
- Keep legacy material in archive/.
- Keep both directories outside the Godot project and
  excluded from Git.
- Reuse existing build locations when safe.

## Documentation and reporting

- Maintain the root README for setup and launch instructions.
- Keep feature-specific documentation within its feature.
- Avoid unnecessary documentation files.
- Report the active branch and commit after completing work.
- Summarize files created, modified and removed.
- Report testing results and unresolved issues.
