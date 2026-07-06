package com.sulake.habbo.localization
{
   public class BadgeBaseAndLevel
   {
      
      private var _SafeStr_6952:String = "";
      
      private var _SafeStr_6012:int = 1;
      
      public function BadgeBaseAndLevel(param1:String)
      {
         super();
         var _loc2_:int = param1.length - 1;
         while(_loc2_ > 0 && isNumber(param1.charAt(_loc2_)))
         {
            _loc2_--;
         }
         _SafeStr_6952 = param1.substring(0,_loc2_ + 1);
         var _loc3_:String = param1.substring(_loc2_ + 1,param1.length);
         if(_loc3_ != null && _loc3_ != "")
         {
            _SafeStr_6012 = int(_loc3_);
         }
      }
      
      private function isNumber(param1:String) : Boolean
      {
         var _loc2_:int = param1.charCodeAt(0);
         return _loc2_ >= 48 && _loc2_ <= 57;
      }
      
      public function get base() : String
      {
         return _SafeStr_6952;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function set level(param1:int) : void
      {
         _SafeStr_6012 = Math.max(1,param1);
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_6952 + _SafeStr_6012;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6952 = "_-K1v"
 */
