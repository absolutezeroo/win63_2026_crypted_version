package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class HabboUnseenItemsUpdatedEvent extends Event
   {
      
      public static const _SafeStr_10496:String = "HUIUE_UNSEEN_ITEMS_CHANGED";
      
      private var _SafeStr_9369:int;
      
      private var _SafeStr_8466:Dictionary;
      
      public function HabboUnseenItemsUpdatedEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("HUIUE_UNSEEN_ITEMS_CHANGED");
         _SafeStr_8466 = new Dictionary();
      }
      
      public function setCategoryCount(param1:int, param2:int) : void
      {
         _SafeStr_8466[param1.toString()] = param2;
      }
      
      public function getCategoryCount(param1:int) : int
      {
         return _SafeStr_8466[param1.toString()];
      }
      
      public function set inventoryCount(param1:int) : void
      {
         _SafeStr_9369 = param1;
      }
      
      public function get inventoryCount() : int
      {
         return _SafeStr_9369;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8466 = "_-vZ"
 * @identifier _SafeStr_9369 = "_-02c"
 * @identifier _SafeStr_10496 = "_-yU"
 */
