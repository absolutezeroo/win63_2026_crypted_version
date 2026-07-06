package com.sulake.core.utils
{
   import flash.system.Capabilities;
   
   public class _SafeCls_2077
   {
      
      private static var _SafeStr_9185:int;
      
      private static var _SafeStr_9233:int;
      
      private static var _SafeStr_9392:Boolean;
      
      public function _SafeCls_2077()
      {
         super();
      }
      
      public static function isVersionAtLeast(param1:int, param2:int) : Boolean
      {
         if(param1 < _SafeCls_2077.majorVersion)
         {
            return true;
         }
         if(param1 == _SafeCls_2077.majorVersion && param2 <= _SafeCls_2077.minorVersion)
         {
            return true;
         }
         return false;
      }
      
      public static function get majorVersion() : int
      {
         parseVersion();
         return _SafeStr_9185;
      }
      
      public static function get minorVersion() : int
      {
         parseVersion();
         return _SafeStr_9233;
      }
      
      private static function parseVersion() : void
      {
         if(_SafeStr_9392)
         {
            return;
         }
         var _loc2_:Array = Capabilities.version.split(" ");
         var _loc3_:Array = _loc2_[1].split(",");
         var _loc1_:int = int(_loc3_.length);
         _SafeStr_9185 = _loc1_ >= 1 ? parseInt(_loc3_[0]) : 0;
         _SafeStr_9233 = _loc1_ >= 2 ? parseInt(_loc3_[1]) : 0;
         _SafeStr_9392 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2077 = "_-st"
 * @identifier _SafeStr_9185 = "_-W1c"
 * @identifier _SafeStr_9233 = "_-jd"
 * @identifier _SafeStr_9392 = "_-W1W"
 */
