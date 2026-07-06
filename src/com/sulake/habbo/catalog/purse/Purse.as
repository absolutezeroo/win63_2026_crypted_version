package com.sulake.habbo.catalog.purse
{
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class Purse implements _SafeCls_2006
   {
      
      private var _SafeStr_10100:int = 0;
      
      private var _SafeStr_7285:Dictionary = new Dictionary();
      
      private var _SafeStr_8647:int = 0;
      
      private var _SafeStr_8481:int = 0;
      
      private var _SafeStr_9416:Boolean = false;
      
      private var _SafeStr_9829:int = 0;
      
      private var _SafeStr_9378:int = 0;
      
      private var _isExpiring:Boolean = false;
      
      private var _SafeStr_9573:int = 0;
      
      private var _SafeStr_8954:int;
      
      private var _SafeStr_4898:int;
      
      private var _SafeStr_7600:int = 0;
      
      private var _SafeStr_7998:int = 0;
      
      public function Purse()
      {
         super();
      }
      
      public function get credits() : int
      {
         return _SafeStr_10100;
      }
      
      public function set credits(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_10100 = param1;
      }
      
      public function get clubDays() : int
      {
         return _SafeStr_8647;
      }
      
      public function set clubDays(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8647 = param1;
      }
      
      public function get clubPeriods() : int
      {
         return _SafeStr_8481;
      }
      
      public function set clubPeriods(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8481 = param1;
      }
      
      public function get hasClubLeft() : Boolean
      {
         return _SafeStr_8647 > 0 || _SafeStr_8481 > 0;
      }
      
      public function get isVIP() : Boolean
      {
         return _SafeStr_9416;
      }
      
      public function get isExpiring() : Boolean
      {
         return _isExpiring;
      }
      
      public function set isExpiring(param1:Boolean) : void
      {
         _isExpiring = param1;
      }
      
      public function set isVIP(param1:Boolean) : void
      {
         _SafeStr_9416 = param1;
      }
      
      public function get pastClubDays() : int
      {
         return _SafeStr_9829;
      }
      
      public function set pastClubDays(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9829 = param1;
      }
      
      public function get pastVipDays() : int
      {
         return _SafeStr_9378;
      }
      
      public function set pastVipDays(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9378 = param1;
      }
      
      public function get activityPoints() : Dictionary
      {
         return _SafeStr_7285;
      }
      
      public function set activityPoints(param1:Dictionary) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_7285 = param1;
      }
      
      public function getActivityPointsForType(param1:int) : int
      {
         return _SafeStr_7285[param1];
      }
      
      public function set minutesUntilExpiration(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_9573 = param1;
      }
      
      public function get minutesUntilExpiration() : int
      {
         var _loc1_:int = (getTimer() - _SafeStr_4898) / 60000;
         var _loc2_:int = _SafeStr_9573 - _loc1_;
         return _loc2_ > 0 ? _loc2_ : 0;
      }
      
      public function set minutesSinceLastModified(param1:int) : void
      {
         _SafeStr_4898 = getTimer();
         _SafeStr_8954 = param1;
      }
      
      public function get minutesSinceLastModified() : int
      {
         return _SafeStr_8954;
      }
      
      public function get lastUpdated() : int
      {
         return _SafeStr_4898;
      }
      
      public function get emeraldBalance() : int
      {
         return _SafeStr_7600;
      }
      
      public function set emeraldBalance(param1:int) : void
      {
         _SafeStr_7600 = param1;
      }
      
      public function get silverBalance() : int
      {
         return _SafeStr_7998;
      }
      
      public function set silverBalance(param1:int) : void
      {
         _SafeStr_7998 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeStr_4898 = "_-Ew"
 * @identifier _SafeStr_7285 = "_-Gq"
 * @identifier _SafeStr_7600 = "_-Z2u"
 * @identifier _SafeStr_7998 = "_-MM"
 * @identifier _SafeStr_8481 = "_-w1B"
 * @identifier _SafeStr_8647 = "_-l1G"
 * @identifier _SafeStr_8954 = "_-V2T"
 * @identifier _SafeStr_9378 = "_-X2M"
 * @identifier _SafeStr_9416 = "_-m1C"
 * @identifier _SafeStr_9573 = "_-5d"
 * @identifier _SafeStr_9829 = "_-l1n"
 * @identifier _SafeStr_10100 = "_-Y2u"
 */
