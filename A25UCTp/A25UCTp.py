import string
import random
from tkinter import NO
import numpy

_boardSizeX:int = 5
_boardSizeY:int = 5
_boardSize:int = 25
_playerName = ["", "R", "G", "W", "B"]

class playout:
    def __init__(self):
        self.mainBoard:board = board()
        self.playoutOption=0
        self.option1=0## 0:all random, 1:corder-random
        self.nextPlayer=0## 0 free order, 1-:next player
        self.winpoint=[0] * 4
        self.panel=[0] * 4
    def setBoard(self, bd:list, option1:int, option2:int):
        self.mainBoard.setBoard(bd)
        self.option1 = option1
        self.nextPlayer = option2
        self.winpoint=[0.0] * 5
        self.panel=[0] * 5
        pass
    def playoutToEnd(self):
        count05=0
        nextTurn=self.nextPlayer
        for k in range(_boardSize):
            if self.mainBoard.isVacant(self.mainBoard.panelCol[k]):
                count05 += 1
        while(count05>0):
            if self.nextPlayer==0:
                nextTurn= random.randint(1, 4)
            self.nextPlayer=0
            assert 1<=nextTurn and nextTurn<=4
            self.mainBoard.buildPanelValid(nextTurn)
            if self.mainBoard.isAttackChance():
                ATT=[]
                for k in range(_boardSize):
                    if self.mainBoard.panelValid[k]>0:
                        ATT.append(k)
                assert len(ATT)>0
                attack = random.choice(ATT)
                self.mainBoard.move(nextTurn, attack)
                #print(str(nextTurn)+","+str(attack))
                TGT=[]
                for k in range(_boardSize):
                    if self.mainBoard.panelCol[k]>0:
                        TGT.append(k)
                target = random.choice(TGT)
                self.mainBoard.panelCol[target]=5
            else :
                ATT=[]
                for k in range(_boardSize):
                    if self.mainBoard.panelValid[k]>0:
                        ATT.append(k)
                assert len(ATT)>0
                attack = random.choice(ATT)
                self.mainBoard.move(nextTurn, attack)
                #print(str(nextTurn)+","+str(attack))
            #self.mainBoard.displayBoard()
            count05=0
            for k in range(_boardSize):
                if self.mainBoard.isVacant(self.mainBoard.panelCol[k]):
                    count05 += 1
        noPanel=[0] * 5
        for k in range(_boardSize):
            assert self.mainBoard.panelCol[k]>0
            noPanel[self.mainBoard.panelCol[k]] += 1
        for p in range(1,5):
            self.panel[p]=noPanel[p]
            pt1=0
            pt2=0
            for q in range(1,5):
                if noPanel[p]>noPanel[q]:
                    pt1 += 1
                if noPanel[p]>=noPanel[q]:
                    pt2 += 1
            self.winpoint[p]=0.0
            if pt2==4:
                self.winpoint[p] = 1.0/(4-pt1)   
            #if self.winpoint[p]>0:
            #    print ("player"+str(p)+" ", end="")
        #print("won.")
        pass

