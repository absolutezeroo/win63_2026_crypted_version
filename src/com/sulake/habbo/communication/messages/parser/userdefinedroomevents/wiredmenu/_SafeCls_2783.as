package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_2783 implements IMessageParser
   {
      
      private var _SafeStr_7662:Boolean;
      
      private var _SafeStr_8145:Boolean;
      
      public function _SafeCls_2783()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7662 = false;
         _SafeStr_8145 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7662 = param1.readBoolean();
         _SafeStr_8145 = param1.readBoolean();
         return true;
      }
      
      public function get canModify() : Boolean
      {
         return _SafeStr_7662;
      }
      
      public function get canRead() : Boolean
      {
         return _SafeStr_8145;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2783 = "_-7d"
 * @identifier _SafeStr_7662 = "_-QJ"
 * @identifier _SafeStr_8145 = "_-W1a"
 */
