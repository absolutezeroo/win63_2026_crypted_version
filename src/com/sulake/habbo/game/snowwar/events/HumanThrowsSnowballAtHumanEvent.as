package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanThrowsSnowballAtHumanEvent extends _SafeCls_2596
   {
      
      private var _SafeStr_6248:HumanGameObject;
      
      private var _SafeStr_6537:HumanGameObject;
      
      private var _SafeStr_4807:int;
      
      public function HumanThrowsSnowballAtHumanEvent(param1:HumanGameObject, param2:HumanGameObject, param3:int)
      {
         super();
         _SafeStr_6248 = param1;
         _SafeStr_6537 = param2;
         _SafeStr_4807 = param3;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6248 = null;
         _SafeStr_6537 = null;
         _SafeStr_4807 = 0;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         human.throwSnowball(_SafeStr_6537.currentLocation.x,_SafeStr_6537.currentLocation.y);
         human.startThrowTimer();
         SnowWarEngine.playSound("HBSTG_snowwar_throw");
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_6248;
      }
      
      public function get targetHuman() : HumanGameObject
      {
         return _SafeStr_6537;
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
 * @identifier _SafeStr_6248 = "_-zn"
 * @identifier _SafeStr_6537 = "_-bL"
 */
