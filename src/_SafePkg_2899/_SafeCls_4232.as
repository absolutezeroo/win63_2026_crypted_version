package _SafePkg_2899
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4232 implements IMessageParser
   {
      
      private var _SafeStr_8212:_SafeCls_481;
      
      private var _SafeStr_8284:int;
      
      public function _SafeCls_4232()
      {
         super();
         _SafeStr_8212 = new _SafeCls_481();
      }
      
      public function get songDisks() : _SafeCls_481
      {
         return _SafeStr_8212;
      }
      
      public function get maxLength() : int
      {
         return _SafeStr_8284;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8212.reset();
         _SafeStr_8284 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_8284 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         var _loc4_:int = -1;
         var _loc5_:int = -1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readInteger();
            _loc5_ = param1.readInteger();
            _SafeStr_8212.add(_loc4_,_loc5_);
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_4232 = "_-zk"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_8212 = "_-G2w"
 * @identifier _SafeStr_8284 = "_-hc"
 */