class board: 
    def __init__(self) -> None:
        self.panelCol = [0] * _boardSize
        self.panelValid = [0] * _boardSize
        self.othelloMove = [0] * _boardSize
        self.dirX = [-1,-1,-1,0,0,1,1,1]
        self.dirY = [-1,0,1,-1,1,-1,0,1]
        
    def displayBoard(self):
        k = 0
        for y in range(_boardSizeY):
            for x in range(_boardSizeX):
                print(self.panelCol[k], end=" ") 
                k += 1
            print()
        print("------------")
    def displayBoardValid(self):
        k = 0
        for y in range(_boardSizeY):
            for x in range(_boardSizeX):
                if self.isVacant(self.panelCol[k]) and self.panelValid[k]>0 :
                    print("*", end=" ")
                else :
                    print(self.panelCol[k], end=" ") 
                k += 1
            print()
        
            
    def setBoard(self, bd:list):
        for k in range(_boardSize):
            self.panelCol[k] = bd[k]
            #print(self.panelCol[k], end="")
        k = 0
    
    def isVacant (self, col:int) -> bool:
        if col == 0 or col == 5:
            return True
        else:
            return False
        
    def isInBoard (self, k:int) -> bool:
        if 0<=k and k<_boardSize:
            return True
        else:
            return False

    def isInBoardOrPass (self, k:int) -> bool:
        if 0<=k and k<_boardSize+1:
            return True
        else:
            return False
        
    def copyBoardTo(self, bd:list)-> None:
        for k in range(_boardSize):
            bd[k] = self.panelCol[k]
        pass

    def buildOthelloMove(self, player:int) -> bool:
        ret:bool=False
        for k in range(_boardSize):
            self.othelloMove[k] = 0
            if self.isVacant(self.panelCol[k]):
                sX = k % _boardSizeX
                sY = int(k/_boardSizeX)
                for d in range(8):
                    dX = self.dirX[d]
                    dY = self.dirY[d]
                    flag:int = 1
                    for n in range(1,5):
                        xX = sX + dX * n
                        yY = sY + dY * n
                        if 0<= xX and xX<5 and 0 <= yY and yY <5:
                            kk = xX + 5 * yY
                            kkCol = self.panelCol[kk]
                            if self.isVacant(kkCol):
                                break
                            elif flag==1:
                                if kkCol == player:
                                    break
                                else:
                                    flag = 2
                            elif flag == 2:
                                if kkCol == player:
                                    flag = 3
                                    break
                        else :
                            break
                    if flag == 3:
                        self.othelloMove[k] = 1
                        ret = True
                        break
        return ret
    
    def buildPanelValid(self, player:int)-> bool:
        starting:bool = True
        for k in range(_boardSize):
            self.panelValid[k] = 0
            if self.panelCol[k]>0:
                starting = False
        if starting:
            self.panelValid[12]
            return True
        opP:bool = self.buildOthelloMove(player)
        if opP: ## othello move exists
            for k in range(_boardSize):
                self.panelValid[k] = self.othelloMove[k]
            return True
        else: ## exists pair of moves of othello move
            ret :bool = False
            for k in range(_boardSize):
                if self.isVacant(self.panelCol[k]):
                    self.copyBoardTo(_gameSubBoard.panelCol)
                    _gameSubBoard.panelCol[k] = player
                    if (_gameSubBoard.buildOthelloMove(player)):
                        self.panelValid[k] = 1
                        ret = True
            if ret:
                return True
            else: ## last rule
                for k in range(_boardSize):
                    if self.isVacant(self.panelCol[k]):
                        sX = k % _boardSizeX
                        sY = int(k/_boardSizeX)
                        for d in range(8):
                            dX = self.dirX[d]
                            dY = self.dirY[d]
                            xX = sX + dX
                            yY = sY + dY
                            if 0<=xX and xX<5 and 0<=yY and yY<5:
                                if self.isVacant(self.panelCol[xX+5*yY])==False:
                                    self.panelValid[k] = 1
                                    ret = True
                return ret

    def move(self, player:int, panel:int)->None :
        assert self.isInBoardOrPass(panel)
        if panel==25:## pass
            return
        assert self.isVacant(self.panelCol[panel])
        self.panelCol[panel]=player
        sX = panel % 5
        sY = int(panel/5)
        for d in range(8):
            dX = self.dirX[d]
            dY = self.dirY[d]
            flag:int = 1
            flagK: int = 0
            for n in range(1,5):
                xX = sX + dX * n
                yY = sY + dY * n
                if 0<=xX and xX<5 and 0<=yY and yY<5:
                    kk = xX + 5 * yY
                    kkCol = self.panelCol[kk]
                    if self.isVacant(kkCol):
                        break
                    if flag==1:
                        if kkCol==player:
                            break
                        else:
                            flag = 2
                    elif flag==2:
                        if kkCol==player:
                            flag = 3
                            flagK = n
                            break
            if flag==3:
                for n in range(1, flagK):
                    xX = sX + dX * n
                    yY = sY + dY * n
                    if 0<=xX and xX<5 and 0<=yY and yY<5:
                        kk = xX + 5 * yY
                        self.panelCol[kk] = player
        pass            
    
    def isAttackChance(self) -> bool:
        count0 = 0
        count5 = 0
        for k in range(_boardSize):
            if self.panelCol[k]==0:
                count0 += 1
            elif self.panelCol[k]==5:
                count5 += 1
        if count0==5 and count5==0:
            return True
        else:
            return False
            
