package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.SelectorDefinition;
   
   public class _SafeCls_3553 implements IMessageParser
   {
      
      private var _SafeStr_7558:SelectorDefinition;
      
      public function _SafeCls_3553()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7558 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7558 = new SelectorDefinition(param1);
         return true;
      }
      
      public function get def() : SelectorDefinition
      {
         return _SafeStr_7558;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3553 = "_-115"
 * @identifier _SafeStr_7558 = "_-t1v"
 */
