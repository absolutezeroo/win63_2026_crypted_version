package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4198 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_481;
      
      public function _SafeCls_4198()
      {
         super();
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
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:_SafeCls_481 = null;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         _SafeStr_4556 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new _SafeCls_481();
            _loc6_ = param1.readInteger();
            _loc5_ = param1.readString();
            _loc7_ = param1.readInteger();
            _loc3_.add("name",_loc5_);
            _loc3_.add("count",_loc7_);
            _SafeStr_4556.add(_loc6_,_loc3_);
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
 * @identifier _SafeCls_4198 = "_-T7"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
