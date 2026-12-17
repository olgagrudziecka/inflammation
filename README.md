# Inflammation: marker-positive cell counting in Fiji
 
`inflammation.ijm` is an ImageJ/Fiji macro that counts nuclei and marker-positive cells in multichannel fluorescence images. A region counts as positive when the marker signal overlaps a segmented nucleus.
The macro does not save any files or change the original file on disk.

## How it works
 
1. **Split channels** and close C4.
2. **Segment each channel (C1, C2, C3):** Gaussian blur, 8-bit conversion, fixed threshold, binary mask, hole filling and watershed separation of touching objects.
3. **Count nuclei** in the C1 mask.
4. **Find positive regions** by combining each marker mask with the nuclei mask (`AND`), followed by hole filling and watershed.
5. **Count positive regions** with `Analyze Particles`, using a size filter for each marker.

## Output
 
The Summary table contains one row per count:
 
| Row name | Meaning |
|---|---|
| `nuclei_<image name>` | Number of nuclei |
| `red+_<image name>` | Number of red-positive regions |
| `green+_<image name>` | Number of green-positive regions |
 
The macro also shows particle outlines and adds the positive regions to the ROI Manager.
 
The percentage of positive cells can be calculated from the table:
 
```
% positive = positive count / nuclei count × 100
```
