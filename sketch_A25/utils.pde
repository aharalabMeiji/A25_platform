// globals //
globals utils;
class globals {
  board gameMainBoard;// use in games
  board gameSubBoard;// use in board.buildVP
  board experimentMainBoard;// use in experiment
  //playerColor
  color[] playerColor =  {
    color(128, 128, 128),
    color(255, 0, 0),
    color(0, 255, 0),
    color(255, 255, 255),
    color(0, 80, 255),
    color(255, 255, 0) };

  color[] playerShade = {
    color(128, 128, 128, 128),
    color(255, 0, 0, 128),
    color(0, 255, 0, 128),
    color(255, 255, 255, 128),
    color(0, 80, 255, 128),
    color(255, 255, 0, 144) };
  //unitSize
  float unitSize;
  int mainL, mainU, mainW, mainH, subL, subU;
  float fontSize, fontSizeSmall, fontSizeTiny, hOffset, hSpace, vStep, vStepSmall, vStepTiny;
  String headerText="";
  String filePath; // 選択されたファイルのフルパスを保存する変数
  String filename = "default.txt";//選択されたファイルのファイル名部分
  String filenamePath=sketchPath()+"\\"+"data"+"\\"+"default.txt";// 選択されたファイルのフルパス

  void setups() {
    utils.filename = "default.txt";
    utils.filenamePath = sketchPath()+"\\"+"data"+"\\"+"default.txt";

    utils.unitSize = width;
    utils.mainL = int(utils.unitSize/12);
    utils.mainU = int(utils.unitSize/16);
    utils.mainW = utils.mainL*2;
    utils.mainH = utils.mainU*2;
    utils.subL = utils.mainL;
    utils.subU = int(utils.mainU*1.5)+utils.mainH*5;
    utils.fontSize=utils.unitSize/35;
    utils.fontSizeSmall=utils.fontSize*0.66;
    utils.fontSizeTiny=utils.fontSize*0.5;
    utils.hOffset=utils.fontSize;
    utils.hSpace=10;
    utils.vStep=utils.fontSize*1.5;
    utils.vStepSmall=utils.vStep*0.5;
    utils.vStepTiny=utils.vStep*0.375;

    utils.gameMainBoard = new board();
    utils.gameSubBoard = new board();
  }
  void guruguru(int i) {
    switch(i) {
    case 0:
      fill(#1E90FF);
      ellipse(utils.mainL+utils.fontSize*27.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#80c0ff);
      ellipse(utils.mainL+utils.fontSize*28, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#dcecfc);
      ellipse(utils.mainL+utils.fontSize*28.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      break;
    case 1:
      fill(#1E90FF);
      ellipse(utils.mainL+utils.fontSize*28, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#80c0ff);
      ellipse(utils.mainL+utils.fontSize*28.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#dcecfc);
      ellipse(utils.mainL+utils.fontSize*27.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      break;
    case 2:
      fill(#1E90FF);
      ellipse(utils.mainL+utils.fontSize*28.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#80c0ff);
      ellipse(utils.mainL+utils.fontSize*27.5, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      fill(#dcecfc);
      ellipse(utils.mainL+utils.fontSize*28, utils.mainU-utils.fontSize, utils.fontSize*0.4, utils.fontSize*0.4);
      break;
    default:
      fill(#4CAF50);
      text("✓", utils.mainL+utils.fontSize*28, utils.mainU-utils.fontSize);//
      break;
    }
  }
};


//
gameOptions gameOptions = new gameOptions();
class gameOptions {
  int gameMode = 0; // 0 game, 1 simulation
  int gamePlayer1 = 0; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer2 = 0; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer3 = 0; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer4 = 0; // 0 random, 1 MC, 2 UCB1,...
  int playerOrder = 0;// 0 Random, 1:Manual, 2:Conditional random, 3:in turn
  int conditionalOrderRrate = 1 ;//Conditional random,
  int conditionalOrderGrate = 1 ;
  int conditionalOrderWrate = 1 ;
  int conditionalOrderBrate = 1 ;
  int playoutPolicy = 1;// 1:Random, 2:corner, 3:cross-corner
  int numGames = 1; // in game mode,  1:once, 100:100 times, 10000:10000 times
  int playoutCountOption = 2;
  int simStrategy = 1;
  int expandThreshold = 10;// in each node, the threshold to expand game tree
  int depthMax = 4;// -> copy to uct.depthMax
  int stopIteration =10;// in UCT mode, stop loop at termination or not
  int Absence0R = 0; // 'Otachi' of R player this turn
  int Absence0G = 0; // 'Otachi' of G player this turn
  int Absence0W = 0; // 'Otachi' of W player this turn
  int Absence0B = 0; // 'Otachi' of B player this turn
  int Absence1R = 0; // 'Otachi' of R player next turn
  int Absence1G = 0; // 'Otachi' of G player next turn
  int Absence1W = 0; // 'Otachi' of W player next turn
  int Absence1B = 0; // 'Otachi' of B player next turn
  int uctOption = 1;//1: maxn, 2:paranoid , 3:maxn + paranoid
  int pruning = 999;/// threshold for pruning
  int START=1;
  int StartBoardId=0;
  void init() {
    gameMode = 0; // 0 game, 1 simulation
    gamePlayer1 = 0; // 0 random, 1 MC, 2 UCB1,...
    gamePlayer2 = 0; // 0 random, 1 MC, 2 UCB1,...
    gamePlayer3 = 0; // 0 random, 1 MC, 2 UCB1,...
    gamePlayer4 = 0; // 0 random, 1 MC, 2 UCB1,...
    playerOrder = 0;// 0 Random, 1:Manual, 2:Conditional random, 3:in turn
    conditionalOrderRrate = 1 ;//Conditional random,
    conditionalOrderGrate  = 1 ;
    conditionalOrderWrate  = 1 ;
    conditionalOrderBrate  = 1 ;
    playoutPolicy = 1;// 1:Random, 2:corner, 3:cross-corner
    numGames = 1; // in game mode,  1:once, 100:100 times, 10000:10000 times
    simStrategy = 1;// 1:MC, 2:UCB1, 3:UCT
    playoutCountOption = 2;
    expandThreshold = 10;// in each node, the threshold to expand game tree
    depthMax = 4;// -> copy to uct.depthMax
    stopIteration = 10;// in UCT mode, stop loop at termination or not
    Absence0R = 0; // 'Otachi' of R player this turn
    Absence0G = 0; // 'Otachi' of G player this turn
    Absence0W = 0; // 'Otachi' of W player this turn
    Absence0B = 0; // 'Otachi' of B player this turn
    Absence1R = 0; // 'Otachi' of R player next turn
    Absence1G = 0; // 'Otachi' of G player next turn
    Absence1W = 0; // 'Otachi' of W player next turn
    Absence1B = 0; // 'Otachi' of B player next turn
    uctOption = 1;//1: maxn, 2:paranoid , 3:maxn + paranoid
    pruning = 999;/// threshold for pruning
    START=1;
  }
}

buttonId buttonId = new buttonId();
class buttonId {
  int gameMode = 10;
  int gamePlayer1 = 11; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer2 = 12; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer3 = 13; // 0 random, 1 MC, 2 UCB1,...
  int gamePlayer4 = 14; // 0 random, 1 MC, 2 UCB1,...
  int playerOrder = 15;// 0 Random, 1:Manual, 2:Conditional random, 3:in turn
  int conditionalOrderRrate = 16 ;//Conditional random,
  int conditionalOrderGrate = 17 ;
  int conditionalOrderWrate = 18 ;
  int conditionalOrderBrate = 19 ;
  int playoutPolicy = 20;// 1:Random, 2:corner, 3:cross-corner
  int numGames = 21; // in game mode,  1:once, 100:100 times, 10000:10000 times
  int playoutCountOption = 22;
  int simStrategy = 23;
  int expandThreshold = 24;// in each node, the threshold to expand game tree
  int depthMax = 25;// -> copy to uct.depthMax
  int stopIteration = 26;// in UCT mode, stop loop at termination or not
  int Absence0R = 26; // 'Otachi' of R player this turn
  int Absence0G = 27; // 'Otachi' of G player this turn
  int Absence0W = 28; // 'Otachi' of W player this turn
  int Absence0B = 29; // 'Otachi' of B player this turn
  int Absence1R = 30; // 'Otachi' of R player next turn
  int Absence1G = 31; // 'Otachi' of G player next turn
  int Absence1W = 32; // 'Otachi' of W player next turn
  int Absence1B = 33; // 'Otachi' of B player next turn
  int uctOption = 35;//1: maxn, 2:paranoid , 3:maxn + paranoid
  int pruning = 36;/// threshold for pruning

  int NewList = 49;
  int OpenFile = 50;
  int SaveFile = 51;
  int DeleteFromList = 52;
  int KifuFolder = 53;
  int START = 54;
  int Experiment = 55;
};

int winPointRule = 1;// 0: 単独勝利のみ勝ち、 1:トップ者で按分、2:トップであれば勝ち



// games
games game = new games();
class games {
  int nextPlayer;//1~4 // これは整理したい
  player[] participants; // これは整理したい。
  int previousPlayer=0;
  boolean editMode=false;
  ArrayList<board> editBoard=null;
  int times10=10;
  int times100=100;
  int times1000=1000;
  playerOrder gameOrder;
  int conditionalOrderRrate=1, conditionalOrderGrate =1, conditionalOrderWrate =1, conditionalOrderBrate =1;//
}

// simulators
simulators mySimulator = null;
simulators simulator=new simulators();
class simulators {
  int simStrategy = 1;// 1:MC, 2:UCB1, 3:UCT
  player[] Participants;//これは残す
  board mainBoard;
  board subBoard;
  uctNode rootNode=null;
  int rootPlayer=1;//1~4
  int nextPlayer=1;//1~4
  playerOrder simulatorOrder;
  int conditionalOrderRrate=1, conditionalOrderGrate =1, conditionalOrderWrate =1, conditionalOrderBrate =1;//
  boolean winrateConvergents, panelsConvergent;// 収束するかどうかの判定結果
  float prevWinrate1=0, prevWinrate2=0, prevPanels1=0, prevPanels2=0;// 10 //
  int underCalculation=0;
  int playoutCountOption=0;
  prize prize=null;
  void GameStart() {//preparation
  }
  void initialPlayouts(ArrayList<uctNode> nodes, int countMax) {
  }
  void setStartBoardAttackChance() {// start
  }
  void setStartBoardRegular() {// start
  }
  void runMCAttackChance() {// loop
  }
  void runMCRegular() {// loop
  }
  void gameEnd() {// terminate
  }
  void mainBoardMouseOn() {//
  }
  int brain(player pl) {
    return -1;
  }
  void clearMainBoardSvs() {
    for (int j=0; j<=25; j++) {
      mainBoard.sv[j]=0;
      mainBoard.sv2[j]=0;
    }
  }
  void initMainBoardSs(int[] bd) {
    for (int i=0; i<25; i++) {
      mainBoard.s[i].col = bd[i];
      mainBoard.s[i].marked = 0;
    }
  }
  void initMainBoardFromBoard(board bd) {
    for (int i=0; i<25; i++) {
      mainBoard.s[i].col = bd.s[i].col;
      mainBoard.s[i].marked = 0;
    }
  }
  void initParticipantsRandom() {
    Participants = new player[5];
    for (int p=1; p<5; p++) {
      if (gameOptions.playoutPolicy==2)
        Participants[p] = new player(p, "random", brainType.Heuristic1);//
      else if (gameOptions.playoutPolicy==3)
        Participants[p] = new player(p, "random", brainType.Heuristic2);//
      else
      Participants[p] = new player(p, "random", brainType.Random);
    }
  }
  void displayBestStats(prize prize, float yy) {
    textAlign(LEFT, CENTER);
    textSize(utils.fontSize);
    //fill(255, 0, 0);
    //text("BEST 3", utils.subL, utils.subU+utils.fontSize*1.5);
    fill(0);
    for (int pr=1; pr<=3; pr++) {
      int move = prize.getMove(pr).move;
      float winrate = prize.getWinrate(pr);
      float panels = prize.getPanels(pr);
      String msg = "("+(move%25+1)+"-"+(int(move/25)+1)+") "+nf(winrate, 1, 3)+" : "+ nf(panels, 2, 3);
      text(msg, utils.subL, yy+utils.fontSize*1.5*(pr-1) );
    }
  }
}

//int simulator.nextPlayer=1;//1~4
int[] attackChanceVP;// そもそも、アタックチャンスのためのVPはここにあるべきではない。というか、これから廃止の方向にする。
int attackChanceCursor=0;//これは表示のために必要。
int startTime;//時間計測のため
button buttonPrevSV=new button(), buttonNextSV=new button();// これはボタン変数たちに合流すべき。
//boolean winrateConvergents, panelsConvergent;
//float prevWinrate1=0, prevWinrate2=0, prevPanels1=0, prevPanels2=0;
float best1Wr=0, best2Wr=0, best1Pr=0, best2Pr=0;

// 棋譜
kifu kifu=new kifu();
class kifu {
  boolean kifuValid=true;
  String string="";
  String[] playerColCode={" ", "R", "G", "W", "B", "Y"};
  String kifuFullPath="";
  String csvPath="";
  String mmddhhmm="";
};

// UCB
ucbClass ucb1 = new ucbClass();
ucbClass ucb2 = new ucbClass();
class ucbClass {
  board subBoard;
  board subsubBoard;
  uctNode rootNode=null;
  ArrayList<uctNode> fullNodes=null;
  ucbClass() {
    subBoard=new board();
    subsubBoard=new board();
  }
}
