package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_1710._SafeCls_3246;
   
   public class FriendEntryData implements _SafeCls_3246
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      public function FriendEntryData(param1:int, param2:String)
      {
         super();
         _SafeStr_5971 = param1;
         _userName = param2;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3246 = "_-S1U"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafeStr_5971 = "_-E11"
 */
