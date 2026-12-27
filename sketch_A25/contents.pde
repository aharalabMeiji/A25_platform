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
  void newLine(int lines){
    this.top += (utils.vStep*lines);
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
  void showButtonMultipleChoiceX(String _textOn,  button _button, int _dictKey, int _dictInt, int _buttonValue){
    if (_button==null) _button = new button();
    _button.setLT(this.left, this.top, _textOn);
    _button.setItem(_dictKey, _dictInt);
    buttons.add(_button);
    println();
    if (_buttonValue == _dictInt) {
      fill(255, 0, 0);
      text(_textOn, this.left, this.top);
      this.left += (textWidth(_textOn)+utils.hSpace);
    } else {
      fill(0);
      text(_textOn, this.left, this.top);
      this.left += (textWidth(_textOn)+utils.hSpace);
    }
  }
  void showButtonMultipleChoiceP(String _textOn,  button _button, int _dictKey, int _dictInt, int _buttonValue){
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
    showButtonMultipleChoiceX(" Game ",  new button(), buttonId.gameMode, 0, gameOptions.gameMode); //
    showButtonMultipleChoiceX("Simulation",  new button(), buttonId.gameMode, 1, gameOptions.gameMode);
    newLine(1);
    // Game options player 1
    if (gameOptions.gameMode == 0) {// Game options
      // gamePlayer1
      showMessagePass("gamePlayer1(Red):   ", this.left, this.top);
      showButtonMultipleChoiceP("[Human]", new button(), buttonId.gamePlayer1, 0, gameOptions.gamePlayer1);
      showButtonMultipleChoiceP("[Random]", new button(), buttonId.gamePlayer1, 1, gameOptions.gamePlayer1);
      //showButtonMultipleChoiceP("[Heuristic]", new button(), buttonId.gamePlayer1, 2, gameOptions.gamePlayer1);
      showButtonMultipleChoiceP("[UCB]", new button(), buttonId.gamePlayer1, 3, gameOptions.gamePlayer1);
      showButtonMultipleChoiceP("[UCT]", new button(), buttonId.gamePlayer1, 4, gameOptions.gamePlayer1);
      showButtonMultipleChoiceP("[pUCT]", new button(), buttonId.gamePlayer1, 5, gameOptions.gamePlayer1);
      showButtonMultipleChoiceP("[para]", new button(), buttonId.gamePlayer1, 6, gameOptions.gamePlayer1);
      newLine(1);
      // gamePlayer2
      showMessagePass("gamePlayer2(Green):", this.left, this.top);
      showButtonMultipleChoiceP("[Human]", new button(), buttonId.gamePlayer2, 0, gameOptions.gamePlayer2);
      showButtonMultipleChoiceP("[Random]", new button(), buttonId.gamePlayer2, 1, gameOptions.gamePlayer2);
      //showButtonMultipleChoiceP("[Heuristic]", new button(), buttonId.gamePlayer2, 2, gameOptions.gamePlayer2);
      showButtonMultipleChoiceP("[UCB]", new button(), buttonId.gamePlayer2, 3, gameOptions.gamePlayer2);
      showButtonMultipleChoiceP("[UCT]", new button(), buttonId.gamePlayer2, 4, gameOptions.gamePlayer2);
      showButtonMultipleChoiceP("[pUCT]", new button(), buttonId.gamePlayer2, 5, gameOptions.gamePlayer2);
      showButtonMultipleChoiceP("[para]", new button(), buttonId.gamePlayer2, 6, gameOptions.gamePlayer2);
      newLine(1);
      // gamePlayer3
      showMessagePass("gamePlayer3(White):", this.left, this.top);
      showButtonMultipleChoiceP("[Human]", new button(), buttonId.gamePlayer3, 0, gameOptions.gamePlayer3);
      showButtonMultipleChoiceP("[Random]", new button(), buttonId.gamePlayer3, 1, gameOptions.gamePlayer3);
      //showButtonMultipleChoiceP("[Heuristic]", new button(), buttonId.gamePlayer3, 2, gameOptions.gamePlayer3);
      showButtonMultipleChoiceP("[UCB]", new button(), buttonId.gamePlayer3, 3, gameOptions.gamePlayer3);
      showButtonMultipleChoiceP("[UCT]", new button(), buttonId.gamePlayer3, 4, gameOptions.gamePlayer3);
      showButtonMultipleChoiceP("[pUCT]", new button(), buttonId.gamePlayer3, 5, gameOptions.gamePlayer3);
      showButtonMultipleChoiceP("[para]", new button(), buttonId.gamePlayer3, 6, gameOptions.gamePlayer3);
      newLine(1);
      // gamePlayer4
      showMessagePass("gamePlayer4(Blue) :", this.left, this.top);
      showButtonMultipleChoiceP("[Human]", new button(), buttonId.gamePlayer4, 0, gameOptions.gamePlayer4);
      showButtonMultipleChoiceP("[Random]", new button(), buttonId.gamePlayer4, 1, gameOptions.gamePlayer4);
      //showButtonMultipleChoiceP("[Heuristic]", new button(), buttonId.gamePlayer4, 2, gameOptions.gamePlayer4);
      showButtonMultipleChoiceP("[UCB]", new button(), buttonId.gamePlayer4, 3, gameOptions.gamePlayer4);
      showButtonMultipleChoiceP("[UCT]", new button(), buttonId.gamePlayer4, 4, gameOptions.gamePlayer4);
      showButtonMultipleChoiceP("[pUCT]", new button(), buttonId.gamePlayer4, 5, gameOptions.gamePlayer4);
      showButtonMultipleChoiceP("[para]", new button(), buttonId.gamePlayer4, 6, gameOptions.gamePlayer4);
      newLine(1);
      // playerOrder
      showMessagePass("Order:", this.left, this.top);
      showButtonMultipleChoiceX("[Auto(Random)]",  new button(), buttonId.playerOrder, order.fullRandom, gameOptions.playerOrder);
      showButtonMultipleChoiceX("[Manual]", new button(), buttonId.playerOrder, order.manual, gameOptions.playerOrder);
      showButtonMultipleChoiceX("[Weighted Random]", new button(), buttonId.playerOrder, order.weightedRandom, gameOptions.playerOrder);
      showButtonMultipleChoiceX("[in turn]", new button(), buttonId.playerOrder, order.inTurn, gameOptions.playerOrder);
      newLine(1);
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
        newLine(1);
      }
      // numGames
      showMessagePass("numGames:", this.left, this.top);
      showButtonMultipleChoiceX("[Once]", new button(), buttonId.numGames, 1, gameOptions.numGames);
      showButtonMultipleChoiceX("["+game.times10+" times]", new button(), buttonId.numGames, game.times10, gameOptions.numGames);
      showButtonMultipleChoiceX("["+game.times100+" times]", new button(), buttonId.numGames, game.times100, gameOptions.numGames);
      showButtonMultipleChoiceX("["+game.times1000+" times]", new button(), buttonId.numGames, game.times1000, gameOptions.numGames);
      newLine(1);
      showButtonCounter("[New list]",new button(), buttonId.NewList,0);
      showButtonCounter("[Open file]",new button(), buttonId.OpenFile,0);
      showButtonCounter("[Save file]",new button(), buttonId.SaveFile,0);
      showButtonCounter("[Delete from list]",new button(), buttonId.DeleteFromList,0);
      showButtonCounter("[Kifu Folder]",new button(), buttonId.KifuFolder,0);
      newLine(1);
      int total = simulatorStartBoard.size();
      if (total>0) {
        float smallBoardDispSize = utils.fontSize;
        float boardDispSize = smallBoardDispSize*1.5;
        int now = (gameOptions.StartBoardId) % total;
        int prev = (gameOptions.StartBoardId + total -1 ) % total;
        int next = (gameOptions.StartBoardId + 1 ) % total;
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
        newLine(8);
      }
      showButtonMultipleChoiceX("[ S T A R T ]",new button(), buttonId.START, 1, gameOptions.START);
      // 202607の実験のためのボタン
      //showButtonCounter("[2026 experiment]",new button(), buttonId.Experiment,0);
    }
    else if (gameOptions.gameMode == 1) {// simulator
      // strategy
      showMessagePass("strategy:", this.left, this.top);
      showButtonMultipleChoiceX("[MC]", new button(), buttonId.simStrategy, 1, gameOptions.simStrategy);
      showButtonMultipleChoiceX("[UCB1]", new button(), buttonId.simStrategy, 2, gameOptions.simStrategy);
      showButtonMultipleChoiceX("[UCT]", new button(), buttonId.simStrategy, 3, gameOptions.simStrategy);
      newLine(1);
      if (gameOptions.simStrategy == 1) {//[fullRandom]
        showMessagePass("playoutCount:", this.left, this.top);
        showButtonMultipleChoiceX("[1K]", new button(), buttonId.playoutCountOption, 1, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[10K]", new button(), buttonId.playoutCountOption, 2, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[100K]", new button(), buttonId.playoutCountOption, 3, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[limit]", new button(), buttonId.playoutCountOption, 4, gameOptions.playoutCountOption);
        newLine(1);
      } else if (gameOptions.simStrategy == 2 ){//[UCB]
        showMessagePass("playoutTimeLimit:", this.left, this.top);
        showButtonMultipleChoiceX("[10sec]", new button(), buttonId.playoutCountOption, 11, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[30sec]", new button(), buttonId.playoutCountOption, 12, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[60sec]", new button(), buttonId.playoutCountOption, 13, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[limit]", new button(), buttonId.playoutCountOption, 14, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[fast]", new button(), buttonId.playoutCountOption, 15, gameOptions.playoutCountOption);
        newLine(1);
      } else {//gameOptions.simStrategy == 3 
        showMessagePass("option:", this.left, this.top);
        showButtonMultipleChoiceX("[D4/cutOff]", new button(), buttonId.playoutCountOption, 21, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D4/noCutOff]", new button(), buttonId.playoutCountOption, 22, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D5/cutOff]", new button(), buttonId.playoutCountOption, 23, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D5/noCutOff]", new button(), buttonId.playoutCountOption, 24, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[manual]", new button(), buttonId.playoutCountOption, 25, gameOptions.playoutCountOption);
        newLine(1);
        showMessagePass(":", this.left, this.top);
        showButtonMultipleChoiceX("[D4/E100/P1]", new button(), buttonId.playoutCountOption, 26, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D4/E100/P2]", new button(), buttonId.playoutCountOption, 27, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D5/E100/P1]", new button(), buttonId.playoutCountOption, 28, gameOptions.playoutCountOption);
        showButtonMultipleChoiceX("[D5/E100/P2]", new button(), buttonId.playoutCountOption, 29, gameOptions.playoutCountOption);
        newLine(1);
        if (gameOptions.playoutCountOption == 25) {
          showMessagePass("expandThreshold:", this.left, this.top);
          showButtonMultipleChoiceX("[10]", new button(), buttonId.expandThreshold, 10, gameOptions.expandThreshold);
          showButtonMultipleChoiceX("[50]", new button(), buttonId.expandThreshold, 50, gameOptions.expandThreshold);
          showButtonMultipleChoiceX("[100]", new button(), buttonId.expandThreshold, 100, gameOptions.expandThreshold);
          showButtonMultipleChoiceX("[500]", new button(), buttonId.expandThreshold, 500, gameOptions.expandThreshold);
          showButtonMultipleChoiceX("[1000]", new button(), buttonId.expandThreshold, 1000, gameOptions.expandThreshold);
          newLine(1);
          showMessagePass("depth:", this.left, this.top);
          showButtonMultipleChoiceX("[2]", new button(), buttonId.depthMax, 2, gameOptions.depthMax);
          showButtonMultipleChoiceX("[3]", new button(), buttonId.depthMax, 3, gameOptions.depthMax);
          showButtonMultipleChoiceX("[4]", new button(), buttonId.depthMax, 4, gameOptions.depthMax);
          showButtonMultipleChoiceX("[5]", new button(), buttonId.depthMax, 5, gameOptions.depthMax);
          showButtonMultipleChoiceX("[6]", new button(), buttonId.depthMax, 6, gameOptions.depthMax);
          newLine(1);
          showMessagePass("use early stop rule:", this.left, this.top);
          showButtonMultipleChoiceX("[5k]", new button(), buttonId.useEarlyStopRule, 1, gameOptions.useEarlyStopRule);
          showButtonMultipleChoiceX("[10k]", new button(), buttonId.useEarlyStopRule, 2, gameOptions.useEarlyStopRule);
          showButtonMultipleChoiceX("[25k]", new button(), buttonId.useEarlyStopRule, 3, gameOptions.useEarlyStopRule);
          showButtonMultipleChoiceX("[50k]", new button(), buttonId.useEarlyStopRule, 4, gameOptions.useEarlyStopRule);
          showButtonMultipleChoiceX("[100k]", new button(), buttonId.useEarlyStopRule, 5, gameOptions.useEarlyStopRule);
          showButtonMultipleChoiceX("[without cutoff]", new button(), buttonId.useEarlyStopRule, 6, gameOptions.useEarlyStopRule);
          newLine(1);
          showMessagePass("playout:", this.left, this.top);
          showButtonMultipleChoiceX("[Random]", new button(), buttonId.playoutPolicy, 1, gameOptions.playoutPolicy);
          showButtonMultipleChoiceX("[Corner]", new button(), buttonId.playoutPolicy, 2, gameOptions.playoutPolicy);
          showButtonMultipleChoiceX("[Cross-Corner]", new button(), buttonId.playoutPolicy, 3, gameOptions.playoutPolicy);
          newLine(1);
          showMessagePass("playerOrder:", this.left, this.top);
          showButtonMultipleChoiceX("[full Random]", new button(), buttonId.playerOrder, 0, gameOptions.playerOrder);
          //showButtonMultipleChoice("[cond. Random]", new button(), buttonId.playerOrder, 1, gameOptions.playerOrder);
          showButtonMultipleChoiceX("[weighted Random]", //
            new button(), buttonId.playerOrder, order.weightedRandom, gameOptions.playerOrder);
          showButtonMultipleChoiceX("[in turn]", new button(), buttonId.playerOrder, 4, gameOptions.playerOrder);
          newLine(1);
          if (gameOptions.playerOrder  == order.weightedRandom){
            showMessagePass("Weight:", this.left, this.top);
            showMessagePass(" [R : ", this.left, this.top);
            showButtonMultipleChoiceX(""+gameOptions.conditionalOrderRrate +"]", //
              new button(), buttonId.conditionalOrderRrate, 1, gameOptions.conditionalOrderRrate);
            showMessagePass(" [G : ", this.left, this.top);
            showButtonMultipleChoiceX(""+gameOptions.conditionalOrderGrate +"]", //
              new button(), buttonId.conditionalOrderGrate, 1, gameOptions.conditionalOrderGrate);
            showMessagePass(" [W : ", this.left, this.top);
            showButtonMultipleChoiceX(""+gameOptions.conditionalOrderWrate +"]", //
              new button(), buttonId.conditionalOrderWrate, 1, gameOptions.conditionalOrderWrate);
            showMessagePass(" [B : ", this.left, this.top);
            showButtonMultipleChoiceX(""+gameOptions.conditionalOrderBrate +"]", //
              new button(), buttonId.conditionalOrderBrate, 1, gameOptions.conditionalOrderBrate);
            newLine(1);
          }
          showMessagePass("absence now:", this.left, this.top);
          showButtonMultipleChoiceX("[R]", new button(), buttonId.Absence0R, 1, gameOptions.Absence0R);
          showButtonMultipleChoiceX("[G]", new button(), buttonId.Absence0G, 1, gameOptions.Absence0G);
          showButtonMultipleChoiceX("[W]", new button(), buttonId.Absence0W, 1, gameOptions.Absence0W);
          showButtonMultipleChoiceX("[B]", new button(), buttonId.Absence0B, 1, gameOptions.Absence0B);
          showMessagePass(" absence next:", this.left, this.top);
          showButtonMultipleChoiceX("[R]", new button(), buttonId.Absence1R, 1, gameOptions.Absence1R);
          showButtonMultipleChoiceX("[G]", new button(), buttonId.Absence1G, 1, gameOptions.Absence1G);
          showButtonMultipleChoiceX("[W]", new button(), buttonId.Absence1W, 1, gameOptions.Absence1W);
          showButtonMultipleChoiceX("[B]", new button(), buttonId.Absence1B, 1, gameOptions.Absence1B);
          newLine(1);
          showMessagePass("Pruning:", this.left, this.top);
          showButtonMultipleChoiceX("[P1]", new button(), buttonId.pruning, 1, gameOptions.pruning);
          showButtonMultipleChoiceX("[P2]", new button(), buttonId.pruning, 2, gameOptions.pruning);
          showButtonMultipleChoiceX("[no pruning]", new button(), buttonId.pruning, 999, gameOptions.pruning);
          showMessagePass("/ uct option:", this.left, this.top);
          showButtonMultipleChoiceX("[maxn]", new button(), buttonId.uctOption, 1, gameOptions.uctOption);
          showButtonMultipleChoiceX("[paranoid]", new button(), buttonId.uctOption, 2, gameOptions.uctOption);
        } else {
          showMessagePass("expandThreshold: ["+str(gameOptions.expandThreshold)+"], ", this.left, this.top);
          // newLine(1);
          showMessagePass("depth: ["+str(gameOptions.depthMax)+"], ", this.left, this.top);
          newLine(1);
          showMessagePass("use early stop rule:", this.left, this.top);
          switch (gameOptions.useEarlyStopRule){
          case 1: showMessagePass("[5k],", this.left, this.top);break;  
          case 2: showMessagePass("[10k],", this.left, this.top);break;  
          case 3: showMessagePass("[25k],", this.left, this.top);break;  
          case 4: showMessagePass("[50k],", this.left, this.top);break;  
          case 5: showMessagePass("[100k],", this.left, this.top);break;  
          case 6: showMessagePass("[without cutoff],", this.left, this.top);break;  
          }
          //newLine(1);
          showMessagePass("playout:", this.left, this.top);
          switch(gameOptions.playoutPolicy){
            case 1: showMessagePass("[Random],", this.left, this.top);break; 
            case 2: showMessagePass("[Corner],", this.left, this.top);break; 
            case 3: showMessagePass("[Cross-Corner],", this.left, this.top);break; 
          }
          newLine(1);
          showMessagePass("playerOrder:", this.left, this.top);
          switch(gameOptions.playerOrder){
            case 0: showMessagePass("[full Random],", this.left, this.top);break; 
            case 3: showMessagePass("[weighted Random],", this.left, this.top);break; 
            case 4: showMessagePass("[in turn],", this.left, this.top);break; 
          }
          //newLine(1);
          if (gameOptions.playerOrder  == order.weightedRandom){
            showMessagePass("Weight:", this.left, this.top);
            showMessagePass(" [R] ", this.left, this.top);
            showMessagePass("["+gameOptions.conditionalOrderRrate +"]", //
               this.left, this.top);
            showMessagePass(" [G] ", this.left, this.top);
            showMessagePass("["+gameOptions.conditionalOrderGrate +"]", //
               this.left, this.top);
            showMessagePass(" [W] ", this.left, this.top);
            showMessagePass("["+gameOptions.conditionalOrderWrate +"]", //
               this.left, this.top);
            showMessagePass(" [B] ", this.left, this.top);
            showMessagePass("["+gameOptions.conditionalOrderBrate +"]", //
               this.left, this.top);
          }
          newLine(1);
          showMessagePass("Pruning:", this.left, this.top);
          switch(gameOptions.pruning){
            case 1: showMessagePass("[P1],", this.left, this.top);break; 
            case 2: showMessagePass("[P2],", this.left, this.top);break; 
            case 3: showMessagePass("[no pruning],", this.left, this.top);break; 
          }
          showMessagePass("/ uct option:", this.left, this.top);
          switch(gameOptions.uctOption){
            case 1: showMessagePass("[maxn],", this.left, this.top);break; 
            case 2: showMessagePass("[pranoid],", this.left, this.top);break; 
          }
        }
        newLine(1);
      }
      showButtonCounter("[New list]",new button(), buttonId.NewList,0);
      showButtonCounter("[Open file]",new button(), buttonId.OpenFile,0);
      showButtonCounter("[Save file]",new button(), buttonId.SaveFile,0);
      showButtonCounter("[Delete from list]",new button(), buttonId.DeleteFromList,0);
      newLine(1);
      int total = simulatorStartBoard.size();
      if (total>0) {
        float smallBoardDispSize = utils.fontSize;
        float boardDispSize = smallBoardDispSize*1.5;
        int now = (gameOptions.StartBoardId) % total;
        int prev = (gameOptions.StartBoardId + total -1 ) % total;
        int next = (gameOptions.StartBoardId + 1 ) % total;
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
        newLine(8);
      }
      showButtonMultipleChoiceX("[ S T A R T ]",new button(), buttonId.START, 1, gameOptions.START);
      // 202607の実験のためのボタン
      if (gameOptions.simStrategy == 3 ){
        showButtonCounter("[100 times sim]",new button(), buttonId.Experiment,0);
      }
    }
  }
};
