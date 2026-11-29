import processing.video.*;

Capture cam;
color targetColor = color(0,0,0,0); //alpha set to 0
//color keyboardColor = color(0,255,0);

PImage sun;
PImage cloud;

//create empty arraylist of blop points
ArrayList<Blob> blobs = new ArrayList<Blob>();
//distane between pixels to be considered part of a blob
int blobPointDistance = 50;

void setup() {
  size(640, 480);
  
  sun = loadImage("sun.png");
  cloud = loadImage("cloud.png");
  
  String[] cameras = Capture.list();
  printArray(Capture.list());

  
  if (cameras.length == 0) {
    println("There are no cameras available for capture.");
    exit();
  } else {
    println("Available cameras:");
    for (int i = 0; i < cameras.length; i++) {
      println(cameras[i]);
    }
    
    // The camera can be initialized directly using an 
    // element from the array returned by list():
    cam = new Capture(this, cameras[0]);
    cam.start();     
  }      
}

void draw() {
  if (cam.available() == true) {
    cam.read();
  }

  pushMatrix();
  scale(-1,1);
  translate(-width,0);

  noStroke();

  int stepSize = 5;
  //int numTargets = 0;
  int threshold = 30;
  //int xSum = 0;
  //int ySum = 0;

  if(alpha(targetColor) == 0){
    image(cam, 0, 0, width, height);
  } else {
    background(0);
  }

  blobs.clear();

  float redTarg = red(targetColor);
  float greenTarg = green(targetColor);
  float blueTarg = blue(targetColor);

  for(int y=0; y<cam.height; y+=stepSize){
    for(int x=0; x<cam.width; x+=stepSize){
      color pixel = cam.pixels[(y*cam.width)+x];
      
      float redV = red(pixel);
      float greenV = green(pixel);
      float blueV = blue(pixel);

      float cx = map(x, 0, cam.width, 0, width);
      float cy = map(y, 0, cam.height, 0, height);
      float cr = width/cam.width * stepSize;

      if(mousePressed && alpha(targetColor) == 0) {
        float mx = map(mouseX, 0, width, width, 0);
        float mouseDist = dist(mx, mouseY, cx, cy);

        if(mouseDist < cr){
          targetColor = color(redV, greenV, blueV);
        }
      } else if(alpha(targetColor) != 0) {
        float colorDist = dist(redV, greenV, blueV,
                               redTarg, greenTarg, blueTarg);

        if(colorDist < threshold){
          if(blobs.size() == 0){
            blobs.add(new Blob(cx, cy));
          } else {
            boolean newBlob = true;

            for(Blob blob:blobs){
              PVector center = blob.getCenter();
              float blobDist = dist(center.x, center.y, cx, cy);

              if(blobDist <= blobPointDistance){
                newBlob = false;
                blob.add(cx, cy);
                break;
              }
            }

            if(newBlob){
              blobs.add(new Blob(cx, cy));
            }
          }

          //xSum += cx;
          //ySum += cy;
          //numTargets++;
        }
      }
    }
  }

  //if(numTargets > 10){
  //  fill(keyboardColor);
  //  circle(xSum/numTargets, ySum/numTargets,
  //         width/cam.width * stepSize);
  //}

  //for(Blob blob:blobs){
  //  fill(255);
  //  blob.display();
  //  fill(0,255,0);
  //  circle(blob.getCenter().x, blob.getCenter().y, 24);
  //}

for(Blob blob:blobs){
  PVector center = blob.getCenter();

  if(center.x < width/2){
    image(cloud, center.x - 50, center.y - 50, 100, 100);
  } else {
    image(sun, center.x - 50, center.y - 50, 100, 100);
  }
}

  popMatrix();
}

void keyPressed(){
  //if(key == 'r'){
  //  keyboardColor = color(255,0,0);
  //} else if(key == 'g'){
  //  keyboardColor = color(0,255,0);
  //} else if(key == 'b'){
  //  keyboardColor = color(0,0,255);
  //} else if(key == 'c' || key == 'R'){
  //  targetColor = color(0,0,0,0);
  //}
  
  if(key == 'c' || key == 'C'){
    targetColor = color(0,0,0,0); //alpha set to 0
  }
}
