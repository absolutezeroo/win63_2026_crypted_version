package com.sulake.habbo.catalog.purse
{
   import flash.events.Event;
   
   public class PurseEvent extends Event
   {
      
      public static const CREDIT_BALANCE:String = "catalog_purse_credit_balance";
      
      public static const ACTIVITY_POINT_BALANCE:String = "catalog_purse_activity_point_balance";
      
      public static const _SafeStr_11397:String = "catalog_purse_emerald_balance";
      
      public static const SILVER_BALANCE:String = "catalog_purse_silver_balance";
      
      private var _SafeStr_8545:int;
      
      private var _SafeStr_7308:int;
      
      public function PurseEvent(param1:String, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_8545 = param2;
         _SafeStr_7308 = param3;
      }
      
      public function get balance() : int
      {
         return _SafeStr_8545;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_8545 = "_-Sd"
 * @identifier _SafeStr_11397 = "_-11E"
 */
