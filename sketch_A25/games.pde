//line 1480

import java.io.FileWriter;
//import java.io.IOException;
//import java.io.File;

void showReturnButton() { //
  float dx=utils.subL, dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // return ボタン
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonMenuText="[Return to menu]";
  text(buttonMenuText, dx, dy);
  buttonReturnToMenu.setLT(dx, dy, buttonMenuText);
}

void showScreenCapture() {
  float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace, dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // スクショ ボタン
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonScreenshotText="[Screenshot]";
  text(buttonScreenshotText, dx, dy);
  buttonSaveScreenShot.setLT(dx, dy, buttonScreenshotText);
}

void showSaveReplaceButton() { //
  float dx=utils.subL+utils.hSpace, dy=utils.subU+utils.mainH*1.5-utils.vStep+utils.hOffset;
  // return ボタン
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonSaveReplaceText="[Save & replace]";
  text(buttonSaveReplaceText, dx, dy);
  buttonSaveReplace.setLT(dx, dy, buttonSaveReplaceText);
}
void showSaveAppendButton() { //
  float dx=utils.subL+textWidth("[Save & replace] ")+utils.hSpace, dy=utils.subU+utils.mainH*1.5-utils.vStep+utils.hOffset;
  // return ボタン
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonSaveAppendText="[Save & append]";
  text(buttonSaveAppendText, dx, dy);
  buttonSaveAppend.setLT(dx, dy, buttonSaveAppendText);
}

void showSaveBoard() {
  float dx=utils.subL+textWidth("[Save & replace] [Save & append] ")+utils.hSpace, dy=utils.subU+utils.mainH*1.5-utils.vStep+utils.hOffset;
  // 保存 ボタン（ゲームでのみ使用）
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonSaveBoardText="[Save to last]";
  text(buttonSaveBoardText, dx, dy);
  buttonSaveBoard.setLT(dx, dy, buttonSaveBoardText);
}

void showSaveTree() {
  float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace+textWidth("[Screenshot]")+utils.hSpace;
  float dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // ゲーム木保存 ボタン（シミュレーターでのみ使用）
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonSaveTreeText="[Save Tree (csv)]";
  text(buttonSaveTreeText, dx, dy);
  buttonSaveTree.setLT(dx, dy, buttonSaveTreeText);
}

void showDispTree() {
  float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace+textWidth("[Screenshot]")+utils.hSpace+textWidth("[Save Tree (csv)]")+utils.hSpace;
  float dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // ゲーム木表示 ボタン（シミュレーター、UCTでのみ使用）
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonDispTreeText="[Disp Tree]";
  text(buttonDispTreeText, dx, dy);
  buttonDispTree.setLT(dx, dy, buttonDispTreeText);
}

void showPassButton() { //
  float dx=utils.subL+int(utils.mainW+utils.hSpace)*3.5, dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // pass ボタン（ゲームでのみ使用）
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonPassText="[Pass]";
  text(buttonPassText, dx, dy);
  buttonPass.setLT(dx, dy, buttonPassText);
}

void showMainBoardButton() {
  float dx=utils.mainL, dy=utils.mainU+utils.mainH*2.5;
  // メインボードをボタン扱いする。
  buttonMainBoard.left = dx;
  buttonMainBoard.top = dy;
  buttonMainBoard.wid = utils.mainW*5;
  buttonMainBoard.hei=utils.mainH*5;
}

void showUndoButton() { //
  float dx=utils.subL+int(utils.mainW+utils.hSpace)*3.5+textWidth("[Pass] "), dy=utils.subU+utils.mainH*1.5+utils.hOffset;
  // undo ボタン
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  String buttonUndoText="[Undo]";
  text(buttonUndoText, dx, dy);
  buttonUndo.setLT(dx, dy, buttonUndoText);
}

