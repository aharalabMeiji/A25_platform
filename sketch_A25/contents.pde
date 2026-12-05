// contents line 750

contents contents;
class contents{
  float top=60, left=30;
  String buttonText="";
  contents(){
  }
  void showMessage(String text, int left, int top){
    fill(0);
    textSize(utils.fontSize);
    textAlign(LEFT, CENTER);
    text(text, left, top);
  }
  void showMessage(String text, float left, float top){
    fill(0);
    textSize(utils.fontSize);
    textAlign(LEFT, CENTER);
    text(text, left, top);
  }
  void showMessagePass(String text, int left, int top){
    fill(0);
    textSize(utils.fontSize);
    textAlign(LEFT, CENTER);
    text(text, left, top);
    this.left += (textWidth(text)+utils.hSpace);
  }
  void showMessagePass(String text, float left, float top){
    fill(0);
    textSize(utils.fontSize);
    textAlign(LEFT, CENTER);
    text(text, left, top);
    this.left += (textWidth(text)+utils.hSpace);
  }
  void newLine(){
    this.top += utils.vStep;
    this.left=utils.hOffset;
  }
  void showButtonCounter(String _textOn, button _button, int _dictKey, int _dictInt){
    if (_button==null) _button = new button();
    _button.setLT(this.left, this.top, _textOn);
    _button.setItem(_dictKey, _dictInt);
    buttons.add(_button);
    fill(0);
    text(_textOn, this.left, this.top);
    this.left += (textWidth(_textOn)+utils.hSpace);
  }
  void showButtonMultipleChoice(String _textOn, String _textOff, button _button, int _dictKey, int _dictInt, int _buttonValue){
    if (_button==null) _button = new button();
    _button.setLT(this.left, this.top, _textOn);
    _button.setItem(_dictKey, _dictInt);
    buttons.add(_button);
    println();
    if (_buttonValue%10 == _dictInt) {
      fill(255, 0, 0);
      text(_textOn, this.left, this.top);
      this.left += (textWidth(_textOn)+utils.hSpace);
    } else {
      fill(0);
      text(_textOn, this.left, this.top);
      this.left += (textWidth(_textOn)+utils.hSpace);
    }
  }
  void show(){
    if (buttons==null) buttons = new ArrayList<button>();
    else buttons.clear();
    background(255);
    showMessage("Attack 25 simulator", 20, 20);
    // filename
    showMessage(utils.filename, utils.mainL+utils.fontSize*22, utils.mainU-utils.fontSize);    
    this.top=60;
    this.left=utils.fontSize;
    // gameMode
    showButtonMultipleChoice(" Game ", " Game ", new button(), buttonId.gameMode, 0, gameOptions.gameMode); //<>//
    showButtonMultipleChoice("Simulation", "Simulation", new button(), buttonId.gameMode, 1, gameOptions.gameMode);
    newLine();
    // Game options player 1
    if (gameOptions.gameMode == 0) {// Game options
      // gamePlayer1
      showMessagePass("gamePlayer1(Red):   ", this.left, this.top);
      showButtonMultipleChoice("[Human]", "[H]", new button(), buttonId.gamePlayer1, 0, gameOptions.gamePlayer1);
      showButtonMultipleChoice("[Random]", "[R]", new button(), buttonId.gamePlayer1, 1, gameOptions.gamePlayer1);
      //showButtonMultipleChoice("[Heuristic]", "[R]", new button(), buttonId.gamePlayer1, 2, gameOptions.gamePlayer1);
      showButtonMultipleChoice("[UCB]", "[B]", new button(), buttonId.gamePlayer1, 3, gameOptions.gamePlayer1);
      showButtonMultipleChoice("[UCT]", "[T]", new button(), buttonId.gamePlayer1, 4, gameOptions.gamePlayer1);
      showButtonMultipleChoice("[pUCT]", "[pT]", new button(), buttonId.gamePlayer1, 5, gameOptions.gamePlayer1);
      showButtonMultipleChoice("[pUCTpara]", "[pTpara]", new button(), buttonId.gamePlayer1, 6, gameOptions.gamePlayer1);
      newLine();
      // gamePlayer2
      showMessagePass("gamePlayer2(Green):", this.left, this.top);
      showButtonMultipleChoice("[Human]", "[H]", new button(), buttonId.gamePlayer2, 0, gameOptions.gamePlayer2);
      showButtonMultipleChoice("[Random]", "[R]", new button(), buttonId.gamePlayer2, 1, gameOptions.gamePlayer2);
      //showButtonMultipleChoice("[Heuristic]", "[R]", new button(), buttonId.gamePlayer2, 2, gameOptions.gamePlayer2);
      showButtonMultipleChoice("[UCB]", "[B]", new button(), buttonId.gamePlayer2, 3, gameOptions.gamePlayer2);
      showButtonMultipleChoice("[UCT]", "[T]", new button(), buttonId.gamePlayer2, 4, gameOptions.gamePlayer2);
      showButtonMultipleChoice("[pUCT]", "[pT]", new button(), buttonId.gamePlayer2, 5, gameOptions.gamePlayer2);
      showButtonMultipleChoice("[pUCTpara]", "[pTpara]", new button(), buttonId.gamePlayer2, 6, gameOptions.gamePlayer2);
      newLine();
      // gamePlayer3
      showMessagePass("gamePlayer3(White):", this.left, this.top);
      showButtonMultipleChoice("[Human]", "[H]", new button(), buttonId.gamePlayer3, 0, gameOptions.gamePlayer3);
      showButtonMultipleChoice("[Random]", "[R]", new button(), buttonId.gamePlayer3, 1, gameOptions.gamePlayer3);
      //showButtonMultipleChoice("[Heuristic]", "[R]", new button(), buttonId.gamePlayer3, 2, gameOptions.gamePlayer3);
      showButtonMultipleChoice("[UCB]", "[B]", new button(), buttonId.gamePlayer3, 3, gameOptions.gamePlayer3);
      showButtonMultipleChoice("[UCT]", "[T]", new button(), buttonId.gamePlayer3, 4, gameOptions.gamePlayer3);
      showButtonMultipleChoice("[pUCT]", "[pT]", new button(), buttonId.gamePlayer3, 5, gameOptions.gamePlayer3);
      showButtonMultipleChoice("[pUCTpara]", "[pTpara]", new button(), buttonId.gamePlayer3, 6, gameOptions.gamePlayer3);
      newLine();
      // gamePlayer4
      showMessagePass("gamePlayer4(Blue) :", this.left, this.top);
      showButtonMultipleChoice("[Human]", "[H]", new button(), buttonId.gamePlayer4, 0, gameOptions.gamePlayer4);
      showButtonMultipleChoice("[Random]", "[R]", new button(), buttonId.gamePlayer4, 1, gameOptions.gamePlayer4);
      //showButtonMultipleChoice("[Heuristic]", "[R]", new button(), buttonId.gamePlayer4, 2, gameOptions.gamePlayer4);
      showButtonMultipleChoice("[UCB]", "[B]", new button(), buttonId.gamePlayer4, 3, gameOptions.gamePlayer4);
      showButtonMultipleChoice("[UCT]", "[T]", new button(), buttonId.gamePlayer4, 4, gameOptions.gamePlayer4);
      showButtonMultipleChoice("[pUCT]", "[pT]", new button(), buttonId.gamePlayer4, 5, gameOptions.gamePlayer4);
      showButtonMultipleChoice("[pUCTpara]", "[pTpara]", new button(), buttonId.gamePlayer4, 6, gameOptions.gamePlayer4);
      newLine();
      // playerOrder
      showMessagePass("Order:", this.left, this.top);
      showButtonMultipleChoice("[Auto(Random)]", "[Auto(Random)]", new button(), buttonId.playerOrder, order.fullRandom, gameOptions.playerOrder);
      showButtonMultipleChoice("[Manual]", "[Manual]", new button(), buttonId.playerOrder, order.manual, gameOptions.playerOrder);
      showButtonMultipleChoice("[Weighted Random]", "[Weighted Random]", new button(), buttonId.playerOrder, order.weightedRandom, gameOptions.playerOrder);
      showButtonMultipleChoice("[in turn]", "[in turn]", new button(), buttonId.playerOrder, order.inTurn, gameOptions.playerOrder);
      newLine();
      if (gameOptions.playerOrder  == order.weightedRandom){
        showMessagePass("Weight:", this.left, this.top);
        showMessagePass(" R:", this.left, this.top);
        showButtonCounter("["+gameOptions.conditionalOrderRrate +"]", new button(), buttonId.conditionalOrderRrate, game.conditionalOrderRrate);
        showMessagePass(" G:", this.left, this.top);
        showButtonCounter("["+gameOptions.conditionalOrderGrate +"]", new button(), buttonId.conditionalOrderGrate, game.conditionalOrderGrate);
        showMessagePass(" W:", this.left, this.top);
        showButtonCounter("["+gameOptions.conditionalOrderWrate +"]", new button(), buttonId.conditionalOrderWrate, game.conditionalOrderWrate);
        showMessagePass(" B:", this.left, this.top);
        showButtonCounter("["+gameOptions.conditionalOrderBrate +"]", new button(), buttonId.conditionalOrderBrate, game.conditionalOrderBrate);
        newLine();
      }
      // numGames
      showMessagePass("numGames:", this.left, this.top);
      showButtonMultipleChoice("[Once]", "[Once]", new button(), buttonId.numGames, 1, gameOptions.numGames);
      showButtonMultipleChoice("["+game.times10+" times]", "["+game.times10+" times]", new button(), buttonId.numGames, game.times10, gameOptions.numGames);
      showButtonMultipleChoice("["+game.times100+" times]", "["+game.times100+" times]", new button(), buttonId.numGames, game.times100, gameOptions.numGames);
      showButtonMultipleChoice("["+game.times1000+" times]", "["+game.times1000+" times]", new button(), buttonId.numGames, game.times1000, gameOptions.numGames);
      newLine();
      showButtonCounter("[New list]",new button(), buttonId.NewList,0);
      showButtonCounter("[Open file]",new button(), buttonId.OpenFile,0);
      showButtonCounter("[Save file]",new button(), buttonId.SaveFile,0);
      showButtonCounter("[Delete from list]",new button(), buttonId.DeleteFromList,0);
      showButtonCounter("[Kifu Folder]",new button(), buttonId.KifuFolder,0);
      newLine();
      int total = simulatorStartBoard.size();
      if (total>0) {
        float smallBoardDispSize = utils.fontSize;
        float boardDispSize = smallBoardDispSize*1.5;
        int now = (simulator.StartBoardId) % total;
        int prev = (simulator.StartBoardId + total -1 ) % total;
        int next = (simulator.StartBoardId + 1 ) % total;
        buttonPrevBoard = new button();
        buttonPrevBoard.setLT(int(left), int(top+boardDispSize*1.5+smallBoardDispSize*2.5), " ");
        buttonPrevBoard.wid=smallBoardDispSize*5;
        buttonPrevBoard.hei=smallBoardDispSize*5;
        simulatorStartBoard.get(prev).display(0, int(left), int(top+boardDispSize*1.5), int(smallBoardDispSize), int(smallBoardDispSize));
        textAlign(LEFT, CENTER);
        fill(0);
        text(prev, left, top+boardDispSize*7);
        buttonDownBoard = new button();
        buttonDownBoard.setLT(int(left+smallBoardDispSize*7), int(top), " ");
        buttonDownBoard.wid=boardDispSize*5;
        buttonDownBoard.hei=boardDispSize*5;
        simulatorStartBoard.get(now).display(0, int(left+smallBoardDispSize*7), int(top), int(boardDispSize), int(boardDispSize));
        fill(0);
        text(now, left+smallBoardDispSize*7, top+boardDispSize*7);
        buttonNextBoard = new button();
        buttonNextBoard.setLT(int(left+boardDispSize*5+smallBoardDispSize*9), int(top+boardDispSize*1.5+smallBoardDispSize*2.5), " ");
        buttonNextBoard.wid=smallBoardDispSize*5;
        buttonNextBoard.hei=smallBoardDispSize*5;
        simulatorStartBoard.get(next).display(0, int(left+boardDispSize*5+smallBoardDispSize*9), int(top+boardDispSize*1.5), int(smallBoardDispSize), int(smallBoardDispSize));
        fill(0);
        text(next, left+boardDispSize*5+smallBoardDispSize*9, top+boardDispSize*7);
        newLine();
      }
      showButtonCounter("S T A R T",new button(), buttonId.START,0);
      // 202607の実験のためのボタン
      //showButtonCounter("[2026 experiment]",new button(), buttonId.Experiment,0);
    }
    else if (gameOptions.gameMode == 1) {
      // strategy
      showMessagePass("strategy:", this.left, this.top);
      showButtonMultipleChoice("[MC]", "[MC]", new button(), buttonId.simStrategy, 1, gameOptions.simStrategy);
      showButtonMultipleChoice("[UCB1]", "[UCB1]", new button(), buttonId.simStrategy, 2, gameOptions.simStrategy);
      showButtonMultipleChoice("[UCT]", "[UCT]", new button(), buttonId.simStrategy, 3, gameOptions.simStrategy);
      newLine();
      if (gameOptions.simStrategy == 1) {//[fullRandom]
        showMessagePass("playoutCount:", this.left, this.top);
        showButtonMultipleChoice("[1K]", "[1K]", new button(), buttonId.playoutCount, 1, gameOptions.playoutCount);
        showButtonMultipleChoice("[10K]", "[10K]", new button(), buttonId.playoutCount, 2, gameOptions.playoutCount);
        showButtonMultipleChoice("[100K]", "[100K]", new button(), buttonId.playoutCount, 3, gameOptions.playoutCount);
        showButtonMultipleChoice("[limit]", "[limit]", new button(), buttonId.playoutCount, 4, gameOptions.playoutCount);
        newLine();
      } else if (gameOptions.simStrategy == 2 ){//[UCB]
        showMessagePass("playoutTimeLimit:", this.left, this.top);
        showButtonMultipleChoice("[10sec]", "[10sec]", new button(), buttonId.playoutCount, 11, gameOptions.playoutCount);
        showButtonMultipleChoice("[30sec]", "[30sec]", new button(), buttonId.playoutCount, 12, gameOptions.playoutCount);
        showButtonMultipleChoice("[60sec]", "[60sec]", new button(), buttonId.playoutCount, 13, gameOptions.playoutCount);
        showButtonMultipleChoice("[limit]", "[limit]", new button(), buttonId.playoutCount, 14, gameOptions.playoutCount);
        newLine();
      } else {//gameOptions.simStrategy == 3 
        showMessagePass("option:", this.left, this.top);
        showButtonMultipleChoice("[D4/cutOff]", "[D4/cutOff]", new button(), buttonId.playoutCount, 21, gameOptions.playoutCount);
        showButtonMultipleChoice("[D4/noCutOff]", "[D4/noCutOff]", new button(), buttonId.playoutCount, 22, gameOptions.playoutCount);
        showButtonMultipleChoice("[D5/cutOff]", "[D5/cutOff]", new button(), buttonId.playoutCount, 23, gameOptions.playoutCount);
        showButtonMultipleChoice("[D5/noCutOff]", "[D5/noCutOff]", new button(), buttonId.playoutCount, 24, gameOptions.playoutCount);
        showButtonMultipleChoice("[manual]", "[manual]", new button(), buttonId.playoutCount, 25, gameOptions.playoutCount);
        newLine();
        showMessagePass(":", this.left, this.top);
        showButtonMultipleChoice("[D4/E100/P1]", "[pUCT/D4]", new button(), buttonId.playoutCount, 26, gameOptions.playoutCount);
        showButtonMultipleChoice("[D4/E100/P2]", "[pUCT2/D4]", new button(), buttonId.playoutCount, 27, gameOptions.playoutCount);
        showButtonMultipleChoice("[D5/E100/P1]", "[pUCT/D5]", new button(), buttonId.playoutCount, 28, gameOptions.playoutCount);
        showButtonMultipleChoice("[D5/E100/P2]", "[pUCT2/D5]", new button(), buttonId.playoutCount, 29, gameOptions.playoutCount);
        newLine();
        if (gameOptions.playoutCount == 21) showMessagePass("max depth=4, expThr=10, with cutoff",left,top);
        else if (gameOptions.playoutCount == 22) showMessagePass("max depth=4, expThr=10, w/o cutoff",left,top);
        else if (gameOptions.playoutCount == 23) showMessagePass("max depth=5, expThr=10, with cutoff",left,top);
        else if (gameOptions.playoutCount == 24) showMessagePass("max depth=5, expThr=10, w/o cutoff",left,top);
        else if (gameOptions.playoutCount == 26) showMessagePass("max depth=4, expThr=100, pruning 1",left,top);
        else if (gameOptions.playoutCount == 27) showMessagePass("max depth=4, expThr=100, pruning 2",left,top);
        else if (gameOptions.playoutCount == 28) showMessagePass("max depth=5, expThr=100, pruning 1",left,top);
        else if (gameOptions.playoutCount == 29) showMessagePass("max depth=5, expThr=100, pruning 2",left,top);
        else if (gameOptions.playoutCount == 25) {
          showMessagePass("expandThreshold:", this.left, this.top);
          showButtonMultipleChoice("[10]", "[10]", new button(), buttonId.expandThreshold, 10, gameOptions.expandThreshold);
          showButtonMultipleChoice("[50]", "[50]", new button(), buttonId.expandThreshold, 50, gameOptions.expandThreshold);
          showButtonMultipleChoice("[100]", "[100]", new button(), buttonId.expandThreshold, 100, gameOptions.expandThreshold);
          showButtonMultipleChoice("[500]", "[500]", new button(), buttonId.expandThreshold, 500, gameOptions.expandThreshold);
          showButtonMultipleChoice("[1000]", "[100]", new button(), buttonId.expandThreshold, 1000, gameOptions.expandThreshold);
          newLine();
          showMessagePass("depth:", this.left, this.top);
          showButtonMultipleChoice("[2]", "[2]", new button(), buttonId.depthMax, 2, gameOptions.depthMax);
          showButtonMultipleChoice("[3]", "[3]", new button(), buttonId.depthMax, 3, gameOptions.depthMax);
          showButtonMultipleChoice("[4]", "[4]", new button(), buttonId.depthMax, 4, gameOptions.depthMax);
          showButtonMultipleChoice("[5]", "[5]", new button(), buttonId.depthMax, 5, gameOptions.depthMax);
          showButtonMultipleChoice("[6]", "[6]", new button(), buttonId.depthMax, 6, gameOptions.depthMax);
          newLine();
          showMessagePass("use early stop rule:", this.left, this.top);
          showButtonMultipleChoice("[5k]", "[5k]", new button(), buttonId.useEarlyStopRule, 1, gameOptions.useEarlyStopRule);
          showButtonMultipleChoice("[10k]", "[10k]", new button(), buttonId.useEarlyStopRule, 2, gameOptions.useEarlyStopRule);
          showButtonMultipleChoice("[25k]", "[25k]", new button(), buttonId.useEarlyStopRule, 3, gameOptions.useEarlyStopRule);
          showButtonMultipleChoice("[50k]", "[50k]", new button(), buttonId.useEarlyStopRule, 4, gameOptions.useEarlyStopRule);
          showButtonMultipleChoice("[100k]", "[100k]", new button(), buttonId.useEarlyStopRule, 5, gameOptions.useEarlyStopRule);
          showButtonMultipleChoice("[without cutoff]", "[without cutoff]", new button(), buttonId.useEarlyStopRule, 6, gameOptions.useEarlyStopRule);
          newLine();
          showMessagePass("playout:", this.left, this.top);
          showButtonMultipleChoice("[Random]", "[Random]", new button(), buttonId.playoutPolicy, 1, gameOptions.playoutPolicy);
          showButtonMultipleChoice("[Corner]", "[Corner]", new button(), buttonId.playoutPolicy, 2, gameOptions.playoutPolicy);
          showButtonMultipleChoice("[Cross-Corner]", "[Cross-Corner]", new button(), buttonId.playoutPolicy, 3, gameOptions.playoutPolicy);
          newLine();
          showMessagePass("playerOrder:", this.left, this.top);
          showButtonMultipleChoice("[full Random]", "[full Random]", new button(), buttonId.playerOrder, 0, gameOptions.playerOrder);
          //showButtonMultipleChoice("[cond. Random]", "[cond. Random]", new button(), buttonId.playerOrder, 1, gameOptions.playerOrder);
          showButtonMultipleChoice("[weighted Random]", "[weighted Random]", //
            new button(), buttonId.playerOrder, order.weightedRandom, gameOptions.playerOrder);
          showButtonMultipleChoice("[in turn]", "[in turn]", new button(), buttonId.playerOrder, 4, gameOptions.playerOrder);
          newLine();
          if (gameOptions.playerOrder  == order.weightedRandom){
            showMessagePass("Weight:", this.left, this.top);
            showMessagePass(" [R] ", this.left, this.top);
            showButtonMultipleChoice("["+gameOptions.conditionalOrderRrate +"]", "["+gameOptions.conditionalOrderRrate +"]", //
              new button(), buttonId.conditionalOrderRrate, 1, gameOptions.conditionalOrderRrate);
            showMessagePass(" [G] ", this.left, this.top);
            showButtonMultipleChoice("["+gameOptions.conditionalOrderGrate +"]", "["+gameOptions.conditionalOrderGrate +"]", //
              new button(), buttonId.conditionalOrderGrate, 1, gameOptions.conditionalOrderGrate);
            showMessagePass(" [W] ", this.left, this.top);
            showButtonMultipleChoice("["+gameOptions.conditionalOrderWrate +"]", "["+gameOptions.conditionalOrderWrate +"]", //
              new button(), buttonId.conditionalOrderWrate, 1, gameOptions.conditionalOrderWrate);
            showMessagePass(" [B] ", this.left, this.top);
            showButtonMultipleChoice("["+gameOptions.conditionalOrderBrate +"]", "["+gameOptions.conditionalOrderBrate +"]", //
              new button(), buttonId.conditionalOrderBrate, 1, gameOptions.conditionalOrderBrate);
            newLine();
          }
          showMessagePass("absence now:", this.left, this.top);
          showButtonMultipleChoice("[R]", "[R]", new button(), buttonId.Absence0R, 1, gameOptions.Absence0R);
          showButtonMultipleChoice("[G]", "[G]", new button(), buttonId.Absence0G, 1, gameOptions.Absence0G);
          showButtonMultipleChoice("[W]", "[W]", new button(), buttonId.Absence0W, 1, gameOptions.Absence0W);
          showButtonMultipleChoice("[B]", "[B]", new button(), buttonId.Absence0B, 1, gameOptions.Absence0B);
          showMessagePass(" absence next:", this.left, this.top);
          showButtonMultipleChoice("[R]", "[R]", new button(), buttonId.Absence1R, 1, gameOptions.Absence1R);
          showButtonMultipleChoice("[G]", "[G]", new button(), buttonId.Absence1G, 1, gameOptions.Absence1G);
          showButtonMultipleChoice("[W]", "[W]", new button(), buttonId.Absence1W, 1, gameOptions.Absence1W);
          showButtonMultipleChoice("[B]", "[B]", new button(), buttonId.Absence1B, 1, gameOptions.Absence1B);
          newLine();
          showMessagePass("Chance Nodes:", this.left, this.top);
          showButtonMultipleChoice("[off]", "[off]", new button(), buttonId.chanceNodeOn, 0, gameOptions.chanceNodeOn);
          showButtonMultipleChoice("[on]", "[on]", new button(), buttonId.chanceNodeOn, 1, gameOptions.chanceNodeOn);
          showMessagePass("/  Pruning:", this.left, this.top);
          showButtonMultipleChoice("[P1]", "[P1]", new button(), buttonId.pruning, 1, gameOptions.pruning);
          showButtonMultipleChoice("[P2]", "[P2]", new button(), buttonId.pruning, 2, gameOptions.pruning);
          showButtonMultipleChoice("[no pruning]", "[no pruning]", new button(), buttonId.pruning, 999, gameOptions.pruning);
          newLine();
          showMessagePass("uct option:", this.left, this.top);
          showButtonMultipleChoice("[maxn]", "[maxn]", new button(), buttonId.uctOption, 1, gameOptions.uctOption);
          showButtonMultipleChoice("[paranoid]", "[paranoid]", new button(), buttonId.uctOption, 2, gameOptions.uctOption);
        }
        newLine();
      }
      showButtonCounter("[New list]",new button(), buttonId.NewList,0);
      showButtonCounter("[Open file]",new button(), buttonId.OpenFile,0);
      showButtonCounter("[Save file]",new button(), buttonId.SaveFile,0);
      showButtonCounter("[Delete from list]",new button(), buttonId.DeleteFromList,0);
      newLine();
      int total = simulatorStartBoard.size();
      if (total>0) {
        float smallBoardDispSize = utils.fontSize;
        float boardDispSize = smallBoardDispSize*1.5;
        int now = (simulator.StartBoardId) % total;
        int prev = (simulator.StartBoardId + total -1 ) % total;
        int next = (simulator.StartBoardId + 1 ) % total;
        // prev board as button
        buttonPrevBoard = new button();
        buttonPrevBoard.setLT(int(left), int(top+boardDispSize*1.5+smallBoardDispSize*2.5), " ");
        buttonPrevBoard.wid=smallBoardDispSize*5;
        buttonPrevBoard.hei=smallBoardDispSize*5;
        simulatorStartBoard.get(prev).display(0, int(left), int(top+boardDispSize*1.5), int(smallBoardDispSize), int(smallBoardDispSize));
        textAlign(LEFT, CENTER);
        fill(0);
        text(prev, left, top+boardDispSize*7);
        // now board
        buttonDownBoard = new button();
        buttonDownBoard.setLT(int(left+smallBoardDispSize*7), int(top+boardDispSize*5.9), " ");//
        buttonDownBoard.wid=boardDispSize*5;//
        buttonDownBoard.hei=boardDispSize*1.2;//
        simulatorStartBoard.get(now).display(0, int(left+smallBoardDispSize*7), int(top), int(boardDispSize), int(boardDispSize));
        // now text
        fill(0);
        text(now, left+smallBoardDispSize*7, top+boardDispSize*7);
        // now board as button
        buttonNextBoard = new button();
        buttonNextBoard.setLT(int(left+boardDispSize*5+smallBoardDispSize*9), int(top+boardDispSize*1.5+smallBoardDispSize*2.5), " ");
        buttonNextBoard.wid=smallBoardDispSize*5;
        buttonNextBoard.hei=smallBoardDispSize*5;
        // next board
        simulatorStartBoard.get(next).display(0, int(left+boardDispSize*5+smallBoardDispSize*9), int(top+boardDispSize*1.5), int(smallBoardDispSize), int(smallBoardDispSize));
        fill(0);
        text(next, left+boardDispSize*5+smallBoardDispSize*9, top+boardDispSize*7);
        top += utils.vStep*7;
      }
      showButtonCounter("S T A R T",new button(), buttonId.START,0);
      // 202607の実験のためのボタン
      showButtonCounter("[100 times sim]",new button(), buttonId.Experiment,0);
    }
  }
};
