package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_3096 implements IMessageParser
   {
      
      private var _SafeStr_7824:int;
      
      private var _SafeStr_8088:int;
      
      public function _SafeCls_3096()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7824 = 0;
         _SafeStr_8088 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7824 = param1.readInteger();
         _SafeStr_8088 = param1.readInteger();
         return true;
      }
      
      public function get userOption() : int
      {
         return _SafeStr_7824;
      }
      
      public function get furniOption() : int
      {
         return _SafeStr_8088;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3096 = "_-PE"
 * @identifier _SafeStr_7824 = "_-ab"
 * @identifier _SafeStr_8088 = "_-61b"
 */
