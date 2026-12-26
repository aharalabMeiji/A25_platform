class UCT1Simulator extends simulators {
  //int simStrategy = 3;//3 : uct
  //player[] Participants;//これは残す
  //board mainBoard;
  //board subBoard;
  //uctNode rootNode=null;
  //int rootPlayer=1;//1~4
  //int nextPlayer=1;//1~4
  //playerOrder simulatorOrder;
  //int conditionalOrderRrate=1, conditionalOrderGrate =1, conditionalOrderWrate =1, conditionalOrderBrate =1;//
  //boolean winrateConvergents, panelsConvergent;// 収束するかどうかの判定結果
  //float prevWinrate1=0, prevWinrate2=0, prevPanels1=0, prevPanels2=0;// 10 //
  //int underCalculation=0;//右上のアニメーション
  //int playoutCountOption=0;
  ArrayList<uctNode> bestMoves=null;//高速化のための足切り。legalMovesのサブセット
  int tick=0;
  int expandThreshold;
  int pruningThreshold;
  int depthMax;
  int cancelCountMax;
  int uctOption;
  @Override
    void GameStart() {//preparation
    simStrategy = 2;//2 : ucb1
    startTime=millis();
    winrateConvergents=panelsConvergent=false;//UCTではたぶん使わない。
    initParticipantsRandom();//対戦相手の初期化
    //盤の初期化
    mainBoard=new board();
    subBoard=new board();
    clearMainBoardSvs();
    initMainBoardSs(simulatorStartBoard.get(gameOptions.StartBoardId).theArray);//メインボードの初期可
    //ルートのプレイヤー
    rootNode = new uctNode();
    mainBoard.copyBoardToBd(rootNode.bd);
    rootPlayer = simulatorStartBoard.get(gameOptions.StartBoardId).nextPlayer;
    if (rootPlayer==0) rootPlayer=1;
    ///nextPlayer = Participants[nextPlayer];変数名がかぶっている。
    ///mainBoard.copyBoardToSub(nextPlayer.myBoard);
    //数字の色
    mainBoard.svColor = nextPlayer;

    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;// 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder.init();// 手番の重みづけ設定
    underCalculation=0;

    prize =new prize();
    playoutCountOption = gameOptions.playoutCountOption;
    

    startTime=millis();
    if (playoutCountOption == 21) {
      expandThreshold=10;
      depthMax=4;
      cancelCountMax=10;
      pruningThreshold = 999;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 22) {
      expandThreshold=10;
      depthMax=4;
      cancelCountMax=1000000;
      pruningThreshold = 999;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 23) {
      expandThreshold=10;
      depthMax=5;
      cancelCountMax=20;
      pruningThreshold = 999;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 24) {
      expandThreshold=10;
      depthMax=5;
      cancelCountMax=100000;
      pruningThreshold = 999;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 26) {
      expandThreshold=100;
      depthMax=4;
      cancelCountMax=1000000;
      pruningThreshold = 1;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 27) {
      expandThreshold=100;
      depthMax=4;
      cancelCountMax=1000000;
      pruningThreshold = 2;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 28) {
      expandThreshold=100;
      depthMax=5;
      cancelCountMax=1000000;
      pruningThreshold = 1;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 29) {
      expandThreshold=100;
      depthMax=5;
      cancelCountMax=1000000;
      pruningThreshold = 2;
      uctOption=gameOptions.uctOption;
    } else if (playoutCountOption == 25) {
      expandThreshold=gameOptions.expandThreshold;
      depthMax=gameOptions.depthMax;
      if (gameOptions.useEarlyStopRule==1) {
        cancelCountMax=5;
      } else if (gameOptions.useEarlyStopRule==3) {
        cancelCountMax=10;
      } else if (gameOptions.useEarlyStopRule==4) {
        cancelCountMax=20;
      } else if (gameOptions.useEarlyStopRule==5) {
        cancelCountMax=50;
      } else if (gameOptions.useEarlyStopRule==6) {
        cancelCountMax=100;
      } else if (gameOptions.useEarlyStopRule==2) {
        cancelCountMax=100000;
      }
      uctOption=gameOptions.uctOption;
    }
  }
  @Override
    void initialPlayouts(ArrayList<uctNode> nodes, int countMax) {
  }
  @Override
    void setStartBoardAttackChance() {// start
  }
  @Override
    void setStartBoardRegular() {// start
  }
  @Override
    void runMCAttackChance() {// loop
  }
  @Override
    void runMCRegular() {// loop
  }
  @Override
    void gameEnd() {// terminate
  }
  @Override
    void mainBoardMouseOn() {//
  }
  @Override
    int brain(player pl) {
    return -1;
  }
}
