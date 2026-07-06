package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4298 implements IMessageParser
   {
      
      protected var _badges:_SafeCls_481;
      
      public function _SafeCls_4298()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_badges)
         {
            _badges.dispose();
            _badges = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc4_:int = param1.readInteger();
         _badges = new _SafeCls_481();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = param1.readInteger();
            _loc2_ = param1.readString();
            _badges.add(_loc3_,_loc2_);
            _loc5_++;
         }
         return true;
      }
      
      public function get badges() : _SafeCls_481
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_481 = new _SafeCls_481();
         _loc1_ = 0;
         while(_loc1_ < _badges.length)
         {
            _loc2_.add(_badges.getKey(_loc1_),_badges.getWithIndex(_loc1_));
            _loc1_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_4298 = "_-Rn"
 * @identifier _SafePkg_1891 = "_-Q12"
 */
