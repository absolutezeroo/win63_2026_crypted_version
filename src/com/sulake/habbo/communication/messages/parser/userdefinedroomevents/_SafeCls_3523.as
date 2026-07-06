package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_3523 implements IMessageParser
   {
      
      private var _index:int;
      
      private var _SafeStr_8314:Boolean;
      
      public function _SafeCls_3523()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _index = 0;
         _SafeStr_8314 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _index = param1.readInteger();
         _SafeStr_8314 = param1.readBoolean();
         return true;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get openMenu() : Boolean
      {
         return _SafeStr_8314;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3523 = "_-D2T"
 * @identifier _SafeStr_8314 = "_-a2m"
 */
