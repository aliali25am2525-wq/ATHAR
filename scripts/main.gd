      - name: Inspect scene & main script
        run: |
          echo "=== PROJ_DIR: $PROJ_DIR ==="
          ls -la "$PROJ_DIR" "$PROJ_DIR/scenes" "$PROJ_DIR/scripts" 2>/dev/null || true
          echo "=== project.godot (main_scene / rendering) ==="
          grep -nE "main_scene|renderer|viewport" "$PROJ_DIR/project.godot" || true
          echo "=== scenes/main.tscn ==="
          head -n 80 "$PROJ_DIR/scenes/main.tscn" 2>/dev/null || true
          echo "=== scripts/main.gd ==="
          head -n 100 "$PROJ_DIR/scripts/main.gd" 2>/dev/null || true
