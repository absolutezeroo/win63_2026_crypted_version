package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4285 implements IMessageParser
   {
      
      private var _SafeStr_5370:int;
      
      private var _SafeStr_5475:int;
      
      private var _SafeStr_5395:String;
      
      public function _SafeCls_4285()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5370 = 0;
         _SafeStr_5475 = 0;
         _SafeStr_5395 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5370 = param1.readInteger();
         _SafeStr_5475 = param1.readInteger();
         _SafeStr_5395 = param1.readString();
         return true;
      }
      
      public function get modifyPermissionMask() : int
      {
         return _SafeStr_5370;
      }
      
      public function get readPermissionMask() : int
      {
         return _SafeStr_5475;
      }
      
      public function get timezone() : String
      {
         return _SafeStr_5395;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4285 = "_-51v"
 * @identifier _SafeStr_5370 = "_-6e"
 * @identifier _SafeStr_5395 = "_-hh"
 * @identifier _SafeStr_5475 = "_-y1o"
 */
