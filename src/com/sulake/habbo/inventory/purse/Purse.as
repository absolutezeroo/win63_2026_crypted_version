package com.sulake.habbo.inventory.purse
{
   import flash.utils.getTimer;
   
   public class Purse
   {
      
      private var _isExpiring:Boolean = false;
      
      private var _isCitizenshipVipExpiring:Boolean = false;
      
      private var _SafeStr_8647:int = 0;
      
      private var _SafeStr_8481:int = 0;
      
      private var _SafeStr_9151:int = 0;
      
      private var _SafeStr_9512:Boolean = false;
      
      private var _SafeStr_9416:Boolean = false;
      
      private var _SafeStr_9573:int = 0;
      
      private var _SafeStr_8954:int = -1;
      
      private var _SafeStr_4898:int;
      
      public function Purse()
      {
         super();
      }
      
      public function get clubDays() : int
      {
         return _SafeStr_8647;
      }
      
      public function set clubDays(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8647 = Math.max(0,param1);
      }
      
      public function get clubPeriods() : int
      {
         return _SafeStr_8481;
      }
      
      public function set clubPeriods(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8481 = Math.max(0,param1);
      }
      
      public function get clubPastPeriods() : int
      {
         return _SafeStr_9151;
      }
      
      public function set clubPastPeriods(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9151 = Math.max(0,param1);
      }
      
      public function get clubHasEverBeenMember() : Boolean
      {
         return _SafeStr_9512;
      }
      
      public function set clubHasEverBeenMember(param1:Boolean) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9512 = param1;
      }
      
      public function get isVIP() : Boolean
      {
         return _SafeStr_9416;
      }
      
      public function set isVIP(param1:Boolean) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9416 = param1;
      }
      
      public function get minutesUntilExpiration() : int
      {
         var _loc1_:int = (getTimer() - _SafeStr_4898) / 60000;
         var _loc2_:int = _SafeStr_9573 - _loc1_;
         return _loc2_ > 0 ? _loc2_ : 0;
      }
      
      public function set minutesUntilExpiration(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9573 = param1;
      }
      
      public function get clubIsExpiring() : Boolean
      {
         return _isExpiring;
      }
      
      public function set clubIsExpiring(param1:Boolean) : void
      {
         _isExpiring = param1;
      }
      
      public function get citizenshipVipIsExpiring() : Boolean
      {
         return _isCitizenshipVipExpiring;
      }
      
      public function set citizenshipVipIsExpiring(param1:Boolean) : void
      {
         _isCitizenshipVipExpiring = param1;
      }
      
      public function get minutesSinceLastModified() : int
      {
         return _SafeStr_8954;
      }
      
      public function set minutesSinceLastModified(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8954 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4898 = "_-Ew"
 * @identifier _SafeStr_8481 = "_-w1B"
 * @identifier _SafeStr_8647 = "_-l1G"
 * @identifier _SafeStr_8954 = "_-V2T"
 * @identifier _SafeStr_9151 = "_-SQ"
 * @identifier _SafeStr_9416 = "_-m1C"
 * @identifier _SafeStr_9512 = "_-N12"
 * @identifier _SafeStr_9573 = "_-5d"
 */
