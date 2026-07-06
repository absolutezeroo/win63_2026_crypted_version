package com.sulake.habbo.game.snowwar
{
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.FuseObjectData;
   import com.sulake.habbo.game.snowwar.arena.IGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowWarGameObject;
   import com.sulake.habbo.game.snowwar.utils.AbstractAStarNode;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.IAStarNode;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_4237;
   
   public class Tile extends AbstractAStarNode
   {
      
      public static const TILE_WIDTH:int = 3200;
      
      public static const TILE_HALFWIDTH:int = _SafeCls_4237.javaDiv(3200 / 2);
      
      public static const TILE_ONEANDHALFWIDTH:int = 3200 + TILE_HALFWIDTH;
      
      public static const TILE_DIAMETER:int = int(Math.sqrt(20480000));
      
      private var _SafeStr_5184:Location3D;
      
      private var _neighbouringTiles:Array;
      
      private var _gameObject:SnowWarGameObject;
      
      private var _SafeStr_8305:Array;
      
      private var _SafeStr_7665:Array;
      
      private var _SafeStr_7814:Boolean;
      
      private var _SafeStr_4970:int;
      
      public function Tile(param1:int, param2:int)
      {
         super();
         _neighbouringTiles = [];
         _SafeStr_8305 = [param1,param2,0];
         _SafeStr_5184 = new Location3D(param1 * 3200,param2 * 3200,0);
         _SafeStr_7665 = [];
      }
      
      public static function convertToTileX(param1:int) : int
      {
         return _SafeCls_4237.javaDiv((param1 + Tile.TILE_HALFWIDTH) / 3200);
      }
      
      public static function convertToTileY(param1:int) : int
      {
         return _SafeCls_4237.javaDiv((param1 + Tile.TILE_HALFWIDTH) / 3200);
      }
      
      public static function convertFromTileX(param1:int) : int
      {
         return param1 * 3200;
      }
      
      public static function convertFromTileY(param1:int) : int
      {
         return param1 * 3200;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_5184 != null)
         {
            _SafeStr_5184.dispose();
            _SafeStr_5184 = null;
         }
         _neighbouringTiles = [];
         _gameObject = null;
         _SafeStr_8305 = [];
         _SafeStr_7665 = [];
         _SafeStr_7814 = false;
      }
      
      public function get fuseObjects() : Array
      {
         return _SafeStr_7665;
      }
      
      public function addFuseObject(param1:FuseObjectData) : void
      {
         fuseObjects.push(param1);
         addToHeight(param1.height);
      }
      
      public function addToHeight(param1:int) : void
      {
         _SafeStr_4970 += param1;
         if(_SafeStr_4970 < 0)
         {
            _SafeStr_4970 = 0;
         }
      }
      
      public function get fuseLocation() : Array
      {
         return _SafeStr_8305;
      }
      
      public function get location() : Location3D
      {
         return _SafeStr_5184;
      }
      
      public function locationIsInTileRange(param1:Location3D) : Boolean
      {
         var _loc2_:int = _SafeStr_5184.x - param1.x;
         if(_loc2_ < 0)
         {
            _loc2_ = -_loc2_;
         }
         var _loc3_:int = _SafeStr_5184.y - param1.y;
         if(_loc3_ < 0)
         {
            _loc3_ = -_loc3_;
         }
         return _loc2_ < TILE_HALFWIDTH && _loc3_ < TILE_HALFWIDTH;
      }
      
      public function linkTile(param1:Tile, param2:Direction8) : void
      {
         createLinkToTile(param1,param2);
         param1.createLinkToTile(this,param2.oppositeDirection());
      }
      
      private function createLinkToTile(param1:Tile, param2:Direction8) : void
      {
         _neighbouringTiles[param2.intValue()] = param1;
      }
      
      public function getTileInDirection(param1:Direction8) : Tile
      {
         return _neighbouringTiles[param1.intValue()];
      }
      
      public function canMoveTo(param1:IGameObject) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1)
         {
            _loc2_ = occupyingHuman != null && param1.isGhost && occupyingHuman.ghostObjectId == param1.gameObjectId;
         }
         var _loc3_:Boolean = false;
         if(fuseObjects.length == 1)
         {
            _loc3_ = !(fuseObjects[0] as FuseObjectData).canStandOn;
         }
         else if(fuseObjects.length > 1)
         {
            _loc3_ = true;
         }
         return !_loc3_ && (_gameObject == null || _loc2_) && !_SafeStr_7814;
      }
      
      public function addGameObject(param1:SnowWarGameObject) : Boolean
      {
         var _loc2_:Boolean = false;
         if(!_gameObject)
         {
            _gameObject = param1;
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public function removeGameObject() : SnowWarGameObject
      {
         var _loc1_:SnowWarGameObject = null;
         if(_gameObject)
         {
            _loc1_ = _gameObject;
            _gameObject = null;
         }
         return _loc1_;
      }
      
      public function get gameObject() : SnowWarGameObject
      {
         return _gameObject;
      }
      
      public function get occupyingHuman() : HumanGameObject
      {
         if(_gameObject && _gameObject is HumanGameObject)
         {
            return gameObject as HumanGameObject;
         }
         return null;
      }
      
      public function removeOccupyingHuman() : HumanGameObject
      {
         var _loc1_:HumanGameObject = occupyingHuman;
         if(_loc1_)
         {
            _gameObject = null;
         }
         return _loc1_;
      }
      
      override public function distanceTo(param1:IAStarNode) : int
      {
         var _loc2_:Tile = param1 as Tile;
         return _SafeStr_5184.distanceTo(_loc2_.location);
      }
      
      override public function directionTo(param1:IAStarNode) : Direction8
      {
         var _loc2_:Tile = param1 as Tile;
         return _SafeStr_5184.directionTo(_loc2_.location);
      }
      
      override public function getNodeAt(param1:Direction8) : IAStarNode
      {
         return _neighbouringTiles[param1.intValue()];
      }
      
      override public function directionIsBlocked(param1:Direction8, param2:IGameObject) : Boolean
      {
         return canMoveTo(param2);
      }
      
      override public function getPathCost(param1:Direction8, param2:IGameObject) : int
      {
         if(param1.isDiagonal())
         {
            return 3200;
         }
         return TILE_DIAMETER;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function toString() : String
      {
         return " X:" + _SafeStr_5184.x + " Y:" + _SafeStr_5184.y + " Z:" + _SafeStr_5184.z;
      }
      
      public function set blocked(param1:Boolean) : void
      {
         _SafeStr_7814 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4237 = "_-525"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_7665 = "_-b13"
 * @identifier _SafeStr_7814 = "_-cI"
 * @identifier _SafeStr_8305 = "_-ZG"
 */
