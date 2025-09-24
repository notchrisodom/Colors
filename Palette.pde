import processing.core.PApplet;
import java.util.ArrayList;
import java.util.Iterator;

class Palette {
    private PApplet p;   // reference to the PApplet
    private ArrayList<Integer> colors;
    private boolean isMonochrome;
    private int numBaseColors;
    private int numSecondary;
    
    public Palette(PApplet parent, ArrayList<Integer> initColor, int base, int numSec) {
        this.p = parent;
        this.numBaseColors = base;
        this.colors = initColor;
        this.numSecondary = numSec;
        this.isMonochrome = (this.numBaseColors == 1);
    }

    public Palette(PApplet parent, int base, int numSec){
        this.p = parent;
        this.numBaseColors = base;
        this.colors = new ArrayList<Integer>();
        this.numSecondary = numSec;
        this.isMonochrome = (this.numBaseColors == 1);
    }

    public int size(){
        return colors.size();
    }

    public void addColor(int c){
        colors.add(c);
    }

    public int getRandomColor(){
        int index = (int) p.random(colors.size());
        return colors.get(index);
    }

    public int getColor(int index){
        return colors.get(index);
    }

    public void genColors(){
        int base;
        float h, s, b, newS, newB;

        // Add random initial color
        p.colorMode(PApplet.HSB, 360, 100, 100);
        this.addColor(p.color(p.random(0, 360), p.random(0, 100), p.random(0, 100)));
        base = this.getColor(0);

        // Extract HSB
        h = p.hue(base);
        s = p.saturation(base);
        b = p.brightness(base);
        
        if (this.isMonochrome){

            // Monochrome
            // Do not change hue, only saturation and brightness
            for (int i = 0; i < this.numSecondary; i++) {
                newS = PApplet.constrain(s + p.random(-50, 50), 0, 100);
                newB = PApplet.constrain(b + p.random(-50, 50), 0, 100);
                this.addColor(p.color(h, newS, newB));
            }
        } else {
            //Complementary
            // If two colors, choose color 180 degrees from base color
            if (this.numBaseColors == 2){
                this.addColor(p.color((h + 180) % 360, p.random(0, 100), p.random(0, 100)));
            }
            // Triadic
            // If three colors, choose colors in 120 degree intervals from base color
            else if (this.numBaseColors == 3) {
                this.addColor(p.color((h + 120) % 360, p.random(0, 100), p.random(0, 100)));
                this.addColor(p.color((h + 240) % 360, p.random(0, 100), p.random(0, 100)));
                PApplet.println(h);
                PApplet.println((h + 120) % 360);
                PApplet.println((h + 240) % 360);
            }
            // Tetradic
            // If four colors, choose colors in 90 degree intervals from base color
            else {
                this.addColor(p.color((h + 90) % 360, p.random(0, 100), p.random(0, 100)));
                this.addColor(p.color((h + 180) % 360, p.random(0, 100), p.random(0, 100)));
                this.addColor(p.color((h + 270) % 360, p.random(0, 100), p.random(0, 100)));
                PApplet.println(h);
                PApplet.println((h + 90) % 360);
                PApplet.println((h + 180) % 360);
                PApplet.println((h + 270) % 360);
            }
            
            // Add secondary colors for each base color
            ArrayList<Integer> colorsTemp = new ArrayList<>(colors);
            Iterator<Integer> colorsIter = colorsTemp.iterator();
            while(colorsIter.hasNext()){
                int c = colorsIter.next();
                h = p.hue(c);
                s = p.saturation(c);
                b = p.brightness(c);

                for (int i = 0; i < this.numSecondary; i++){
                    newS = PApplet.constrain(s + p.random(-50, 50), 0, 100);
                    newB = PApplet.constrain(b + p.random(-50, 50), 0, 100);
                    this.addColor(p.color(h, newS, newB));
                }
            }
        }

    }

    // Sort primarily by hue, secondarily by brightness
    public void sortByHueAndBrightness() {
        colors.sort((c1, c2) -> {
            float h1 = p.hue(c1), b1 = p.brightness(c1);
            float h2 = p.hue(c2), b2 = p.brightness(c2);

            int cmp = Float.compare(h1, h2);
            if (cmp == 0) {
                cmp = Float.compare(b1, b2);
            }
            return cmp;
        });
    }
    
    // Sort colors from darkest to brightest
    public void sortByBrightness() {
        colors.sort((c1, c2) -> Float.compare(p.brightness(c1), p.brightness(c2)));
    }

    // Sort colors by hue (rainbow-like order)
    public void sortByHue() {
        
        colors.sort((c1, c2) -> Float.compare(p.hue(c1), p.hue(c2)));
    }

    public void sortBySaturation() {
        colors.sort((c1, c2) -> Float.compare(p.saturation(c1), p.saturation(c2)));
    }   
}
