class MonteCarlo extends simulators{
  // 1 //int StartBoardId=0;
  // 2 //player[] Participants;//
  // 3 //board mainBoard;
  // 4 //board subBoard;
  // 5 //uctNode rootNode=null;
  // 6 //int nextPlayer=1;//1~4
  // 8 //int startTime;
  int[] attackChanceVP;// 9 //これから廃止の方向にする。
  float prevWinrate1=0, prevWinrate2=0, prevPanels1=0, prevPanels2=0;// 10 //
  boolean winrateConvergents, panelsConvergent;
  MonteCarlo(){
  }
  @Override
  void GameStart(){
    // 1 //
    StartBoardId=0;
    // 2 //
    initParticipantsRandom();// プレーヤーをランダムプレーヤーに設定
    // 3,4 //
    mainBoard = new board();
    subBoard = new board();
    clearMainBoardSvs();// メインボードのsvの初期化
    initMainBoardSs(simulatorStartBoard.get(simulator.StartBoardId).theArray);//メインボードの初期可
    // 5 //
    rootNode = new uctNode();
    rootNode.legalMoves = new ArrayList<uctNode>();
    // 6 //
    nextPlayer = simulatorStartBoard.get(simulator.StartBoardId).nextPlayer;    //次の手番の指定
    if (nextPlayer==0) nextPlayer=1;
    // 8 //
    startTime = millis();
    // 9 //
    attackChanceVP = new int[625];//
    // 10 //
    prevWinrate1=prevWinrate2=prevPanels1=prevPanels2=0;//収束の検知のための受け皿

    // 着手可能点を計算しておく。
    mainBoard.buildVP(simulator.nextPlayer);// 
    // 画面上の勝率などの数字の色をプレイヤー色に設定
    mainBoard.svColor = simulator.nextPlayer;
    // プレイアウト数のカウント
    mainBoard.playoutCount=0;
    // 7 //
    simulatorOrder.type=gameOptions.playerOrder ;// 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder.init();// 手番の重みづけ設定
  }
  @Override
  void setStartBoardAttackChance(){
    // ////////問題がアタックチャンス問題のときの「準備」@fullRandomMC
    // vpの初期化と、svの初期化
    mainBoard.attackChanceP=true;
    mainBoard.buildVP(simulator.nextPlayer);
    rootNode.legalMoves.clear();
    attackChanceCursor=1;
    for (int j=0; j<25; j++) { //加えるほう
      for (int i=0; i<25; i++) { //黄色にするほう
        int k = i*25+j;//これがアタックチャンスのmove番号
        boolean legal=false;        
        if (simulator.mainBoard.vp[j]>0 && (simulator.mainBoard.s[i].col>=1 && simulator.mainBoard.s[i].col<=4)) {
          legal = true;
        } else if (simulator.mainBoard.vp[j]>0 && i==j) {//　ルール上これも許される。
          legal = true;
        } 
        if (legal){
          attackChanceVP[k]=1;
          uctNode newNode = new uctNode();
          newNode.setItem(nextPlayer, k);
          //newNodeに盤面情報を入れるならここ
          rootNode.legalMoves.add(newNode);
          newNode.parent = simulator.rootNode;
          //moveを実現しておく？
        } 
      }
    }
  }
  @Override
  void setStartBoardRegular(){
    // //問題がアタックチャンスでないときの「準備」@fullRandomMC
    mainBoard.attackChanceP=false;
    mainBoard.buildVP(simulator.nextPlayer);
    rootNode.legalMoves.clear();
    for (int k=0; k<25; k++) {
      if (simulator.mainBoard.vp[k]>0 ) {
        uctNode newNode = new uctNode();
        newNode.setItem(simulator.nextPlayer, k);
        //newNodeに盤面情報を入れるならここ
        rootNode.legalMoves.add(newNode);
        newNode.parent = simulator.rootNode;
        //moveを実現しておく？
      }
    }
    uctNode newNode = new uctNode();
    newNode.setItem(simulator.nextPlayer, 25);
    //newNodeに盤面情報を入れるならここ
    simulator.rootNode.legalMoves.add(newNode);
    newNode.parent = simulator.rootNode;
    //moveを実現しておく？
  }
  @Override
  void runMCAttackChance(){
    for (uctNode nd : rootNode.legalMoves) {
      simulatorOrder.randomOrderCount=nd.player+1;//in turnのための手順初期化
      mainBoard.copyBoardToSub(subBoard);// 問題画面をsimulatorSubにコピー
      int k = nd.move;
      int j = k%25;
      int i = int(k/25);
      simulator.subBoard.move(simulator.nextPlayer, j);// 1手着手する
      simulator.subBoard.setCol(i, 5);// 黄色を置く
      subBoard.copyBoardToBd(nd.bd);// 毎回ここでコピーしなくともよい気がする。後で直す.
      winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
      nd.na ++;
      for (int p=1; p<=4; p++) {
        nd.wa[p] += wp.points[p];// 総勝ち数
        nd.pa[p] += wp.panels[p];// 最終パネル枚数の総数
      }
    }
    mainBoard.playoutCount ++;//シミュレーション回数（分母）
    //表示データの更新
    int playoutCount = gameOptions.playoutCount;
    if (playoutCount==1) {// 1000 times
      if (simulator.mainBoard.playoutCount>=1000) {
        simulationManager=sP.GameEnd;
      }
    } else if (playoutCount==2) {// 10000 times
      if (mainBoard.playoutCount>=10000) {
        simulationManager=sP.GameEnd;
      }
    } else {// playoutCount==3 // 収束するまで
      if (winrateConvergents && panelsConvergent) {
        simulationManager=sP.GameEnd;
      }
    }
    if (mainBoard.playoutCount%500==0) {
      // 収束判定。ここは５％の推定を使うように再構成
      prize prize=new prize();
      prize.getPrize3FromNodeList(nextPlayer, rootNode.legalMoves);
      if (abs(prevWinrate1-prize.getWinrate(1))<0.0005 && abs(prevWinrate2-prize.getWinrate(2))<0.0005 )
        winrateConvergents=true;
      else
        winrateConvergents=false;
      // 収束判定
      prevWinrate1=prize.getWinrate(1);
      prevWinrate2=prize.getWinrate(2);
      if (abs(prevPanels1-prize.getPanels(1))<0.005 && abs(prevPanels2-prize.getPanels(2))<0.005 )
        panelsConvergent=true;
      else
        panelsConvergent=false;
      prevPanels1 = prize.getPanels(1);
      prevPanels2 = prize.getPanels(2);
      // 盤表示
      mainBoard.displaySimRandom();
      // 盤右上に経過ゲージを表示
      // 左下表示
      displayBestStats(prize, utils.subU+utils.fontSize*1.5);
      // 右下表示
      displayAllStats(attackChanceCursor, nextPlayer);
      // 下部ボタン表示
      showReturnButton();
      showScreenCapture();
    }
  }
  @Override
  void runMCRegular(){
    for (uctNode nd : rootNode.legalMoves) {
      order.randomOrderCount=nd.player+1;// in turn のための初期化
      // 問題画面をsimulatorSubにコピー
      for (int k=0; k<25; k++) {
        subBoard.s[k].col = simulatorStartBoard.get(StartBoardId).theArray[k];
      }
      if (nd.move<25) {
        subBoard.move(nextPlayer, nd.move);// 1手着手する
        subBoard.copyBoardToBd(nd.bd);// 毎回ここでコピーしなくともよい気がする。後で直す.
        winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
        nd.na ++;
        for (int p=1; p<=4; p++) {
          nd.wa[p] += wp.points[p];
          nd.pa[p] += wp.panels[p];
        }
        //println(nd.move,nd.wa[1], nd.na);
        //画面表示指示
        mainBoard.sv[nd.move] = nd.wa[simulator.nextPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
        mainBoard.sv2[nd.move] = nd.pa[simulator.nextPlayer]/nd.na;// 最終パネル数の累積
        mainBoard.s[nd.move].marked=nextPlayer;// svを表示する意味
      } else {// あえて着手しなかった場合
        for (int k=0; k<25; k++) {
          nd.bd[k] = subBoard.s[k].col;
        }
        winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
        nd.na ++;
        for (int p=1; p<=4; p++) {
          nd.wa[p] += wp.points[p];
          nd.pa[p] += wp.panels[p];
        }
        mainBoard.sv[nd.move] = nd.wa[nextPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
        mainBoard.sv2[nd.move] = nd.pa[nextPlayer]/nd.na;// 最終パネル数の累積
      }
    }
    mainBoard.playoutCount ++;//シミュレーション回数（分母）
    int playoutCount = gameOptions.playoutCount;
    if (playoutCount==1) {// 1000 times
      if (mainBoard.playoutCount>=1000) {
        simulationManager=sP.GameEnd;
      }
    } else if (playoutCount==2) {// 10000 times
      if (mainBoard.playoutCount>=10000) {
        simulationManager=sP.GameEnd;
      }
    } else {// playoutCount==3 //
      // 収束するまで
      if (winrateConvergents && panelsConvergent) {
        simulationManager=sP.GameEnd;
      }
    }
    if (mainBoard.playoutCount%500==0) {
      // 収束判定
      prize prize=new prize();
      prize.getPrize3FromNodeList(nextPlayer, rootNode.legalMoves);
      if (abs(prevWinrate1-prize.getWinrate(1))<0.0005 && abs(prevWinrate2-prize.getWinrate(2))<0.0005 )
        winrateConvergents=true;
      else
        winrateConvergents=false;
      // 収束判定
      prevWinrate1=prize.getWinrate(1);
      prevWinrate2=prize.getWinrate(2);
      if (abs(prevPanels1-prize.getPanels(1))<0.005 && abs(prevPanels2-prize.getPanels(2))<0.005 )
        panelsConvergent=true;
      else
        panelsConvergent=false;
      prevPanels1 = prize.getPanels(1);
      prevPanels2 = prize.getPanels(2);
      // 盤表示
      mainBoard.displaySimRandom();
      // 盤右上に経過ゲージを表示
      // 下部ボタン表示
      showMainBoardButton();
      showReturnButton();
      showScreenCapture();
    }
  }
};

void fullRandomMC() {// 完全ランダム＝モンテカルロ1手読み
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
  } else if (simulationManager == sP.runMC) {// loop on MonteCarlo
    if (mySimulator.mainBoard.attackChanceP()) {// アタックチャンス問題のとき
      mySimulator.runMCAttackChance();
    } else {// 通常時の「ループ」@fullRandomMC
      mySimulator.runMCRegular();
    }
  } else if (simulationManager==sP.GameEnd) {
    ;//println(millis()-startTime);
  }
}
