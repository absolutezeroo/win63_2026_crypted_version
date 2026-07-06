package _SafePkg_3525
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class NftWardrobeItem
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_4645:String;
      
      private var _figureString:String;
      
      private var _SafeStr_9568:String;
      
      private var _contractKey:String;
      
      public function NftWardrobeItem(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readString();
         _figureString = param1.readString();
         _SafeStr_4645 = param1.readString();
         _SafeStr_9568 = param1.readString();
         _contractKey = param1.readString();
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
      
      public function get contractKey() : String
      {
         return _contractKey;
      }
      
      public function get tokenId() : String
      {
         return _SafeStr_9568;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_9568 = "_-Q1F"
 */
