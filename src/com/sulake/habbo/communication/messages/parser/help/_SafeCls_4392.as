package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4392 implements IMessageParser
   {
      
      private var _SafeStr_7619:int;
      
      private var _description:String;
      
      private var _SafeStr_4556:_SafeCls_481;
      
      public function _SafeCls_4392()
      {
         super();
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get data() : _SafeCls_481
      {
         return _SafeStr_4556;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_4556 != null)
         {
            _SafeStr_4556.dispose();
         }
         _SafeStr_4556 = null;
         _SafeStr_7619 = -1;
         _description = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         _SafeStr_4556 = new _SafeCls_481();
         _SafeStr_7619 = param1.readInteger();
         _description = param1.readString();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInteger();
            _loc5_ = param1.readString();
            _SafeStr_4556.add(_loc2_,_loc5_);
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
 * @identifier _SafeCls_4392 = "_-91o"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_7619 = "_-71S"
 */
