package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2728 implements IMessageParser
   {
      
      private var _quizCode:String;
      
      private var _SafeStr_6805:Array;
      
      public function _SafeCls_2728()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _quizCode = null;
         _SafeStr_6805 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _quizCode = param1.readString();
         _SafeStr_6805 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6805.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get quizCode() : String
      {
         return _quizCode;
      }
      
      public function get questionIds() : Array
      {
         return _SafeStr_6805;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2728 = "_-W2o"
 * @identifier _SafeStr_6805 = "_-mr"
 */
