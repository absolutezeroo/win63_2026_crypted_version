package _SafePkg_3184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3183 implements IMessageParser
   {
      
      private var _SafeStr_6402:_SafeCls_481;
      
      private var _SafeStr_6436:_SafeCls_481;
      
      public function _SafeCls_3183()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6402)
         {
            _SafeStr_6402.dispose();
            _SafeStr_6402 = null;
         }
         if(_SafeStr_6436)
         {
            _SafeStr_6436.dispose();
            _SafeStr_6436 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _SafeStr_6402 = new _SafeCls_481();
         _SafeStr_6436 = new _SafeCls_481();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readInteger();
            _loc6_ = param1.readString();
            _loc5_ = param1.readString();
            _SafeStr_6402.add(_loc4_,_loc6_);
            _SafeStr_6436.add(_loc4_,_loc5_);
            _loc3_++;
         }
         return true;
      }
      
      public function get classifiedUsernameMap() : _SafeCls_481
      {
         return _SafeStr_6402;
      }
      
      public function get classifiedUserTypeMap() : _SafeCls_481
      {
         return _SafeStr_6436;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3183 = "_-IT"
 * @identifier _SafePkg_3184 = "_-V1D"
 * @identifier _SafeStr_6402 = "_-GD"
 * @identifier _SafeStr_6436 = "_-C2I"
 */
