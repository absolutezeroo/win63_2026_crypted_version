package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2926 implements IMessageParser
   {
      
      protected var _SafeStr_7588:int;
      
      protected var _SafeStr_8178:int;
      
      private var _SafeStr_6214:_SafeCls_481;
      
      public function _SafeCls_2926()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6214)
         {
            _SafeStr_6214.dispose();
            _SafeStr_6214 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_2577 = null;
         _SafeStr_7588 = param1.readInteger();
         _SafeStr_8178 = param1.readInteger();
         _SafeStr_6214 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new _SafeCls_2577(param1);
            _SafeStr_6214.add(_loc4_.id,_loc4_);
            _loc3_++;
         }
         return true;
      }
      
      public function get petListFragment() : _SafeCls_481
      {
         return _SafeStr_6214;
      }
      
      public function get totalFragments() : int
      {
         return _SafeStr_7588;
      }
      
      public function get fragmentNo() : int
      {
         return _SafeStr_8178;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_2926 = "_-A25"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_6214 = "_-uA"
 * @identifier _SafeStr_7588 = "_-t2"
 * @identifier _SafeStr_8178 = "_-I2v"
 */
