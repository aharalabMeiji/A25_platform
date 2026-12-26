enum brainType{
  Human, Random, UCBold, UCB1, UCB2, UCTE10D4, UCBUCT, 
  UCTD4P1, UCTE10D4P2, UCTD4P1Para, UCTD4P2Para, UCTD4P1Hybrid, 
  ExpMaxn, ExpPara,
  Heuristic1, Heuristic2
}

class player {
  int playerColor;// 1~4
  String name;
  brainType myBrain;// 
  boolean turn;
  board myBoard;
  float score;
  int yellow=-1;
  int noPass=0;
  int uctOption=1;// 1: maxN, 2:paranoid, 3: bestreply search, 4: maxN+paranoid
  simulators playerSimulator;
  player(int _p, String _n, brainType _b) {
    playerColor = _p;
    name = _n;
    myBrain = _b;
    turn = false;
    myBoard= new board();
    playerSimulator = null;
    if (_b==brainType.UCB1){
      playerSimulator = new UCB1Simulator();
    }
  }
  void displayGame(){
    int dx = utils.subL+int(utils.mainW+utils.hSpace)*(playerColor-1);
    int dy = utils.subU;
    if (turn)
      strokeWeight(10);
    else
      strokeWeight(2);
    fill(utils.playerColor[playerColor]);
    rect(dx, dy, utils.mainW, utils.mainH);
    strokeWeight(1);
    fill(0);
    textSize(utils.fontSize*0.6);      
    textAlign(CENTER, CENTER);
    text(name, dx+utils.mainW/2, dy+utils.mainH/4);
    int count=0;
    for (int i=0; i<25; i++){
      if (utils.gameMainBoard.s[i].col==playerColor){
        count ++;
      }
    }
    text(count, dx+utils.mainW/2,dy+utils.mainH/2);
    text(score, dx+utils.mainW/2,dy+utils.mainH*3/4);
  }
  boolean mouseOn(int mode){
    if (mode==0){
      int dx = utils.subL+int(utils.mainW+utils.hSpace)*(playerColor-1);
      int dy = utils.subU;
      if (dx<mouseX && mouseX<dx+utils.mainW){
        if(dy<mouseY && mouseY<dy+utils.mainH){
          return true;
        }
      }
    }
    return false;
  }
  int callBrain(){
    if (myBrain==brainType.Random){
      myBoard.buildVP(playerColor);
      if (myBoard.attackChanceP()){
        yellow=-1;//黄色にするパネルをこの変数に入れておけば、あとでそのように処理をする。
        return chooseOne(myBoard.vp);
      } else {
        return chooseOne(myBoard.vp);
      }
    } 
    else if (myBrain==brainType.Heuristic1){
      return Heuristic1Brain(this);
    } 
    else if (myBrain==brainType.Heuristic2){
      return Heuristic2Brain(this);
    } 
    else if (myBrain==brainType.UCB1){
      return playerSimulator.brain(this);
      //return ucbFastBrain(this, ucb1);
    //} else if (myBrain==brainType.UCB2){
    //  return ucbFastBrain(this, ucb2);
    } else if (myBrain==brainType.UCTE10D4){
      uct.expandThreshold=10;
      uct.minimumPlayout = 5;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=10;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=999;
      uct.uctOption=1;// maxn
      return uct.mctsBrain(this);//250618 現在の一つの解
    } else if (myBrain==brainType.UCTD4P1){
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=1;
      uct.uctOption=1;// maxn
      return uct.mctsBrain(this);//260114 枝切りの提案１
    } else if (myBrain==brainType.UCTE10D4P2){
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=2;
      uct.uctOption=1;// maxn
      return uct.mctsBrain(this);//260114 枝切りの提案2
    } else if (myBrain==brainType.UCTD4P1Para){
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=1;
      uct.uctOption=2; //paranoid
      return uct.mctsBrain(this);//260718 Pruning1-paranoid-UCT
    } else if (myBrain==brainType.UCTD4P1Hybrid){
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=1;
      uct.uctOption=3; //hybrid
      return uct.mctsBrain(this);//260718 Pruning1-hybrid-UCT
    } else if (myBrain==brainType.ExpMaxn){// 実験用
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=1;
      uct.uctOption=1; //max^n
      return uct.mctsBrain(this);//260718 Pruning1-paranoid-UCT
    } else if (myBrain==brainType.ExpPara){// 実験用
      uct.expandThreshold=100;
      uct.minimumPlayout = 10;
      uct.terminateThreshold = uct.expandThreshold*1000000;
      uct.depthMax=4;
      uct.cancelCountMax=1000000;
      uct.chanceNodeOn=1;
      uct.pruningThreshold=1;
      uct.uctOption=2; //paranoid
      return uct.mctsBrain(this);//260718 Pruning1-paranoid-UCT
    }
    //else if (myBrain==brainType.UCBUCT){
    //  return uctMctsABrain(this, 1000, 1000000, 4);
    //}
    return -1; // error or gameEnd
  }
  int callAttackChance(){// すでにある色を黄色へ変更するアルゴリズム
    if (yellow!=-1) return yellow;// 黄色にするパネルをすでに決定済みであれば、それを回答する。
    int[] ac = new int[25];
    for (int i=0; i<25; i++){
      if (1<=myBoard.s[i].col && myBoard.s[i].col<=4){
        ac[i]=1;
      }
      else {
        ac[i]=0;
      }
    }
    return chooseOne(ac);
  }
  int chooseOne(int[] candidates){// candidates must be a sequence of length 25
    // each elements of candidate must be a non-negative integer
    int sum = 0;
    for (int i=0; i<25; i++){
      sum += candidates[i];
    }
    if (sum==0){
      return -1;
    }
    int roulette = int(random(sum))+1;
    for (int i=0; i<25; i++){
      roulette -= candidates[i];
      if (roulette <=0){
        return i;
      }
    }
    return -1;// error    
  }
};
