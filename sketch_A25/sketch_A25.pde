//一般的な課題：人数を減らすオプションをつけるかどうか。
//一般的な課題：JSへ移植するかどうか。
//ファイル名に全角文字があるとき、createFontを実行せよ、とでる。

import javax.swing.JOptionPane; //
import org.apache.commons.math3.random.MersenneTwister;

//MersenneTwister mt;
void setup() {
  size(960, 960);
  //int randomSeed = 1;
  //mt = new MersenneTwister(MTseed);
  frameRate(10000);//draw()の実行をできるだけ早く繰り返す
  utils=new globals();
  utils.setups();
  contents = new contents();
  simulator.mainBoard = new board();
  simulator.subBoard = new board();
  game.participants = new player[5];
  game.participants[0] = null;
  managerPhase = mP.GameStart;
  gameOptions.init();// utils.pde
  initButtons();// button
  simulatorStartBoard = new ArrayList<startBoard>();
  initStartBoard();
  
}

void draw() {  
  if (displayManager == dP.onSimulator) {// シミュレーション
    frameRate(10000);
    showSimulator();
  } else if (displayManager == dP.onGame) {// ゲーム進行
    frameRate(10000);
    showGames();
  } else if (displayManager == dP.onContents) {
    frameRate(100);
    contents.show();
  } else if (displayManager == dP.onTree){
    frameRate(100);
    tree.show();
  } else if (displayManager == dP.onExperiment){
    frameRate(10000);
    showExperiment();
  } else if (displayManager == dP.onExperimentalSimulator){
    frameRate(10000);
    showExpSim();
  }
}



