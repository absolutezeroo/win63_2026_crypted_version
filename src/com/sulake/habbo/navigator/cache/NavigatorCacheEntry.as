package com.sulake.habbo.navigator.cache
{
   import _SafePkg_1845._SafeCls_1844;
   
   public class NavigatorCacheEntry
   {
      
      private var _key:String;
      
      private var _SafeStr_9474:_SafeCls_1844;
      
      private var _SafeStr_9521:Number;
      
      private var _SafeStr_9989:Number;
      
      public function NavigatorCacheEntry(param1:String, param2:_SafeCls_1844, param3:Number, param4:Number)
      {
         super();
         _key = param1;
         _SafeStr_9474 = param2;
         _SafeStr_9521 = param3;
         _SafeStr_9989 = param4;
      }
      
      public function hasExpired(param1:Number) : Boolean
      {
         return param1 >= _SafeStr_9989;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get payload() : _SafeCls_1844
      {
         return _SafeStr_9474;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1844 = "_-G2D"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_9474 = "_-r1O"
 * @identifier _SafeStr_9521 = "_-A1D"
 * @identifier _SafeStr_9989 = "_-ws"
 */
