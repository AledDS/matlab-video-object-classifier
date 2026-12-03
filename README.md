# matlab-video-object-classifier

Object segmentation and tracking system in video based on **color segmentation** and **sphere-based classification** in MATLAB. Starting from a reference image where the user manually selects the region of interest (`roipoly`), the system models color regions using spheres, tunes the classification criteria on calibration images, and processes an input video to generate an output video highlighting the target object.

## Pipeline and Architecture

The project is organized into five sequential stages:

1. **`01_GeneracionMaterial` (Material Generation):** prepares the reference material and allows the user to select the object's color region on a reference image using polygonal selection (`roipoly`).
2. **`02_Extraer_Representar_Datos` (Data Extraction and Representation):** extracts and represents the color data/features from the selected region and calibration material.
3. **`03_DiseñoClasificador` (Classifier Design):** implements a sphere-based classifier using **5 spheres** across **3 different radii** in the color space.
4. **`04_AjusteClasificador_ImgCalib` (Classifier Tuning with Calibration Images):** evaluates and tunes the classifier using calibration images across **3 criteria**:
   * **Full color:** captures the full target color range.
   * **Noise-free:** prioritizes reducing false positives and background noise.
   * **Trade-off:** balances coverage of the target object with noise suppression.
5. **`05_AlgoritmoVideo` (Video Processing Algorithm):** applies the configured classifier frame by frame to an input video and exports a new video with the tracked object highlighted.

## Repository Structure

Each stage folder (`01_GeneracionMaterial` through `05_AlgoritmoVideo`) contains two subfolders to keep code and state organized:

* Required functions (helper/processing functions for that stage).
* Required variables (saved workspaces/parameters/variables needed for execution).

*(Note: Source code, comments, and folder names are currently in Spanish.)*

## Requirements

* **MATLAB**
* **Image Processing Toolbox**

## Usage

1. Open MATLAB with the project directory and subfolders accessible on the path.
2. Run the stages in order (or execute the main workflow script) starting from reference selection (`roipoly`) in `01_GeneracionMaterial` through tuning in `04_AjusteClasificador_ImgCalib` and video generation in `05_AlgoritmoVideo`.
3. Select the desired tuning criterion (**full color**, **noise-free**, or **trade-off**) depending on your scene and lighting conditions.
4. Provide the input video and inspect the generated output video highlighting the segmented object.

## Limitations and Future Improvements

* **Lighting sensitivity:** color-based models can be affected by sudden illumination changes, shadows, or specular highlights.
* **Background color similarity:** objects or backgrounds sharing color values near the spheres may cause false detections unless tuned toward the noise-free or trade-off criteria.
* **Potential improvements:** explore alternative color spaces (e.g., HSV or Lab), add morphological post-processing, or combine color classification with motion or shape cues.