void mousePressed() {
  if (displayManager == dP.onContents) {
    if (gameOptions.gameMode==0) {// game のメニュー画面
      for (button b : buttons) {
        if (b.mouseOn()) {//メニューをクリックすると選択される。
          if (b.dictKey == buttonId.gameMode) gameOptions.gameMode=1;
          else if (b.dictKey == buttonId.gamePlayer1) gameOptions.gamePlayer1=b.dictInt;
          else if (b.dictKey == buttonId.gamePlayer2) gameOptions.gamePlayer2=b.dictInt;
          else if (b.dictKey == buttonId.gamePlayer3) gameOptions.gamePlayer3=b.dictInt;
          else if (b.dictKey == buttonId.gamePlayer4) gameOptions.gamePlayer4=b.dictInt;
          else if (b.dictKey == buttonId.playerOrder) gameOptions.playerOrder=b.dictInt;
          else if (b.dictKey == buttonId.conditionalOrderRrate && gameOptions.conditionalOrderRrate ==game.conditionalOrderRrate){
            if((game.conditionalOrderRrate++)==6) game.conditionalOrderRrate=1;
            gameOptions.conditionalOrderRrate = game.conditionalOrderRrate;
          } else if (b.dictKey == buttonId.conditionalOrderGrate && gameOptions.conditionalOrderGrate ==game.conditionalOrderGrate ){
            if((game.conditionalOrderGrate++)==6) game.conditionalOrderGrate =1;
            gameOptions.conditionalOrderGrate = game.conditionalOrderGrate;
          } else if (b.dictKey == buttonId.conditionalOrderWrate && gameOptions.conditionalOrderWrate ==game.conditionalOrderWrate ){
            if((game.conditionalOrderWrate++) ==6) game.conditionalOrderWrate =1;
            gameOptions.conditionalOrderWrate = game.conditionalOrderWrate ;
          } else if (b.dictKey == buttonId.conditionalOrderBrate && gameOptions.conditionalOrderBrate ==game.conditionalOrderBrate ){
            if((game.conditionalOrderBrate++)==6) game.conditionalOrderBrate =1;
            gameOptions.conditionalOrderBrate = game.conditionalOrderBrate ;
          } else if (b.dictKey == buttonId.numGames && b.dictInt==1){
            gameOptions.numGames = 1;
          } else if (b.dictKey == buttonId.numGames && b.dictInt==game.times10){
            if (gameOptions.numGames ==game.times10){
              game.times10 += 10;
              if (game.times10 == 100) game.times10 = 10;
            }
            gameOptions.numGames = game.times10; //<>// //<>// //<>//
          } else if (b.dictKey == buttonId.numGames && b.dictInt==game.times100/* && */){
            if (gameOptions.numGames ==game.times100){
              game.times100 += 100;
              if (game.times100 == 1000) game.times100 = 100;
            }
            gameOptions.numGames = game.times100;
          } else if (b.dictKey == buttonId.numGames && b.dictInt==game.times1000/* && */){
            if (gameOptions.numGames ==game.times1000){
              game.times1000 += 1000;
             if (game.times1000 == 11000) game.times1000 = 1000;
            }
            gameOptions.numGames = game.times1000;
          } else if (b.dictKey == buttonId.playoutPolicy) {
            gameOptions.playoutPolicy=b.dictInt;
          } else if (b.dictKey == buttonId.START) {
            displayManager = dP.onGame;
            managerPhase = mP.GameStart;
            utils.gameMainBoard.playoutCount=0;
          } else if (b.dictKey == buttonId.Experiment) {
            displayManager = dP.onExperiment;
            managerPhase = mP.PrepareGame;
          }else if (b.dictKey == buttonId.NewList) {
            simulatorStartBoard.clear();
            simulatorStartBoard.add(startBoard0);
          }else if (b.dictKey == buttonId.OpenFile) {
            selectInput("読み込むファイルを選択してください", "openFileSelected");
          }else if (b.dictKey == buttonId.SaveFile) {
            selectOutput("保存先を選択してください", "saveFileSelected");
          }else if (b.dictKey == buttonId.DeleteFromList) {
            if (gameOptions.StartBoardId!=0) {
              // イエスノーダイアログを表示
              int response = JOptionPane.showConfirmDialog(null, "盤面 "+(gameOptions.StartBoardId)+" を消去しますか？", "消去の確認", JOptionPane.YES_NO_OPTION);
              // ユーザーの応答を確認
              if (response == JOptionPane.YES_OPTION) {
                simulatorStartBoard.remove(gameOptions.StartBoardId);
              }
            }
          } else if (b.dictKey == buttonId.KifuFolder) {
            selectOutput("棋譜を保存する場所を選択してください", "saveKifuFileSelected");
          } 
          return;
        }
      }
      if (buttonPrevBoard.mouseOn()) {//previous board
        int total = simulatorStartBoard.size();
        gameOptions.StartBoardId = (gameOptions.StartBoardId + total - 1)% total;
      } else if (buttonNextBoard.mouseOn()) {//next board
        int total = simulatorStartBoard.size();
        gameOptions.StartBoardId = (gameOptions.StartBoardId + 1)% total;
      }
      return ;
    }
    if (gameOptions.gameMode ==1) {// simulator のメニュー画面
      for (button b : buttons) {
        if (b.mouseOn()) {
          if (b.dictKey==buttonId.gameMode) {
            gameOptions.gameMode = 0;
          } else if (b.dictKey==buttonId.simStrategy){
            gameOptions.simStrategy=b.dictInt;
            if (b.dictInt==1){
              gameOptions.playoutCount=2;
            } else if (b.dictInt==2) {
              gameOptions.playoutCount=12;
            } else if (b.dictInt==3) {
              gameOptions.playoutCount=21;
            }
          } else if (b.dictKey==buttonId.playoutCount){
            gameOptions.playoutCount=b.dictInt;
            if (b.dictInt==25) {
              gameOptions.expandThreshold=10;
              gameOptions.depthMax=4;
              gameOptions.useEarlyStopRule=1;
            } else if (b.dictInt==26 || b.dictInt==28){
              gameOptions.pruning=1; 
            } else if (b.dictInt==27 || b.dictInt==29){
              gameOptions.pruning=2; 
            } else if (b.dictInt==21 || b.dictInt==22 || b.dictInt==23 || b.dictInt==24){
              gameOptions.pruning=999; 
            }
          } else if (b.dictKey==buttonId.conditionalOrderRrate){
            if (gameOptions.conditionalOrderRrate ==simulator.conditionalOrderRrate){
              simulator.conditionalOrderRrate ++;
              if(simulator.conditionalOrderRrate==6) simulator.conditionalOrderRrate=1;
            }
            gameOptions.conditionalOrderRrate=simulator.conditionalOrderRrate;
          } else if (b.dictKey==buttonId.conditionalOrderGrate && gameOptions.conditionalOrderGrate ==simulator.conditionalOrderGrate ){
            simulator.conditionalOrderGrate  ++;
            if(simulator.conditionalOrderGrate ==6) simulator.conditionalOrderGrate =1;
            gameOptions.conditionalOrderGrate=simulator.conditionalOrderGrate ;
          } else if (b.dictKey==buttonId.conditionalOrderWrate && gameOptions.conditionalOrderWrate ==simulator.conditionalOrderWrate ){
            simulator.conditionalOrderWrate  ++;
            if(simulator.conditionalOrderWrate ==6) simulator.conditionalOrderWrate =1;
            gameOptions.conditionalOrderWrate=simulator.conditionalOrderWrate ;
          } else if (b.dictKey==buttonId.conditionalOrderBrate && gameOptions.conditionalOrderBrate ==simulator.conditionalOrderBrate ){
            simulator.conditionalOrderBrate  ++;
            if(simulator.conditionalOrderBrate ==6) simulator.conditionalOrderBrate =1;
            gameOptions.conditionalOrderBrate=simulator.conditionalOrderBrate ;
          } else if (b.dictKey==buttonId.expandThreshold){
            gameOptions.expandThreshold = b.dictInt;
          } else if (b.dictKey==buttonId.depthMax){
            gameOptions.depthMax = b.dictInt;
          } else if (b.dictKey==buttonId.useEarlyStopRule){
            gameOptions.useEarlyStopRule = b.dictInt;
          } else if (b.dictKey==buttonId.playoutPolicy){
            gameOptions.playoutPolicy = b.dictInt;
          } else if (b.dictKey==buttonId.playerOrder){
            gameOptions.playerOrder = b.dictInt;
          } else if (b.dictKey==buttonId.conditionalOrderRrate){
            gameOptions.conditionalOrderRrate = b.dictInt;
          } else if (b.dictKey==buttonId.conditionalOrderGrate){
            gameOptions.conditionalOrderGrate = b.dictInt;
          } else if (b.dictKey==buttonId.conditionalOrderWrate){
            gameOptions.conditionalOrderWrate = b.dictInt;
          } else if (b.dictKey==buttonId.conditionalOrderBrate){
            gameOptions.conditionalOrderBrate = b.dictInt;
          } else if (b.dictKey==buttonId.Absence0R){
            gameOptions.Absence0R = b.dictInt;
          } else if (b.dictKey==buttonId.Absence0G){
            gameOptions.Absence0G = b.dictInt;
          } else if (b.dictKey==buttonId.Absence0W){
            gameOptions.Absence0W = b.dictInt;
          } else if (b.dictKey==buttonId.Absence0B){
            gameOptions.Absence0B = b.dictInt;
          } else if (b.dictKey==buttonId.Absence1R){
            gameOptions.Absence1R = b.dictInt;
          } else if (b.dictKey==buttonId.Absence1G){
            gameOptions.Absence1G = b.dictInt;
          } else if (b.dictKey==buttonId.Absence1W){
            gameOptions.Absence1W = b.dictInt;
          } else if (b.dictKey==buttonId.Absence1B){
            gameOptions.Absence1B = b.dictInt;
          } else if (b.dictKey==buttonId.chanceNodeOn){
            gameOptions.chanceNodeOn = b.dictInt;
          } else if (b.dictKey==buttonId.pruning){
            gameOptions.pruning = b.dictInt;
          } else if (b.dictKey==buttonId.uctOption){
            gameOptions.uctOption = b.dictInt;
          } else if (b.dictKey==buttonId.START){
            displayManager = dP.onSimulator;
            simulationManager = sP.GameStart;
          } else if (b.dictKey==buttonId.Experiment){//100回シミュレーション
            displayManager = dP.onExperimentalSimulator;
            simulationManager = sP.GameStart;
          } else if (b.dictKey==buttonId.NewList){// New list
            simulatorStartBoard.clear();
            simulatorStartBoard.add(startBoard0);
          } else if (b.dictKey==buttonId.SaveFile){// save file
            selectOutput("保存先を選択してください", "saveFileSelected");
          } else if (b.dictKey==buttonId.OpenFile){// open file
            selectInput("読み込むファイルを選択してください", "openFileSelected");
          //} else if (buttonOpenPsrFile.mouseOn()) {
          //  selectInput("読み込むPSRファイルを選択してください", "openPsrFileSelected");
          } else if (b.dictKey==buttonId.DeleteFromList){// delete from lst
            if (gameOptions.StartBoardId!=0) {
              // イエスノーダイアログを表示
              int response = JOptionPane.showConfirmDialog(null, "盤面 "+(gameOptions.StartBoardId)+" を消去しますか？", "消去の確認", JOptionPane.YES_NO_OPTION);
              // ユーザーの応答を確認
              if (response == JOptionPane.YES_OPTION) {
                simulatorStartBoard.remove(gameOptions.StartBoardId);
              }
            }
          } else if (b.dictKey==buttonId.KifuFolder){// set kifu folder // simulationにはボタンがない。
            selectOutput("棋譜を保存する場所を選択してください", "saveKifuFileSelected");
          }
                   
          return;
        }
      }
      if (buttonPrevBoard.mouseOn()) {//previous board
        int total = simulatorStartBoard.size();
        gameOptions.StartBoardId = (gameOptions.StartBoardId + total - 1)% total;
      } else if (buttonDownBoard.mouseOn()){//simulationの中央ボード下の色変更        
        int total = simulatorStartBoard.size();
        int startBoardId = (gameOptions.StartBoardId)% total;
        simulatorStartBoard.get(startBoardId).add1NextPlayer();
      } else if (buttonNextBoard.mouseOn()) {// next board
        int total = simulatorStartBoard.size();
        gameOptions.StartBoardId = (gameOptions.StartBoardId + 1)% total;
      } 
    }
    return;
  } else if (displayManager == dP.onGame) {
    mousePressedGame();
  } else if (displayManager == dP.onSimulator) {
    mousePreesedSimulator();
  } else if (displayManager == dP.onTree){
    tree.mousePressedTree();
  }
}

