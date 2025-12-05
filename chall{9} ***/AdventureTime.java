public class AdventureTime {
    public interface ShapeShifter {
    void transform();
    }

    public static class Jake implements ShapeShifter {
    @Override
    public void transform() {
        System.out.println("Jake stretches into a large ball!");
        }
    }

    public static class Lich {
    public void utter_curse() {
        System.out.println("FALL...");
        }
    }

    public static class AdventureTimeDemo {
        public static void run_classcast_error() {
            ShapeShifter jake = new Jake(); 
            jake.transform();
            Object lich_generic = new Lich(); //generic object
            lich_generic.utter_curse();
            Jake jake_imposter = (Jake)lich_generic;  //lich is not a shapeshifter so downcast will cause the problem from generic to Jake 
            jake_imposter.transform(); // This line is never reached.
        }
    }
    public static void main(String[] args) {
        AdventureTimeDemo.run_classcast_error();
    }
}
