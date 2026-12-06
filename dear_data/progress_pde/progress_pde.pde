// Dear Data 100: my gym log. One Lift object per row of data.csv.
ArrayList<Lift> lifts = new ArrayList<Lift>();

void setup() {
  size(900, 400);
  noStroke();
  Table table = loadTable("data.csv", "header");
  for (TableRow row : table.rows()) {
    lifts.add(new Lift(row.getString("muscle"),
                       row.getString("exercise"),
                       row.getFloat("weight_kg")));
  }
  println(lifts.size() + " lifts loaded");
}

void draw() {
  background(255);
  float gap = (width - 60) / float(max(lifts.size() - 1, 1));
  for (int i = 0; i < lifts.size(); i++) {
    lifts.get(i).display(30 + i * gap, height / 2);
  }
}

class Lift {
  String muscle;
  String exercise;
  float weight;

  Lift(String m, String e, float w) {   // constructor: sets up one Lift
    muscle = m;
    exercise = e;
    weight = w;
  }

  float diameter() {                    // method that returns a value
    return weight * 0.4;
  }

  void display(float x, float y) {
    fill(colourFor(muscle));
    ellipse(x, y, diameter(), diameter());
  }
}

color colourFor(String m) {
  if (m.equals("chest")) return color(220, 60, 60);
  if (m.equals("shoulders")) return color(240, 150, 40);
  if (m.equals("triceps")) return color(230, 200, 50);
  if (m.equals("biceps")) return color(70, 160, 90);
  if (m.equals("back")) return color(60, 120, 200);
  return color(140, 90, 180);
}
