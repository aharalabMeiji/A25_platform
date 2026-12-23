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
  @Override
  void GameStart(){
    simStrategy = 2;//2 : ucb1
    startTime=millis();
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
    mainBoard.playoutCount=0;// やめたい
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
          //fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
          newNode.setItem(simulator.nextPlayer, k);
          mainBoard.copyBoardToSub(simulator.subBoard);
          subBoard.move(simulator.nextPlayer, j);// 1手着手する
          subBoard.s[i].col = 5;// 黄色を置く
          subBoard.copyBoardToBd(newNode.bd);
          newNode.parent = null;
          newNode.ancestor = rootNode;
          //とりあえず、最初のシミュレーションはここで行うのがよさそう。
          order.randomOrderCount=newNode.player+1;//in turnのための手順初期化 orderはgame.orderのほうがよさそう。
          winPoints wp = playoutToEnd(subBoard, Participants, 0);//プレイアウト
          //こんな感じにしたい。
          //winPoints wp = new winPoints();
          //wp.playoutToEnd(simulator.subBoard, simulator.Participants, 0);
          mainBoard.playoutCount ++;// 意味が違うのでいずれやめたい。
          newNode.ancestor.na ++;// こちらのほうが「総プレイアウト回数」
          wp.addWPToNode(newNode);
        }
      }
    }
  }
  @Override
  void setStartBoardRegular(){
    mainBoard.attackChanceP=false;
    mainBoard.buildVP(rootPlayer);
    //mainBoard.playoutCount=0;
    rootNode.legalMoves=new ArrayList<uctNode>();
    for (int k=0; k<25; k++) {
      if (simulator.mainBoard.vp[k]>0) {
        uctNode newNode = new uctNode();
        rootNode.legalMoves.add(newNode);
        //fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
        newNode.setItem(rootPlayer, k);
        newNode.id=kifu.playerColCode[simulator.nextPlayer]+nf(k+1, 2);
        mainBoard.copyBoardToSub(subBoard);
        subBoard.move(simulator.nextPlayer, k);
        subBoard.copyBoardToBd(newNode.bd);
        newNode.parent = null;
        newNode.ancestor = rootNode;
        //とりあえず、最初のシミュレーションはここで行うのがよさそう。
        order.randomOrderCount=newNode.player+1;//in turnのための手順初期化
        winPoints wp = playoutToEnd(subBoard, Participants, 0);//プレイアウト
        mainBoard.playoutCount ++;// 意味が違うのでいずれやめたい。
        newNode.ancestor.na ++;// こちらが本線
        wp.addWPToNode(newNode);
        mainBoard.s[k].marked=1;
      } else {
        mainBoard.s[k].marked=0;
      }
    }
    // パスという選択肢
    uctNode newNode = new uctNode();
    rootNode.legalMoves.add(newNode);
    //fullNodes.add(newNode);
    newNode.setItem(nextPlayer, 25);
    mainBoard.copyBoardToSub(simulator.subBoard);
    subBoard.copyBoardToBd(newNode.bd);
    newNode.parent = null;
    newNode.ancestor = rootNode;
    //最初の１シミュレーション
    order.randomOrderCount=newNode.player+1;//in turnのための手順初期化
    winPoints wp = playoutToEnd(subBoard, Participants, 0);//プレイアウト
    mainBoard.playoutCount ++;// 意味が違うのでいずれやめたい。
    newNode.ancestor.na ++;
    wp.addWPToNode(newNode);
  }
  uctNode findMaxUcb1Node(ArrayList<uctNode> nds, int totalPlayout){
    //　ucb1値の最大を見つける。
    float maxUct=-100;
    uctNode maxNd=null;
    for (uctNode nd : nds) {
      float newUct = nd.UCBValue(nd.player, totalPlayout) ;
      if (newUct>maxUct) {
        maxUct=newUct;
        maxNd=nd;
      }
    }
    return maxNd;
  }
  @Override
  void runMCAttackChance(){
    //　ucb1値の最大を見つける。
    uctNode maxNd=findMaxUcb1Node(rootNode.legalMoves, int(rootNode.na));
    if (maxNd==null) {
      simulationManager=sP.GameEnd;
    } else {
      //この枝のデータを更新する。
      subBoard.copyBdToBoard(maxNd.bd);
      order.randomOrderCount=maxNd.player+1;//in turnのための手順初期化
      winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@UCB1
      mainBoard.playoutCount ++;
      maxNd.ancestor.na ++;
      wp.addWPToNode(maxNd);

      if (gameOptions.playoutCount==11) {// 10sec
        if (millis()-startTime>=10000) {
          simulationManager=sP.GameEnd;
        }
      } else if (gameOptions.playoutCount==12) {// 30sec
        if (millis()-startTime>=30000) {
          simulationManager=sP.GameEnd;
        }
      } else if (gameOptions.playoutCount==13) {// 60sec
        if (millis()-startTime>=60000) {
          simulationManager=sP.GameEnd;
        }
      } else if (gameOptions.playoutCount==14) {// limit
        if (simulator.winrateConvergents && simulator.panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      }
    }
    if (simulator.mainBoard.playoutCount%500==0) {
      // 間歇的に表示を更新する。
      simulator.mainBoard.displaySimUcb();// Ucb1 ディスプレイ
      prize prize=new prize();
      prize.getPrize3FromNodeList(simulator.nextPlayer, ucb.rootNode.legalMoves);
      simulator.displayBestStats(prize, utils.subU+utils.fontSize*1.5);

      showReturnButton();
      showScreenCapture();
      if (abs(simulator.prevWinrate1-prize.getWinrate(1))<0.0005 && abs(simulator.prevWinrate2-prize.getWinrate(2))<0.0005 )
        simulator.winrateConvergents=true;
      else
        simulator.winrateConvergents=false;
      simulator.prevWinrate1=prize.getWinrate(1);
      simulator.prevWinrate2=prize.getWinrate(2);
      if (abs(simulator.prevPanels1-prize.getPanels(1))<0.005 && abs(simulator.prevPanels2-prize.getPanels(2))<0.005 )
        simulator.panelsConvergent=true;
      else
        simulator.panelsConvergent=false;
      simulator.prevPanels1 = prize.getPanels(1);
      simulator.prevPanels2=prize.getPanels(2);
    }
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
  } else if (simulationManager == sP.runMC) {
    if (mySimulator.mainBoard.attackChanceP()) {// アタックチャンス問題のとき
      mySimulator.runMCAttackChance();
    } else {
      mySimulator.runMCRegular();
    }
  } 
}