class gameNode:
    def __init__(self, _player, _move):
        self.player:int = _player ## 1 - 4
        self.move:int = _move
        self.rootPlayer:int = 0## 1 - 4
        self.identity:string=""
        self.depth:int=0
        self.ancestor=None
        self.parent=None
        self.isAttackChance:bool=False
        self.localBoard:list = [0]*_boardSize
        self.na:int = 0 ## number of playouts
        self.wa:list = [0.0, 0.0, 0.0, 0.0, 0.0]## number of wins
        self.pa:list = [0, 0, 0, 0, 0]## total of panels
        self.uctValue=0
        self.legalMoves:list = []## only for the root
        self.activeNodes:list = []
        ##  members for uct-node
        self.nx=[0,0,0,0,0]
        self.wx=[0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0]
        self.px=[0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0]
        self.no=[0,0,0,0,0]
        self.wo=[0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0]
        self.po=[0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0]
        self.children=[[], [], [], [], []]##
        pass
    def setWx(self, p, q, value):
        self.wx[p*5+q]=value
    def addWx(self, p, q, value):
        self.wx[p*5+q] += value
    def getWx(self, p, q):
        return self.wx[p*5+q]
    def copyWo2wx(self, p, q):
        self.wx[p*5+q]=self.wo[p*5+q]
    def copyWx2wo(self, p, q):
        self.wo[p*5+q]=self.wx[p*5+q]
    def setPx(self, p, q, value):
        self.px[p*5+q]=value
    def addPx(self, p, q, value):
        self.px[p*5+q] += value
    def getPx(self, p, q):
        return self.px[p*5+q]
    def copyPo2px(self, p, q):
        self.px[p*5+q]=self.po[p*5+q]
    def copyPx2po(self, p, q):
        self.po[p*5+q]=self.px[p*5+q]
    def getRate(self, n, d):
        if d==0:
            return 0
        else :
            return n/d
    def maxnValue(self):
        return self.getRate(self.wa[self.player], self.na)
    def modifiedMaxnValue(self):
        u1 = self.getRate(self.wa[self.player], self.na)
        if u1>0.99 or u1<0.01:
            u1 += self.pa[self.player]*0.004
        return u1
    def UCB1Value(self, player:int, NN:int):
        if self.na==0:
            return 1.0
        u1 = self.modifiedMaxnValue()
        u2 = 1.41421356 * numpy.sqrt(numpy.log(NN)/self.na)
        return u1 + u2
    def initializeRootnode(self, initBoard:list, player:int):
        for k in range(_boardSize):
            _rootNode.localBoard[k]  = initBoard[k]
        _rootNode.player=player
        _rootNode.rootPlayer=player
        pass

    def appendNewNodeUnderRootnode(self, player:int, k:int, kac:int=-1) -> gameNode:
        if kac==-1:
            depth1Node = gameNode(player, k)
            depth1Node.identity = _playerName[player]+f"{k+1:02d}"
            depth1Node.isAttackChance = False
        else :
            depth1Node = gameNode(player, k+kac*_boardSize)
            depth1Node.identity = _playerName[player]+f"{k+1:02d}"+"Y"+f"{kac+1:02d}"
            depth1Node.isAttackChance = True
        depth1Node.rootPlayer = player
        depth1Node.depth = 1
        depth1Node.parent = None
        depth1Node.ancestor = depth1Node
        _rootNode.legalMoves.append(depth1Node)
        _gameMainBoard.copyBoardTo(_gameSubBoard.panelCol)
        if k<_boardSize:
            _gameSubBoard.move(player, k)
        if kac>=0:
            _gameSubBoard.panelCol[kac]=5
        _gameSubBoard.copyBoardTo(depth1Node.localBoard)
        return depth1Node

    def addChildrenUnderChanceNodes(self):## self.localBoard is the current board
        for player in range(1,5):
            self.children[player]=[]
            _gameMainBoard.setBoard(self.localBoard)
            _gameMainBoard.buildPanelValid(player)
            if _gameMainBoard.isAttackChance():
                pass
            else :
                for k in range(_boardSize):
                    if _gameMainBoard.panelValid[k]>0:
                        newNode = gameNode(player, k)
                        newNode.rootPlayer = self.ancestor.player
                        newNode.identity = self.identity+_playerName[player]+f"{k+1:02d}"
                        newNode.depth = self.depth+1
                        newNode.parent = self
                        newNode.ancestor = self.ancestor
                        newNode.isAttackChance = False
                        self.children[player].append(newNode)
                        self.ancestor.activeNodes.append(newNode)
                        _gameMainBoard.copyBoardTo(_gameSubBoard.panelCol)
                        _gameSubBoard.move(player, k)
                        _gameSubBoard.copyBoardTo(newNode.localBoard)
                        ##print(newNode.identity)
                        ##_gameSubBoard.displayBoard()
                    pass
    
