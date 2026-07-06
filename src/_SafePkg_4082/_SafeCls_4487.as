package _SafePkg_4082
{
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4487
   {
      
      public function _SafeCls_4487()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : _SafeCls_2626
      {
         var _loc2_:_SafeCls_2626 = new _SafeCls_2626();
         _loc2_.habbiconId = param1.readInteger();
         _loc2_.name = param1.readString();
         _loc2_.collectionId = param1.readInteger();
         _loc2_.state = param1.readInteger();
         _loc2_.priceCredits = param1.readInteger();
         _loc2_.priceActivityPoints = param1.readInteger();
         _loc2_.activityPointType = param1.readInteger();
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_4487 = "_-I25"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 */
