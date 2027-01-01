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
  int qtyPlayouts;
  int[] qtyNodes;
  int playoutCountPerQueue;
  winPoints playoutWinPoint;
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
    mainBoard.svColor = rootPlayer;
    mainBoard.buildVP(rootPlayer);
    //ルートのプレイヤー
    rootPlayer = simulatorStartBoard.get(gameOptions.StartBoardId).nextPlayer;
    if (rootPlayer==0) rootPlayer=1;
    //ルートノードの設定
    rootNode = new uctNode();
    mainBoard.copyBoardToBd(rootNode.bd);
    rootNode.parent = null;
    rootNode.legalMoves = new ArrayList<uctNode>();
    rootNode.player=rootPlayer;
    //cancelCount=0; 何に使うかわからない。

    //数字の色
    mainBoard.svColor = rootPlayer;
    // 手番の重みづけ設定、外部パラメータと連動する
    simulatorOrder= new playerOrder();
    simulatorOrder.type=gameOptions.playerOrder ;
    simulatorOrder.init();// 手番の設定（重みづけはゲームオプションからコピー
    if (order.type==order.weightedRandom) {//手番の重みをローカルへコピー
      conditionalOrderRrate = simulatorOrder.conditionalOrderRrate;
      conditionalOrderGrate = simulatorOrder.conditionalOrderGrate ;
      conditionalOrderWrate = simulatorOrder.conditionalOrderWrate ;
      conditionalOrderBrate = simulatorOrder.conditionalOrderBrate ;
    }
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
    qtyPlayouts=0;
    qtyNodes = new int [depthMax+1];
    for (int d=0; d<=depthMax; d++) {//ノードの深さ別の個数、qtyNodes[0]が総数
      qtyNodes[d]=0;
    }
    startTime=millis();
  }
  void backPropagateFromChanceNodeToNode(uctNode nd){
    nd.na = 0;
    for (int q=1; q<5; q++){
      nd.addNa(0, nd.getNa(q));//
    }
    for (int p=1; p<5; p++){
      float weightedDenominator=0;
      float weightedSumOfWa=0;
      float weightedSumOfPa=0;
      for (int q=1; q<5; q++){
        if (nd.onRGWB[q]){
          switch(q){
          case 1:
            weightedDenominator += conditionalOrderRrate;
            weightedSumOfWa += (conditionalOrderRrate*nd.getWa(q,p)/nd.getNa(q));
            weightedSumOfPa += (conditionalOrderRrate*nd.getPa(q,p)/nd.getNa(q));
            break;
          case 2:
            weightedDenominator += conditionalOrderGrate;
            weightedSumOfWa += (conditionalOrderGrate*nd.getWa(q,p)/nd.getNa(q));
            weightedSumOfPa += (conditionalOrderGrate*nd.getPa(q,p)/nd.getNa(q));
            break;
          case 3:
            weightedDenominator += conditionalOrderWrate;
            weightedSumOfWa += (conditionalOrderWrate*nd.getWa(q,p)/nd.getNa(q));
            weightedSumOfPa += (conditionalOrderWrate*nd.getPa(q,p)/nd.getNa(q));
            break;
          case 4:
            weightedDenominator += conditionalOrderBrate;
            weightedSumOfWa += (conditionalOrderBrate*nd.getWa(q,p)/nd.getNa(q));
            weightedSumOfPa += (conditionalOrderBrate*nd.getPa(q,p)/nd.getNa(q));
            break;
          }
        }
      }
      nd.setWa(0,p,(weightedSumOfWa/weightedDenominator*nd.na));  
      nd.setPa(0,p,(weightedSumOfPa/weightedDenominator*nd.na));  
    }  
  }
  @Override
    void initialPlayouts(ArrayList<uctNode> nodes, int countMax) {
    for (uctNode nd : nodes) {
      // 仮定：onRGWBは設定済み
      //println(nd.id+":onRGWB={"+nd.onRGWB[1]+","+nd.onRGWB[2]+","+nd.onRGWB[3]+","+nd.onRGWB[4]+"}");
      nd.na=0;
      for (int p=1; p<5; p++) {
        nd.nx[p]=0;
        for (int q=0; q<5; q++){
          nd.setWa(q,p,0);
          nd.setPa(q,p,0);
        }
      }
      //println("uctMctsBrain:プレイアウトをcountMax回行う");
      for (int count=0; count<countMax; count++) {
        for (int q=1; q<5; q++) {
          if (nd.onRGWB[q]==false)   continue;//onRGWBでパスが決まっている者は行わない。
          subBoard.copyBdToBoard(nd.bd);
          playoutWinPoint = playoutToEnd(subBoard, Participants, q);//ここは次手番をqに限定
          qtyPlayouts ++;
          //waRには「積み上げ」、waには「平均化」
          playoutWinPoint.addWPToNode(nd, q); 
          backPropagateFromChanceNodeToNode(nd);
        }
      }
    }
    // 最善勝率より、かなり低い枝はカットする。-> 不採用
    // 優勝が決まっているときには、優勝を逃す可能性のある枝を切る。-> 不採用
  }
  void initialPlayoutForNewLeaf(uctNode node, int countMax){
    //println("uctMctsBrain:プレイアウトをcountMax回行う");
    for (int q=1; q<5; q++) {
      if (node.onRGWB[q]==false)   continue;//onRGWBでパスが決まっている者は行わない。
      ArrayList<uctNode> tmpNodes;
      switch(q){
        case 1: tmpNodes=node.childR;break;
        case 2: tmpNodes=node.childG;break;
        case 3: tmpNodes=node.childW;break;
        case 4: default: tmpNodes=node.childB;
      }
      for (uctNode leaf : tmpNodes){
        for (int count=0; count<countMax; count++) {
          int r = int(random(4))+1;
          subBoard.copyBdToBoard(leaf.bd);
          playoutWinPoint = playoutToEnd(subBoard, Participants, r);//ここは次手番をrに限定
          qtyPlayouts ++;
          //waRには「積み上げ」、waには「平均化」
          playoutWinPoint.addWPToNode(leaf, r); 
          backPropagateFromChanceNodeToNode(leaf);
          backPropagateFromNode(leaf);
        }
      }
    }
  }
  void backPropagateFromNode(uctNode leaf){
    uctNode nd = leaf;
    while (nd.depth>1 && nd != leaf.ancestor){
      uctNode ndParent = nd.parent;
      ndParent.setNa(nd.player, ndParent.no[nd.player]);
      for (int p=1; p<5; p++){
        ndParent.copyWo2Wa(nd.player, p);
        ndParent.copyPo2Pa(nd.player, p);
      }
      ArrayList<uctNode> tmpNodes=null;
      switch(nd.player){
        case 1: tmpNodes = ndParent.childR;break;
        case 2: tmpNodes = ndParent.childG;break;
        case 3: tmpNodes = ndParent.childW;break;
        case 4: default: tmpNodes = ndParent.childB;
      }
      for (uctNode node : tmpNodes){
        ndParent.addNa(nd.player, node.na);
        for (int p=1; p<5; p++){
          ndParent.addWa(nd.player, p, node.getWa(0,p));
          ndParent.addPa(nd.player, p, node.getPa(0,p));
        }
      }
      backPropagateFromChanceNodeToNode(ndParent);
      nd = nd.parent;
    }
  }
  @Override
    void setStartBoardAttackChance() {// start
  }
  boolean isPassChildrenList(uctNode nd, int _p) {//
    // 盤面ndで「色ｐがお立ち」になるかどうかのtrue/false//このアルゴリズムでよいかどうかを後でチェック。
    if (nd.depth==1) {
      if (nd.move==25) {
        if (nd.player==_p) {
          return true;
        }
        if (gameOptions.Absence0R==1 && nd.player==1) {
          return true;
        }
        if (gameOptions.Absence0G==1 && nd.player==2) {
          return true;
        }
        if (gameOptions.Absence0W==1 && nd.player==3) {
          return true;
        }
        if (gameOptions.Absence0B==1 && nd.player==4) {
          return true;
        }
      }
    }
    if (nd.ancestor.move==25) {
      if (nd.depth==2) {
        if (gameOptions.Absence1R==1 && _p==1) {
          return true;
        }
        if (gameOptions.Absence1G==1 && _p==2) {
          return true;
        }
        if (gameOptions.Absence1W==1 && _p==3) {
          return true;
        }
        if (gameOptions.Absence1B==1 && _p==4) {
          return true;
        }
      }
    } else {
      if (nd.depth==1) {
        if (gameOptions.Absence1R==1 && _p==1) {
          return true;
        }
        if (gameOptions.Absence1G==1 && _p==2) {
          return true;
        }
        if (gameOptions.Absence1W==1 && _p==3) {
          return true;
        }
        if (gameOptions.Absence1B==1 && _p==4) {
          return true;
        }
      }
    }
    return false;
  }

  @Override
    void setStartBoardRegular() {// start
    //println("uct:通常時、rootNodeに合法手をぶら下げる");
    for (int k=0; k<25; k++) {
      if (mainBoard.vp[k]>0) {
        uctNode newNode = new uctNode();
        // 自分自身が先祖// 親はいない
        newNode.setParameters(rootPlayer, k, //
          rootNode.id + (kifu.playerColCode[rootPlayer]+nf(k+1, 2)),
          1, newNode, null, false);//深さ１なので、player=rootPlayer
        newNode.setRootPlayer(rootPlayer);
        qtyNodes[0] ++;//ノード総数のカウント
        qtyNodes[1] ++;//深さ１ノードのカウント
        rootNode.legalMoves.add(newNode);//合法手リストに追加
        newNode.onRGWB = new boolean[5];//お立ちの設定
        for (int p=1; p<5; p++) {//チャンスノードにノードをぶら下げるかどうかのフラグ
          if ( isPassChildrenList(newNode, p)) newNode.onRGWB[p]=false;
          else newNode.onRGWB[p]=true;
        }
        mainBoard.copyBoardToSub(subBoard);
        subBoard.move(newNode.player, k);//一手進める
        subBoard.copyBoardToBd(newNode.bd);//盤面をノードへコピー
      }
    }
    //println("uctMctsBrain:passという選択肢");
    uctNode newNode = new uctNode();
    newNode.setParameters(rootPlayer, 25,
      rootNode.id+(":"+kifu.playerColCode[rootPlayer]+"26"),
      1, newNode, null, false);
    newNode.setRootPlayer(rootPlayer);
    qtyNodes[0] ++;
    qtyNodes[1] ++;
    rootNode.legalMoves.add(newNode);//ルートノードにぶら下げる
    newNode.onRGWB = new boolean[5];
    mainBoard.copyBoardToSub(subBoard);//ここは短縮化できるが、上との対照からこのままにしたほうがいい気がする。
    subBoard.copyBoardToBd(newNode.bd);
    for (int p=1; p<5; p++) {//チャンスノードにノードをぶら下げるかどうかのフラグ
      if (isPassChildrenList(newNode, p)) newNode.onRGWB[p]=false;
      else newNode.onRGWB[p]=true;
    }

    underCalculation=0;//計算厨であることを示すフラグ
    playoutCountPerQueue = int(3000/rootNode.legalMoves.size());//1回のコールで何回プレイアウトを行うかの見積もり。再設定せよ。
    for (uctNode nd : rootNode.legalMoves){
      addChildrenUnderChanceNodes(nd);
      initialPlayoutForNewLeaf(nd, 10);
      //for (uctNode leaf : nd.activeNodes){//計算の重複なので、省略可能。
      //  leaf.uctValue=leaf.UCBValue(/*leaf.player,*/nd.na);
      //}
    }
    //チャンスノードごとに一定数の試行プレイアウトを行う。最低10回×４くらいか。
  }
  void addChildrenUnderChanceNodes(uctNode node){
    for (int q=1; q<5; q++)
      node.no[q] = node.nx[q];
    for (int pq=0; pq<25; pq++){
      node.po[pq] = node.px[pq];
      node.wo[pq] = node.wx[pq];
    }
    node.childR=new ArrayList<uctNode>();
    node.childG=new ArrayList<uctNode>();
    node.childW=new ArrayList<uctNode>();
    node.childB=new ArrayList<uctNode>();
    for (int p=1; p<5; p++){
      mainBoard.copyBdToBoard(node.bd);
      mainBoard.buildVP(p);
      if (mainBoard.attackChanceP()){// addChildrenUnderChanceNodesAttackChance
        for (int k=0; k<25; k++){
          if (mainBoard.vp[k]>0){
            for (int kac=0; kac<25; kac++){
              if (mainBoard.s[kac].col>0 || k==kac){
                uctNode newNode=new uctNode();
              }
            }
          }
        }
      } else {// addChildrenUnderChanceNodesRegular
        for (int k=0; k<25; k++){
          if(mainBoard.vp[k]>0){
            uctNode newNode=new uctNode();
            newNode.rootPlayer = node.ancestor.player;
            newNode.id = node.id+kifu.playerColCode[p]+nf(k+1, 2);
            newNode.depth = node.depth+1;
            newNode.parent = node;
            newNode.ancestor = node.ancestor;
            switch(p){
            case 1: node.childR.add(newNode);break;
            case 2: node.childG.add(newNode);break;
            case 3: node.childW.add(newNode);break;
            case 4: node.childB.add(newNode);
            }
            assert node!=null;
            assert node.ancestor!=null;
            assert node.ancestor.activeNodes!=null;
            print("uct1:line390"+node.ancestor.activeNodes.size();)
            node.ancestor.activeNodes.add(newNode);
            mainBoard.copyBoardToSub(subBoard);
            subBoard.move(p,k);
            subBoard.copyBoardToBd(newNode.bd);
          }
        }
      }
    }
  }
  @Override
    void runMCAttackChance() {// loop
    underCalculation ++;//計算中表示のためのアルゴリズム
    if (underCalculation==3) 
      underCalculation=0;//繰り返し
  }
  @Override
    void runMCRegular() {// loop
    //トップスコアの手ノードから見て、３σ以上離れているものをbestMovesから除外して作業の対象から外す。
    //その上で、停止条件をstopIterationから決める。
    underCalculation ++;//計算中表示のためのアルゴリズム
    if (underCalculation==3) 
      underCalculation=0;//繰り返し
      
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

void uct1Simulator() {
  // UCB1手読み
  if (mySimulator==null) mySimulator = new UCT1Simulator();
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

    //} else if (simulationManager == sP.runMC) {
    //  if (mySimulator.mainBoard.attackChanceP()) {// アタックチャンス問題のとき
    //    mySimulator.runMCAttackChance();
    //  } else {
    //    mySimulator.runMCRegular();
    //  }
  }
  mySimulator.mainBoard.displaySimUct();// Uct1 ディスプレイ
  showDispTree();
}
