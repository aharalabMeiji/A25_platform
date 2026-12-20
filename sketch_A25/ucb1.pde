class UCB1Simulator extends simulators{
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
  //int underCalculation=0;
  ArrayList<uctNode> fullNodes;
  @Override
  void GameStart(){
    simStrategy = 2;//2 : ucb1
    winrateConvergents=panelsConvergent=false;
    initParticipantsRandom();
    mainBoard=new board();
    subBoard=new board();
    clearMainBoardSvs();// メインボードのsvの初期化
    initMainBoardSs(simulatorStartBoard.get(gameOptions.StartBoardId).theArray);//メインボードの初期可
    nextPlayer = simulatorStartBoard.get(gameOptions.StartBoardId).nextPlayer;
    if (nextPlayer==0) nextPlayer=1;
    rootPlayer = nextPlayer;
    mainBoard.svColor = nextPlayer;

    rootNode = new uctNode();
    fullNodes = new ArrayList<uctNode>();
    mainBoard.copyBoardToBd(rootNode.bd);
    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;// 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder.init();// 手番の重みづけ設定
    underCalculation=0;
    prize =new prize();
    
  }
  @Override
  void setStartBoardAttackChance(){
    mainBoard.attackChanceP=true;
  }
  @Override
  void setStartBoardRegular(){
    mainBoard.attackChanceP=false;
  }
  @Override
  void runMCAttackChance(){
  }
  @Override
  void runMCRegular(){
  }
  @Override
  void gameEnd(){
  }
  @Override
  void mainBoardMouseOn(){
  }
  
};


void ucb1Simulator(){
  // UCB1手読み
  if (mySimulator==null) mySimulator = new MonteCarlo();
}
