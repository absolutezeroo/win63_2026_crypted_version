package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectBadgeAssetEvent extends RoomObjectEvent
   {
      
      public static const LOAD_BADGE:String = "ROGBE_LOAD_BADGE";
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_9557:Boolean;
      
      public function RoomObjectBadgeAssetEvent(param1:String, param2:IRoomObject, param3:String, param4:Boolean = true, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param2,param5,param6);
         _SafeStr_5053 = param3;
         _SafeStr_9557 = param4;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get groupBadge() : Boolean
      {
         return _SafeStr_9557;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_9557 = "_-Q1Y"
 */
