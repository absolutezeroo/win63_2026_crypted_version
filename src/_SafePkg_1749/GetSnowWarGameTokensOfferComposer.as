package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class GetSnowWarGameTokensOfferComposer implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function GetSnowWarGameTokensOfferComposer()
      {
         super();
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4556 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
