package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4377 implements IMessageParser
   {
      
      private var _SafeStr_7856:int;
      
      public function _SafeCls_4377()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7856 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7856 = param1.readInteger();
         return true;
      }
      
      public function get allVariablesHash() : int
      {
         return _SafeStr_7856;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4377 = "_-PG"
 * @identifier _SafeStr_7856 = "_-Pd"
 */
