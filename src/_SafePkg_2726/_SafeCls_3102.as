package _SafePkg_2726
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3102 extends _SafeCls_2582
   {
      
      private var _SafeStr_8791:Number;
      
      public function _SafeCls_3102(param1:IMessageDataWrapper)
      {
         _SafeStr_8791 = param1.readLong();
         super(param1);
      }
      
      public function get assetId() : Number
      {
         return _SafeStr_8791;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_8791 = "_-R1A"
 */
