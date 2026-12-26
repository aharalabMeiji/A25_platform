class UCB1Simulator extends simulators {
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
  ArrayList<uctNode> bestMoves=null;
  int tick=0;
  @Override
  void GameStart() {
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
    playoutCountOption = gameOptions.playoutCountOption;
  }
  @Override
    void setStartBoardAttackChance() {
    mainBoard.attackChanceP=true; //<>//
    mainBoard.buildVP(rootPlayer);// 着手可能パネル
    mainBoard.playoutCount=0;// 
    rootNode.legalMoves=new ArrayList<uctNode>();
    bestMoves=new ArrayList<uctNode>();
    //アタックチャンス時の合法手の数え上げ
    for (int j=0; j<25; j++) { //加えるほう
      for (int i=0; i<25; i++) { //黄色にするほう
        int k = i*25+j;
        boolean attackChanceVP_k=false;
        if (mainBoard.vp[j]>0 && (mainBoard.s[i].col>=1 && mainBoard.s[i].col<=4)) {
          attackChanceVP_k=true;
        } else if (mainBoard.vp[j]>0 && i==j) {//　ルール上これも許される。
          attackChanceVP_k=true;
        }
        if (attackChanceVP_k) {
          uctNode newNode = new uctNode();
          rootNode.legalMoves.add(newNode);
          bestMoves.add(newNode);
          //fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
          newNode.setItem(rootPlayer, k);
          newNode.id=kifu.playerColCode[rootPlayer]+nf(j+1, 2)+"Y"+nf(i+1, 2);
          mainBoard.copyBoardToSub(subBoard);
          subBoard.move(rootPlayer, j);// 1手着手する
          subBoard.s[i].col = 5;// 黄色を置く
          subBoard.copyBoardToBd(newNode.bd);
          newNode.parent = null;
          newNode.ancestor = rootNode;
          order.randomOrderCount=newNode.player+1;//in turnのための手順初期化 orderはgame.orderのほうがよさそう。
        }
      }
    }
    initialPlayouts(rootNode.legalMoves, 100);
    tick=millis();
  }
  @Override
  void initialPlayouts(ArrayList<uctNode> nodes, int countMax){
    //最初のシミュレーション
    for (int count=0; count<countMax; count++){
      for (uctNode node : nodes){
        subBoard.copyBdToBoard(node.bd);
        winPoints wp = playoutToEnd(subBoard, Participants, 0);//プレイアウト
          //winPoints wp = new winPoints();
          //wp.playoutToEnd(subBoard, Participants, 0);
        mainBoard.playoutCount ++;// 盤面表示で使用
        node.ancestor.na ++;// こちらのほうが「総プレイアウト回数」
        wp.addWPToNode(node);
      }
    }
  }
  @Override
  void setStartBoardRegular() {
    mainBoard.attackChanceP=false;
    mainBoard.buildVP(rootPlayer);
    //mainBoard.playoutCount=0;
    rootNode.legalMoves=new ArrayList<uctNode>();
    bestMoves=new ArrayList<uctNode>();
    for (int k=0; k<25; k++) {
      if (mainBoard.vp[k]>0) {
        uctNode newNode = new uctNode();
        rootNode.legalMoves.add(newNode);
        bestMoves.add(newNode);
        //fullNodes.add(newNode);// ノード数をカウントするためのもので、基本的には不要。
        newNode.setItem(rootPlayer, k);
        newNode.id=kifu.playerColCode[rootPlayer]+nf(k+1, 2);
        mainBoard.copyBoardToSub(subBoard);
        subBoard.move(rootPlayer, k);
        subBoard.copyBoardToBd(newNode.bd);
        newNode.parent = null;
        newNode.ancestor = rootNode;
        mainBoard.s[k].marked=1;
      } else {
        mainBoard.s[k].marked=0;
      }
    }
    // パスという選択肢
    uctNode newNode = new uctNode();
    rootNode.legalMoves.add(newNode);
    bestMoves.add(newNode);
    //fullNodes.add(newNode);
    newNode.setItem(nextPlayer, 25);
    newNode.id=kifu.playerColCode[rootPlayer]+"26";
    mainBoard.copyBoardToSub(subBoard);
    subBoard.copyBoardToBd(newNode.bd);
    newNode.parent = null;
    newNode.ancestor = rootNode;
    initialPlayouts(rootNode.legalMoves, 100);
    tick=millis();
  }
  uctNode findMaxUcb1Node(ArrayList<uctNode> nds, int totalPlayout) {
    //　ucb1値の最大を見つける。
    float maxUcb1=-100;
    uctNode maxUcb1Node=null;
    for (uctNode nd : nds) {
      float newUcb1 = nd.UCBValue(nd.player, totalPlayout) ;
      if (newUcb1>maxUcb1) {
        maxUcb1=newUcb1;
        maxUcb1Node=nd;
      }
    }
    return maxUcb1Node;
  }
  @Override
  void runMCAttackChance() {
    uctNode maxUcb1Node;
    if ( playoutCountOption==15){
      maxUcb1Node = findMaxUcb1Node(bestMoves, int(rootNode.na));//　ucb1値の最大を見つける。
    } else {
      maxUcb1Node = findMaxUcb1Node(rootNode.legalMoves, int(rootNode.na));//　ucb1値の最大を見つける。
    }
    if (maxUcb1Node==null) {
      simulationManager=sP.GameEnd;
    } else {
      //この枝のデータを更新する。
      subBoard.copyBdToBoard(maxUcb1Node.bd);
      order.randomOrderCount=maxUcb1Node.player+1;//in turnのための手順初期化
      winPoints wp = playoutToEnd(subBoard, Participants, 0);//そこから最後までシミュレーションを行う。@UCB1
      mainBoard.playoutCount ++;// 盤面表示で使用
      maxUcb1Node.ancestor.na ++;// こちらを使いたい
      wp.addWPToNode(maxUcb1Node);

      if (playoutCountOption==11) {// 10sec
        if (millis()-startTime>=10000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==12) {// 30sec
        if (millis()-startTime>=30000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==13) {// 60sec
        if (millis()-startTime>=60000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==14) {// limit
        if (winrateConvergents && panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      } else {// if ( playoutCountOption==15)
        if (bestMoves.size()<=1) {
          simulationManager=sP.GameEnd;
        }
      }
    }
    if (rootNode.na%500==1) {
      // 間歇的に表示を更新する。
      mainBoard.displaySimUcb();// Ucb1 ディスプレイ
      prize prize=new prize();
      prize.getPrize3FromNodeList(rootPlayer, rootNode.legalMoves);
      displayBestStats(prize, utils.subU+utils.fontSize*1.5);

      //収束条件を何か考える。
      if (playoutCountOption==14){
        if (abs(prevWinrate1-prize.getWinrate(1))<0.0005 && abs(prevWinrate2-prize.getWinrate(2))<0.0005 )
          simulator.winrateConvergents=true;
        else
          simulator.winrateConvergents=false;
        prevWinrate1=prize.getWinrate(1);
        prevWinrate2=prize.getWinrate(2);
        if (abs(prevPanels1-prize.getPanels(1))<0.0005 && abs(prevPanels2-prize.getPanels(2))<0.0005 )
          panelsConvergent=true;
        else
          panelsConvergent=false;
        prevPanels1 = prize.getPanels(1);
        prevPanels2 = prize.getPanels(2);
        if (winrateConvergents && panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==15){
        print(":"+(millis()-tick));
        if (tick!=0 && millis()-tick>5000){
          //rint("time up");
          simulationManager=sP.GameEnd;
        }
        int numBestMoves=bestMoves.size();
        if(numBestMoves<=1)  {
          simulationManager=sP.GameEnd;
          //println(bestMoves.get(0).id+" is the best.");
        } else {
          float bestWinrate=prize.getWinrate(1);
          uctNode bestWinNode=prize.getMove(1);
          float err = sqrt(bestWinrate * (1.0 - bestWinrate)/bestWinNode.na)*3.0;
          for (int k=numBestMoves-1; k>=0; k--){
            uctNode thisNode=bestMoves.get(k);
            float thisWinrate = thisNode.wx[thisNode.player]/thisNode.na;
            if (thisWinrate < bestWinrate-err){
              //println("We delete "+thisNode.id+" from bestMoves.");
              tick = millis();
              bestMoves.remove(k);
            }
          }
        }
      }      
    }
  }
  @Override
  void runMCRegular() {
    uctNode maxUcb1Node;

    if ( playoutCountOption==15){
      maxUcb1Node = findMaxUcb1Node(bestMoves, int(rootNode.na));//　ucb1値の最大を見つける。
    } else {
      maxUcb1Node = findMaxUcb1Node(rootNode.legalMoves, int(rootNode.na));//　ucb1値の最大を見つける。
    }
    if (maxUcb1Node==null) {
      simulationManager=sP.GameEnd;
    } else {
      //この葉のデータを更新する。
      subBoard.copyBdToBoard(maxUcb1Node.bd);
      order.randomOrderCount=maxUcb1Node.player+1;//in turnのための手順初期化
      winPoints wp = playoutToEnd(subBoard, Participants, 0);// プレイアウト
      mainBoard.playoutCount ++;// 盤面表示で使用
      maxUcb1Node.ancestor.na ++;// こちらを使いたい
      wp.addWPToNode(maxUcb1Node);
      mainBoard.sv[maxUcb1Node.move] = maxUcb1Node.wx[maxUcb1Node.player]/maxUcb1Node.na;
      mainBoard.sv2[maxUcb1Node.move] = maxUcb1Node.px[maxUcb1Node.player]/maxUcb1Node.na;
      if (playoutCountOption==11) {// 10sec
        if (millis()-startTime>=10000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==12) {// 30sec
        if (millis()-startTime>=30000) {
          simulationManager=sP.GameEnd;
        }
      } else if (playoutCountOption==13) {// 60sec
        if (millis()-startTime>=60000) {
          simulationManager=sP.GameEnd;
        }
      } else if ( playoutCountOption==14) {// To know the win ratio of the best move.
        if (winrateConvergents && panelsConvergent) {
          simulationManager=sP.GameEnd;
        }
      } else {// playoutCountOption==15 // To know the best quickly
        if (bestMoves.size()<=1) {
          simulationManager=sP.GameEnd;
        }
      }
      if (rootNode.na%500==1) {//収束しているかを判定する & 表示
        if (playoutCountOption==14){
          winrateConvergents=false;
          panelsConvergent=false;
          prevWinrate1=best1Wr;
          prevWinrate2=best2Wr;
          prevPanels1 = best1Pr;
          prevPanels2=best2Pr;
          best1Wr=0;
          best2Wr=0;
          best1Pr=0;
          best2Pr=0;
          for (int kk=0; kk<=25; kk++) {
            if (mainBoard.sv[kk]>0 || mainBoard.sv2[kk]>0) {
              if (mainBoard.sv[kk]>best1Wr ||(mainBoard.sv[kk]==best1Wr && mainBoard.sv2[kk]>best1Pr)) {
                best2Wr = best1Wr;
                best2Pr=best2Wr;
                best1Wr = mainBoard.sv[kk];
                best1Pr = mainBoard.sv2[kk];
              } else
                if (mainBoard.sv[kk]>best2Wr ||(mainBoard.sv[kk]==best2Wr && mainBoard.sv2[kk]>best2Pr)) {
                  best2Wr = mainBoard.sv[kk];
                  best2Pr = mainBoard.sv2[kk];
                }
            }
          }
          //println(prevWinrate1,best1Wr,prevWinrate2,best2Wr);
          if (abs(prevWinrate1-best1Wr)<0.0005 && abs(prevWinrate2-best2Wr)<0.0005 )
            winrateConvergents=true;
          else winrateConvergents=false;
          if (abs(prevPanels1-best1Pr)<0.0005 && abs(prevPanels2-best2Pr)<0.0005 )
            panelsConvergent=true;
          else panelsConvergent=false;
          if (winrateConvergents && panelsConvergent) {
            simulationManager=sP.GameEnd;
          }
        } else if (playoutCountOption==15){
          print(":"+(millis()-tick));
          if (tick!=0 && millis()-tick>5000){// 5 seconds wait
            //print("time up");
            simulationManager=sP.GameEnd;
          }
          prize prize=new prize();
          prize.getPrize3FromNodeList(rootPlayer, rootNode.legalMoves);
          int numBestMoves=bestMoves.size();
          if(numBestMoves<=1)  {
            simulationManager=sP.GameEnd;
            //println(bestMoves.get(0).id+" is the best.");
          } else {
            float bestWinrate=prize.getWinrate(1);
            uctNode bestWinNode=prize.getMove(1);
            float err = sqrt(bestWinrate * (1.0 - bestWinrate)/bestWinNode.na)*3.0;
            for (int k=numBestMoves-1; k>=0; k--){
              uctNode thisNode=bestMoves.get(k);
              float thisWinrate = thisNode.wx[thisNode.player]/thisNode.na;
              if (thisWinrate < bestWinrate-err){
                //println("We delete "+thisNode.id+" from bestMoves.");
                tick = millis();
                bestMoves.remove(k);
              }
            }
          }
        }
        mainBoard.displaySimUcb();// Uct1 ディスプレイ
        showMainBoardButton();
      }
    }
  }
  @Override
    void gameEnd() {
  }
  @Override
    void mainBoardMouseOn() {
  }
  @Override
  int brain(player pl){
    simStrategy = 2;//2 : ucb1
    startTime=millis();
    winrateConvergents=panelsConvergent=false;
    initParticipantsRandom();
    mainBoard=new board();
    subBoard=new board();
    clearMainBoardSvs();// メインボードのsvの初期化
    initMainBoardFromBoard(pl.myBoard);//メインボードの初期可
    nextPlayer = pl.playerColor;
    if (nextPlayer==0) nextPlayer=1;
    rootPlayer = nextPlayer;
    mainBoard.svColor = nextPlayer;
    playoutCountOption=15;// simulatorのメンバーでないのか？？？？
    mainBoard.svColor = nextPlayer;
    rootNode = new uctNode();
    mainBoard.copyBoardToBd(rootNode.bd);
    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;// 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder.init();// 手番の重みづけ設定
    underCalculation=0;
    prize =new prize();

    if (mainBoard.attackChanceP()) {// アタックチャンス問題のとき
      setStartBoardAttackChance();
    } else {
      setStartBoardRegular();
    }
    do{
      if (mainBoard.attackChanceP()) {// アタックチャンス問題のとき
        runMCAttackChance();
      } else {
        runMCRegular();
      }
      
    } while (simulationManager == sP.runMC);
    prize prize=new prize(); 
    prize.getPrize3FromNodeList(rootPlayer, rootNode.legalMoves);
    if (pl.myBoard.attackChanceP()) {
      int k=prize.getMove(1).move;
      pl.yellow=int(k/25);//黄色にするパネルをこの変数に入れておく
      return (k%25);
    } else {
      return prize.getMove(1).move;
    }

  }
};


void ucb1Simulator() {
  // UCB1手読み
  if (mySimulator==null) mySimulator = new UCB1Simulator();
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
