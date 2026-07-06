package com.sulake.habbo.help.cfh.registry.user
{
   public class UserRegistryItem
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String = "";
      
      private var _roomName:String = "";
      
      private var _SafeStr_5551:String = "";
      
      private var _SafeStr_6722:int;
      
      public function UserRegistryItem(param1:int, param2:String, param3:String, param4:int, param5:String = "")
      {
         super();
         _SafeStr_5971 = param1;
         _userName = param2;
         _SafeStr_6722 = param4;
         _roomName = param5;
         _SafeStr_5551 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function set roomName(param1:String) : void
      {
         _roomName = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6722 = "_-eY"
 */
