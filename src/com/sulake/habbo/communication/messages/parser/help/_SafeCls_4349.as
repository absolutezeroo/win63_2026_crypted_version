package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4349 implements IMessageParser
   {
      
      private var _SafeStr_7784:int;
      
      private var _SafeStr_7733:int;
      
      private var _SafeStr_7066:Array;
      
      public function _SafeCls_4349()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7784 = -1;
         _SafeStr_7733 = -1;
         _SafeStr_7066 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7784 = param1.readInteger();
         _SafeStr_7733 = param1.readInteger();
         _SafeStr_7066 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7066.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get winningVoteCode() : int
      {
         return _SafeStr_7784;
      }
      
      public function get ownVoteCode() : int
      {
         return _SafeStr_7733;
      }
      
      public function get finalStatus() : Array
      {
         return _SafeStr_7066;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4349 = "_-Q2X"
 * @identifier _SafeStr_7066 = "_-P2g"
 * @identifier _SafeStr_7733 = "_-51A"
 * @identifier _SafeStr_7784 = "_-G2b"
 */
