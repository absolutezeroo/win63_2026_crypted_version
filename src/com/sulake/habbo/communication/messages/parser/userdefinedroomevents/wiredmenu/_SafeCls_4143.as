package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2538.WiredObjectInspectionData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4143 implements IMessageParser
   {
      
      private var _SafeStr_4556:WiredObjectInspectionData;
      
      public function _SafeCls_4143()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new WiredObjectInspectionData(param1);
         return true;
      }
      
      public function get data() : WiredObjectInspectionData
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4143 = "_-FF"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
