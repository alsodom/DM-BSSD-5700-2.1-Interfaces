class Blob {
  ArrayList<PVector> points;
  float minX;
  float minY;
  float maxX;
  float maxY;

  Blob(float x, float y){
    maxX = x;
    minX = x;
    maxY = y;
    minY = y;
    points = new ArrayList<PVector>();
    points.add(new PVector(x,y));
  }

  void add(float x, float y){
    maxX = max(maxX, x);
    minX = min(minX, x);
    maxY = max(maxY, y);
    minY = min(minY, y);
    points.add(new PVector(x,y));
  }

  void display(){
    float w = maxX - minX;
    float h = maxY - minY;
    rectMode(CORNER);
    rect(minX, minY, w, h);
  }

  PVector getCenter(){
    float w = maxX - minX;
    float h = maxY - minY;
    return new PVector(minX + w/2, minY + h/2);
  }

  //PVector averagePos(){
  //  float xSum = 0;
  //  float ySum = 0;
  //  for(PVector pt:points){
  //    xSum += pt.x;
  //    ySum += pt.y;
  //  }
  //  return new PVector(xSum/points.size(), ySum/points.size());
  //}
}
