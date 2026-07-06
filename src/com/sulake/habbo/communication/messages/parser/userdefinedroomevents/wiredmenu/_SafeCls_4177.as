package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2576.VariableInfoAndHolders;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4177 implements IMessageParser
   {
      
      private var _SafeStr_7883:VariableInfoAndHolders;
      
      public function _SafeCls_4177()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7883 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         param1.readInteger();
         _SafeStr_7883 = new VariableInfoAndHolders(param1);
         return true;
      }
      
      public function get variableInfoAndHolders() : VariableInfoAndHolders
      {
         return _SafeStr_7883;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4177 = "_-fd"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafeStr_7883 = "_-S12"
 */
