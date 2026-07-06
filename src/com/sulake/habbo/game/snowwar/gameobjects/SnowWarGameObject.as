package com.sulake.habbo.game.snowwar.gameobjects
{
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameObject;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_4413;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_2823;
   
   public class SnowWarGameObject implements ISynchronizedGameObject, _SafeCls_2823
   {
      
      protected var _active:Boolean = false;
      
      protected var _SafeStr_5200:int = -1;
      
      protected var _SafeStr_7973:Boolean = false;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function SnowWarGameObject(param1:int, param2:Boolean)
      {
         super();
         _SafeStr_5200 = param2 ? -param1 : param1;
         _SafeStr_7973 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get isActive() : Boolean
      {
         return _active;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         this._active = param1;
      }
      
      public function get numberOfVariables() : int
      {
         return -1;
      }
      
      public function getVariable(param1:int) : int
      {
         return -1;
      }
      
      public function get gameObjectId() : int
      {
         return _SafeStr_5200;
      }
      
      public function set gameObjectId(param1:int) : void
      {
         _SafeStr_5200 = param1;
      }
      
      public function subturn(param1:_SafeCls_2603) : void
      {
      }
      
      public function get boundingType() : int
      {
         return 0;
      }
      
      public function get boundingData() : Array
      {
         return null;
      }
      
      public function get location3D() : Location3D
      {
         return null;
      }
      
      public function get direction360() : Direction360
      {
         return null;
      }
      
      public function get isGhost() : Boolean
      {
         return _SafeStr_7973;
      }
      
      public function get ghostObjectId() : int
      {
         return -(_SafeStr_5200 + 1);
      }
      
      public function onRemove() : void
      {
      }
      
      public function get collisionHeight() : int
      {
         return boundingData[0];
      }
      
      public function testSnowBallCollision(param1:SnowBallGameObject) : Boolean
      {
         return param1.location3D.z < collisionHeight && _SafeCls_4413.testForObjectToObjectCollision(this,param1);
      }
      
      public function onSnowBallHit(param1:_SafeCls_2604, param2:SnowBallGameObject) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_2823 = "_-Ut"
 * @identifier _SafeCls_4413 = "_-81y"
 * @identifier _SafeStr_5200 = "_-02R"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7973 = "_-l1r"
 */
