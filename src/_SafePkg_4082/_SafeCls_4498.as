package _SafePkg_4082
{
   import _SafePkg_1920._SafeCls_3291;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4498
   {
      
      private var _SafeStr_8989:_SafeCls_4487;
      
      public function _SafeCls_4498()
      {
         super();
         _SafeStr_8989 = new _SafeCls_4487();
      }
      
      public function parse(param1:IMessageDataWrapper) : _SafeCls_3291
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_3291 = new _SafeCls_3291();
         _loc4_.collectionId = param1.readInteger();
         _loc4_.name = param1.readString();
         _loc4_.completed = param1.readBoolean();
         _loc4_._SafeStr_5049 = param1.readInteger();
         _loc4_._SafeStr_7245 = param1.readInteger();
         _loc4_.priceCredits = param1.readInteger();
         _loc4_.priceActivityPoints = param1.readInteger();
         _loc4_.activityPointType = param1.readInteger();
         _loc4_.habbicons = [];
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_.habbicons.push(_SafeStr_8989.parse(param1));
            _loc3_++;
         }
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafeCls_4487 = "_-I25"
 * @identifier _SafeCls_4498 = "_-92b"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_5049 = "_-Ev"
 * @identifier _SafeStr_7245 = "_-SP"
 * @identifier _SafeStr_8989 = "_-S1h"
 */