class ucb1:
    def __init__(self, initBoard:list, player:int):
        assert len(initBoard)==_boardSize
        _gameMainBoard.setBoard(initBoard)
        _rootNode.initializeRootnode(initBoard, player)
        self.ucbPlayout=playout()
        self.fullPlayoutCount=0
        ## create depth 1 nodes
        _gameMainBoard.buildPanelValid(player)
        _rootNode.legalMoves=[]
        if _gameMainBoard.isAttackChance():
            for k in range(_boardSize):
                if _gameMainBoard.panelValid[k]>0:
                    for kac in range(_boardSize):
                        if _gameMainBoard.panelCol[kac]>0 or k==kac:
                            newNode = _rootNode.appendNewNodeUnderRootnode(player, k, kac)##
                            _rootNode.activeNodes.append(newNode)
                            ##_gameSubBoard.displayBoard()
        else :
            for k in range(_boardSize):
                if _gameMainBoard.panelValid[k]>0:
                    newNode = _rootNode.appendNewNodeUnderRootnode(player, k)
                    _rootNode.activeNodes.append(newNode)
                    ##_gameSubBoard.displayBoard()
            # pass k=25
            newNode = _rootNode.appendNewNodeUnderRootnode(player, 25)
            _rootNode.activeNodes.append(newNode)
            ##_gameSubBoard.displayBoard()
        for node in _rootNode.activeNodes:
            ## one-time playout
            self.ucbPlayout.setBoard(node.localBoard, 0, 0)
            self.ucbPlayout.playoutToEnd()
            node.na += 1
            self.fullPlayoutCount += 1
            for p in range(1,5):
                node.wa[p] = self.ucbPlayout.winpoint[p]
                node.pa[p] = 1.0 * self.ucbPlayout.panel[p]
            node.uctValue = node.UCB1Value(player, self.fullPlayoutCount)

    def ucbLoop(self):
        player:int = _rootNode.player
        loopCount:int = 0
        ## loop start
        while(loopCount<250000):
            ## find the max ucb1
            node:gameNode = self.getMaxUcb1Node()
            assert node!=None
            ## playout of ucb1maxNode
            self.ucbPlayout.setBoard(node.localBoard, 0, 0)
            self.ucbPlayout.playoutToEnd()
            self.fullPlayoutCount += 1
            node.na += 1
            for p in range(1,5):
                node.wa[p] += self.ucbPlayout.winpoint[p]
                node.pa[p] += 1.0 * self.ucbPlayout.panel[p]
            if loopCount%1000==0:
                print("--------"+str(loopCount))
            for nd in _rootNode.activeNodes:
                nd.uctValue = nd.UCB1Value(player,self.fullPlayoutCount)
                if loopCount%1000==0:
                    print(nd.identity, end=" ")
                    print(str(nd.wa[player]/nd.na)+" "+str(nd.na)+" "+str(nd.uctValue))
            ## loop end
            loopCount += 1
        pass
    
    def getMaxUcb1Node(self) -> gameNode:
        player = _rootNode.player
        maxUCB1Value:float = 0.0
        maxUCB1Node:gameNode = None
        for node in _rootNode.activeNodes:
            if maxUCB1Value < node.uctValue:
                maxUCB1Value = node.uctValue
                maxUCB1Node = node
        return maxUCB1Node

