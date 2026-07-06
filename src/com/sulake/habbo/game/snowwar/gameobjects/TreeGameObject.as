package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_1721.TreeGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   
   public class TreeGameObject extends SnowWarGameObject
   {
      
      private static const NO_BOUNDING_DATA:Array = [0];
      
      private static const BOUNDING_DATA:Array = [3200 - SnowBallGameObject.BOUNDING_DATA[0] - 1];
      
      private var _SafeStr_7546:int;
      
      private var _tile:Tile;
      
      private var _direction8:Direction8;
      
      private var _direction360:Direction360;
      
      private var _SafeStr_4970:int;
      
      private var _SafeStr_6223:int;
      
      private var _hits:int;
      
      public function TreeGameObject(param1:TreeGameObjectData, param2:_SafeCls_2604)
      {
         super(param1.id,false);
         isActive = true;
         _tile = param2.getTileAt(Tile.convertToTileX(param1.locationX3D),Tile.convertToTileY(param1.locationY3D));
         _direction8 = Direction8.getDirection8(param1.direction);
         _direction360 = new Direction360(Direction360.direction8ToDirection360Value(_direction8));
         _SafeStr_7546 = param1.fuseObjectId;
         _SafeStr_4970 = param1.height;
         _hits = param1.hits;
         _SafeStr_6223 = param1.maxHits;
         if(_hits < _SafeStr_6223)
         {
            param2.addGameObjectToTile(this);
         }
         _tile.addToHeight(-_SafeStr_4970);
         _tile.blocked = true;
      }
      
      override public function get numberOfVariables() : int
      {
         return 9;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 2;
            case 1:
               return gameObjectId;
            case 2:
               return _tile.location.x;
            case 3:
               return _tile.location.y;
            case 4:
               return _direction8.intValue();
            case 5:
               return _SafeStr_4970;
            case 6:
               return _SafeStr_7546;
            case 7:
               return _SafeStr_6223;
            case 8:
               return _hits;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function subturn(param1:_SafeCls_2603) : void
      {
      }
      
      override public function get boundingData() : Array
      {
         if(_hits < _SafeStr_6223)
         {
            return BOUNDING_DATA;
         }
         return NO_BOUNDING_DATA;
      }
      
      override public function get location3D() : Location3D
      {
         return _tile.location;
      }
      
      override public function get direction360() : Direction360
      {
         return _direction360;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_2604, param2:SnowBallGameObject) : void
      {
         if(_hits < _SafeStr_6223)
         {
            _hits = _hits + 1;
         }
         if(_hits >= _SafeStr_6223)
         {
            _tile.removeGameObject();
         }
      }
      
      public function get maxHits() : int
      {
         return _SafeStr_6223;
      }
      
      public function get hits() : int
      {
         return _hits;
      }
      
      public function get fuseObjectId() : int
      {
         return _SafeStr_7546;
      }
      
      override public function get collisionHeight() : int
      {
         return _SafeStr_4970;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_6223 = "_-Bu"
 * @identifier _SafeStr_7546 = "_-Vr"
 */
