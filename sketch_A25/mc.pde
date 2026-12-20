class MonteCarlo extends simulators{
  // 2 //player[] Participants;//
  // 3 //board mainBoard;
  // 4 //board subBoard;
  // 5 //uctNode rootNode=null;
  // 6 //int nextPlayer=1;//1~4
  // int rootPlayer=1;//1~4
  // 8 //int startTime;
  // 9 // playerOrder simulatorOrder;
  //int conditionalOrderRrate=1, conditionalOrderGrate =1, conditionalOrderWrate =1, conditionalOrderBrate =1;// 
  //boolean winrateConvergents, panelsConvergent;// 収束するかどうかの判定結果
  //float prevWinrate1=0, prevWinrate2=0, prevPanels1=0, prevPanels2=0;// 10 //
  //int[] attackChanceVP;// 9 //これから廃止の方向にする。
  int errCount;
  float[] errWin;
  float[] errPanel;
  int[] convCount;
  MonteCarlo(){
  }
  @Override
  void GameStart(){
    simStrategy = 1;//1 : MC
    // 2 //
    initParticipantsRandom();// プレーヤーをランダムプレーヤーに設定
    // 3,4 //
    mainBoard = new board();
    subBoard = new board();
    clearMainBoardSvs();// メインボードのsvの初期化
    initMainBoardSs(simulatorStartBoard.get(gameOptions.StartBoardId).theArray);//メインボードの初期可
    // 5 //
    rootNode = new uctNode();
    rootNode.legalMoves = new ArrayList<uctNode>();
    // 6 //
    rootPlayer = simulatorStartBoard.get(gameOptions.StartBoardId).nextPlayer;    //次の手番の指定
    if (rootPlayer==0) rootPlayer=1;
    // 8 //
    startTime = millis();
    // 9 //
    // 10 //
    prevWinrate1=prevWinrate2=prevPanels1=prevPanels2=0;//収束の検知のための受け皿

    // 着手可能点を計算しておく。
    mainBoard.buildVP(rootPlayer);// 
    // 画面上の勝率などの数字の色をプレイヤー色に設定
    mainBoard.svColor = rootPlayer;
    // プレイアウト数のカウント
    mainBoard.playoutCount=0;
    // 9 //
    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;// 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder.init();// 手番の重みづけ設定
    underCalculation=0;
    prize =new prize();
    winrateConvergents = panelsConvergent = false;
  }
  @Override
  void setStartBoardAttackChance(){
    // ////////問題がアタックチャンス問題のときの「準備」@fullRandomMC
    // vpの初期化と、svの初期化
    mainBoard.attackChanceP=true;
    mainBoard.buildVP(rootPlayer);
    rootNode.legalMoves.clear();
    attackChanceCursor=1;
    for (int j=0; j<25; j++) { //加えるほう
      for (int i=0; i<25; i++) { //黄色にするほう
        int k = i*25+j;//これがアタックチャンスのmove番号
        boolean legal=false;        
        if (mainBoard.vp[j]>0 && (mainBoard.s[i].col>=1 && mainBoard.s[i].col<=4)) {
          legal = true;
        } else if (mainBoard.vp[j]>0 && i==j) {//　ルール上これも許される。
          legal = true;
        } 
        if (legal){
          uctNode newNode = new uctNode();
          newNode.setItem(rootPlayer, k);
          rootNode.legalMoves.add(newNode);
          newNode.parent = rootNode;
          //newNodeに盤面情報を入れる
          mainBoard.copyBoardToSub(subBoard);// 問題画面をsimulatorSubにコピー
          subBoard.move(rootPlayer, j);// 1手着手する
          subBoard.setCol(i, 5);// 黄色を置く
          subBoard.copyBoardToBd(newNode. bd);// ノードへコピー
        } 
        if (gameOptions.playoutCount==4){
          errCount = rootNode.legalMoves.size();
          errWin = new float[errCount];
          errPanel = new float[errCount];
          convCount = new int[errCount];
        }
      }
    }
  }
  @Override
  void setStartBoardRegular(){
    // //問題がアタックチャンスでないときの「準備」@fullRandomMC
    mainBoard.attackChanceP=false;
    mainBoard.buildVP(rootPlayer);
    rootNode.legalMoves.clear();
    for (int k=0; k<25; k++) {
      if (mainBoard.vp[k]>0 ) {
        uctNode newNode = new uctNode();
        newNode.setItem(rootPlayer, k);
        rootNode.legalMoves.add(newNode);
        newNode.parent = rootNode;
        //newNodeに盤面情報を入れる
        mainBoard.copyBoardToSub(subBoard);// 問題画面をSubにコピー
        subBoard.move(rootPlayer, k);// 1手着手する
        subBoard.copyBoardToBd(newNode.bd);// ノードにコピー
      }
    }
    uctNode newNode = new uctNode();
    newNode.setItem(rootPlayer, 25);
    rootNode.legalMoves.add(newNode);
    newNode.parent = rootNode;
    //newNodeに盤面情報を入れる
    mainBoard.copyBoardToSub(subBoard);// 問題画面をSubにコピー
    subBoard.copyBoardToBd(newNode.bd);// ノードにコピー
    //moveを実現しておく？
    if (gameOptions.playoutCount==4){
      errCount = rootNode.legalMoves.size();
      errWin = new float[errCount];
      errPanel = new float[errCount];
      convCount = new int[errCount];
    }
  }
  @Override
  void runMCAttackChance(){
    for (uctNode nd : rootNode.legalMoves) {
      simulatorOrder.randomOrderCount=nd.player+1;//in turnのための手順初期化
      subBoard.copyBdToBoard(nd.bd);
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
      if (mainBoard.playoutCount>=1000) {
        underCalculation=-1;
        simulationManager=sP.GameEnd;
      }
    } else if (playoutCount==2) {// 10000 times
      if (mainBoard.playoutCount>=10000) {
        underCalculation=-1;
        simulationManager=sP.GameEnd;
      }
    } else if (playoutCount==3) {// 100000 times
      if (mainBoard.playoutCount>=100000) {
        simulationManager=sP.GameEnd;
      }
    } else {// playoutCount==4 //
      if (winrateConvergents && panelsConvergent) {
        underCalculation=-1;
        simulationManager=sP.GameEnd;
      }
    }
    if (mainBoard.playoutCount%500==0) {
      if (underCalculation<2) underCalculation++;
      else underCalculation=0;
      detectConvergence();
      // 盤表示
      mainBoard.displaySimRandom();
      // 盤右上に経過ゲージを表示
      utils.guruguru(underCalculation);
      // 左下表示
      prize.getPrize3FromNodeList(rootPlayer,rootNode.legalMoves);
      displayBestStats(prize, utils.subU+utils.fontSize*1.5);
      // 右下表示
      //displayAllStats(attackChanceCursor, rootPlayer);
      // 下部ボタン表示
      showReturnButton();
      showScreenCapture();
    }
  }
  @Override
  void runMCRegular(){
    for (uctNode nd : rootNode.legalMoves) {
      order.randomOrderCount=nd.player+1;// in turn のための初期化
      if (nd.move<25) {
        subBoard.copyBdToBoard(nd.bd);
        winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
        nd.na ++;
        for (int p=1; p<=4; p++) {
          nd.wa[p] += wp.points[p];
          nd.pa[p] += wp.panels[p];
        }
        //println(nd.move,nd.wa[1], nd.na);
        //画面表示指示
        mainBoard.sv[nd.move] = nd.wa[rootPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
        mainBoard.sv2[nd.move] = nd.pa[rootPlayer]/nd.na;// 最終パネル数の累積
        mainBoard.s[nd.move].marked=rootPlayer;// svを表示する意味
      } else {// あえて着手しなかった場合
        subBoard.copyBdToBoard(nd.bd);
        winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
        nd.na ++;
        for (int p=1; p<=4; p++) {
          nd.wa[p] += wp.points[p];
          nd.pa[p] += wp.panels[p];
        }
        mainBoard.sv[nd.move] = nd.wa[rootPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
        mainBoard.sv2[nd.move] = nd.pa[rootPlayer]/nd.na;// 最終パネル数の累積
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
    } else if (playoutCount==3) {// 100000 times
      if (mainBoard.playoutCount>=100000) {
        simulationManager=sP.GameEnd;
      }
    } else {// playoutCount==4 //
      // 収束するまで
      if (winrateConvergents && panelsConvergent) {
        simulationManager=sP.GameEnd;
      }
    }
    if (mainBoard.playoutCount%500==0) {
      // 収束判定。すべてのパネルについて収束しているかどうかを判定する
      if (underCalculation<2) underCalculation++;
      else underCalculation=0;
      detectConvergence();
      // 盤表示
      mainBoard.displaySimRandom();
      // 盤右上に経過ゲージを表示
      utils.guruguru(underCalculation);
      // 下部ボタン表示
      showMainBoardButton();
      showReturnButton();
      showScreenCapture();
    }
  }
  @Override
  void mainBoardMouseOn(){
    if (! mainBoard.attackChanceP()) {// simulation:MC
      mainBoard.svColor = (mainBoard.svColor)%4+1;
      for (uctNode nd : rootNode.legalMoves) {
        mainBoard.sv[nd.move] = nd.wa[mainBoard.svColor]/nd.na;//　その着手点はちょっと優秀ということになる。
        mainBoard.sv2[nd.move] = nd.pa[mainBoard.svColor]/nd.na;// 最終パネル数の累積
      }
      mainBoard.displaySimRandom();
    }
  }

  void detectConvergence(){
    for (int k=0; k<errCount; k++){
      uctNode node = rootNode.legalMoves.get(k);
      float pa = node.pa[rootPlayer]/node.na;
      float wa = node.wa[rootPlayer]/node.na;
      convCount[k] ++;
      if (abs(errWin[k]-wa)>0.0005){
        errWin[k] = wa;
        convCount[k] = 0;
      }
      if (abs(errPanel[k]-pa)>0.001){
        errPanel[k] = pa;
        convCount[k] = 0;
      }
      //print(" "+convCount[k]);
    }
    //println();
    winrateConvergents=true;
    panelsConvergent=true;
    for (int k=0; k<errCount; k++){ 
      if (convCount[k]<10){ // 10: heuristic
        winrateConvergents = panelsConvergent = false;
        break;
      }
    }
  }
  @Override
  void gameEnd(){
    // 盤表示
    mainBoard.displaySimRandom();
    // 盤右上に経過ゲージを表示
    utils.guruguru(-1);
    // 左下表示
    if (mainBoard.attackChanceP())
      displayBestStats(prize, utils.subU+utils.fontSize*1.5);
    // 下部ボタン表示
    showMainBoardButton();// これの行き先がきまっていない
    showReturnButton();
    showScreenCapture();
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
    mySimulator.gameEnd();

  }
}