class UCTp:
    def __init__(self, initBoard:list, player:int):
        self.uctp_rootNode = gameNode(0,-1)
        self.uctp_gameMainBoard = board()
        self.uctp_gameSubBoard = board()
        assert len(initBoard)==_boardSize
        self.uctp_gameMainBoard.setBoard(initBoard)
        self.initializeRootnode(initBoard, player)
        self.ucbPlayout=playout()
        self.fullPlayoutCount=0
        ## parameters of strategy
        self.initialPlayoutCount:int = 10
        self.playoutCountToExtendThisNode = 100
        self.maxDepth = 4
        print( "create depth 1 nodes" ) 
        self.uctp_gameMainBoard.buildPanelValid(player)
        self.uctp_rootNode.legalMoves=[]
        if self.uctp_gameMainBoard.isAttackChance():
            print( "attack chance node" ) 
            for k in range(_boardSize):
                if self.uctp_gameMainBoard.panelValid[k]>0:
                    for kac in range(_boardSize):
                        if self.uctp_gameMainBoard.panelCol[kac]>0 or k==kac:
                            self.appendNewNodeUnderRootnode( player, k, kac)##
        else :
            ##print( "non attack chance node" ) 
            for k in range(_boardSize):
                if self.uctp_gameMainBoard.panelValid[k]>0:
                    self.appendNewNodeUnderRootnode( player, k)#
                    ##self.uctp_gameSubBoard.displayBoard()
            ##print("pass node (k=25)")
            self.appendNewNodeUnderRootnode(player, 25)#
        ##print("initialize four chance nodes at each legal move")
        for node in self.uctp_rootNode.legalMoves:
            self.addChildrenUnderChanceNodes(node)
            self.initialPlayoutForNewLeaf(node)
            for leaf in node.activeNodes:
                leaf.uctValue = leaf.UCB1Value(node.player, self.fullPlayoutCount)
        pass
    def getRate(self, num:float, den:float) -> float:
        if den==0.0:
            return 0.0
        else:
            return num/den
    def backPropagation(self, leaf:gameNode):
        nd = leaf
        while (nd.depth>1 and nd!=leaf.ancestor):
            ndParent = nd.parent
            ndParent.nx[nd.player] = ndParent.no[nd.player]
            for p in range(1,5):
                ndParent.copyWo2wx(nd.player,p)
                ndParent.copyPo2px(nd.player,p)
            for node in ndParent.children[nd.player]:##
                ndParent.nx[nd.player] += node.na
                for p in range(1,5):
                    ndParent.addWx(nd.player, p, node.wa[p])
                    ndParent.addPx(nd.player, p, node.pa[p])
            self.backPropagationFromChanceNode(ndParent)
            nd = nd.parent
            pass
        pass
    def backPropagationFromChanceNode(self, node):
        node.na = 0
        for q in range(1,5):
            node.na += node.nx[q]
        for p in range(1,5):
            node.wa[p]=0
            node.pa[p]=0
            for q in range(1,5):
                node.wa[p] += self.getRate(node.getWx(q,p),node.nx[q])##
                node.pa[p] += self.getRate(node.getPx(q,p),node.nx[q])##
            node.wa[p] = node.wa[p] / 4.0 * node.na
            node.pa[p] = node.pa[p] / 4.0 * node.na
    def initializeRootnode(self, initBoard:list, player:int):
        for k in range(_boardSize):
            self.uctp_rootNode.localBoard[k]  = initBoard[k]
        self.uctp_rootNode.player=player
        self.uctp_rootNode.rootPlayer=player
        pass

    def appendNewNodeUnderRootnode(self, player:int, k:int, kac:int=-1) -> gameNode:
        if kac==-1:
            depth1Node = gameNode(player, k)
            depth1Node.identity = _playerName[player]+f"{k+1:02d}"
            depth1Node.isAttackChance = False
        else :
            depth1Node = gameNode(player, k+kac*_boardSize)
            depth1Node.identity = _playerName[player]+f"{k+1:02d}"+"Y"+f"{kac+1:02d}"
            depth1Node.isAttackChance = True
        depth1Node.rootPlayer = player
        depth1Node.depth = 1
        depth1Node.parent = None
        depth1Node.ancestor = depth1Node
        self.uctp_rootNode.legalMoves.append(depth1Node)
        self.uctp_gameMainBoard.copyBoardTo(self.uctp_gameSubBoard.panelCol)
        if k<_boardSize:
            self.uctp_gameSubBoard.move(player, k)
        if kac>=0:
            self.uctp_gameSubBoard.panelCol[kac]=5
        self.uctp_gameSubBoard.copyBoardTo(depth1Node.localBoard)
        return depth1Node

    def addChildrenUnderChanceNodes(self, node):## 
        for q in range(5):
            node.no[q] = node.nx[q]
        for pq in range(25):
            node.po[pq] = node.px[pq]
            node.wo[pq] = node.wx[pq]
        ##print("node-extention for "+node.identity)
        for player in range(1,5):
            node.children[player]=[]
            self.uctp_gameMainBoard.setBoard(node.localBoard)
            self.uctp_gameMainBoard.buildPanelValid(player)
            ##self.uctp_gameMainBoard.displayBoardValid()
            if self.uctp_gameMainBoard.isAttackChance():
                for k in [k for k in range(_boardSize) if self.uctp_gameMainBoard.panelValid[k]>0]:
                    for kac in [kac for kac in range(_boardSize) if self.uctp_gameMainBoard.panelCol[kac]>0 or k==kac]:
                        newNode = gameNode(player, k+kac*_boardSize)
                        newNode.rootPlayer = node.ancestor.player
                        newNode.identity = node.identity+_playerName[player]+f"{k+1:02d}"+"Y"+f"{kac+1:02d}"
                        newNode.depth = node.depth+1
                        newNode.parent = node
                        newNode.ancestor = node.ancestor
                        newNode.isAttackChance = False
                        node.children[player].append(newNode)
                        node.ancestor.activeNodes.append(newNode)
                        self.uctp_gameMainBoard.copyBoardTo(self.uctp_gameSubBoard.panelCol)
                        self.uctp_gameSubBoard.move(player, k)
                        self.uctp_gameSubBoard.panelCol[kac]=5
                        self.uctp_gameSubBoard.copyBoardTo(newNode.localBoard)
                        ##print(newNode.identity)
                        ##self.uctp_gameSubBoard.displayBoard()
                pass
            else :
                for k in [k for k in range(_boardSize) if self.uctp_gameMainBoard.panelValid[k]>0]:
                    newNode = gameNode(player, k)
                    newNode.rootPlayer = node.ancestor.player
                    newNode.identity = node.identity+_playerName[player]+f"{k+1:02d}"
                    newNode.depth = node.depth+1
                    newNode.parent = node
                    newNode.ancestor = node.ancestor
                    newNode.isAttackChance = False
                    node.children[player].append(newNode)
                    node.ancestor.activeNodes.append(newNode)
                    self.uctp_gameMainBoard.copyBoardTo(self.uctp_gameSubBoard.panelCol)
                    self.uctp_gameSubBoard.move(player, k)
                    self.uctp_gameSubBoard.copyBoardTo(newNode.localBoard)
                    ##print(newNode.identity)
                    ##self.uctp_gameSubBoard.displayBoard()
                pass

    def getMaxUcb1Leaf(self, depth1node):
        maxUCB1Value:float = 0.0
        maxUCB1Node:gameNode = None
        for node in depth1node.activeNodes:
            if maxUCB1Value < node.uctValue:
                maxUCB1Value = node.uctValue
                maxUCB1Node = node
        return maxUCB1Node
    def initialPlayoutForNewLeaf(self, leaf):
        for q in range(1,5):##
            for newLeaf in leaf.children[q]:
                for repeat in range(self.initialPlayoutCount):
                    r = random.randint(1,4)
                    self.ucbPlayout.setBoard(newLeaf.localBoard, 0, r)# 初手番はr
                    self.ucbPlayout.playoutToEnd()#
                    self.fullPlayoutCount += 1
                    newLeaf.nx[r] += 1#rごとに、naR,naG,..に代入せよ。
                    for p in range(1,5):
                        newLeaf.addWx(r,p,1.0*self.ucbPlayout.winpoint[p])
                        newLeaf.addPx(r,p,1.0*self.ucbPlayout.panel[p])
                        
                    self.backPropagationFromChanceNode(newLeaf)
                    self.backPropagation(newLeaf)##        
    def uctpLoop(self):
        while(self.fullPlayoutCount<1000000):
            noActiveNodes=True
            for depth1node in self.uctp_rootNode.legalMoves:
                ## restore uctValue of leaves
                if len(depth1node.activeNodes)>0:
                    noActiveNodes=False
                    for leaf in depth1node.activeNodes:
                        leaf.uctValue = leaf.UCB1Value(leaf.player, self.fullPlayoutCount)
                    leaf = self.getMaxUcb1Leaf(depth1node)
                    r = random.randint(1,4)##
                    self.ucbPlayout.setBoard(leaf.localBoard, 0, r)# next player=q
                    self.ucbPlayout.playoutToEnd()
                    self.fullPlayoutCount += 1
                    leaf.nx[r] += 1
                    for p in range(1,5):
                        leaf.addWx(r,p,1.0*self.ucbPlayout.winpoint[p])
                        leaf.addPx(r,p,1.0*self.ucbPlayout.panel[p])
                    self.backPropagationFromChanceNode(leaf)
                    self.backPropagation(leaf)
                    if leaf.na>=self.playoutCountToExtendThisNode:
                        # delete bros 
                        chanceParentOfLeaves = leaf.parent.children[leaf.player]
                        for bro in chanceParentOfLeaves:
                            if bro in leaf.ancestor.activeNodes:
                                argOfBro = leaf.ancestor.activeNodes.index(bro)
                                del leaf.ancestor.activeNodes[argOfBro]
                        if self.maxDepth>leaf.depth:
                            self.addChildrenUnderChanceNodes(leaf)## only add children
                            # 20 playouts
                            self.initialPlayoutForNewLeaf(leaf)
                    #print(depth1node.identity, end=" ")
                    #for p in range(1,5):
                    #    print(self.getRate(depth1node.wa[p],depth1node.na), end=" ")
                    #print(depth1node.na)
            if noActiveNodes:
                break;

