package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4046 implements IMessageParser
   {
      
      private var _SafeStr_4677:_SafeCls_1975;
      
      private var _SafeStr_8432:int;
      
      private var _SafeStr_8616:int;
      
      public function _SafeCls_4046()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4677 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:Boolean = param1.readBoolean();
         if(_loc2_)
         {
            _SafeStr_4677 = new _SafeCls_1975(param1);
            _SafeStr_8432 = param1.readInteger();
            _SafeStr_8616 = param1.readInteger();
         }
         return true;
      }
      
      public function get quest() : _SafeCls_1975
      {
         return _SafeStr_4677;
      }
      
      public function get easyQuestCount() : int
      {
         return _SafeStr_8432;
      }
      
      public function get hardQuestCount() : int
      {
         return _SafeStr_8616;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_4046 = "_-k1H"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4677 = "_-a1t"
 * @identifier _SafeStr_8432 = "_-R1w"
 * @identifier _SafeStr_8616 = "_-XZ"
 */