playerOrder order=new playerOrder();
class playerOrder {
  int type=0;
  int randomOrderCount;
  int loop=1;
  int fullRandom=0;
  int manual=1;
  int weightedRandom=3;
  int inTurn=4;
  int conditionalOrderRrate, conditionalOrderGrate, conditionalOrderWrate, conditionalOrderBrate ;
  playerOrder() {
    randomOrderCount=0;
    loop=1;
    conditionalOrderRrate=conditionalOrderGrate =conditionalOrderWrate =conditionalOrderBrate =1;
  }
  void init() {
    randomOrderCount=0;
    if (type==fullRandom) {
      loop=1;
    } else if (type==weightedRandom) {
      conditionalOrderRrate=gameOptions.conditionalOrderRrate ;
      conditionalOrderGrate =gameOptions.conditionalOrderGrate ;
      conditionalOrderWrate =gameOptions.conditionalOrderWrate ;
      conditionalOrderBrate =gameOptions.conditionalOrderBrate ;
    } else if (type==inTurn) {
      randomOrderCount=int(random(4)+1);
    }
  }

  int getNext() {
    int next=0;
    if (type==fullRandom || type==manual) {
      next = int(random(4))+1;
    } else if (type==weightedRandom) {
      int p= int(random(conditionalOrderRrate+conditionalOrderGrate +conditionalOrderWrate +conditionalOrderBrate ));
      if (p<conditionalOrderRrate) next = 1;
      else if (p<conditionalOrderRrate+conditionalOrderGrate ) next = 2;
      else if (p<conditionalOrderRrate+conditionalOrderGrate +conditionalOrderWrate ) next = 3;
      else next = 4;
    } else if (type==inTurn) {
      next = (randomOrderCount-1)%4 + 1;
      randomOrderCount ++;
    }
    if (next<1 || next>4){
      println("getNext@playerOrder returns "+next+"out of bound. Order type is"+type);
    next=int(random(4))+1;  
    }
    return next;
  }
}

void backgroundHeader() {
  stroke(255);
  fill(255);
  rect(0, 0, utils.mainU-1, utils.mainW*10);
}

