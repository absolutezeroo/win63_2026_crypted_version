package _SafePkg_2005
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class PrizeMessageData
   {
      
      private var _SafeStr_8569:int = 1;
      
      private var _productCode:String;
      
      private var _SafeStr_8474:Array;
      
      private var _SafeStr_8257:String;
      
      private var _SafeStr_8575:int;
      
      public function PrizeMessageData(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         _SafeStr_8474 = [];
         super();
         _productCode = param1.readString();
         _SafeStr_8569 = param1.readInteger();
         if(!isDeal)
         {
            _SafeStr_8257 = param1.readString();
            _SafeStr_8575 = param1.readInteger();
         }
         else
         {
            while(_loc2_ < _SafeStr_8569)
            {
               _SafeStr_8474.push(new PrizeMessageSubProduct(param1));
               _loc2_++;
            }
         }
      }
      
      public function get productItemType() : String
      {
         return _SafeStr_8257;
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_8575;
      }
      
      public function get isDeal() : Boolean
      {
         return _SafeStr_8569 > 1;
      }
      
      public function get subProducts() : Array
      {
         return _SafeStr_8474;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafeStr_8257 = "_-Y2x"
 * @identifier _SafeStr_8474 = "_-Y2m"
 * @identifier _SafeStr_8569 = "_-yM"
 * @identifier _SafeStr_8575 = "_-92u"
 */
