button buttonTree11, buttonTree12, buttonTree13;
button buttonTree21, buttonTree22, buttonTree23;
button buttonTreeColor, buttonTreeDown, buttonTreeUp;

class treeNode {
  uctNode thisNode=null;
  void setNode(uctNode nd) {
    thisNode = nd;
  }
  void showTreeNode(float x, float y, float wid, int color2) {
    if (thisNode==null) return;
    stroke(0);
    noFill();
    rect(x, y, wid, wid*39/30, 10);
    startBoard tmpBoard=new startBoard(thisNode.bd, thisNode.player);
    float dx = wid/12.0;
    float dy = dx*0.8;
    tmpBoard.display(1, int(x+dx), int(y+dy), int(2*dx), int(2*dy));
    stroke(0);
    fill(0);
    textSize(utils.fontSizeSmall);
    String msg = thisNode.id;
    msg += ("("+int(thisNode.na)+")");
    float y0=y+dy*11.2;
    text(msg, int(x+dx), int(y0));
    y0 += utils.vStepSmall;
    textSize(utils.fontSizeSmall);
    msg="";
    for( int p=1; p<5; p++){
      if (p==thisNode.player)
        msg += ":["+nf(thisNode.getWa(0,p)/thisNode.na, 1, 3)+"]:";
      else 
        msg += ":"+nf(thisNode.getWa(0,p)/thisNode.na, 1, 3)+":";
    }
    text(msg, int(x+dx), int(y0));
    y0 += utils.vStepSmall;
    msg="";
    for( int p=1; p<5; p++){
      if (p==thisNode.player)
        msg += ":["+nf(thisNode.getPa(0,p)/thisNode.na, 2, 2)+"]:";
      else 
        msg += ":"+nf(thisNode.getPa(0,p)/thisNode.na, 2, 2)+":";
    }
    text(msg, int(x+dx), int(y0));
    if (color2>=1 /*&& color2<=4*/){
      textSize(utils.fontSizeSmall);
      y0 += utils.vStepSmall;
      msg = thisNode.id+kifu.playerColCode[color2];
      msg += ("("+int(thisNode.getNa(color2))+")");
      text(msg, int(x+dx), int(y0));
      y0 += utils.vStepSmall;
      msg="";
      for( int p=1; p<5; p++){
        if (p==thisNode.player)
          msg += ":["+nf(thisNode.getWa(color2,p)/thisNode.getNa(color2), 1, 3)+"]:";
        else 
          msg += ":"+nf(thisNode.getWa(color2,p)/thisNode.getNa(color2), 1, 3)+":";
      }
      text(msg, int(x+dx), int(y0));
      y0 += utils.vStepSmall;
      msg="";
      for( int p=1; p<5; p++){
        if (p==thisNode.player)
          msg += ":["+nf(thisNode.getPa(color2,p)/thisNode.getNa(color2), 2, 2)+"]:";
        else 
          msg += ":"+nf(thisNode.getPa(color2,p)/thisNode.getNa(color2), 2, 2)+":";
      }
      text(msg, int(x+dx), int(y0));
      
    }
  }
};

