package _SafePkg_3206
{
   import _SafePkg_2931._SafeCls_3762;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3564 implements IMessageParser
   {
      
      protected var _SafeStr_7588:int;
      
      protected var _SafeStr_8178:int;
      
      private var _SafeStr_6409:_SafeCls_481;
      
      public function _SafeCls_3564()
      {
         super();
      }
      
      public function get totalFragments() : int
      {
         return _SafeStr_7588;
      }
      
      public function get fragmentNo() : int
      {
         return _SafeStr_8178;
      }
      
      public function get currentFragment() : _SafeCls_481
      {
         return _SafeStr_6409;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6409)
         {
            _SafeStr_6409.dispose();
            _SafeStr_6409 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         _SafeStr_7588 = param1.readInteger();
         _SafeStr_8178 = param1.readInteger();
         _SafeStr_6409 = new _SafeCls_481();
         var _loc5_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc2_ = param1.readInteger();
            _loc3_ = param1.readString();
            _SafeStr_6409.add(_loc3_,new _SafeCls_3762(_loc2_,_loc3_,param1.readInteger(),param1.readInteger()));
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
 * @identifier _SafeCls_3564 = "_-8g"
 * @identifier _SafeCls_3762 = "_-32n"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_6409 = "_-K12"
 * @identifier _SafeStr_7588 = "_-t2"
 * @identifier _SafeStr_8178 = "_-I2v"
 */
