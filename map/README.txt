3D LIBRARY MAP - drop your Godot web export here
================================================

library.php already has the "View 3D Library Map" button. It opens map/index.html
in a full-screen panel. This folder only holds a placeholder until you export.

1. Godot: Project > Export > Add... > Web
   (install the export templates first: Editor > Manage Export Templates)
2. Export Path: this "map" folder, file name: index.html
   (from the Godot project this is usually ../../map/index.html)
3. Keep "Thread Support" OFF.
4. After exporting, this folder should contain:
   index.html, index.js, index.wasm, index.pck (and a few other index.* files)
5. Open http://localhost/000CAPSTONE/library.php, press Ctrl+F5, click the button.

When you re-export, delete the old index.* files here first.
Open the page through http://localhost/ (not by double-clicking the file).
