package com.sulake.habbo.friendbar.data
{
   public class FriendRequest implements _SafeCls_3645
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_5551:String;
      
      public function FriendRequest(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_4872 = param1;
         _name = param2;
         _SafeStr_5551 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3645 = "_-pB"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 */
