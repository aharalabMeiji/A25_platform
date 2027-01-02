class gameNode {
  
}

class uctNode{
  
  float na=0;// このノードの試行回数
  float[] nx, no;// チャンスノード(1-4)の試行回数
  boolean[] onRGWB;
  float[] wx;// このノード(0)、チャンスノード(1-4)の勝利回数
  float[] wo;// このノード(0)、チャンスノード(1-4)の（逆伝播に依存しない）勝利回数
  float[] px;// このノード(0)、チャンスノード(1-4)の累積パネル数
  float[] po;// このノード(0)、チャンスノード(1-4)の（逆伝播に依存しない）累積パネル数
  //float[] waR, waG, waW, waB ;// このノードの（誰にとっての）勝利回数
  //float[] paR, paG, paW, paB;// このノードの（誰にとっての）累積パネル数
  int ncR, ncG, ncW, ncB;//このノードの（誰にとっての）展開済みの子ノードの数
  int []bd;// 盤面// ここをboard 型にするかどうか。
  //float NN=1;// 累計試行回数
  float[] uct;//使わないかも
  float uctValue;// こっちを使う
  int player=0;//currentPlayerがいいかも
  int rootPlayer=0;// = this.ancestor.player
  int move=-1;// attack chance時には、625までの数が入る。
  ArrayList<uctNode> legalMoves=null;// children から変更。深さ１の子供たち。
  ArrayList<uctNode> childR,childG,childW,childB;// チャンスノードの代わりに、子供を４つに分ける251018
  uctNode bcR, bcG, bcW, bcB;// best child　使わないかも
  String id;
  int depth;
  uctNode parent=null;//すぐ上の手ノード
  boolean attackChanceNode=false;
  ArrayList<uctNode> activeNodes=null;// アクティブな葉ノード
  uctNode ancestor = null;// 第1世代の子ノード＝葉ノードの先祖
  //boolean thisIsChanceNode = false;// チャンスノードではない／である
  uctNode() {
    this.initUctNode();
    //thisIsChanceNode=false;
  }
  void initUctNode(){
    initRewardOfNode();
    bd=new int[25];
    uct=new float[5];//使わないかも
    for (int p=0; p<5; p++) uct[p]=0;//使わないかも
    legalMoves = null;
    childR = childG = childW = childB = null;
    ncR=ncG=ncW=ncB=0;//小ノードの数、つかわない
    bcR=bcG=bcW=bcB=null;// best child、つかわない
    id="";
    depth=0;    
    attackChanceNode=false;
    onRGWB=new boolean[5];
    onRGWB[1]=onRGWB[2]=onRGWB[3]=onRGWB[4]=true;
  }
  void initRewardOfNode(){
    na=0;nx=new float[5];no=new float[5];
    for (int p=0; p<5; p++) nx[p]=no[p]=0;
    wx=new float[25];wo=new float[25];
    for (int p=0; p<25; p++) wx[p]=wo[p]=0;
    px=new float[25];po=new float[25];
    for (int p=0; p<25; p++) px[p]=po[p]=0;
  }
  float getNa(int player){
    switch(player){
      case 0: return na;
      case 1:case 2:case 3:case 4: return nx[player];
    }
    return 0;
  }
  float getWa(int player, int p){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    return wx[qp];
  }
  float getPa(int player, int p){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    return px[qp];
  }
  void setNa(int player, float value){
    switch(player){
      case 0: na = value; break;
      case 1: case 2: case 3: case 4: nx[player] = value; break;
    }
  }
  void setWa(int player, int p, float value){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    wx[qp] = value; 
  }
  void setPa(int player, int p, float value){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    px[qp] = value;
  }
  void addNa(int player, float buff){
    switch(player){
      case 0: na += buff; break;
      case 1: case 2: case 3: case 4: nx[player] += buff; 
    }
  }
  void addWa(int player, int p, float buff){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    wx[qp] += buff;
  }
  void addPa(int player, int p, float buff){
    int qp = player * 5 + p;
    assert 0<=qp && qp<25;
    px[qp] += buff;
  }
  void copyWo2Wa(int player,int p){
    int qp = player * 5 + p;
    wx[qp] = wo[qp];
  }
  void copyWa2Wo(int player,int p){
    int qp = player * 5 + p;
    wo[qp] = wx[qp];
  }
  void copyPo2Pa(int player,int p){
    int qp = player * 5 + p;
    px[qp] = po[qp];
  }
  void copyPa2Po(int player,int p){
    int qp = player * 5 + p;
    po[qp] = px[qp];
  }
  boolean setItem(int _p, int _m) {
    player=_p;
    move=_m;
    return false;
  }
  void setParameters(int _p, int _m, String _id, int _depth, 
    uctNode _ancestor, uctNode _parent, boolean _acn) {
    player=_p;
    move=_m;
    id = _id;
    depth=_depth;
    ancestor = _ancestor;
    parent = _parent;
    attackChanceNode = _acn;
  }
  void setRootPlayer(int _p){
    this.rootPlayer=_p;
  }
  //float UCTa(int player, int NN) {// NN:　累計試行回数
  //  float u1 = wa[player]/na;
  //  //float u2 = 1.0*sqrt(log(NN)/na);
  //  float u2 = 1.41421356*sqrt(log(NN)/na);
  //  //float u2 = 2.0*sqrt(log(NN)/na);
  //  return u1 + u2;
  //}
  float UCBValue(int NN){
    // maxnアルゴリズムのUCB値 + 盤面
    float u1 = getWa(0,player)/na;//
    if (u1>0.99 || u1<0.01)
      u1 += getPa(0,player)/na*0.004;
    float u2 = 1.41421356*sqrt(log(NN)/na);
    return u1 + u2;
  }
  float UCBVariation(int player, int NN, int option) {// NN:　累計試行回数
    // maxnアルゴリズムのUCB値 + 盤面
    float u1, u2; 
    //print(option);
    switch(option){
    case 2:// paranoid
      if (player==this.rootPlayer){
        u1 = getWa(0,player)/na;
        if (u1>0.99 || u1<0.01)
          u1 += getPa(0,player)/na*0.004;
      } else {
        u1 = 1.0 - getWa(0,this.rootPlayer)/na;
        if (u1>0.99 || u1<0.01)
          u1 += getPa(0,player)/na*0.004;
      }//println("player="+player+", rootPlayer="+this.rootPlayer);
      u2 = 1.41421356*sqrt(log(NN)/na);
      return u1 + u2;
    case 3:// hybrid (= maxn + paranoid)
      if (player==this.rootPlayer){
        u1 = getWa(0,player)/na;
        if (u1>0.99 || u1<0.01)
          u1 += getPa(0,player)*0.004;
      } else {
        u1 = (na - getWa(0,this.rootPlayer)+getWa(0,player))/na/2;
        if (u1>0.99 || u1<0.01)
          u1 += getPa(0,player)/na*0.004;
      }//println("player="+player+", rootPlayer="+this.rootPlayer);
      u2 = 1.41421356*sqrt(log(NN)/na);
      return u1 + u2;
    default:
      u1 = getWa(0,player)/na;//
      if (u1>0.99 || u1<0.01)
        u1 += getPa(0,player)/na*0.004;
      u2 = 1.41421356*sqrt(log(NN)/na);
      return u1 + u2;
    }
  }