boolean differentExt(String s1, String ext){
  int len = s1.length();
  int repeat=ext.length();
  for (int i=0; i<repeat; i++){
    if (s1.charAt(len-repeat+i)!=ext.charAt(i)) return true;
  }
  return false;
}
// ダイアログで選択されたファイルパスを取得する関数
void saveFileSelected(File selection) {
  if (selection == null) {
    println("ファイルが選択されませんでした。");
  } else {
    utils.filePath = selection.getAbsolutePath();
    
    if (differentExt(utils.filePath,".txt")==true ){
      utils.filePath += ".txt";
    }
    println("選択されたファイルパス: " + utils.filePath);
    utils.filenamePath = utils.filePath;
    utils.filename = filenameFromPath(utils.filePath);
    int lineSize = simulatorStartBoard.size();
    String[] lines = new String[lineSize];

    for (int i=0; i<lineSize; i++) {
      startBoard sb = simulatorStartBoard.get(i);
      lines[i]="";
      for (int k=0; k<25; k++) {
        lines[i] += (""+sb.theArray[k]+",");
      }
      lines[i] += (""+sb.nextPlayer);
    }
    saveStrings(utils.filePath, lines);
  }
}

void saveKifuFileSelected(File selection) {
  if (selection == null) {
    println("ファイルが選択されませんでした。");
  } else {
    kifu.kifuFullPath = selection.getAbsolutePath();
    println("選択されたファイルパス: " + kifu.kifuFullPath);
  }
}