gameTree tree=new gameTree();
class gameTree {
  treeNode treeNode11;
  treeNode treeNode12;// main
  treeNode treeNode13;
  treeNode treeNode21;
  treeNode treeNode22;
  treeNode treeNode23;
  ArrayList<uctNode> originalNL1=null;
  ArrayList<uctNode> NL1=null;
  ArrayList<uctNode> NL2=null;
  ArrayList<uctNode> NL3=null;
  int color1=0, color2=0, color3=0;
  int NL1id=0, NL2id=0, NL3id=0;
  int now1, prev1, next1;
  int now2, prev2, next2;
  gameTree() {
    treeNode11=new treeNode();
    treeNode12=new treeNode();
    treeNode13=new treeNode();
    treeNode21=new treeNode();
    treeNode22=new treeNode();
    treeNode23=new treeNode();
  }
  void initialize() {
    buttonTree11=new button();
    buttonTree12=new button();
    buttonTree13=new button();
    buttonTree21=new button();
    buttonTree22=new button();
    buttonTree23=new button();
    buttonTreeColor=new button();
    buttonTreeDown=new button();
    buttonTreeUp=new button();
    //NL1=uct.rootNode.legalMoves;//ここが唯一の紐づけ
    NL1=mySimulator.rootNode.legalMoves;//ここが唯一の紐づけ
    originalNL1 = NL1;
    
    prize pz=new prize();
    pz.getPrize3FromNodeList(NL1.get(0).player, NL1);
    for (NL1id=0; NL1id<NL1.size(); NL1id++) {
      if (NL1.get(NL1id) == pz.m1) break;
    }
    color2=NL1.get(0).player;//同じことかもしれないが、color2=NL1.get(0NL1id).player;が筋だろう。
    NL2id=-1;//とりあえず初期フラグ
    setAllPanes();
    setButtons();
  }
  void setAllPanes() {
    if (NL1!=null && NL1.size()!=0) {
      int noLM1 = NL1.size();
      prev1 = (NL1id+noLM1-1)%noLM1;
      now1 = NL1id%noLM1;
      next1 = (NL1id+1)%noLM1;
      switch(noLM1){
        case 1:
        treeNode11.setNode(null);
        treeNode12.setNode(NL1.get(now1));
        treeNode13.setNode(null);
        break;
        case 2:
        treeNode11.setNode(null);
        treeNode12.setNode(NL1.get(now1));
        treeNode13.setNode(NL1.get(next1));
        break;
        default:
        treeNode11.setNode(NL1.get(prev1));
        treeNode12.setNode(NL1.get(now1));
        treeNode13.setNode(NL1.get(next1));
        break;
      }
      if (color2==1) NL2 = NL1.get(now1).childR;
      else if (color2==2) NL2 = NL1.get(now1).childG;
      else if (color2==3) NL2 = NL1.get(now1).childW;
      else if (color2==4) NL2 = NL1.get(now1).childB;
      if (NL2!=null && NL2.size()!=0) {
        prize pz=new prize();
        pz.getPrize3FromNodeList(NL2.get(0).player, NL2);
        int noLM2 = NL2.size();
        if (NL2id==-1){
          for (NL2id=0; NL2id<noLM2; NL2id++) {
            if (NL2.get(NL2id) == pz.m1) break;
          }
        } else {
          NL2id = NL2id % noLM2;
        }
        //println("noLM2="+noLM2);
        prev2 = (NL2id+noLM2-1)%noLM2;
        now2 = NL2id%noLM2;
        next2 = (NL2id+1)%noLM2;
        switch(noLM2) {
        case 1:
          treeNode21.setNode(null);
          treeNode22.setNode(NL2.get(now2));
          treeNode23.setNode(null);
          break;
        case 2:
          treeNode21.setNode(null);
          treeNode22.setNode(NL2.get(now2));
          treeNode23.setNode(NL2.get(next2));
          break;
        default:
          treeNode21.setNode(NL2.get(prev2));
          treeNode22.setNode(NL2.get(now2));
          treeNode23.setNode(NL2.get(next2));
        }
      } else {
        treeNode21.setNode(null);
        treeNode22.setNode(null);
        treeNode23.setNode(null);
      }
    }
  }
  void setButtons() {
    buttonTree11.setLTWH(utils.unitSize*0.04, utils.mainU, utils.unitSize*0.3, utils.unitSize*0.39);
    buttonTree12.setLTWH(utils.unitSize*0.35, utils.mainU, utils.unitSize*0.3, utils.unitSize*0.39);
    buttonTree13.setLTWH(utils.unitSize*0.66, utils.mainU, utils.unitSize*0.3, utils.unitSize*0.39);
    buttonTreeUp.setLTWH(utils.unitSize*0.35, utils.mainU+utils.unitSize*0.4, utils.unitSize*0.1, utils.unitSize*0.05);
    buttonTreeColor.setLTWH(utils.unitSize*0.45, utils.mainU+utils.unitSize*0.4, utils.unitSize*0.1, utils.unitSize*0.05);
    buttonTreeDown.setLTWH(utils.unitSize*0.55, utils.mainU+utils.unitSize*0.4, utils.unitSize*0.1, utils.unitSize*0.05);
    buttonTree21.setLTWH(utils.unitSize*0.04, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3, utils.unitSize*0.39);
    buttonTree22.setLTWH(utils.unitSize*0.35, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3, utils.unitSize*0.39);
    buttonTree23.setLTWH(utils.unitSize*0.66, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3, utils.unitSize*0.39);
  }
  void show() {
    background(255);
    textAlign(LEFT, TOP);
    treeNode11.showTreeNode(utils.unitSize*0.04, utils.mainU, utils.unitSize*0.3,0);
    treeNode12.showTreeNode(utils.unitSize*0.35, utils.mainU, utils.unitSize*0.3,color2);
    treeNode13.showTreeNode(utils.unitSize*0.66, utils.mainU, utils.unitSize*0.3,0);
    stroke(0);
    fill(utils.playerColor[color2]);
    rect(utils.unitSize*0.45, utils.mainU+utils.unitSize*0.400, utils.unitSize*0.1, utils.unitSize*0.05);
    stroke(0);
    fill(255);
    rect(utils.unitSize*0.35, utils.mainU+utils.unitSize*0.400, utils.unitSize*0.1, utils.unitSize*0.05);
    rect(utils.unitSize*0.55, utils.mainU+utils.unitSize*0.400, utils.unitSize*0.1, utils.unitSize*0.05);
    fill(0);
    textSize(utils.fontSize);
    textAlign(CENTER, CENTER);
    text("↑", utils.unitSize*0.4, utils.mainU+utils.unitSize*0.425);
    text("↓", utils.unitSize*0.6, utils.mainU+utils.unitSize*0.425);
    textAlign(LEFT, TOP);
    treeNode21.showTreeNode(utils.unitSize*0.04, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3,0);
    treeNode22.showTreeNode(utils.unitSize*0.35, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3,color3);
    treeNode23.showTreeNode(utils.unitSize*0.66, utils.mainU+utils.unitSize*0.46, utils.unitSize*0.3,0);
    textAlign(LEFT, CENTER);
    showReturnButton();
    showScreenCapture();
  }