def displayTree(tree):
    print(tree.identity+","+str(tree.depth), end=", ")
    for p in range(1,5):
        print(f"{(tree.wa[p]/tree.na):.5f}"+","+f"{(tree.pa[p]/tree.na):.4f}", end=", ")
    print(f"{(tree.na):.0f}")
    for p in range(1,5):
        for node in tree.children[p]:
            displayTree(node)
    pass

def displayRoot(root):
    for tree in newUctp.uctp_rootNode.legalMoves:
        displayTree(tree)


_gameMainBoard = board() 
_gameSubBoard = board()
_simulationMainBoard = board()
_simulationSubBoard = board()
_rootNode = gameNode(0,-1)
#default 1 [0,0,4,0,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],1
#default 2 [0,0,4,0,0,0,0,4,1,0,0,4,4,4,4,0,0,4,0,0,0,0,4,0,0],1
#default 3 [0,0,4,0,0,2,0,4,0,0,3,4,4,0,0,4,0,4,0,0,0,0,4,0,0],1
#default 4 [0,0,1,0,0,0,0,4,0,0,2,3,3,4,0,0,0,3,0,4,0,0,3,0,0],1
#default 5 [4,4,4,0,0,0,0,4,0,0,2,2,2,4,2,0,0,2,0,2,0,0,2,0,2],1
#default 6 [0,0,4,0,0,0,0,4,0,1,0,1,1,1,1,0,0,4,0,1,0,0,0,0,3],1
#default 7 [1,1,1,0,0,2,0,1,0,0,1,1,1,1,1,0,0,1,0,0,0,0,1,0,0],1
#default 8 [1,1,1,1,0,0,0,3,0,0,3,3,3,3,3,0,0,3,0,0,0,0,3,0,0],1
#default 9 [2,2,2,0,4,2,0,2,0,2,0,2,3,2,3,0,0,2,0,0,0,1,0,0,0],1
#default 10 [1,1,1,1,1,2,3,1,0,4,2,2,1,1,1,2,0,1,0,0,0,1,1,1,1],1
#default 11 [0,3,3,3,3,0,0,3,0,0,3,3,3,3,3,3,3,3,2,3,3,3,3,3,3],1
#default 12 [1,2,1,1,1,0,1,4,4,1,3,3,1,1,1,0,0,1,1,1,0,0,1,1,1],1
#default 13 [3,3,3,3,1,1,4,4,4,4,1,1,1,1,1,1,2,1,0,0,2,0,1,0,0],1
#default 14 [0,0,1,1,1,2,0,1,1,1,2,2,3,1,1,2,3,2,0,1,2,2,2,2,0],1
#default 15 [5,2,2,2,2,1,3,1,0,0,1,1,4,4,4,1,1,1,0,0,4,4,4,4,4],1
#default 16 [2,2,2,3,2,4,0,3,2,2,4,3,3,2,2,4,0,1,0,2,5,1,1,1,0],1
#default 17 [4,0,0,4,4,4,0,4,0,1,4,4,3,1,1,1,1,1,1,1,2,2,2,2,3],1
#default 18 [4,0,0,1,2,0,4,1,1,1,4,4,4,4,4,4,4,4,4,4,4,4,4,4,5],1
#default 19 [5,3,3,3,3,3,1,3,2,3,3,1,1,3,3,3,1,1,1,0,4,4,4,0,0],1
#default 20 [3,3,3,0,3,3,3,3,1,3,3,3,3,1,3,3,3,3,1,3,3,3,3,0,0],1

#newUcb1 = ucb1([0,0,4,0,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0], 1)
#newUcb1.ucbLoop()
newUctp = UCTp([0,0,1,0,0,0,0,4,0,0,2,3,3,4,0,0,0,3,0,4,0,0,3,0,0],1)
newUctp.uctpLoop()
displayRoot(newUctp)
