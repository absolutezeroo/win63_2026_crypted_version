package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4358 implements IMessageParser
   {
      
      public static const SUCCESS:int = 0;
      
      private var _chestId:int;
      
      private var _SafeStr_6204:int;
      
      public function _SafeCls_4358()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _chestId = 0;
         _SafeStr_6204 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _chestId = param1.readInteger();
         _SafeStr_6204 = param1.readInteger();
         return true;
      }
      
      public function get chestId() : int
      {
         return _chestId;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4358 = "_-C1A"
 * @identifier _SafeStr_6204 = "_-XO"
 */
