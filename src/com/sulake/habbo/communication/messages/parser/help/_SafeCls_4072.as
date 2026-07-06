package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4072 implements IMessageParser
   {
      
      private var _SafeStr_6219:_SafeCls_481;
      
      private var _SafeStr_6425:_SafeCls_481;
      
      public function _SafeCls_4072()
      {
         super();
      }
      
      public function get urgentData() : _SafeCls_481
      {
         return _SafeStr_6219;
      }
      
      public function get normalData() : _SafeCls_481
      {
         return _SafeStr_6425;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6219 != null)
         {
            _SafeStr_6219.dispose();
         }
         _SafeStr_6219 = null;
         if(_SafeStr_6425 != null)
         {
            _SafeStr_6425.dispose();
         }
         _SafeStr_6425 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_6219 = new _SafeCls_481();
         _SafeStr_6425 = new _SafeCls_481();
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInteger();
            _loc5_ = param1.readString();
            _SafeStr_6219.add(_loc2_,_loc5_);
            _loc4_++;
         }
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInteger();
            _loc5_ = param1.readString();
            _SafeStr_6425.add(_loc2_,_loc5_);
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_4072 = "_-n6"
 * @identifier _SafeStr_6219 = "_-91d"
 * @identifier _SafeStr_6425 = "_-82K"
 */
