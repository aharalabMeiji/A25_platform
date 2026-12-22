class UCB1Simulator extends simulators{
  //int simStrategy = 2;//2 : ucb1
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
    mainBoard.buildVP(simulator.nextPlayer);// 着手可能パネル
    mainBoard.playoutCount=0;
    rootNode.legalMoves=new ArrayList<uctNode>();
    //アタックチャンス時の合法手の数え上げ
    for (int j=0; j<25; j++) { //加えるほう
      for (int i=0; i<25; i++) { //黄色にするほう
        int k = i*25+j;
        if (simulator.mainBoard.vp[j]>0 && (simulator.mainBoard.s[i].col>=1 && simulator.mainBoard.s[i].col<=4)) {
          attackChanceVP[k]=1;
        } else if (simulator.mainBoard.vp[j]>0 && i==j) {//　ルール上これも許される。
          attackChanceVP[k]=1;
        } else {
          attackChanceVP[k]=0;
        }
        if (attackChanceVP[k]>0) {
          uctNode newNode = new uctNode();
          rootNode.legalMoves.add(newNode);
          fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
          newNode.setItem(simulator.nextPlayer, k);
          mainBoard.copyBoardToSub(simulator.subBoard);
          subBoard.move(simulator.nextPlayer, j);// 1手着手する
          subBoard.s[i].col = 5;// 黄色を置く
          subBoard.copyBoardToBd(newNode.bd);
          newNode.parent = rootNode;
          //とりあえず、最初のシミュレーションはここで行うのがよさそう。
          order.randomOrderCount=newNode.player+1;//in turnのための手順初期化 orderはgame.orderのほうがよさそう。
          winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//プレイアウト
          //こんな感じにしたい。
          //winPoints wp = new winPoints();
          //wp.playoutToEnd(simulator.subBoard, simulator.Participants, 0);
          mainBoard.playoutCount ++;
          newNode.na=1;//　初回につき代入、以後+=
          for (int p=1; p<5; p++) {
            newNode.wa[p] = wp.points[p];//　初回につき代入、以後+=
            newNode.pa[p] = wp.panels[p];
          }
        }
      }
    }
  }
  @Override
  void setStartBoardRegular(){
    mainBoard.attackChanceP=false;
    mainBoard.buildVP(simulator.nextPlayer);
    mainBoard.playoutCount=0;
    rootNode.legalMoves=new ArrayList<uctNode>();
    for (int k=0; k<25; k++) {
      if (simulator.mainBoard.vp[k]>0) {
        uctNode newNode = new uctNode();
        rootNode.legalMoves.add(newNode);
        fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
        newNode.setItem(rootPlayer, k);
        newNode.id=kifu.playerColCode[simulator.nextPlayer]+nf(k+1, 2);
        mainBoard.copyBoardToSub(subBoard);
        subBoard.move(simulator.nextPlayer, k);
        subBoard.copyBoardToBd(newNode.bd);
        newNode.parent = rootNode;
        //とりあえず、最初のシミュレーションはここで行うのがよさそう。
        order.randomOrderCount=newNode.player+1;//in turnのための手順初期化
        winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//プレイアウト
        mainBoard.playoutCount ++;
        newNode.na=1;//　初回につき代入、以後+=
        for (int p=1; p<5; p++) {
          newNode.wa[p] = wp.points[p];//　初回につき代入、以後+=
          newNode.pa[p] = wp.panels[p];
        }
        mainBoard.s[k].marked=1;
      } else {
        mainBoard.s[k].marked=0;
      }
    }
    // パスという選択肢
    uctNode newNode = new uctNode();
    rootNode.legalMoves.add(newNode);
    fullNodes.add(newNode);
    newNode.setItem(nextPlayer, 25);
    //
    mainBoard.copyBoardToSub(simulator.subBoard);
    subBoard.copyBoardToBd(newNode.bd);
    newNode.parent = rootNode;
    //最初の１シミュレーション
    order.randomOrderCount=newNode.player+1;//in turnのための手順初期化
    winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//そこから最後までシミュレーションを行う。@UCB1
    simulator.mainBoard.playoutCount ++;
    newNode.na=1;//　初回につき代入、以後+=
    for (int p=1; p<5; p++) {
      newNode.wa[p] = wp.points[p];//　初回につき代入、以後+=
    }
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
  if (simulationManager==sP.GameStart) {
    mySimulator.GameStart();
    simulationManager=sP.setStartBoard;
  } else if (simulationManager == sP.setStartBoard) {
    if (mySimulator.mainBoard.attackChanceP()) {// アタックチャンス問題のとき
      mySimulator.setStartBoardAttackChance();
    } else {
      mySimulator.setStartBoardRegular();
    }
    simulationManager = sP.runMC;
  } 
}
