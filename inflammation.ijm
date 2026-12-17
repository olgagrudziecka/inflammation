origTitle = getTitle();

rename("inflammation");
run("Split Channels");
selectImage("C4-inflammation");
close;

selectImage("C1-inflammation");
run("Gaussian Blur...", "sigma=2");
setOption("ScaleConversions", true);
run("8-bit");
setAutoThreshold("Default dark");
setThreshold(30, 255, "raw");
setOption("BlackBackground", true);
run("Convert to Mask");
close("Threshold");
run("Fill Holes");
run("Watershed");
selectImage("C1-inflammation");
rename("nuclei_" + origTitle);
run("Analyze Particles...", "  circularity=0-1 show=Outlines summarize");
selectImage("nuclei_" + origTitle);
rename("C1-inflammation");


selectImage("C3-inflammation");
run("Gaussian Blur...", "sigma=2");
setOption("ScaleConversions", true);
run("8-bit");
setThreshold(20, 255, "raw");
run("Convert to Mask");
close("Threshold");
run("Fill Holes");
run("Watershed");

imageCalculator("AND create", "C3-inflammation","C1-inflammation");
selectImage("Result of C3-inflammation");
rename("red+_" + origTitle);
run("Fill Holes");
run("Watershed");
run("Analyze Particles...", "size=50.00-Infinity pixel show=Outlines summarize add composite");

selectImage("C2-inflammation");
run("Gaussian Blur...", "sigma=2");
setOption("ScaleConversions", true);
run("8-bit");
setThreshold(24, 255, "raw");
run("Convert to Mask");
close("Threshold");
run("Fill Holes");
run("Watershed");

imageCalculator("AND create", "C2-inflammation","C1-inflammation");
selectImage("Result of C2-inflammation");
rename("green+_" + origTitle);
run("Fill Holes");
run("Watershed");
run("Analyze Particles...", "size=100-300 pixel show=Outlines summarize add composite");