String filenameFromPath(String fn){
  int len=fn.length();
  String ret="";
  int phase=0;
  for (int i=len-1; i>=0; i--){
    if (phase==0){
      ret = str(fn.charAt(i))+ret;
      if (fn.charAt(i)=='.'){
        phase=1;
      }
    } else if (phase==1){
      if (fn.charAt(i)=='\\') return ret;
      ret = str(fn.charAt(i))+ret;
    }
  }
  return ret;
}
void openFileSelected(File selection) {
  if (selection == null) {
    println("ファイルが選択されませんでした。");
  } else {
    utils.filePath = selection.getAbsolutePath(); 
    println("選択されたファイルパス: " + utils.filePath);
    utils.filenamePath = utils.filePath;
    utils.filename = filenameFromPath(utils.filePath);
    String[] lines = loadStrings(utils.filePath);
    int lineSize=lines.length;
    if (lines[0].charAt(0)=='0' && lines[0].charAt(1)==',') {
      //println(lines[0].substring(0, 4));
      simulatorStartBoard.clear();
      for (int i=0; i<lineSize; i++) {
        String[] panels = splitTokens(lines[i], ",");
        if (panels.length>=26) {
          int[] nums = new int[25];
          for (int k=0; k<25; k++) {
            nums[k] = int(panels[k]);
          }
          simulatorStartBoard.add (new startBoard(nums, int(panels[25])));
        } else {
          println("第"+i+"行目が不正なデータです。");
        }
      }
    } else if ((lines[0].charAt(1)=='1' && lines[0].charAt(2)=='3') ||
      (lines[0].charAt(1)=='2' && lines[0].charAt(2)=='6' && lines[0].charAt(4)=='1' && lines[0].charAt(5)=='3')) {
      //println(lines[0].substring(0, 4));
      simulatorStartBoard.clear();
      int len = lines[0].length();
      int player=0;
      int[] nums = new int[25];
      for (int k=0; k<25; k++) {
        nums[k] = 0;
      }
      for (int c=0; c<len; c +=3) {
        int ch0, ch1, move;
        player = color2Player(lines[0].charAt(c));
        if (player==5) {
          ch0=int(lines[0].charAt(c+1))-int('0');
          ch1=int(lines[0].charAt(c+2))-int('0');
          move=ch0*10+ch1-1;
          nums[move]=5;
          c+=3;
          player = color2Player(lines[0].charAt(c));
        }
        simulatorStartBoard.add (new startBoard(nums, player));
        ch0=int(lines[0].charAt(c+1))-int('0');
        ch1=int(lines[0].charAt(c+2))-int('0');
        move=ch0*10+ch1-1;
        if (move<25) {
          for (int k=0; k<25; k++) {
            utils.gameMainBoard.s[k].col = nums[k];
          }
          utils.gameMainBoard.move(player, move);
          for (int k=0; k<25; k++) {
            nums[k] = utils.gameMainBoard.s[k].col;
          }
        }
      }
    } else if (lines[0].charAt(0)=='p' && lines[0].charAt(1)=='s' && lines[0].charAt(2)=='i' && lines[0].charAt(3)=='m') {
      simulatorStartBoard.clear();
      int p=9;
      int[] bb0=new int[25];
      int[] bb1=new int[25];
      int nextP=0;
      for (int i=0; i<lineSize; i++) {
        String brds0=lines[p];
        String brds1=lines[p+2];
        if (brds0.length()!=27|| brds1.length()!=27) {
          break;
        }
        //assert brds0.length()==26;
        if (brds1.charAt(0)==':') break; //
        nextP=0;
        for (int j=0; j<25; j++) {
          bb0[j] = Character.getNumericValue(brds0.charAt(j+1));
          bb1[j] = Character.getNumericValue(brds1.charAt(j+1));
          if (bb0[j]==9)
            bb0[j]=5;
          if (bb1[j]==9)
            bb1[j]=5;
          if (bb0[j]!=bb1[j] && bb1[j]!=5)
            nextP = bb1[j];
        }
        if (nextP!=0)
          simulatorStartBoard.add(new startBoard(bb0, nextP)); //
        p += 2;
      }
    } else {
      println("適切なファイルが選択されませんでした。");
    }
  }
}

