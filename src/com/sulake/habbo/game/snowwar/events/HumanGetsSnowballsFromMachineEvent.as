package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballGivingGameObject;
   
   public class HumanGetsSnowballsFromMachineEvent extends _SafeCls_2596
   {
      
      private var _SafeStr_6248:HumanGameObject;
      
      private var _SafeStr_7176:SnowballGivingGameObject;
      
      public function HumanGetsSnowballsFromMachineEvent(param1:HumanGameObject, param2:SnowballGivingGameObject)
      {
         super();
         _SafeStr_6248 = param1;
         _SafeStr_7176 = param2;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6248 = null;
         _SafeStr_7176 = null;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HumanGameObject = null;
         var _loc4_:int = _SafeStr_6248.getRemainingSnowballCapacity();
         if(_loc4_ > 0)
         {
            _loc3_ = _SafeStr_7176.pickupSnowballs(1);
            if(_loc3_ > 0)
            {
               _SafeStr_6248.addSnowballs(_loc3_);
               _loc2_ = param1.getGameObject(_SafeStr_6248.ghostObjectId) as HumanGameObject;
               if(_loc2_)
               {
                  _loc2_.addSnowballs(_loc3_);
               }
               SnowWarEngine.playSound("HBSTG_snowwar_get_snowball");
            }
         }
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_6248;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_6248 = "_-zn"
 * @identifier _SafeStr_7176 = "_-D2z"
 */