void showGames() {
  if (managerPhase==mP.GameStart) {
    //println("ゲームモードのプレイヤー初期化");
    for (int p=1; p<=4; p++) {
      int switchValue = 0;
      switch(p) {
      case 1:
        switchValue=gameOptions.gamePlayer1;
        break;
      case 2:
        switchValue=gameOptions.gamePlayer2;
        break;
      case 3:
        switchValue=gameOptions.gamePlayer3;
        break;
      default:
        switchValue=gameOptions.gamePlayer4;
        break;
      }
      String pp = str(p);
      switch(switchValue) {
      case 0:
        game.participants[p] = new player(p, "human"+pp, brainType.Human);
        break;
      case 3:
        game.participants[p] = new player(p, "ucb"+pp, brainType.UCB1);
        break;
      case 4:
        game.participants[p] = new player(p, "uct"+pp, brainType.UCTE10D4);
        break;
      case 5:
        game.participants[p] = new player(p, "p-uct"+pp, brainType.UCTD4P1);
        break;
      case 6:
        game.participants[p] = new player(p, "p-para"+pp, brainType.UCTD4P1Para);
        break;
      default:
        game.participants[p] = new player(p, "random1", brainType.Random);
        break;//brainType.Heuristic1, brainType.Heuristic2
      }
    }
    utils.gameMainBoard.attackChanceP=false;//アタックチャンス終了フラグはいったん寝せておく
    game.previousPlayer=0;
    //println("gameモードの盤面初期化");
    if (gameOptions.StartBoardId==0) {// カラ盤面から始める
      utils.gameMainBoard.clearCol();
      utils.gameMainBoard.clearMarked();
      game.nextPlayer=0;//最初のプレーヤーは決めない。
      kifu.kifuValid=true;// １つ１つの棋譜ファイルを出力します。
      kifu.mmddhhmm = nf(month(), 2) + nf(day(), 2) + "-" + nf(hour(), 2) + nf(minute(), 2);
      File folder = new File(sketchPath("kifu/kifu"+ kifu.mmddhhmm));
      if (!folder.exists()) {
        folder.mkdirs();
        println("フォルダを作成しました。"+folder.getAbsolutePath());
      }
      // 特に保存ファイル名が指定されていなければ、自分でフォルダを作って、そこに保存する。
      kifu.kifuFullPath = folder.getAbsolutePath() + "\\" + kifu.mmddhhmm+"_";
    } else {// 途中盤面から始める
      int now = gameOptions.StartBoardId%simulatorStartBoard.size();
      // println("mP.GameStart:盤面をDBからコピーする");
      int remaining=0;
      for (int k=0; k<25; k++) {
        int c=simulatorStartBoard.get(now).theArray[k];
        utils.gameMainBoard.setCol(k, c);
        if (c==0) {
          remaining ++;
        }
      }
      if (remaining<=4) {// 空きパネルが４枚以下なら、黄色の有無に関わらずアタックチャンス後。
        //println("mP.GameStart:空きパネルが４枚以下");
        utils.gameMainBoard.attackChanceP=true;//アタックチャンス終了フラグをたてる
      }
      utils.gameMainBoard.clearMarked();
      game.nextPlayer = simulatorStartBoard.get(now).nextPlayer;//最初のプレーヤーは事前に決まっている。
      kifu.kifuValid=false;
      kifu.kifuFullPath="";
      // この場合には、初期盤面以前の着手は存在しない。（想定もしない。）
      // 初期盤面以降の着手（の束）を一つのcsvファイルに保存する
      kifu.mmddhhmm = nf(month(), 2) + nf(day(), 2) + "-" + nf(hour(), 2) + nf(minute(), 2);
      File folder = new File(sketchPath("kifu/kifu"+ kifu.mmddhhmm));
      if (!folder.exists()) {
        folder.mkdirs();
        println("フォルダを作成しました。"+folder.getAbsolutePath());
      }
      kifu.csvPath = folder.getAbsolutePath() + "\\" + "csv"+ kifu.mmddhhmm+".csv";
    }
    // 全員人間の場合には、エディットモードに入る。
    if (gameOptions.gamePlayer1==0 && gameOptions.gamePlayer2==0 && gameOptions.gamePlayer3==0 && gameOptions.gamePlayer4==0) {
      game.editMode = true;
      game.editBoard=new ArrayList<board>();
      board tmpNewBoard=new board();
      utils.gameMainBoard.copyBoardToSub(tmpNewBoard);
      game.editBoard.add(tmpNewBoard);
    } else {
      game.editMode=false;
      game.editBoard=null;
    }
    kifu.string="";// 初期盤面以降の着手をここに記録する。
    // 手番のルールを初期化
    order.type=gameOptions.playerOrder ;
    order.init();
    //盤面を一度表示
    background(255);
    utils.gameMainBoard.displayGame();
    for (int p = 1; p<=4; p++) {
      game.participants[p].displayGame();//
    }
    showReturnButton();
    showScreenCapture();
    showPassButton();
    managerPhase=mP.WaitChoosePlayer;// show setting and wait start
  } else if (managerPhase==mP.WaitChoosePlayer) {
    if (gameOptions.playerOrder  == 0 || gameOptions.playerOrder  == 3 || gameOptions.playerOrder  == 4) {
      game.nextPlayer = order.getNext();// 次の手番を決める //
      for (int p = 1; p<=4; p++) {
        game.participants[p].turn = false;
      }
      game.participants[game.nextPlayer].turn = true;
      managerPhase = mP.AfterChoosePlayer;
    }
    background(255);
    utils.gameMainBoard.displayGame();
    for (int p = 1; p<=4; p++) {
      game.participants[p].displayGame();//
    }
    if (game.editMode) {
      showSaveReplaceButton();
      showSaveAppendButton();
      showSaveBoard();
      if (game.editBoard.size()>1) {
        showUndoButton();
      }
    }
    showReturnButton();
    showScreenCapture();
    showSaveBoard();
    //棋譜の表示
    fill(0);
    textAlign(LEFT, CENTER);
    textSize(utils.fontSize*0.6);
    text(kifu.string, utils.subL, utils.subU + utils.mainH + utils.hOffset);     //残り枚数のカウントと分岐処理
    //managerPhase = mP.AfterChoosePlayer;
  } else if (managerPhase==mP.AfterChoosePlayer) {
    // from game.nextPlayer, set the player's turn
    // 特にすることはなし。
    //println("mP.AfterChoosePlayer:game.nextPlayer="+game.nextPlayer);
    if (1<= game.nextPlayer && game.nextPlayer<=4 ) {
      managerPhase = mP.BeforeMoving;
    } else {
      print("ERROR:WaitChoosePlayer@draw");
      managerPhase = mP.ErrorStop;
    }
  } else if (managerPhase==mP.BeforeMoving) {
    //println("mP.BeforeMoving");
    if (game.participants[game.nextPlayer].myBrain!=brainType.Human) {// non-human player uses algorithm
      managerPhase = mP.OnMoving;
    } else if (game.participants[game.nextPlayer].myBrain==brainType.Human) {// Human player uses mouse click
      // 着手可能地点にマークを表示する
      utils.gameMainBoard.buildVP(game.nextPlayer);
      for (int i=0; i<25; i++) {
        if (utils.gameMainBoard.vp[i]>0) {
          utils.gameMainBoard.s[i].marked=game.nextPlayer;
        }
      }
      managerPhase = mP.OnMoving;
    }
  } else if (managerPhase == mP.OnMoving) {
    // とりま画面表示
    background(255);
    utils.gameMainBoard.displayGame();
    for (int p = 1; p<=4; p++) {
      game.participants[p].displayGame();//
    }
    showReturnButton();
    showScreenCapture();
    showSaveBoard();
    showPassButton();
    if (game.editMode) {
      showSaveReplaceButton();
      showSaveAppendButton();
      showSaveBoard();
      if (game.editBoard.size()>1) {
        showUndoButton();
      }
    }
    // CPUのときのムーブ処理
    //println("mP.BeforeMoving");
    if (game.participants[game.nextPlayer].myBrain!=brainType.Human) {// call strategy algorithm
      //println(game.nextPlayer,game.participants[game.nextPlayer].myBrain);
      utils.gameMainBoard.copyBoardToSub(game.participants[game.nextPlayer].myBoard);// copy a current board to the player's.
      //for (int k=0;k<25;k++) print(game.participants[game.nextPlayer].myBoard.s[k].col);
      //println();
      int attack = game.participants[game.nextPlayer].callBrain();
      println(attack);
      if (attack==-2) {// refrainのコード
        //print("["+attack+"]");
      } else {
        kifu.string += (kifu.playerColCode[game.nextPlayer]+nf(attack+1, 2));
        utils.gameMainBoard.buildVP(game.nextPlayer);
        if (attack==25) {
          // パスを選択
          managerPhase = mP.AfterMoving;
          game.participants[game.nextPlayer].noPass+=2;// 向こう２ターンはパス禁止
        } else if (utils.gameMainBoard.vp[attack]>0) {
          utils.gameMainBoard.move(game.nextPlayer, attack);// 着手可能ならば着手する
          game.participants[game.nextPlayer].noPass = max(0, game.participants[game.nextPlayer].noPass-1);
          managerPhase = mP.AfterMoving;
        } else {
          println("ERROR:OnMoving@draw");
          print("ボード：");
          for (int kki=0; kki<5; kki++) {
            for (int kkj=0; kkj<5; kkj++) {
              print(" "+utils.gameMainBoard.s[kkj+kki*5].col);
            }
            print(":");
          }
          println();
          println("kifu: "+kifu.string);
          println("attack: "+attack);
          managerPhase = mP.ErrorStop;
        }
      }
    }
  } else if (managerPhase==mP.AfterMoving) {
    //とりま表示
    background(255);
    utils.gameMainBoard.displayGame();
    for (int p = 1; p<=4; p++) {
      game.participants[p].displayGame();//
    }
    showReturnButton();
    showScreenCapture();
    showSaveBoard();
    if (game.editMode) {
      showSaveReplaceButton();
      showSaveAppendButton();
      showSaveBoard();
      if (game.editBoard.size()>1) {
        showUndoButton();
      }
    }
    int remain05 = 0;
    int remain0 =0;
    for (int i=0; i<25; i++) {
      if (utils.gameMainBoard.getCol(i)==0) {
        remain0 ++;
        remain05 ++;
      } else if (utils.gameMainBoard.getCol(i)==5) {
        remain05 ++;
      }
    }
    if (remain05 == 0) {
      managerPhase = mP.GameEnd;
    } else if (utils.gameMainBoard.attackChanceP==false && remain05 == 4 && remain0 == 4) {// アタックチャンス（着手後に色を消すことができる。）
      utils.gameMainBoard.attackChanceP=true;
      managerPhase = mP.BeforeAttackChance;
    } else {
      managerPhase = mP.WaitChoosePlayer;
    }
  } else if (managerPhase==mP.GameEnd) {///////mP.GameEnd
    background(255);
    for (int p = 1; p<=4; p++) {
      game.participants[p].displayGame();
    }
    showReturnButton();
    showScreenCapture();
    if (game.editMode) {
      showSaveReplaceButton();
      showSaveAppendButton();
      showSaveBoard();
      //if (game.editBoard.size()>1){
      //  showUndoButton();
      //}//ゲームが終わったら、undoできない。
    }
    utils.gameMainBoard.playoutCount ++;
    // スコア計算
    int[] count=new int[5];
    int[] Pt1 = new int[5];
    int[] Pt2 = new int[5];
    for (int p = 1; p<=4; p++) {
      for (int k=0; k<25; k++) {
        if (utils.gameMainBoard.getCol(k)==p) {
          count[p] ++;
        }
      }
    }
    for (int p = 1; p <= 4; p ++) {
      for (int q = 1; q <= 4; q ++) {
        if (count[p] > count[q]) Pt1[p] ++;
        if (count[p] >= count[q]) Pt2[p] ++;
      }
    }
    for (int p = 1; p <= 4; p ++) {
      if (Pt2[p]==4) {// win
        game.participants[p].score += (1.0/ (Pt2[p]-Pt1[p]));
      }
    }
    // 棋譜を保存
    if (kifu.kifuValid) {// 空白状態からのゲーム
      String kifuFilePath;
      kifuFilePath=kifu.kifuFullPath + nf(utils.gameMainBoard.playoutCount, 4)+".kifu";
      //
      String[] lines = new String[1];
      lines[0] = kifu.string;
      saveStrings(kifuFilePath, lines);
    } else {// 初期状態指定からのゲーム
      if (kifu.string!="") {
        //PrintWriter writer = new PrintWriter(new FileWriter(kifu.csvPath, true)); // 追記モード
        try {
          FileWriter writer = new FileWriter(kifu.csvPath, true);
          writer.write(kifu.string+","+count[game.nextPlayer]+","+(Pt2[game.nextPlayer]==4)+"\n");
          writer.close();
        }
        catch (IOException e) {
          println("error"+e.getMessage());
        }
      }
    }
    game.nextPlayer = simulatorStartBoard.get(gameOptions.StartBoardId).nextPlayer;
    // 繰り返し判定
    if (utils.gameMainBoard.playoutCount == gameOptions.numGames  ) {
      // 結果の表示
      background(255);
      utils.gameMainBoard.displayGame();
      for (int p = 1; p<=4; p++) {
        game.participants[p].displayGame();
      }
      showReturnButton();
      showScreenCapture();
      if (game.editMode) {
        showSaveReplaceButton();
        showSaveAppendButton();
        showSaveBoard();
        if (game.editBoard.size()>1) {
          showUndoButton();
        }
      }
      fill(0);
      textAlign(LEFT, CENTER);
      textSize(utils.fontSize*0.6);
      text(kifu.string, utils.subL, utils.subU + utils.mainH + utils.hOffset);     //残り枚数のカウントと分岐処理
      save(kifu.kifuFullPath+".png");//save("screenshot.png");
      // 棋譜文字列の初期化
      kifu.string="";
      managerPhase = mP.Halt;
    } else {
      if (gameOptions.StartBoardId==0) {
        utils.gameMainBoard.clearCol();
        utils.gameMainBoard.clearMarked();
        game.nextPlayer=0;
        kifu.kifuValid=true;
        utils.gameMainBoard.attackChanceP=false;
      } else {
        // utils.gameMainBoard.clearCol();
        int remaining=0;
        int now = gameOptions.StartBoardId%simulatorStartBoard.size();
        utils.gameMainBoard.attackChanceP=false;
        utils.gameMainBoard.clearMarked();
        for (int k=0; k<25; k++) {
          int c = simulatorStartBoard.get(now).theArray[k];
          utils.gameMainBoard.setCol(k, c);
          if (c==0) {
            remaining ++;
          }
          //if (c==5) {
          //  utils.gameMainBoard.attackChanceP=true;
          //}
        }
        if (remaining<=4) {
          utils.gameMainBoard.attackChanceP=true;
        }
        game.nextPlayer = simulatorStartBoard.get(now).nextPlayer;
        kifu.kifuValid=false;
      }
      // 棋譜文字列の初期化
      kifu.string="";
      order.init();
      managerPhase = mP.WaitChoosePlayer;
    }
    ///////mP.GameEndここまで
  } else if (managerPhase==mP.BeforeAttackChance) {///////mP.BeforeAttackChance
    //人間のプレーのときには、アタックチャンスで消せる枠にマークを付ける
    if (game.participants[game.nextPlayer].myBrain==brainType.Human) {
      for (int i=0; i<25; i++) {
        if (1 <= utils.gameMainBoard.s[i].col && utils.gameMainBoard.s[i].col <= 4) {
          utils.gameMainBoard.s[i].marked=game.nextPlayer;
        } else {
          utils.gameMainBoard.s[i].marked=0;
        }
      }
      utils.gameMainBoard.displayGame();
    }
    managerPhase=mP.OnAttackChance;
  } else if (managerPhase==mP.OnAttackChance) {//
    // CPU ならば、callAttackChanceを実行
    // 選ばれた箇所を黄色（コード５）へ変更
    // 人ならば、マウスクリック入力待ち
    if (game.participants[game.nextPlayer].myBrain!=brainType.Human) {
      utils.gameMainBoard.copyBoardToSub(game.participants[game.nextPlayer].myBoard);
      int attack = game.participants[game.nextPlayer].callAttackChance();
      if (1 <= utils.gameMainBoard.s[attack].col && utils.gameMainBoard.s[attack].col <= 4) {
        utils.gameMainBoard.s[attack].col=5;
      }
      String strAttack=str(attack+1);
      if (strAttack.length()<2) {
        kifu.string += (kifu.playerColCode[5]+"0"+strAttack);
      } else {
        kifu.string += (kifu.playerColCode[5]+strAttack);
      }
      // 結果の表示
      background(255);
      utils.gameMainBoard.displayGame();
      for (int p = 1; p<=4; p++) {
        game.participants[p].displayGame();
      }
      showReturnButton();
      showScreenCapture();
      if (game.editMode) {
        showSaveReplaceButton();
        showSaveAppendButton();
        showSaveBoard();
        if (game.editBoard.size()>1) {
          showUndoButton();
        }
      }
      managerPhase=mP.AfterAttackChance;
    }
  } else if (managerPhase==mP.AfterAttackChance) {//
    for (int i=0; i<25; i++) {
      utils.gameMainBoard.s[i].marked=0;
    }
    //
    managerPhase=mP.WaitChoosePlayer;
  } else if (managerPhase==mP.Halt) {// 停止状態
    ;
  }
}