  boolean attackChanceP(){
    int count0=0;
    int count5=0;
    for (int k=0; k<25; k++) {
      if (bd[k]==0) count0 ++;
      if (bd[k]==5) count5 ++;
    }
    if (count0==5 && count5==0) {
      return true;
    }
    return false;
  }

  void printlnBd(){
    print("ボード：");
    for (int kki=0; kki<5; kki++) {
      for (int kkj=0; kkj<5; kkj++) {
        print(" "+bd[kkj+kki*5]);
      }
      print(":");
    }
    println();   
  }
  boolean totalChildNullP(){
    if (childR!=null || childG!=null || childW!=null || childB!=null){
      return false;
    }
    return true;
  }
  int totalChildSize(){
    int total=0;
    if (childR!=null){
      total += childR.size();
    }
    if (childG!=null){
      total += childG.size();
    }
    if (childW!=null){
      total += childW.size();
    }
    if (childB!=null){
      total += childB.size();
    }
    return total;
  }
  ArrayList<uctNode> getChildList(int p){
    if (p==1) return childR;
    else if (p==2) return childG;
    else if (p==3) return childW;
    else return childB;
  }
  uctNode totalChildGet(int index){
    int size=totalChildSize();
    while (index<0) {
      index += size;
    }
    if (index < childR.size()){
      return childR.get(index);
    } 
    index -= childR.size();
    if (index < childG.size()){
      return childG.get(index);
    } 
    index -= childG.size();
    if (index < childW.size()){
      return childW.get(index);
    } 
    index -= childW.size();
    if (index < childB.size()){
      return childB.get(index);
    } 
    print("illegal call on uctNode::totalChildGet");
    return null;
  }
}