int color2Player(char ch) {
  if (ch=='R') return 1;
  else if (ch == 'G') return 2;
  else if (ch == 'W') return 3;
  else if (ch == 'B') return 4;
  else if (ch == 'Y') return 5;
  return 0;
}

void openPsrFileSelected(File selection) {
  if (selection == null) {
    println("ファイルが選択されませんでした。");
  } else {
    utils.filePath = selection.getAbsolutePath(); //
    utils.filenamePath = utils.filePath;
    utils.filename = filenameFromPath(utils.filePath);
    String[] lines = loadStrings(utils.filePath);
    int lineSize=lines.length;
    simulatorStartBoard.clear();
    int p=9;
    int[] bb0=new int[25];
    int[] bb1=new int[25];
    int nextP=0;
    for (int i=0; i<lineSize; i++) {
      String brds0=lines[p];
      String brds1=lines[p+2];
      if (brds0.length()!=27|| brds1.length()!=27) {
        break;
      }
      //assert brds0.length()==26;
      if (brds1.charAt(0)==':') break; //
      nextP=0;
      for (int j=0; j<25; j++) {
        bb0[j] = Character.getNumericValue(brds0.charAt(j+1));
        bb1[j] = Character.getNumericValue(brds1.charAt(j+1));
        if (bb0[j]==9)
          bb0[j]=5;
        if (bb1[j]==9)
          bb1[j]=5;
        if (bb0[j]!=bb1[j] && bb1[j]!=5)
          nextP = bb1[j];
      }
      if (nextP!=0)
        simulatorStartBoard.add(new startBoard(bb0, nextP)); //
      p += 2;
    }
  }
}
