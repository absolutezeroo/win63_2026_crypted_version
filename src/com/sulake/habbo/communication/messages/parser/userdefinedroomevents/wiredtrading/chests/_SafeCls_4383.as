package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4383 implements IMessageParser
   {
      
      private var _chestId:int;
      
      private var _SafeStr_8297:Boolean;
      
      public function _SafeCls_4383()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _chestId = 0;
         _SafeStr_8297 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _chestId = param1.readInteger();
         _SafeStr_8297 = param1.readBoolean();
         return true;
      }
      
      public function get chestId() : int
      {
         return _chestId;
      }
      
      public function get isNotificationPreferences() : Boolean
      {
         return _SafeStr_8297;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4383 = "_-42Z"
 * @identifier _SafeStr_8297 = "_-e1c"
 */