void mousePressedGame() {// ゲーム中のキーボード待ちの処理
  if (buttonReturnToMenu.mouseOn()) {//　メニューに戻る、をクリックされたとき
    displayManager = dP.onContents;
    managerPhase=mP.GameStart;
    return;
  } else if (buttonSaveScreenShot.mouseOn()) {//　スクリーンショットをクリックされたとき
    selectOutput("スクリーンショットを保存", "saveScreenShotSelected");
  } else if (buttonSaveBoard.mouseOn()) {// 盤面保存をクリックしたとき
    int[] tmpBoard = new int[25];
    for (int k=0; k<25; k++) {
      tmpBoard[k]=utils.gameMainBoard.s[k].col;
    }
    simulatorStartBoard.add (new startBoard(tmpBoard, game.nextPlayer));
    float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace+textWidth("[Save screenshot]")+utils.hSpace+textWidth("[Save board]")+utils.hSpace, dy=utils.subU+utils.mainH+30;
    text("saved", dx, dy);
  } else if (buttonSaveReplace.mouseOn()) {//編集モードで、盤面を置き換えるをクリックしたとき
    if (game.editMode) {
      println("save replace");
      int now = gameOptions.StartBoardId%simulatorStartBoard.size();
      int[] tmpBoard = new int[25];
      for (int k=0; k<25; k++) {
        tmpBoard[k]=utils.gameMainBoard.s[k].col;
      }
      simulatorStartBoard.remove(now);
      simulatorStartBoard.add (now, new startBoard(tmpBoard, game.nextPlayer));
      println("replace completes ("+now+")");
      float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace+textWidth("[Screenshot]")+utils.hSpace, dy=utils.subU+utils.mainH+30;
      text("saved", dx, dy);
    }
  } else if (buttonSaveAppend.mouseOn()) {//編集モードで、盤面を追加するをクリックしたとき
    if (game.editMode) {
      int now = gameOptions.StartBoardId%simulatorStartBoard.size();
      println("save append");
      int[] tmpBoard = new int[25];
      for (int k=0; k<25; k++) {
        tmpBoard[k]=utils.gameMainBoard.s[k].col;
      }
      simulatorStartBoard.add (now+1, new startBoard(tmpBoard, game.nextPlayer));
      println("replace completes ("+(now+1)+")");
      float dx=utils.subL+textWidth("[Return to menu]")+utils.hSpace+textWidth("[Screenshot]")+utils.hSpace, dy=utils.subU+utils.mainH+30;
      text("saved", dx, dy);
    }
  } else if (buttonUndo.mouseOn()) {//編集モードで、undoをクリックしたとき
    if (game.editMode) {
      println("undo");
      if (game.editBoard.size()>1) {
        // game.editBoardの最後の一つを消す
        int lastId=game.editBoard.size()-1;
        game.editBoard.remove(lastId);
        // utils.gameMainBoardを更新する。
        game.editBoard.get(lastId-1).copyBoardToSub(utils.gameMainBoard);
        //処々の調整を行う。
        int kifuStringLength = kifu.string.length();
        if (kifuStringLength>=3 && kifu.string.charAt(kifuStringLength-3) == 'Y') {
          if (kifuStringLength>=6)
            kifu.string = kifu.string.substring(0, kifuStringLength-6);
          utils.gameMainBoard.attackChanceP=false;
        } else {
          if (kifuStringLength>=3)
            kifu.string = kifu.string.substring(0, kifuStringLength-3);
        }
        // 表示を修正する。
        for (int k=0; k<25; k++) {
          utils.gameMainBoard.s[k].marked=0;
        }
        background(255);
        utils.gameMainBoard.displayGame();
        for (int p = 1; p<=4; p++) {
          game.participants[p].displayGame();
        }
        showReturnButton();
        showScreenCapture();
        showSaveBoard();
        if (game.editMode) {
          showSaveReplaceButton();
          showSaveAppendButton();
          showSaveBoard();
          if (game.editBoard.size()>1) {
            showUndoButton();
          }
        }
        managerPhase=mP.WaitChoosePlayer;
      }
    }
  } else if (managerPhase==mP.WaitChoosePlayer) {// 次の手番がマニュアル指定のとき
    if (gameOptions.playerOrder  == 1) {// マウスクリックで次の手番を指定する
      for (int p = 1; p<=4; p++) { //
        if (game.participants[p].mouseOn(0)) {
          game.nextPlayer = p;
          break;
        }
      }
      if (1<=game.nextPlayer && game.nextPlayer<=4) {
        for (int p = 1; p<=4; p++) {
          game.participants[p].turn = false;
        }
        game.participants[game.nextPlayer].turn = true;
        //println("nextplayer is "+game.nextPlayer);
        managerPhase = mP.AfterChoosePlayer;
        utils.gameMainBoard.displayGame();
      }
    }
  } else if (managerPhase==mP.OnMoving && game.participants[game.nextPlayer].myBrain==brainType.Human) {// 人がプレイするとき
    int attack=0;
    int mx = int((mouseX-utils.mainL)/utils.mainW);
    int my = int((mouseY-utils.mainU)/utils.mainH);
    if ((0<=mx && mx<=4) && (0<=my && my<=4)) {
      attack= mx+my*5;
      utils.gameMainBoard.buildVP(game.nextPlayer);
      boolean ACP=false;
      if (utils.gameMainBoard.attackChanceP()) ACP=true;
      if (utils.gameMainBoard.vp[attack]>0) {
        // クリックが有効だとわかったので、着手を処理する
        String strAttack=str(attack+1);
        if (strAttack.length()<2) {
          kifu.string += (kifu.playerColCode[game.nextPlayer]+"0"+strAttack);
        } else {
          kifu.string += (kifu.playerColCode[game.nextPlayer]+strAttack);
        }
        utils.gameMainBoard.move(game.nextPlayer, attack);
        //
        for (int i=0; i<25; i++) {
          utils.gameMainBoard.s[i].marked=0;
        }
        game.participants[game.nextPlayer].noPass = max(0, game.participants[game.nextPlayer].noPass-1);

        for (int p = 1; p<=4; p++) {
          game.participants[p].turn = false;
        }
        background(255);
        utils.gameMainBoard.displayGame();
        for (int p = 1; p<=4; p++) {
          game.participants[p].displayGame();//
        }
        // edit modeならではの作業
        if (game.editMode) {
          if (ACP) {
            print("thru here, cause of Attack chnace::");
          } else {
            board tmpNewBoard = new board();
            utils.gameMainBoard.copyBoardToSub(tmpNewBoard);
            game.editBoard.add(tmpNewBoard);
            println("new board has been recorded.");
          }
          showSaveReplaceButton();
          showSaveAppendButton();
          showSaveBoard();
          if (game.editBoard.size()>1) {
            showUndoButton();
          }
        }
        showReturnButton();
        showScreenCapture();
        showPassButton();
        managerPhase = mP.AfterMoving;
      }
    } else if (buttonPass.mouseOn() && game.participants[game.nextPlayer].noPass==0) {
      kifu.string += (kifu.playerColCode[game.nextPlayer]+"26");
      for (int i=0; i<25; i++) {
        utils.gameMainBoard.s[i].marked=0;
      }
      game.participants[game.nextPlayer].noPass ++;
      managerPhase = mP.AfterMoving;
      for (int p = 1; p<=4; p++) {
        game.participants[p].turn = false;
      }
      background(255);
      utils.gameMainBoard.displayGame();
      for (int p = 1; p<=4; p++) {
        game.participants[p].displayGame();//
      }
      showReturnButton();
      showScreenCapture();
      showPassButton();
      if (game.editMode) {
        board tmpNewBoard = new board();
        utils.gameMainBoard.copyBoardToSub(tmpNewBoard);
        game.editBoard.add(tmpNewBoard);
        println("new board has been recorded.");
        showSaveReplaceButton();
        showSaveAppendButton();
        showSaveBoard();
        if (game.editBoard.size()>1) {
          showUndoButton();
        }
      }
    }
  } else if (managerPhase==mP.OnAttackChance) {
    if (game.participants[game.nextPlayer].myBrain==brainType.Human) {// 人がアタックチャンスで消すとき
      int mx = int((mouseX-utils.mainL)/utils.mainW);
      int my = int((mouseY-utils.mainU)/utils.mainH);
      if ((0<=mx && mx<=4) && (0<=my && my<=4)) {
        int attack = mx+my*5;
        String strAttack = str(attack+1);
        if (strAttack.length()<2) {
          kifu.string += ("Y"+"0"+strAttack);
        } else {
          kifu.string += ("Y"+strAttack);
        }
        if (1 <= utils.gameMainBoard.s[attack].col && utils.gameMainBoard.s[attack].col <= 4) {
          utils.gameMainBoard.s[attack].col=5;
          for (int i=0; i<25; i++) {
            utils.gameMainBoard.s[i].marked=0;
          }
          //ここでエディットモードのときには盤面を保存。
          if (game.editMode) {
            board tmpNewBoard = new board();
            utils.gameMainBoard.copyBoardToSub(tmpNewBoard);
            game.editBoard.add(tmpNewBoard);
            println("new board has been recorded.");
          }
          managerPhase = mP.AfterAttackChance;
        }
      }
    }
  }
}
