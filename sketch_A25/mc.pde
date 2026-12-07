void fullRandomMC() {
  // 完全ランダム＝モンテカルロ1手読み
  if (simulationManager==sP.GameStart) {
    // シミュレーション開始。共通の準備@fullRandomMC
    startTime=millis();
    simulator.rootNode = new uctNode();
    simulator.rootNode.legalMoves = new ArrayList<uctNode>();
    attackChanceVP = new int[625];//
    prevWinrate1=prevWinrate2=prevPanels1=prevPanels2=0;//収束の計算
    // プレーヤーをランダムプレーヤーに設定
    simulator.initParticipantsRandom();
    // メインボードのsvの初期化
    simulator.clearMainBoardSvs();
    //メインボードの初期可
    simulator.initMainBoardSs(simulatorStartBoard.get(simulator.StartBoardId).theArray);
    //次の手番の指定
    simulator.nextPlayer = simulatorStartBoard.get(simulator.StartBoardId).nextPlayer;
    if (simulator.nextPlayer==0) simulator.nextPlayer=1;

    // 着手可能点を計算しておく。
    simulator.mainBoard.buildVP(simulator.nextPlayer);// 0~24の話
    //数字の色
    simulator.mainBoard.svColor = simulator.nextPlayer;
    simulator.mainBoard.simulatorNumber=0;
    order.type=gameOptions.playerOrder ;// 手番の重みづけ設定
    order.init();// 手番の重みづけ設定
    simulationManager=sP.setStartBoard;
  } else if (simulationManager == sP.setStartBoard) {
    // 問題がアタックチャンス問題のときには、別処理にする。
    if (simulator.mainBoard.attackChanceP()) {
      // ////////問題がアタックチャンス問題のときの「準備」@fullRandomMC
      // vpの初期化と、svの初期化
      simulator.mainBoard.attackChanceP=true;
      simulator.mainBoard.buildVP(simulator.nextPlayer);
      simulator.rootNode.legalMoves.clear();
      attackChanceCursor=1;
      for (int j=0; j<25; j++) { //加えるほう
        for (int i=0; i<25; i++) { //黄色にするほう
          int k = i*25+j;//これがアタックチャンスのmove番号
          if (simulator.mainBoard.vp[j]>0 && (simulator.mainBoard.s[i].col>=1 && simulator.mainBoard.s[i].col<=4)) {
            attackChanceVP[k]=1;
            uctNode newNode = new uctNode();
            newNode.setItem(simulator.nextPlayer, k);
            //newNodeに盤面情報を入れるならここ
            simulator.rootNode.legalMoves.add(newNode);
            newNode.parent = simulator.rootNode;
          } else if (simulator.mainBoard.vp[j]>0 && i==j) {//　ルール上これも許される。
            attackChanceVP[k]=1;
            uctNode newNode = new uctNode();
            newNode.setItem(simulator.nextPlayer, k);
            //newNodeに盤面情報を入れるならここ
            simulator.rootNode.legalMoves.add(newNode);
            newNode.parent = simulator.rootNode;
          } else {
            attackChanceVP[k]=0;
          }
        }
      }
      simulationManager = sP.runMC;
    } else {
      // //問題がアタックチャンスでないときの「準備」@fullRandomMC
      simulator.mainBoard.attackChanceP=false;
      simulator.mainBoard.buildVP(simulator.nextPlayer);
      simulator.rootNode.legalMoves.clear();
      for (int k=0; k<25; k++) {
        if (simulator.mainBoard.vp[k]>0 ) {
          uctNode newNode = new uctNode();
          newNode.setItem(simulator.nextPlayer, k);
          //newNodeに盤面情報を入れるならここ
          simulator.rootNode.legalMoves.add(newNode);
          newNode.parent = simulator.rootNode;
        }
      }
      uctNode newNode = new uctNode();
      newNode.setItem(simulator.nextPlayer, 25);
      //newNodeに盤面情報を入れるならここ
      simulator.rootNode.legalMoves.add(newNode);
      newNode.parent = simulator.rootNode;
      simulationManager = sP.runMC;
    }
  } else if (simulationManager == sP.runMC) {
    if (simulator.mainBoard.attackChanceP()) {
      // ////問題がアタックチャンス問題のときの「ループ」@fullRandomMC
      //int loopLen = simulator.rootNode.legalMoves.size();
      for (uctNode nd : simulator.rootNode.legalMoves) {
        order.randomOrderCount=nd.player+1;//in turnのための手順初期化
        for (int i=0; i<25; i++) {// 問題画面をsimulatorSubにコピー
          simulator.subBoard.s[i].col = simulator.mainBoard.s[i].col;
        }
        int k = nd.move;
        int j = k%25;
        int i = int(k/25);
        simulator.subBoard.move(simulator.nextPlayer, j);// 1手着手する
        simulator.subBoard.setCol(i, 5);// 黄色を置く
        winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
        nd.na ++;
        for (int p=1; p<=4; p++) {
          nd.wa[p] += wp.points[p];// 総勝ち数
          nd.pa[p] += wp.panels[p];// 最終パネル枚数の総数
        }
      }

      simulator.mainBoard.simulatorNumber ++;//シミュレーション回数（分母）
      //表示データの更新
      int playoutCount = gameOptions.playoutCount;
      if (playoutCount==1) {// 1000 times
        if (simulator.mainBoard.simulatorNumber>=1000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCount==2) {// 10000 times
        if (simulator.mainBoard.simulatorNumber>=10000) {
          simulationManager=sP.GameEnd;
        }
      } else {// playoutCount==3 // 収束するまで
        if (winrateConvergents && panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      }
      if (simulator.mainBoard.simulatorNumber%500==0) {
        // 収束判定
        prize prize=new prize();
        prize.getPrize3FromNodeList(simulator.nextPlayer, simulator.rootNode.legalMoves);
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
        simulator.mainBoard.displaySimRandom();
        // 左下表示
        displayBestStats(prize, utils.subU+utils.fontSize*1.5);
        // 右下表示
        displayAllStats(attackChanceCursor, simulator.nextPlayer);
        // 下部ボタン表示
        showReturnButton();
        showScreenCapture();
      }
    } else {// 通常時
      ///////////////////通常営業の「ループ」@fullRandomMC
      for (uctNode nd : simulator.rootNode.legalMoves) {
        order.randomOrderCount=nd.player+1;// in turn のための初期化
        // 問題画面をsimulatorSubにコピー
        for (int k=0; k<25; k++) {
          simulator.subBoard.s[k].col = simulatorStartBoard.get(simulator.StartBoardId).theArray[k];
        }
        if (nd.move<25) {
          simulator.subBoard.move(simulator.nextPlayer, nd.move);// 1手着手する
          for (int k=0; k<25; k++) {
            nd.bd[k] = simulator.subBoard.s[k].col;
          }
          //println(simulator.nextPlayer, j, "*");
          winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
          nd.na ++;
          for (int p=1; p<=4; p++) {
            nd.wa[p] += wp.points[p];
            nd.pa[p] += wp.panels[p];
          }
          //println(nd.move,nd.wa[1], nd.na);
          //画面表示指示
          simulator.mainBoard.sv[nd.move] = nd.wa[simulator.nextPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
          simulator.mainBoard.sv2[nd.move] = nd.pa[simulator.nextPlayer]/nd.na;// 最終パネル数の累積
          simulator.mainBoard.s[nd.move].marked=simulator.nextPlayer;// svを表示する意味
        } else {// あえて着手しなかった場合
          for (int k=0; k<25; k++) {
            nd.bd[k] = simulator.subBoard.s[k].col;
          }
          winPoints wp = playoutToEnd(simulator.subBoard, simulator.Participants, 0);//そこから最後までシミュレーションを行う。@fullRandomMC
          nd.na ++;
          for (int p=1; p<=4; p++) {
            nd.wa[p] += wp.points[p];
            nd.pa[p] += wp.panels[p];
          }
          simulator.mainBoard.sv[nd.move] = nd.wa[simulator.nextPlayer]/nd.na;//　その着手点はちょっと優秀ということになる。
          simulator.mainBoard.sv2[nd.move] = nd.pa[simulator.nextPlayer]/nd.na;// 最終パネル数の累積
        }
      }
      simulator.mainBoard.simulatorNumber ++;//シミュレーション回数（分母）
      int playoutCount = gameOptions.playoutCount;
      if (playoutCount==1) {// 1000 times
        if (simulator.mainBoard.simulatorNumber>=1000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCount==2) {// 10000 times
        if (simulator.mainBoard.simulatorNumber>=10000) {
          simulationManager=sP.GameEnd;
        }
      } else {// playoutCount==3 //
        // 収束するまで
        if (winrateConvergents && panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      }
      if (simulator.mainBoard.simulatorNumber%500==0) {
        // 収束判定
        prize prize=new prize();
        prize.getPrize3FromNodeList(simulator.nextPlayer, simulator.rootNode.legalMoves);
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
        simulator.mainBoard.displaySimRandom();
        // 下部ボタン表示
        showMainBoardButton();
        showReturnButton();
        showScreenCapture();
      }
    }
    //print(",");
  } else if (simulationManager==sP.GameEnd) {
    ;//println(millis()-startTime);
  }
}
