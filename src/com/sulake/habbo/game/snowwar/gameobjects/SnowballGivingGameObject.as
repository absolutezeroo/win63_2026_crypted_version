package com.sulake.habbo.game.snowwar.gameobjects
{
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   
   public class SnowballGivingGameObject extends SnowWarGameObject
   {
      
      protected var _SafeStr_7546:int;
      
      protected var _SafeStr_4779:int;
      
      protected var _SafeStr_4647:Tile;
      
      public function SnowballGivingGameObject(param1:int, param2:int, param3:Tile, param4:int)
      {
         super(param1,false);
         _active = true;
         _SafeStr_4779 = param2;
         _SafeStr_4647 = param3;
         _SafeStr_7546 = param4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_4647 = null;
      }
      
      override public function get direction360() : Direction360
      {
         return null;
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function get location3D() : Location3D
      {
         return _SafeStr_4647.location;
      }
      
      public function get fuseObjectId() : int
      {
         return _SafeStr_7546;
      }
      
      public function get snowballCount() : int
      {
         return _SafeStr_4779;
      }
      
      override public function subturn(param1:_SafeCls_2603) : void
      {
      }
      
      public function pickupSnowballs(param1:int) : int
      {
         if(_SafeStr_4779 < param1)
         {
            param1 = _SafeStr_4779;
         }
         _SafeStr_4779 -= param1;
         onSnowballPickup();
         return param1;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_2604, param2:SnowBallGameObject) : void
      {
      }
      
      protected function onSnowballPickup() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeStr_4647 = "_-7W"
 * @identifier _SafeStr_4779 = "_-I3"
 * @identifier _SafeStr_7546 = "_-Vr"
 */