  void mousePressedTree() {
    if (buttonTree11.mouseOn()) {
      //println("buttonTree11");
      NL1id = prev1;
      setAllPanes();
    } else if (buttonTree13.mouseOn()) {
      //println("buttonTree13");
      NL1id = next1;
      setAllPanes();
    } else if (buttonTree21.mouseOn()) {
      NL2id = prev2;
      setAllPanes();
    } else if (buttonTree23.mouseOn()) {
      NL2id = next2;
      setAllPanes();
    } else if (buttonTreeColor.mouseOn()) {
      color2++;
      if (color2==5) color2=1;
      NL2id=-1;
      setAllPanes();
    } else if (buttonTree22.mouseOn()) {
      color3++;
      if (color3==5) color3=1;
      setAllPanes();
    } else if(buttonTreeUp.mouseOn()){
      NL1 = NL2;
      NL1id = NL2id;
      NL2id=-1;
      setAllPanes();
    } else if(buttonTreeDown.mouseOn()){
      if (NL1.get(NL1id).depth>=2){
        NL2 = NL1;
        NL2id = NL1id;
        color2 = NL2.get(NL2id).player;
        uctNode parent = NL2.get(NL2id).parent;
        if (parent.depth==1){
          NL1 = originalNL1;
        } else {
          color1 = parent.player;
          assert parent.parent!=null;
          if (color1==1) NL1 = parent.parent.childR;
          else if (color1==2) NL1 = parent.parent.childG;
          else if (color1==3) NL1 = parent.parent.childW;
          else if (color1==4) NL1 = parent.parent.childB;
        }
        int nl1Size = NL1.size();
        for (NL1id=0; NL1id<nl1Size; NL1id++){
          if (NL1.get(NL1id)==parent){
            break;
          }
        }
      }
      setAllPanes();
    } else if (buttonReturnToMenu.mouseOn()) {
      displayManager = dP.onContents;
      managerPhase=mP.GameStart;
      return;
    } else if (buttonSaveScreenShot.mouseOn()){
      frameRate(1);
      selectOutput("スクリーンショットを保存", "saveScreenShotSelected");
    }
  }
};
