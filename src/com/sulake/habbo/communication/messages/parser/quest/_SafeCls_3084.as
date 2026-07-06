package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3084 implements IMessageParser
   {
      
      private var _SafeStr_8170:_SafeCls_1975;
      
      private var _SafeStr_7682:Boolean;
      
      public function _SafeCls_3084()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8170 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8170 = new _SafeCls_1975(param1);
         _SafeStr_7682 = param1.readBoolean();
         return true;
      }
      
      public function get questData() : _SafeCls_1975
      {
         return _SafeStr_8170;
      }
      
      public function get showDialog() : Boolean
      {
         return _SafeStr_7682;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_3084 = "_-YZ"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_7682 = "_-L9"
 * @identifier _SafeStr_8170 = "_-51S"
 */
