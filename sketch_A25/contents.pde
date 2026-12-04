// contents line 750

contents contents = new contents();
class contents{
  float top=60, left=utils.hOffset;
  String buttonText="";
  contents(){
  }
  void show(){
    if (buttons==null)      buttons = new ArrayList<button>();
    else       buttons.clear();
    background(255);
    fill(0);
    showMessage("Attack 25 simulator", 20, 20);
    
  }
  void showMessage(String text, int left, int top){
    textSize(utils.fontSize);
    textAlign(LEFT, CENTER);
    text(text, left, top);
  }
};
void showContents() {
  if (buttons==null) {
    buttons = new ArrayList<button>();
  } else {
    buttons.clear();
  }
  background(255);
  fill(0);
  textSize(utils.fontSize);
  textAlign(LEFT, CENTER);
  text("Attack 25 simulator", 20, 20);
  float top=60, left=utils.hOffset;
  String buttonText="";
  // gameMode
  buttonText = "Game";
  buttonMenuGame = new button();
  buttonMenuGame.setLT(left, top, buttonText);
  buttonMenuGame.setItem("gameMode", 0);
  buttons.add(buttonMenuGame);
  if (gameOptions.gameMode == 0) fill(255, 0, 0);
  else fill(0);
  text(buttonText, left, top);
  left += (textWidth(buttonText)+20);
  buttonText = "Simulation";
  buttonMenuSimulation = new button();
  buttonMenuSimulation.setLT(left, top, buttonText);
  buttonMenuSimulation.setItem("gameMode", 1);
  buttons.add(buttonMenuSimulation);
  if (gameOptions.gameMode == 1) fill(255, 0, 0);
  else fill(0);
  text(buttonText, left, top);
  //
  fill(0);
  text(utils.filename, utils.mainL+utils.fontSize*22, utils.mainU-utils.fontSize);
  //
  top += utils.vStep;
  left=utils.hOffset;
  if (gameOptions.gameMode == 0) {// Game options
    // gamePlayer1
    String captionText = "gamePlayer1(Red):   ";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    buttonText = "[Human]";
    button buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("gamePlayer1", 0);
    buttons.add(buttonHuman1);
    if (gameOptions.gamePlayer1== 0) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[H]";
      buttonHuman1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Random]";
    button buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("gamePlayer1", 1);
    buttons.add(buttonRandom1);
    if (gameOptions.gamePlayer1 == 1) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[R]";
      buttonRandom1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    //buttonText = "[Heuristic]";
    //button buttonHeuristic2=new button();
    //buttonHeuristic2.setLT(left, top, buttonText);
    //buttonHeuristic2.setItem("gamePlayer1", 2);
    ////buttons.add(buttonHeuristic2);
    //if (gameOptions.gamePlayer1%10 == 2) fill(255, 0, 0);
    //else fill(0);
    //fill(200, 200, 200);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCB]";
    button buttonUCT1=new button();
    buttonUCT1.setLT(left, top, buttonText);
    buttonUCT1.setItem("gamePlayer1", 3);
    buttons.add(buttonUCT1);
    if (gameOptions.gamePlayer1 % 10 == 3) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[B]";
      buttonUCT1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+10);
    //
    buttonText = "[UCT]";
    button buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer1", 4);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer1 % 10==4) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[T]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCTp]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer1", 5);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer1 % 10==5) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[Tp]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[p1Paranoid]";
    button buttonUCTP1PARA=new button();
    buttonUCTP1PARA.setLT(left, top, buttonText);
    buttonUCTP1PARA.setItem("gamePlayer1", 6);
    buttons.add(buttonUCTP1PARA);
    if (gameOptions.gamePlayer1 % 10==6) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[p1Para]";
      buttonUCTP1PARA.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // gamePlayer2
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "gamePlayer2(Green):";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    buttonText = "[Human]";
    buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("gamePlayer2", 0);
    buttons.add(buttonHuman1);
    if (gameOptions.gamePlayer2 == 0) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[H]";
      buttonHuman1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Random]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("gamePlayer2", 1);
    buttons.add(buttonRandom1);
    if (gameOptions.gamePlayer2 == 1) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[R]";
      buttonRandom1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    //buttonText = "[Heuristic]";
    //buttonHeuristic2=new button();
    //buttonHeuristic2.setLT(left, top, buttonText);
    //buttonHeuristic2.setItem("gamePlayer2", 2);
    ////buttons.add(buttonHeuristic2);
    //if (gameOptions.gamePlayer2 == 2) fill(255, 0, 0);
    //else fill(0);
    //fill(200, 200, 200);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCB]";
    buttonUCT1=new button();
    buttonUCT1.setLT(left, top, buttonText);
    buttonUCT1.setItem("gamePlayer2", 3);
    buttons.add(buttonUCT1);
    if (gameOptions.gamePlayer2%10 == 3) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[B]";
      buttonUCT1.setLT(left, top, buttonText);
    }
    //fill(200, 200, 200);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer2", 4);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer2%10==4) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[T]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[pUCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer2", 5);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer2%10==5) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[pT]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[p1Paranoid]";
    buttonUCTP1PARA=new button();
    buttonUCTP1PARA.setLT(left, top, buttonText);
    buttonUCTP1PARA.setItem("gamePlayer2", 6);
    buttons.add(buttonUCTP1PARA);
    if (gameOptions.gamePlayer2%10==6) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[p1Para]";
      buttonUCTP1PARA.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // gamePlayer3
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "gamePlayer3(White):";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    buttonText = "[Human]";
    buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("gamePlayer3", 0);
    buttons.add(buttonHuman1);
    if (gameOptions.gamePlayer3 == 0) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[H]";
      buttonHuman1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Random]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("gamePlayer3", 1);
    buttons.add(buttonRandom1);
    if (gameOptions.gamePlayer3  == 1) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[R]";
      buttonRandom1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    //buttonText = "[Heuristic]";
    //buttonHeuristic2=new button();
    //buttonHeuristic2.setLT(left, top, buttonText);
    //buttonHeuristic2.setItem("gamePlayer3", 2);
    ////buttons.add(buttonHeuristic2);
    //if (gameOptions.gamePlayer3  == 2) fill(255, 0, 0);
    //else fill(0);
    //fill(200, 200, 200);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCB]";
    buttonUCT1=new button();
    buttonUCT1.setLT(left, top, buttonText);
    buttonUCT1.setItem("gamePlayer3", 3);
    buttons.add(buttonUCT1);
    if (gameOptions.gamePlayer3 %10 == 3)fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[B]";
      buttonUCT1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer3", 4);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer3 %10==4) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[T]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[pUCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer3", 5);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer3 %10==5) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[pT]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[p1Paranoid]";
    buttonUCTP1PARA=new button();
    buttonUCTP1PARA.setLT(left, top, buttonText);
    buttonUCTP1PARA.setItem("gamePlayer3", 6);
    buttons.add(buttonUCTP1PARA);
    if (gameOptions.gamePlayer3 %10==6) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[p1Para]";
      buttonUCTP1PARA.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // gamePlayer4
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "gamePlayer4(Blue):  ";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    buttonText = "[Human]";
    buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("gamePlayer4", 0);
    buttons.add(buttonHuman1);
    if (gameOptions.gamePlayer4 == 0) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[H]";
      buttonHuman1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Random]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("gamePlayer4", 1);
    buttons.add(buttonRandom1);
    if (gameOptions.gamePlayer4 == 1) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[R]";
      buttonRandom1.setLT(left, top, buttonText);
    }    
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    //buttonText = "[Heuristic]";
    //buttonHeuristic2=new button();
    //buttonHeuristic2.setLT(left, top, buttonText);
    //buttonHeuristic2.setItem("gamePlayer4", 2);
    ////buttons.add(buttonHeuristic2);
    //if (gameOptions.gamePlayer4 == 2) fill(255, 0, 0);
    //else fill(0);
    //fill(200, 200, 200);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCB]";
    buttonUCT1=new button();
    buttonUCT1.setLT(left, top, buttonText);
    buttonUCT1.setItem("gamePlayer4", 3);
    buttons.add(buttonUCT1);
    if (gameOptions.gamePlayer4%10 == 3) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[B]";
      buttonUCT1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer4", 4);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer4%10==4) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[T]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[pUCT]";
    buttonUCTMCTS1=new button();
    buttonUCTMCTS1.setLT(left, top, buttonText);
    buttonUCTMCTS1.setItem("gamePlayer4", 5);
    buttons.add(buttonUCTMCTS1);
    if (gameOptions.gamePlayer4%10==5) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[pT]";
      buttonUCTMCTS1.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[p1Paranoid]";
    buttonUCTP1PARA=new button();
    buttonUCTP1PARA.setLT(left, top, buttonText);
    buttonUCTP1PARA.setItem("gamePlayer4", 6);
    buttons.add(buttonUCTP1PARA);
    if (gameOptions.gamePlayer4%10==6) fill(255, 0, 0);
    else {
      fill(0);
      buttonText="[p1Para]";
      buttonUCTP1PARA.setLT(left, top, buttonText);
    }
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // playerOrder
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "Order:";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    //
    buttonText = "[Auto(Random)]";
    buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("playerOrder", order.fullRandom);
    buttons.add(buttonHuman1);
    if (gameOptions.playerOrder  == order.fullRandom) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Manual]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("playerOrder", order.manual);
    buttons.add(buttonRandom1);
    if (gameOptions.playerOrder  == order.manual) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Weighted Random]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("playerOrder", order.weightedRandom);
    buttons.add(buttonRandom1);
    if (gameOptions.playerOrder  == order.weightedRandom) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[in turn]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("playerOrder", order.inTurn);
    buttons.add(buttonRandom1);
    if (gameOptions.playerOrder  == order.inTurn) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // weighted random
    if (gameOptions.playerOrder  == order.weightedRandom){
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "Weight:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      captionText = " R:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderRrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderRrate", game.conditionalOrderRrate);
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " G:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderGrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderGrate ", game.conditionalOrderGrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " W:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderWrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderWrate ", game.conditionalOrderWrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " B:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderBrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderBrate ", game.conditionalOrderBrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
    }

    // Times
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "numGames:";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    buttonText = "[Once]";
    buttonHuman1=new button();
    buttonHuman1.setLT(left, top, buttonText);
    buttonHuman1.setItem("numGames", 1);
    buttons.add(buttonHuman1);
    if (gameOptions.numGames  == 1) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "["+game.times10+" times]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("numGames", game.times10);
    buttons.add(buttonRandom1);
    if (gameOptions.numGames  == game.times10) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "["+game.times100+" times]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("numGames", game.times100);
    buttons.add(buttonRandom1);
    if (gameOptions.numGames  == game.times100) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "["+game.times1000+" times]";
    buttonRandom1=new button();
    buttonRandom1.setLT(left, top, buttonText);
    buttonRandom1.setItem("numGames", game.times1000);
    buttons.add(buttonRandom1);
    if (gameOptions.numGames  == game.times1000) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    top += utils.vStep;
    left=utils.hOffset;
    //
    buttonText = "[New list]";
    buttonNew = new button();
    buttonNew.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Open file]";
    buttonOpenFile = new button();
    buttonOpenFile.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Save file]";
    buttonSaveFile = new button();
    buttonSaveFile.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Delete from list]";
    buttonDeleteFromList = new button();
    buttonDeleteFromList.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Kifu Folder]";
    buttonKifuFolder = new button();
    buttonKifuFolder.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    top += utils.vStep;
    left=utils.hOffset;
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
      top += utils.vStep*7;
    }
    // Start
    top += utils.vStep;
    left=utils.hOffset;
    buttonText = "S T A R T";
    buttonStart=new button();
    buttonStart.setLT(left, top, buttonText);
    fill(255, 0, 0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    // 202607の実験のためのボタン
    //top += utils.vStep;
    //left=utils.hOffset;
    //buttonText = "[2026 experiment]";
    //buttonExperiment=new button();
    //buttonExperiment.setLT(left, top, buttonText);
    //fill(255, 0, 0);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);

} else if (gameOptions.gameMode == 1) {///////////////////////////////////////// Simulation options
    fill(0);
    text(utils.filename, utils.mainL+utils.fontSize*22, utils.mainU-utils.fontSize);
    // シミュレーション方法選択
    //top += utils.vStep;
    left=utils.hOffset;
    String captionText = "Sim :";
    fill(0);
    text(captionText, left, top);
    //gameOptions.set("SimTimes", 2);
    left += (textWidth(captionText)+utils.hSpace);
    //
    buttonText = "[MC]";
    button buttonSimMethod1=new button();
    buttonSimMethod1.setLT(left, top, buttonText);
    buttonSimMethod1.setItem("SimMethod", 1);
    buttons.add(buttonSimMethod1);
    if (gameOptions.get("SimMethod") == 1) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCB1]";
    button buttonSimMethod2=new button();
    buttonSimMethod2.setLT(left, top, buttonText);
    buttonSimMethod2.setItem("SimMethod", 2);
    buttons.add(buttonSimMethod2);
    if (gameOptions.get("SimMethod") == 2) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[UCT]";
    button buttonSimMethod3=new button();
    buttonSimMethod3.setLT(left, top, buttonText);
    buttonSimMethod3.setItem("SimMethod", 3);
    buttons.add(buttonSimMethod3);
    if (gameOptions.get("SimMethod") == 3) fill(255, 0, 0);
    else fill(0);
    //fill(200, 200, 200);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    // シミュレーション回数
    // Times
    if (gameOptions.get("SimMethod") == 1) {//[fullRandom]
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "Time:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[1K]";
      button buttontimes1=new button();
      buttontimes1.setLT(left, top, buttonText);
      buttontimes1.setItem("SimTimes", 1);
      buttons.add(buttontimes1);
      if (gameOptions.get("SimTimes") == 1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[10K]";
      button buttontimes2=new button();
      buttontimes2.setLT(left, top, buttonText);
      buttontimes2.setItem("SimTimes", 2);
      buttons.add(buttontimes2);
      if (gameOptions.get("SimTimes") == 2) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[limit]";
      button buttontimes3=new button();
      buttontimes3.setLT(left, top, buttonText);
      buttontimes3.setItem("SimTimes", 3);
      buttons.add(buttontimes3);
      if (gameOptions.get("SimTimes") == 3) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
    } else if (gameOptions.get("SimMethod") == 2 ){//[UCB]
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "Time:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[10 sec]";
      button buttontimes1=new button();
      buttontimes1.setLT(left, top, buttonText);
      buttontimes1.setItem("SimTimes", 11);
      buttons.add(buttontimes1);
      if (gameOptions.get("SimTimes") == 11) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[60 secs]";
      button buttontimes2=new button();
      buttontimes2.setLT(left, top, buttonText);
      buttontimes2.setItem("SimTimes", 12);
      buttons.add(buttontimes2);
      if (gameOptions.get("SimTimes") == 12) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[limit]";
      button buttontimes3=new button();
      buttontimes3.setLT(left, top, buttonText);
      buttontimes3.setItem("SimTimes", 13);
      buttons.add(buttontimes3);
      if (gameOptions.get("SimTimes") == 13) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
    } else {//gameOptions.get("SimMethod") == 3 
      //println("L561@contents",gameOptions.get("SimTimes"));
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "Option:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[D4/wC]";
      button buttontimes1=new button();
      buttontimes1.setLT(left, top, buttonText);
      buttontimes1.setItem("SimTimes", 21);
      buttons.add(buttontimes1);
      if (gameOptions.get("SimTimes") == 21) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D4/woC]";
      button buttontimes2=new button();
      buttontimes2.setLT(left, top, buttonText);
      buttontimes2.setItem("SimTimes", 22);
      buttons.add(buttontimes2);
      if (gameOptions.get("SimTimes") == 22) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D5/wC]";
      button buttontimes3=new button();
      buttontimes3.setLT(left, top, buttonText);
      buttontimes3.setItem("SimTimes", 23);
      buttons.add(buttontimes3);
      if (gameOptions.get("SimTimes") == 23) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D5/woC]";
      button buttontimes4=new button();
      buttontimes4.setLT(left, top, buttonText);
      buttontimes4.setItem("SimTimes", 24);
      buttons.add(buttontimes4);
      if (gameOptions.get("SimTimes") == 24) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[manual]";
      button buttontimes5=new button();
      buttontimes5.setLT(left, top, buttonText);
      buttontimes5.setItem("SimTimes", 25);
      buttons.add(buttontimes5);
      if (gameOptions.get("SimTimes") == 25) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      ////
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "      ";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[D4/E100/P1]";
      button buttontimes6=new button();
      buttontimes6.setLT(left, top, buttonText);
      buttontimes6.setItem("SimTimes", 26);
      buttons.add(buttontimes6);
      if (gameOptions.get("SimTimes") == 26) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D4/E100/P2]";
      button buttontimes7=new button();
      buttontimes7.setLT(left, top, buttonText);
      buttontimes7.setItem("SimTimes", 27);
      buttons.add(buttontimes7);
      if (gameOptions.get("SimTimes") == 27) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D5/E100/P1]";
      button buttontimes8=new button();
      buttontimes8.setLT(left, top, buttonText);
      buttontimes8.setItem("SimTimes", 28);
      buttons.add(buttontimes8);
      if (gameOptions.get("SimTimes") == 28) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[D5/E100/P2]";
      button buttontimes9=new button();
      buttontimes9.setLT(left, top, buttonText);
      buttontimes9.setItem("SimTimes", 29);
      buttons.add(buttontimes9);
      if (gameOptions.get("SimTimes") == 29) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
    }
    if (gameOptions.get("SimMethod") == 3 ){
      top += utils.vStep;
      left=utils.hOffset;
      //
      fill(255, 0, 0);
      if (gameOptions.get("SimTimes") == 21) text("max depth=4, visit/node=10, with cancelling",left,top);
      else if (gameOptions.get("SimTimes") == 22) text("max depth=4, visit/node=10, w/o cancelling",left,top);
      else if (gameOptions.get("SimTimes") == 23) text("max depth=5, visit/node=10, with cancelling",left,top);
      else if (gameOptions.get("SimTimes") == 24) text("max depth=5, visit/node=10, w/o cancelling",left,top);
      else if (gameOptions.get("SimTimes") == 26) text("max depth=4, visit/node=100, pruning 1",left,top);
      else if (gameOptions.get("SimTimes") == 27) text("max depth=4, visit/node=100, pruning 2",left,top);
      else if (gameOptions.get("SimTimes") == 28) text("max depth=5, visit/node=100, pruning 1",left,top);
      else if (gameOptions.get("SimTimes") == 29) text("max depth=5, visit/node=100, pruning 2",left,top);
      else if (gameOptions.get("SimTimes") == 25) {
        //
        captionText = "visit/node:";
        fill(0);
        text(captionText, left, top);
        left += (textWidth(captionText)+utils.hSpace);
        //
        buttonText = "[10]";
        button buttonExpandThreshold1=new button();
        buttonExpandThreshold1.setLT(left, top, buttonText);
        buttonExpandThreshold1.setItem("expandThreshold", 10);
        buttons.add(buttonExpandThreshold1);
        if (gameOptions.get("expandThreshold")==10) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[100]";
        button buttonExpandThreshold2=new button();
        buttonExpandThreshold2.setLT(left, top, buttonText);
        buttonExpandThreshold2.setItem("expandThreshold", 100);
        buttons.add(buttonExpandThreshold2);
        if (gameOptions.get("expandThreshold")==100) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[1000]";
        button buttonExpandThreshold3=new button();
        buttonExpandThreshold3.setLT(left, top, buttonText);
        buttonExpandThreshold3.setItem("expandThreshold", 1000);
        buttons.add(buttonExpandThreshold3);
        if (gameOptions.get("expandThreshold")==1000) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[5000]";
        button buttonExpandThreshold4=new button();
        buttonExpandThreshold4.setLT(left, top, buttonText);
        buttonExpandThreshold4.setItem("expandThreshold", 5000);
        buttons.add(buttonExpandThreshold4);
        if (gameOptions.get("expandThreshold")==5000) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        top += utils.vStep;
        left=utils.hOffset;
        //

        captionText = "max depth:";
        fill(0);
        text(captionText, left, top);
        left += (textWidth(captionText)+utils.hSpace);
        //
        buttonText = "[2]";
        button buttonDepthMax1=new button();
        buttonDepthMax1.setLT(left, top, buttonText);
        buttonDepthMax1.setItem("depthMax", 2);
        buttons.add(buttonDepthMax1);
        if (gameOptions.get("depthMax")==2) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[3]";
        button buttonDepthMax2=new button();
        buttonDepthMax2.setLT(left, top, buttonText);
        buttonDepthMax2.setItem("depthMax", 3);
        buttons.add(buttonDepthMax2);
        if (gameOptions.get("depthMax")==3) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[4]";
        button buttonDepthMax3=new button();
        buttonDepthMax3.setLT(left, top, buttonText);
        buttonDepthMax3.setItem("depthMax", 4);
        buttons.add(buttonDepthMax3);
        if (gameOptions.get("depthMax")==4) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[5]";
        button buttonDepthMax4=new button();
        buttonDepthMax4.setLT(left, top, buttonText);
        buttonDepthMax4.setItem("depthMax", 5);
        buttons.add(buttonDepthMax4);
        if (gameOptions.get("depthMax")==5) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[6]";
        button buttonDepthMax5=new button();
        buttonDepthMax5.setLT(left, top, buttonText);
        buttonDepthMax5.setItem("depthMax", 6);
        buttons.add(buttonDepthMax5);
        if (gameOptions.get("depthMax")==6) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        top += utils.vStep;
        left=utils.hOffset;
        //
        captionText = "loop Cancelling:";
        fill(0);
        text(captionText, left, top);
        left += (textWidth(captionText)+utils.hSpace);
        //
        buttonText = "[5k]";
        button buttonCancelling1=new button();
        buttonCancelling1.setLT(left, top, buttonText);
        buttonCancelling1.setItem("wCancel", 1);
        buttons.add(buttonCancelling1);
        if (gameOptions.get("wCancel")==1) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[10k]";
        button buttonCancelling3=new button();
        buttonCancelling3.setLT(left, top, buttonText);
        buttonCancelling3.setItem("wCancel", 3);
        buttons.add(buttonCancelling3);
        if (gameOptions.get("wCancel")==3) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[20k]";
        button buttonCancelling4=new button();
        buttonCancelling4.setLT(left, top, buttonText);
        buttonCancelling4.setItem("wCancel", 4);
        buttons.add(buttonCancelling4);
        if (gameOptions.get("wCancel")==4) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[50k]";
        button buttonCancelling5=new button();
        buttonCancelling5.setLT(left, top, buttonText);
        buttonCancelling5.setItem("wCancel", 5);
        buttons.add(buttonCancelling5);
        if (gameOptions.get("wCancel")==5) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[100k]";
        button buttonCancelling6=new button();
        buttonCancelling6.setLT(left, top, buttonText);
        buttonCancelling6.setItem("wCancel", 6);
        buttons.add(buttonCancelling6);
        if (gameOptions.get("wCancel")==6) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
        //
        buttonText = "[without Cancel]";
        button buttonCancelling2=new button();
        buttonCancelling2.setLT(left, top, buttonText);
        buttonCancelling2.setItem("wCancel", 2);
        buttons.add(buttonCancelling2);
        if (gameOptions.get("wCancel")==2) fill(255, 0, 0);
        else fill(0);
        text(buttonText, left, top);
        left += (textWidth(buttonText)+utils.hSpace);
      }
    }
    //
    // playoutPolicy
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "Playout:";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    //
    buttonText ="[Random]";
    button button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playoutPolicy", 0);
    buttons.add(button1);
    if (gameOptions.playoutPolicy == 0) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Corner]";
    button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playoutPolicy", 1);
    buttons.add(button1);
    if (gameOptions.playoutPolicy == 1) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Cross-Corner]";
    button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playoutPolicy", 2);
    buttons.add(button1);
    if (gameOptions.playoutPolicy == 2) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);

    // playerOrder
    top += utils.vStep;
    left=utils.hOffset;
    captionText = "playerOrder:";
    fill(0);
    text(captionText, left, top);
    left += (textWidth(captionText)+utils.hSpace);
    //
    buttonText = "[Full Random]";
    button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playerOrder", 0);
    buttons.add(button1);
    if (gameOptions.playerOrder  == 0) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Weighted Random]";
    button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playerOrder", 3);
    buttons.add(button1);
    if (gameOptions.playerOrder  == 3) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[in turn]";
    button1=new button();
    button1.setLT(left, top, buttonText);
    button1.setItem("playerOrder", 4);
    buttons.add(button1);
    if (gameOptions.playerOrder  == 4) fill(255, 0, 0);
    else fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    if (gameOptions.playerOrder  == order.weightedRandom){
      //
      top += utils.vStep;
      left=utils.hOffset;
      captionText = "Weight:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      captionText = " R:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderRrate +"]";
      button buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderRrate", simulator.conditionalOrderRrate);
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " G:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderGrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderGrate ", simulator.conditionalOrderGrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " W:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderWrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderWrate ", simulator.conditionalOrderWrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      //
      captionText = " B:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      buttonText = "["+gameOptions.conditionalOrderBrate +"]";
      buttonRandom1=new button();
      buttonRandom1.setLT(left, top, buttonText);
      buttonRandom1.setItem("conditionalOrderBrate ", simulator.conditionalOrderBrate );
      buttons.add(buttonRandom1);
      fill(255, 0, 0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //      
      
    }
    if (gameOptions.get("SimMethod")==3){
      //
      top += utils.vStep;
      left=utils.hOffset;
      //
      captionText = "Absence now:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[R]";
      button buttonAbsence0R=new button();
      buttonAbsence0R.setLT(left, top, buttonText);
      buttonAbsence0R.setItem("Absence0R", 1-gameOptions.get("Absence0R"));
      buttons.add(buttonAbsence0R);
      if (gameOptions.get("Absence0R")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[G]";
      button buttonAbsence0G=new button();
      buttonAbsence0G.setLT(left, top, buttonText);
      buttonAbsence0G.setItem("Absence0G", 1-gameOptions.get("Absence0G"));
      buttons.add(buttonAbsence0G);
      if (gameOptions.get("Absence0G")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[W]";
      button buttonAbsence0W=new button();
      buttonAbsence0W.setLT(left, top, buttonText);
      buttonAbsence0W.setItem("Absence0W", 1-gameOptions.get("Absence0W"));
      buttons.add(buttonAbsence0W);
      if (gameOptions.get("Absence0W")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[B]";
      button buttonAbsence0B=new button();
      buttonAbsence0B.setLT(left, top, buttonText);
      buttonAbsence0B.setItem("Absence0B", 1-gameOptions.get("Absence0B"));
      buttons.add(buttonAbsence0B);
      if (gameOptions.get("Absence0B")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      captionText = "/  Absence next:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[R]";
      button buttonAbsence1R=new button();
      buttonAbsence1R.setLT(left, top, buttonText);
      buttonAbsence1R.setItem("Absence1R", 1-gameOptions.get("Absence1R"));
      buttons.add(buttonAbsence1R);
      if (gameOptions.get("Absence1R")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[G]";
      button buttonAbsence1G=new button();
      buttonAbsence1G.setLT(left, top, buttonText);
      buttonAbsence1G.setItem("Absence1G", 1-gameOptions.get("Absence1G"));
      buttons.add(buttonAbsence1G);
      if (gameOptions.get("Absence1G")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[W]";
      button buttonAbsence1W=new button();
      buttonAbsence1W.setLT(left, top, buttonText);
      buttonAbsence1W.setItem("Absence1W", 1-gameOptions.get("Absence1W"));
      buttons.add(buttonAbsence1W);
      if (gameOptions.get("Absence1W")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[B]";
      button buttonAbsence1B=new button();
      buttonAbsence1B.setLT(left, top, buttonText);
      buttonAbsence1B.setItem("Absence1B", 1-gameOptions.get("Absence1B"));
      buttons.add(buttonAbsence1B);
      if (gameOptions.get("Absence1B")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
    }
    //
    if (gameOptions.get("SimMethod") == 3 ){
      top += utils.vStep;
      left=utils.hOffset;
      //
      captionText = "Chance Nodes:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[Off]";
      button buttonChanceNode=new button();
      buttonChanceNode.setLT(left, top, buttonText);
      buttonChanceNode.setItem("chanceNodeOn", 0);
      buttons.add(buttonChanceNode);
      if (gameOptions.get("chanceNodeOn")==0) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[On]";
      buttonChanceNode=new button();
      buttonChanceNode.setLT(left, top, buttonText);
      buttonChanceNode.setItem("chanceNodeOn", 1);
      buttons.add(buttonChanceNode);
      if (gameOptions.get("chanceNodeOn")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      captionText = "/  Pruning:";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[P1]";
      button buttonPruning1=new button();
      buttonPruning1.setLT(left, top, buttonText);
      buttonPruning1.setItem("pruning", 1);
      buttons.add(buttonPruning1);
      if (gameOptions.get("pruning")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[P2]";
      button buttonPruning2=new button();
      buttonPruning2.setLT(left, top, buttonText);
      buttonPruning2.setItem("pruning", 2);
      buttons.add(buttonPruning2);
      if (gameOptions.get("pruning")==2) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[no pruning]";
      button buttonPruning999=new button();
      buttonPruning999.setLT(left, top, buttonText);
      buttonPruning999.setItem("pruning", 999);
      buttons.add(buttonPruning999);
      if (gameOptions.get("pruning")==999) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      top += utils.vStep;
      left=utils.hOffset;
      //
      captionText = "UCT :";
      fill(0);
      text(captionText, left, top);
      left += (textWidth(captionText)+utils.hSpace);
      //
      buttonText = "[maxn]";
      button buttonUctOption1=new button();
      buttonUctOption1.setLT(left, top, buttonText);
      buttonUctOption1.setItem("uctOption", 1);
      buttons.add(buttonUctOption1);
      if (gameOptions.get("uctOption")==1) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[paranoid]";
      button buttonUctOption2=new button();
      buttonUctOption2.setLT(left, top, buttonText);
      buttonUctOption2.setItem("uctOption", 2);
      buttons.add(buttonUctOption2);
      if (gameOptions.get("uctOption")==2) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
      buttonText = "[hybrid]";
      button buttonUctOption3=new button();
      buttonUctOption3.setLT(left, top, buttonText);
      buttonUctOption3.setItem("uctOption", 3);
      buttons.add(buttonUctOption3);
      if (gameOptions.get("uctOption")==3) fill(255, 0, 0);
      else fill(0);
      text(buttonText, left, top);
      left += (textWidth(buttonText)+utils.hSpace);
      //
    }
    //
    top += utils.vStep;
    left=utils.hOffset;
    //
    buttonText = "[New list]";
    buttonNew = new button();
    buttonNew.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Open file]";
    buttonOpenFile = new button();
    buttonOpenFile.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    //buttonText = "("+filenamePath+")";
    //buttonOpenPsrFile = new button();
    //buttonOpenPsrFile.setLT(left, top, buttonText);
    //fill(0);
    //text(buttonText, left, top);
    //left += (textWidth(buttonText)+utils.hSpace);
    //
    //top += utils.vStep;
    //left = utils.hOffset;
    buttonText = "[Save TXT file]";
    buttonSaveFile = new button();
    buttonSaveFile.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    buttonText = "[Delete from list]";
    buttonDeleteFromList = new button();
    buttonDeleteFromList.setLT(left, top, buttonText);
    fill(0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);
    //
    top += utils.vStep;
    left=utils.hOffset;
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
    // Start　シミュレーションモードのスタート
    top += utils.vStep;
    left=utils.hOffset;
    buttonText = "S T A R T";
    buttonStart=new button();
    buttonStart.setLT(left, top, buttonText);
    fill(255, 0, 0);
    text(buttonText, left, top);
    // 202908の実験のためのボタン
    top += utils.vStep;
    left=utils.hOffset;
    buttonText = "[100 times sim]";
    buttonExperiment=new button();
    buttonExperiment.setLT(left, top, buttonText);
    fill(255, 0, 0);
    text(buttonText, left, top);
    left += (textWidth(buttonText)+utils.hSpace);  
  }
}
