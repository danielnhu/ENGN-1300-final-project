# ENGN-1300-final-project
Archive copy of Structural Analysis final project. Taken Spr 2026 with Professor Bazilevs, Brown University.

For my structural analysis course final project, I implemented a dynamic numerical solver. The problem I modeled was a suspension bridge subject to an earthquake load.

Both truss and beam elements were included. The solver had an option of using a consistent or lumped mass matrix, and used a generalized-alpha time integration scheme. Although not fully used, I also included capacity for element-state recovery, pre-loading, and temperature dependent behavior.

All source code files are in the src folder. The driver.m file is the main script. Real earthquake data is located in the problem-input folder, and the animation outputs are in problem-results.
