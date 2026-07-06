package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3628 implements IMessageParser
   {
      
      private var _SafeStr_5897:Array;
      
      public function _SafeCls_3628()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5897 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5897.push(new _SafeCls_1975(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get quests() : Array
      {
         return _SafeStr_5897;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_3628 = "_-J2G"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_5897 = "_-S20"
 */
