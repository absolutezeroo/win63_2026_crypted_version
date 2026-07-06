package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_1721.SnowballPileGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   
   public class SnowballPileGameObject extends SnowballGivingGameObject
   {
      
      private static const BOUNDING_DATA_PER_SNOWBALL:int = 100;
      
      private var _SafeStr_8308:Array;
      
      private var _maxSnowballs:int;
      
      public function SnowballPileGameObject(param1:SnowballPileGameObjectData, param2:_SafeCls_2604)
      {
         super(param1.id,param1.snowballCount,param2.getTileAt(Tile.convertToTileX(param1.locationX3D),Tile.convertToTileY(param1.locationY3D)),param1.fuseObjectId);
         _maxSnowballs = param1.maxSnowballs;
         if(_SafeStr_4779 > 0)
         {
            param2.addGameObjectToTile(this);
         }
         _SafeStr_8308 = [_SafeStr_4779 * 100];
      }
      
      override public function get numberOfVariables() : int
      {
         return 7;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 3;
            case 1:
               return _SafeStr_5200;
            case 2:
               return _SafeStr_4647.location.x;
            case 3:
               return _SafeStr_4647.location.y;
            case 4:
               return _maxSnowballs;
            case 5:
               return _SafeStr_4779;
            case 6:
               return _SafeStr_7546;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      override public function get boundingData() : Array
      {
         return _SafeStr_8308;
      }
      
      override protected function onSnowballPickup() : void
      {
         _SafeStr_8308 = [_SafeStr_4779 * 100];
         if(_SafeStr_4779 <= 0)
         {
            _SafeStr_4647.removeGameObject();
         }
      }
      
      public function get maxSnowballs() : int
      {
         return _maxSnowballs;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafeStr_4647 = "_-7W"
 * @identifier _SafeStr_4779 = "_-I3"
 * @identifier _SafeStr_5200 = "_-02R"
 * @identifier _SafeStr_7546 = "_-Vr"
 * @identifier _SafeStr_8308 = "_-W2N"
 */
