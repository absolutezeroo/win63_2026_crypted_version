package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_1721.HumanGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   import com.sulake.habbo.game.snowwar._SafeCls_3122;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_4237;
   
   public class HumanGameObject extends SnowWarGameObject
   {
      
      public static const _SafeStr_11451:int = 534;
      
      public static const INITIAL_SNOWBALL_COUNT:int = 5;
      
      public static const MAXIMUM_SNOWBALL_COUNT:int = 5;
      
      public static const INITIAL_HIT_POINTS:int = 5;
      
      public static const SNOWBALL_CREATE_TIME:int = 20;
      
      public static const STUN_TIME:int = 100;
      
      public static const INVINCIBLE_AFTER_STUN_TIME:int = 60;
      
      public static const ACTIVITY_STATE_NORMAL:int = 0;
      
      public static const ACTIVITY_STATE_MAKING_SNOWBALL:int = 1;
      
      public static const ACTIVITY_STATE_STUNNED:int = 2;
      
      public static const ACTIVITY_STATE_INVINCIBLE_AFTER_STUN:int = 3;
      
      public static const SNOWBALL_THROW_INTERVAL:int = 5;
      
      public static const PLAYER_HEIGHT:int = 5000;
      
      private static const SCORE_ON_KNOCK_DOWN:int = 5;
      
      private static const SCORE_ON_HIT:int = 1;
      
      public static const BOUNDING_DATA:Array = [1600];
      
      private var _SafeStr_4647:Tile;
      
      private var _SafeStr_4579:Tile;
      
      private var _SafeStr_4931:Boolean;
      
      private var _SafeStr_4671:Location3D = new Location3D(0,0,0);
      
      private var _SafeStr_4852:Location3D = new Location3D(0,0,0);
      
      private var _SafeStr_5201:Direction8 = Direction8.SE;
      
      private var _hitPoints:int;
      
      private var _SafeStr_4779:int;
      
      protected var _SafeStr_8673:int;
      
      private var _SafeStr_4848:int;
      
      private var _SafeStr_4627:int;
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_5848:int;
      
      private var _SafeStr_5855:int;
      
      private var _name:String;
      
      private var _SafeStr_7742:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_5898:String;
      
      private var _SafeStr_5971:int;
      
      private var _visualizationMode:int = 0;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _SafeStr_6577:_SafeCls_481;
      
      public function HumanGameObject(param1:_SafeCls_2604, param2:HumanGameObjectData, param3:Boolean, param4:SnowWarEngine)
      {
         super(param2.id,param3);
         _SafeStr_5898 = param2.sex;
         _name = param2.name;
         _SafeStr_7742 = param2.mission;
         _SafeStr_5551 = param2.figure;
         _SafeStr_5848 = param2.team;
         _SafeStr_5971 = param2.userId;
         _SafeStr_4627 = param2.activityState;
         _SafeStr_4848 = param2.activityTimer;
         _SafeStr_4671.change2DLocation(param2.currentLocationX,param2.currentLocationY);
         _SafeStr_5201 = Direction8.getDirection8(param2.bodyDirection);
         _hitPoints = param2.hitPoints;
         _SafeStr_4852.change2DLocation(param2.moveTargetX,param2.moveTargetY);
         _SafeStr_4779 = param2.snowBallCount;
         _SafeStr_5404 = param2.score;
         _SafeStr_4647 = param1.getTileAt(param2.currentTileX,param2.currentTileY);
         _SafeStr_4647.addGameObject(this);
         var _loc5_:Tile = param1.getTileAt(param2.nextTileX,param2.nextTileY);
         if(_loc5_ != _SafeStr_4647)
         {
            _SafeStr_4579 = _loc5_;
            _SafeStr_4579.addGameObject(this);
            _SafeStr_4647.removeOccupyingHuman();
            _SafeStr_4931 = true;
         }
         _SafeStr_4581 = param4;
         _SafeStr_6577 = new _SafeCls_481();
      }
      
      public function get visualizationMode() : int
      {
         return _visualizationMode;
      }
      
      public function set visualizationMode(param1:int) : void
      {
         _visualizationMode = param1;
      }
      
      public function get invincible() : Boolean
      {
         return _SafeStr_4627 == 3;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_5898 = "";
         _name = "";
         _SafeStr_7742 = "";
         _SafeStr_5551 = "";
         _SafeStr_5848 = 0;
         _SafeStr_5971 = 0;
         _SafeStr_4671 = null;
         _SafeStr_5201 = null;
         _SafeStr_4852 = null;
         _SafeStr_4779 = 0;
         _SafeStr_5404 = 0;
         _SafeStr_4931 = false;
         _SafeStr_4581 = null;
         _SafeStr_6577 = null;
      }
      
      override public function get numberOfVariables() : int
      {
         return 19;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 5;
            case 1:
               return _SafeStr_5200;
            case 2:
               return _SafeStr_4671.x;
            case 3:
               return _SafeStr_4671.y;
            case 4:
               return _SafeStr_4647.fuseLocation[0];
            case 5:
               return _SafeStr_4647.fuseLocation[1];
            case 6:
               return _SafeStr_5201.intValue();
            case 7:
               return _hitPoints;
            case 8:
               return _SafeStr_4779;
            case 9:
               return _SafeStr_8673;
            case 10:
               return _SafeStr_4848;
            case 11:
               return _SafeStr_4627;
            case 12:
               return _SafeStr_4579 != null ? _SafeStr_4579.fuseLocation[0] : _SafeStr_4647.fuseLocation[0];
            case 13:
               return _SafeStr_4579 != null ? _SafeStr_4579.fuseLocation[1] : _SafeStr_4647.fuseLocation[1];
            case 14:
               return _SafeStr_4852.x;
            case 15:
               return _SafeStr_4852.y;
            case 16:
               return _SafeStr_5404;
            case 17:
               return _SafeStr_5848;
            case 18:
               return _SafeStr_5971;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      public function reinitGhost(param1:HumanGameObject) : void
      {
         _SafeStr_4671.change2DLocation(param1._SafeStr_4671.x,param1._SafeStr_4671.y);
         _SafeStr_4647 = param1._SafeStr_4647;
         _SafeStr_5201 = param1._SafeStr_5201;
         _hitPoints = param1._hitPoints;
         _SafeStr_4779 = param1._SafeStr_4779;
         _SafeStr_8673 = param1._SafeStr_8673;
         _SafeStr_4848 = param1._SafeStr_4848;
         _SafeStr_4627 = param1._SafeStr_4627;
         _SafeStr_4579 = param1._SafeStr_4579;
         _SafeStr_4852.change2DLocation(param1._SafeStr_4852.x,param1._SafeStr_4852.y);
         _SafeStr_5404 = param1._SafeStr_5404;
         _SafeStr_5848 = param1._SafeStr_5848;
         _SafeStr_5971 = param1._SafeStr_5971;
      }
      
      public function isInGhostDistance(param1:int, param2:Location3D) : Boolean
      {
         var _loc3_:Location3D = _SafeStr_6577[param1];
         if(_loc3_)
         {
            return _loc3_.isInDistance(param2,Tile.TILE_ONEANDHALFWIDTH);
         }
         return false;
      }
      
      public function addGhostLocation(param1:int) : void
      {
         var _loc2_:Location3D = new Location3D(0,0,0);
         _loc2_.change2DLocation(_SafeStr_4671.x,_SafeStr_4671.y);
         _SafeStr_6577[param1] = _loc2_;
      }
      
      public function removeGhostLocation(param1:int) : void
      {
         _SafeStr_6577.remove(param1);
      }
      
      public function setBodyDirection(param1:Direction8) : void
      {
         _SafeStr_5201 = param1;
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function get boundingData() : Array
      {
         return BOUNDING_DATA;
      }
      
      override public function get location3D() : Location3D
      {
         return _SafeStr_4671;
      }
      
      override public function get direction360() : Direction360
      {
         return null;
      }
      
      override public function onRemove() : void
      {
         if(_SafeStr_4647 && _SafeStr_4647.occupyingHuman == this)
         {
            _SafeStr_4647.removeOccupyingHuman();
         }
         if(_SafeStr_4579 && _SafeStr_4579.occupyingHuman == this)
         {
            _SafeStr_4579.removeOccupyingHuman();
         }
         _SafeStr_4931 = false;
      }
      
      public function activityTimerTriggered() : void
      {
         if(_SafeStr_4627 == 2)
         {
            _hitPoints = 5;
            _SafeStr_4627 = 3;
            _SafeStr_4848 = 60;
            return;
         }
         if(_SafeStr_4627 == 1)
         {
            _SafeStr_4779 = _SafeStr_4779 + 1;
         }
         _SafeStr_4627 = 0;
         _SafeStr_4581.stopWaitingForSnowball(gameObjectId);
      }
      
      override public function subturn(param1:_SafeCls_2603) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Direction8 = null;
         var _loc4_:_SafeCls_2604 = param1 as _SafeCls_2604;
         if(_SafeStr_4848 > 0)
         {
            if(_SafeStr_4848 == 1)
            {
               activityTimerTriggered();
            }
            _SafeStr_4848 = _SafeStr_4848 - 1;
         }
         if(_SafeStr_5855 > 0)
         {
            _SafeStr_5855 = _SafeStr_5855 - 1;
         }
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " currentTile:" + _SafeStr_4647 + " nextTile:" + _SafeStr_4579);
         }
         if(canMove() && _SafeStr_4647 != null)
         {
            if(_SafeStr_4579 != null)
            {
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log(gameObjectId + " Moving towards next tile:" + _SafeStr_4579 + " _currentLocation:" + _SafeStr_4671);
               }
               moveTowardsNextTile();
            }
            else if(!_SafeStr_4647.locationIsInTileRange(_SafeStr_4852))
            {
               _loc2_ = Direction360.getAngleFromComponents(_SafeStr_4852.x - _SafeStr_4647.location.x,_SafeStr_4852.y - _SafeStr_4647.location.y);
               _loc3_ = Direction360.direction360ValueToDirection8(_loc2_);
               _SafeStr_4579 = _SafeStr_4647.getTileInDirection(_loc3_);
               if(_SafeStr_4579 == null || !_SafeStr_4579.canMoveTo(this))
               {
                  if(_SafeStr_4579 != null && !_SafeStr_4579.canMoveTo(this))
                  {
                     if(_SafeStr_4852.equals(_SafeStr_4579.location))
                     {
                        _SafeStr_4579 = null;
                        stopMovement();
                        return;
                     }
                  }
                  _loc3_ = _loc3_.rotateDirection(-1);
                  _SafeStr_4579 = _SafeStr_4647.getTileInDirection(_loc3_);
                  if(_SafeStr_4579 == null || !_SafeStr_4579.canMoveTo(this))
                  {
                     _loc3_ = _loc3_.rotateDirection(2);
                     _SafeStr_4579 = _SafeStr_4647.getTileInDirection(_loc3_);
                     if(_SafeStr_4579 != null && !_SafeStr_4579.canMoveTo(this))
                     {
                        _SafeStr_4579 = null;
                     }
                  }
               }
               if(_SafeStr_4579 != null)
               {
                  if(!isGhost)
                  {
                     _SafeStr_4647.removeOccupyingHuman();
                     _SafeStr_4579.addGameObject(this);
                  }
                  setBodyDirection(_loc3_);
                  moveTowardsNextTile();
               }
               else
               {
                  _SafeStr_4931 = false;
               }
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log(gameObjectId + " Starting to move to next tile in direction360:" + _loc2_ + ", nextTile is now " + _SafeStr_4579 + "_currentLocationn:" + _SafeStr_4671 + ", moveTarget:" + _SafeStr_4852);
               }
            }
            else
            {
               _SafeStr_4931 = false;
            }
         }
         else
         {
            _SafeStr_4931 = false;
         }
      }
      
      private function moveTowardsNextTile() : void
      {
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " [MoveTowardsNextTile], currentX: " + _SafeStr_4671.x + " currentY: " + _SafeStr_4671.y);
         }
         var _loc5_:int = _SafeStr_4579.location.x;
         var _loc1_:int = _SafeStr_4671.x;
         var _loc2_:int = _loc1_ - _loc5_;
         if(_loc2_ != 0)
         {
            if(_loc2_ < 0)
            {
               if(_loc2_ > -534)
               {
                  _loc1_ = _loc5_;
               }
               else
               {
                  _loc1_ += 534;
               }
            }
            else if(_loc2_ < 534)
            {
               _loc1_ = _loc5_;
            }
            else
            {
               _loc1_ -= 534;
            }
         }
         var _loc3_:int = _SafeStr_4579.location.y;
         var _loc6_:int = _SafeStr_4671.y;
         var _loc4_:int = _loc6_ - _loc3_;
         if(_loc4_ != 0)
         {
            if(_loc4_ < 0)
            {
               if(_loc4_ > -534)
               {
                  _loc6_ = _loc3_;
               }
               else
               {
                  _loc6_ += 534;
               }
            }
            else if(_loc4_ < 534)
            {
               _loc6_ = _loc3_;
            }
            else
            {
               _loc6_ -= 534;
            }
         }
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " [MoveTowardsNextTile], nextX: " + _loc1_ + " nextY: " + _loc6_);
         }
         _SafeStr_4671.change2DLocation(_loc1_,_loc6_);
         if(_SafeStr_4671.distanceTo(_SafeStr_4579.location) < _SafeCls_4237.javaDiv(534 / 2))
         {
            _SafeStr_4647 = _SafeStr_4579;
            _SafeStr_4579 = null;
         }
         _SafeStr_4931 = true;
      }
      
      public function changeMoveTarget(param1:int, param2:int) : void
      {
         if(_SafeStr_4627 == 1)
         {
            _SafeStr_4627 = 0;
            _SafeStr_4848 = 0;
            _SafeStr_4581.stopWaitingForSnowball(gameObjectId);
         }
         if(_SafeStr_4627 == 0 || _SafeStr_4627 == 3)
         {
            _SafeStr_4852.change2DLocation(param1,param2);
         }
      }
      
      public function get currentLocation() : Location3D
      {
         return _SafeStr_4671;
      }
      
      public function playerIsHitBySnowball(param1:_SafeCls_2604, param2:HumanGameObject, param3:int) : void
      {
         if(_SafeStr_7973)
         {
            return;
         }
         if(_SafeStr_5848 == param2.team)
         {
            return;
         }
         if(_hitPoints > 0)
         {
            if(_hitPoints == 1)
            {
               playerFallsDown(param3);
               param2.onKnockDownHuman(param1,this);
               SnowWarEngine.playSound("HBSTG_snowwar_hit3");
            }
            _hitPoints = _hitPoints - 1;
            _SafeStr_4581.registerHit(this,param2);
         }
      }
      
      public function onHitHuman(param1:_SafeCls_2604, param2:HumanGameObject) : void
      {
         if(!param2.isGhost && (team != param2.team || Boolean(_SafeCls_3122(param1.gameArena.getExtension()).isDeathMatch())))
         {
            addScore(param1.gameArena,1);
         }
      }
      
      public function onKnockDownHuman(param1:_SafeCls_2604, param2:HumanGameObject) : void
      {
         if(!param2.isGhost && (team != param2.team || Boolean(_SafeCls_3122(param1.gameArena.getExtension()).isDeathMatch())))
         {
            addScore(param1.gameArena,5);
         }
      }
      
      public function addScore(param1:SynchronizedGameArena, param2:int) : void
      {
         _SafeStr_5404 += param2;
         param1.addTeamScore(team,param2);
      }
      
      public function playerFallsDown(param1:int) : void
      {
         _SafeStr_4627 = 2;
         _SafeStr_4848 = 100;
         setBodyDirection(Direction360.direction360ValueToDirection8(param1).oppositeDirection());
         stopMovement();
         _SafeStr_4581.stopWaitingForSnowball(gameObjectId);
      }
      
      public function stopMovement() : void
      {
         if(_SafeStr_4579 == null)
         {
            _SafeStr_4852.changeLocationToLocation(_SafeStr_4647.location);
            _SafeStr_4671.changeLocationToLocation(_SafeStr_4647.location);
         }
         else
         {
            _SafeStr_4647 = _SafeStr_4579;
            _SafeStr_4671.changeLocationToLocation(_SafeStr_4579.location);
            _SafeStr_4852.changeLocationToLocation(_SafeStr_4579.location);
            _SafeStr_4579 = null;
         }
         _SafeStr_4931 = false;
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Stopped. dir:" + _SafeStr_5201 + "_currentTilee:" + _SafeStr_4647 + "_nextTilee:" + _SafeStr_4579 + "_currentLocationn:" + _SafeStr_4671 + "_moveTargett:" + _SafeStr_4852);
         }
      }
      
      public function getBodyDirection() : int
      {
         return _SafeStr_5201.intValue();
      }
      
      public function canThrowSnowballs() : Boolean
      {
         return _SafeStr_4779 > 0 && _SafeStr_5855 < 1 && (_SafeStr_4627 == 0 || _SafeStr_4627 == 3);
      }
      
      public function startThrowTimer() : void
      {
         _SafeStr_5855 = 5;
      }
      
      public function throwSnowball(param1:int, param2:int) : Boolean
      {
         if(_SafeStr_4779 < 1)
         {
            return false;
         }
         stopMovement();
         var _loc4_:int = Direction360.getAngleFromComponents(param1 - _SafeStr_4671.x,param2 - _SafeStr_4671.y);
         var _loc3_:int = Direction360.direction360ValueToDirection8(_loc4_).intValue();
         setBodyDirection(Direction8.getDirection8(_loc3_));
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Turning to:" + _loc3_ + " 360 value:" + _loc4_ + " target:" + param1 + "," + param2 + " location:" + _SafeStr_4671.x + "," + _SafeStr_4671.y);
         }
         _SafeStr_4779 = _SafeStr_4779 - 1;
         return true;
      }
      
      public function canMove() : Boolean
      {
         return _SafeStr_4627 == 0 || _SafeStr_4627 == 3;
      }
      
      public function canMakeSnowballs() : Boolean
      {
         return (_SafeStr_4627 == 0 || _SafeStr_4627 == 3) && (_SafeStr_4779 < 5 || isGhost);
      }
      
      public function startMakingSnowball() : void
      {
         if(canMakeSnowballs())
         {
            _SafeStr_4627 = 1;
            _SafeStr_4848 = 20;
            stopMovement();
         }
      }
      
      public function getRemainingSnowballCapacity() : int
      {
         return 5 - _SafeStr_4779;
      }
      
      public function addSnowballs(param1:int) : void
      {
         _SafeStr_4779 += param1;
      }
      
      public function isStunned() : Boolean
      {
         return _SafeStr_4627 == 2;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get mission() : String
      {
         return _SafeStr_7742;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get sex() : String
      {
         return _SafeStr_5898;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get team() : int
      {
         return _SafeStr_5848;
      }
      
      public function get snowballs() : int
      {
         return _SafeStr_4779;
      }
      
      public function get hitPoints() : int
      {
         return _hitPoints;
      }
      
      public function get posture() : String
      {
         if(_SafeStr_5855 > 0)
         {
            return "swthrow";
         }
         switch(_SafeStr_4627 - 1)
         {
            case 0:
               return "swpick";
            case 1:
               return "swdieback";
            default:
               if(_SafeStr_4931)
               {
                  return "swrun";
               }
               return "std";
         }
      }
      
      public function get action() : String
      {
         switch(_SafeStr_4627 - 3)
         {
            case 0:
               return "figure_dance";
            default:
               return "figure_dance";
         }
      }
      
      public function get parameter() : int
      {
         if(_SafeStr_5855 > 1)
         {
            return 1;
         }
         if(_SafeStr_5855 == 1)
         {
            return 0;
         }
         switch(_SafeStr_4627 - 3)
         {
            case 0:
               return 1;
            default:
               return 0;
         }
      }
      
      override public function testSnowBallCollision(param1:SnowBallGameObject) : Boolean
      {
         if(!_SafeStr_7973 && _SafeStr_4627 != 2 && _SafeStr_4627 != 3 && param1.throwingHuman != this && Boolean(super.testSnowBallCollision(param1)))
         {
            return true;
         }
         return false;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_2604, param2:SnowBallGameObject) : void
      {
         var _loc3_:HumanGameObject = param2.throwingHuman;
         playerIsHitBySnowball(param1,_loc3_,param2.direction360.intValue());
         _loc3_.onHitHuman(param1,this);
         SnowWarEngine.playSound("HBSTG_snowwar_hit1");
      }
      
      override public function get collisionHeight() : int
      {
         return 5000;
      }
      
      public function toString() : String
      {
         return " ref:" + _SafeStr_5200 + "_name:" + _name;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_3122 = "_-uy"
 * @identifier _SafeCls_4237 = "_-525"
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafeStr_4579 = "_-c14"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4627 = "_-HD"
 * @identifier _SafeStr_4647 = "_-7W"
 * @identifier _SafeStr_4671 = "_-U2u"
 * @identifier _SafeStr_4779 = "_-I3"
 * @identifier _SafeStr_4848 = "_-s1i"
 * @identifier _SafeStr_4852 = "_-h2"
 * @identifier _SafeStr_4931 = "_-01u"
 * @identifier _SafeStr_5200 = "_-02R"
 * @identifier _SafeStr_5201 = "_-rU"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5848 = "_-XV"
 * @identifier _SafeStr_5855 = "_-A2g"
 * @identifier _SafeStr_5898 = "_-Cl"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6577 = "_-A9"
 * @identifier _SafeStr_7742 = "_-E1Z"
 * @identifier _SafeStr_7973 = "_-l1r"
 * @identifier _SafeStr_8673 = "_-G2U"
 * @identifier _SafeStr_11451 = "_-Y2y"
 */
