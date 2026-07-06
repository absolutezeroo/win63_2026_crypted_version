package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4438 implements IMessageParser
   {
      
      private var _chestId:int;
      
      private var _SafeStr_6468:int;
      
      private var _SafeStr_8253:Boolean;
      
      public function _SafeCls_4438()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _chestId = 0;
         _SafeStr_6468 = 0;
         _SafeStr_8253 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _chestId = param1.readInteger();
         _SafeStr_6468 = param1.readInteger();
         _SafeStr_8253 = param1.readBoolean();
         return true;
      }
      
      public function get chestId() : int
      {
         return _chestId;
      }
      
      public function get coins() : int
      {
         return _SafeStr_6468;
      }
      
      public function get isUpdate() : Boolean
      {
         return _SafeStr_8253;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4438 = "_-u1I"
 * @identifier _SafeStr_6468 = "_-g1P"
 * @identifier _SafeStr_8253 = "_-M2H"
 */
