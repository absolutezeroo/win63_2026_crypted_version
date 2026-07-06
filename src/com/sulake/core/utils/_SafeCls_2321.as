package com.sulake.core.utils
{
   import flash.system.Capabilities;
   
   public class _SafeCls_2321
   {
      
      private static var _SafeStr_9185:int;
      
      private static var _SafeStr_9980:int;
      
      private static var _SafeStr_9100:String;
      
      init();
      
      public function _SafeCls_2321()
      {
         super();
      }
      
      public static function get majorVersion() : int
      {
         return _SafeStr_9185;
      }
      
      public static function get majorRevision() : int
      {
         return _SafeStr_9980;
      }
      
      public static function get operatingSystem() : String
      {
         return _SafeStr_9100;
      }
      
      private static function init() : void
      {
         var _loc1_:String = Capabilities.version;
         var _loc3_:Array = _loc1_.split(" ");
         var _loc2_:Array = _loc3_[1].split(",");
         _SafeStr_9100 = _loc3_[0];
         _SafeStr_9185 = parseInt(_loc2_[0]);
         _SafeStr_9980 = parseInt(_loc2_[1]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2321 = "_-t1g"
 * @identifier _SafeStr_9100 = "_-41P"
 * @identifier _SafeStr_9185 = "_-W1c"
 * @identifier _SafeStr_9980 = "_-T2A"
 */
