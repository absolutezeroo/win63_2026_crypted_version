package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_3266;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3604 implements IMessageParser
   {
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_5493:_SafeCls_481;
      
      public function _SafeCls_3604()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_5493)
         {
            _SafeStr_5493.dispose();
            _SafeStr_5493 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_3266 = null;
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_5493 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new _SafeCls_3266(param1);
            _SafeStr_5493.add(_loc4_.relationshipStatusType,_loc4_);
            _loc3_++;
         }
         return true;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get relationshipStatusMap() : _SafeCls_481
      {
         return _SafeStr_5493;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3266 = "_-U1N"
 * @identifier _SafeCls_3604 = "_-X2r"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5493 = "_-Lj"
 * @identifier _SafeStr_5971 = "_-E11"
 */