class chanceNode extends uctNode{
  // uctNodeに、一旦4つのchaceNodeをぶら下げる。（赤緑白青それぞれに対応させる。）
  // chaceNodeの下に対応させたプレイヤーの着手をぶら下げる。
  // バックプロパゲートの時、４つのchanceNodeの分母をそろえる作業を行う。
  // 分母はそのままで親ノードの成績を調整する、のほうが筋がよいか？
  // ４つのchanceNodeの「赤の」winrateがr_i/n_i (i=1,2,3,4)とかだったりしたとき、
  // n_parent = n_1+n_2+n_3+n_4
  // r_parent = (0.25*r_1/n_1+0.25*r_2/n_2+0.25*r_3/n_3+0.25*r_4/n_4)*n_parent
  // 現状ではここを(r_1+r_2+r_3+r_4)/n_parentで扱っていた。
  // ここを選べるようにしておくのが良いかと。
  chanceNode(){
    this.initUctNode();
    //thisIsChanceNode=true;
  }
}

//uctNode getMaxUcbFromNodeList(player pl, ArrayList<uctNode> nds, int NN) {
//  float best = 0;
//  uctNode bestNd=null;
//  for (uctNode nd : nds) {
//    float tmpUcb = nd.UCBValue(/*pl.playerColor,*/ NN);/////////////////////
//    if (best < tmpUcb) {
//      best = tmpUcb;
//      bestNd=nd;
//    }
//  }
//  return bestNd;
//}

int XXXBrain(player pl) {
  pl.myBoard.buildVP(pl.playerColor);
  // ここまでで、選ばれる権利のあるパネルの重みがすべて１になっている。
  //pl.myBoard.vp に、候補を整数値（大きい値ほど選ばれる確率が大きい）で入れておく。
  //候補を一つに絞ってもよいが、いつでも同じ動作になってしまうので、複数個の候補を重みをつけておくとよい。
  if (pl.myBoard.attackChanceP()) {
    // 本当は、置く場所と、をセットで回答させたい。
    pl.yellow=-1;//消す場所をここに入れておけば、あとでそのように処理をする。
  }
  return pl.chooseOne(pl.myBoard.vp);//配列vpの重みでランダムに一つ選ぶ
}

int XXXAttackChance(player pl) {
  if (pl.yellow!=-1) return pl.yellow;// すでに決定済みであれば、それを回答する。
  int[] ac = new int[25];
  for (int i=0; i<25; i++) {
    if (1<=pl.myBoard.s[i].col && pl.myBoard.s[i].col<=4) {
      ac[i]=1;
    } else {
      ac[i]=0;
    }
  }
  // ここまでで、選ばれる権利のあるパネルの重みがすべて１になっている。
  return pl.chooseOne(ac);//配列acの重みでランダムに一つ選ぶ
}
