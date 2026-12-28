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
  int tick=0;//時間切れ終了のためのストップウォッチ
  int expandThreshold;// 初期プレイアウト回数があるから、さすがに10はない
  int pruningThreshold;//1 or 2. 枝切りナシなら999
  int depthMax;//深さ上限
  int stopIteration;//打ち切り回数上限、別の価値観で打ち切りの方法を決めたい。
  int uctOption;//maxnとかparanoidとか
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
    //数字の色
    mainBoard.svColor = nextPlayer;
    // 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;
    simulatorOrder.init();// 手番の重みづけ設定
    underCalculation=0;//右上のアニメーション

    prize =new prize();
    playoutCountOption = gameOptions.playoutCountOption;//uctは21-29
    uctOption=gameOptions.uctOption;// maxn or paranoid
    stopIteration = gameOptions.stopIteration;//この回数のプレイアウト中に、最善手に変更がなければ打ち切る。
    
    if (playoutCountOption == 21) {
      expandThreshold=10;
      depthMax=4;
      stopIteration=10;//
      pruningThreshold = 999;//枝切りなし
    } else if (playoutCountOption == 22) {
      expandThreshold=10;
      depthMax=4;
      stopIteration=100000;
      pruningThreshold = 999;//枝切りなし
    } else if (playoutCountOption == 23) {
      expandThreshold=10;
      depthMax=5;
      stopIteration=20;
      pruningThreshold = 999;
    } else if (playoutCountOption == 24) {
      expandThreshold=10;
      depthMax=5;
      stopIteration=100000;
      pruningThreshold = 999;
    } else if (playoutCountOption == 26) {
      expandThreshold=100;
      depthMax=4;
      stopIteration=100000;
      pruningThreshold = 1;
    } else if (playoutCountOption == 27) {
      expandThreshold=100;
      depthMax=4;
      stopIteration=100000;
      pruningThreshold = 2;
    } else if (playoutCountOption == 28) {
      expandThreshold=100;
      depthMax=5;
      stopIteration=100000;
      pruningThreshold = 1;
    } else if (playoutCountOption == 29) {
      expandThreshold=100;
      depthMax=5;
      stopIteration=100000;
      pruningThreshold = 2;
    } else if (playoutCountOption == 25) {
      expandThreshold=gameOptions.expandThreshold;
      depthMax=gameOptions.depthMax;
      pruningThreshold = gameOptions.pruning;
      stopIteration=gameOptions.stopIteration;
    }
    startTime=millis();
    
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
