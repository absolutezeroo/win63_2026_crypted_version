package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3976
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8335:int;
      
      private var _SafeStr_8354:Boolean;
      
      private var _SafeStr_9223:Boolean;
      
      public function _SafeCls_3976(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_8796 = param1.readInteger();
         _SafeStr_8335 = param1.readInteger();
         _SafeStr_8354 = param1.readBoolean();
         _SafeStr_9223 = param1.readBoolean();
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_8796;
      }
      
      public function get paletteId() : int
      {
         return _SafeStr_8335;
      }
      
      public function get sellable() : Boolean
      {
         return _SafeStr_8354;
      }
      
      public function get rare() : Boolean
      {
         return _SafeStr_9223;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3976 = "_-ap"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_8335 = "_-37"
 * @identifier _SafeStr_8354 = "_-pf"
 * @identifier _SafeStr_8796 = "_-O10"
 * @identifier _SafeStr_9223 = "_-Pl"
 */
