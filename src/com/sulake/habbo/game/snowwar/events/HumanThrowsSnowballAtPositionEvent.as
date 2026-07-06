package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanThrowsSnowballAtPositionEvent extends _SafeCls_2596
   {
      
      private var _SafeStr_6248:HumanGameObject;
      
      private var _SafeStr_5951:int;
      
      private var _SafeStr_6068:int;
      
      private var _SafeStr_4807:int;
      
      public function HumanThrowsSnowballAtPositionEvent(param1:HumanGameObject, param2:int, param3:int, param4:int)
      {
         super();
         this._SafeStr_6248 = param1;
         this._SafeStr_5951 = param2;
         this._SafeStr_6068 = param3;
         this._SafeStr_4807 = param4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6248 = null;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         human.throwSnowball(targetX,targetY);
         human.startThrowTimer();
         SnowWarEngine.playSound("HBSTG_snowwar_throw");
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_6248;
      }
      
      public function get targetX() : int
      {
         return _SafeStr_5951;
      }
      
      public function get targetY() : int
      {
         return _SafeStr_6068;
      }
      
      public function get trajectory() : int
      {
         return _SafeStr_4807;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_4807 = "_-L1x"
 * @identifier _SafeStr_5951 = "_-B1f"
 * @identifier _SafeStr_6068 = "_-12J"
 * @identifier _SafeStr_6248 = "_-zn"
 */
