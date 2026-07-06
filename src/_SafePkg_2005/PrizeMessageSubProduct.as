package _SafePkg_2005
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class PrizeMessageSubProduct
   {
      
      private var _SafeStr_8257:String;
      
      private var _SafeStr_8575:int;
      
      public function PrizeMessageSubProduct(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8257 = param1.readString();
         _SafeStr_8575 = param1.readInteger();
      }
      
      public function get productItemType() : String
      {
         return _SafeStr_8257;
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_8575;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafeStr_8257 = "_-Y2x"
 * @identifier _SafeStr_8575 = "_-92u"
 */
