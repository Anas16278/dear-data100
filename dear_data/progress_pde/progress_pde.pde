// Dear Data 100: my gym log. One Lift object per row of data.csv.
// x = date, y = exercise, size = weight, colour = muscle, opacity = sets
ArrayList<Lift> lifts = new ArrayList<Lift>();
ArrayList<String> dates = new ArrayList<String>();
ArrayList<String> exercises = new ArrayList<String>();
float maxWeight = 1;

void setup() {
  size(1000, 600);
  noStroke();
  textSize(11);
  Table table = loadTable("data.csv", "header");
  for (TableRow row : table.rows()) {
    String d = row.getString("date");
    String e = row.getString("exercise");
    float w = row.getFloat("weight_kg");
    lifts.add(new Lift(d, row.getString("muscle"), e, row.getInt("sets"), w));
    if (!dates.contains(d)) dates.add(d);
    if (!exercises.contains(e)) exercises.add(e);
    maxWeight = max(maxWeight, w);
  }
  println(lifts.size() + " lifts loaded");
}

void draw() {
  background(255);
  float left = 170;
  float top = 60;
  float colGap = (width - left - 40) / float(max(dates.size() - 1, 1));
  float rowGap = (height - top - 70) / float(max(exercises.size() - 1, 1));

  fill(0);
  textAlign(RIGHT, CENTER);
  for (int r = 0; r < exercises.size(); r++) {
    text(exercises.get(r), left - 15, top + r * rowGap);
  }
  textAlign(CENTER, CENTER);
  text(dates.get(0), left, 30);
  text(dates.get(dates.size() - 1), left + (dates.size() - 1) * colGap, 30);

  Lift hovered = null;
  for (Lift l : lifts) {
    l.display(left + dates.indexOf(l.date) * colGap,
              top + exercises.indexOf(l.exercise) * rowGap);
    if (l.isOver()) hovered = l;
  }
  if (hovered != null) {
    fill(0);
    textAlign(LEFT, CENTER);
    text(hovered.exercise + ", " + hovered.date + ", " + hovered.weight
         + " kg, " + hovered.sets + " sets", 20, height - 25);
  }
}

class Lift {
  String date, muscle, exercise;
  int sets;
  float weight;
  float x, y;

  Lift(String d, String m, String e, int s, float w) {
    date = d;
    muscle = m;
    exercise = e;
    sets = s;
    weight = w;
  }

  float diameter() {
    return map(weight, 0, maxWeight, 6, 36);
  }

  void display(float px, float py) {
    x = px;
    y = py;
    fill(colourFor(muscle), 90 + sets * 55);
    ellipse(x, y, diameter(), diameter());
  }

  boolean isOver() {
    return dist(mouseX, mouseY, x, y) < diameter() / 2;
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
