package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3217 implements IMessageParser
   {
      
      private var _flatId:int = 0;
      
      private var _SafeStr_6906:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_8419:int = 0;
      
      public function _SafeCls_3217()
      {
         super();
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get activeTarget() : int
      {
         return _SafeStr_8419;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6906.reset();
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc6_:_SafeCls_3109 = null;
         var _loc7_:int = 0;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         _SafeStr_6906.reset();
         _flatId = param1.readInteger();
         var _loc4_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc2_ = param1.readString();
            _loc5_ = param1.readInteger();
            if(_loc7_ == 0)
            {
               _SafeStr_8419 = _loc5_;
            }
            _loc6_ = new _SafeCls_3109(_loc2_,_loc5_);
            _loc3_ = param1.readInteger();
            _loc8_ = 0;
            while(_loc8_ < _loc3_)
            {
               _loc6_.addQueue(param1.readString(),param1.readInteger());
               _loc8_++;
            }
            _SafeStr_6906.add(_loc6_.target,_loc6_);
            _loc7_++;
         }
         return true;
      }
      
      public function getQueueSetTargets() : Array
      {
         return _SafeStr_6906.getKeys();
      }
      
      public function getQueueSet(param1:int) : _SafeCls_3109
      {
         return _SafeStr_6906.getValue(param1) as _SafeCls_3109;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3109 = "_-QZ"
 * @identifier _SafeCls_3217 = "_-42D"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_6906 = "_-hq"
 * @identifier _SafeStr_8419 = "_-N9"
 */
