import processing.core.PApplet;
import java.util.Random;

public class Colors extends PApplet {
    
    Palette palette;
    int width = 600;
    int height = 400;
    int numBase = (int) random(1, 5);
    int numSecondary = (int) random(2, 4);
    int totalColors = (numBase * numSecondary) + numBase;
    
    public static void main(String[] args) {
        PApplet.main("Colors");
    }

    void settings(){
        // canvas size
        size(width, height);
    }

    void setup() {
        
        float sectionWidth = width / (float) totalColors;
        
        // For debug
        // println("Base: ", numBase);
        // println("Sec: ", numSecondary);

        palette = new Palette(this, numBase, numSecondary);
        colorMode(HSB, 360);
        
        // Generate new colors
        palette.genColors();

        //palette.sortByHueAndBrightness();
        //palette.sortByHue();
        //palette.sortByBrightness();
        palette.sortBySaturation();
        
        // Switch to RGB
        colorMode(RGB, 255);
        
        //Draw colors to canvas
        for (int i = 0; i < palette.size(); i++){
          fill(palette.getColor(i));
          noStroke();
          rect(i*sectionWidth, 0, width, height);
        }

        save("Colors/colors_out/output.png");
    }

    void draw() {
    // empty — we just draw once
    }
}