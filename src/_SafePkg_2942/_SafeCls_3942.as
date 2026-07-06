package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3942 implements IMessageParser
   {
      
      private var _SafeStr_5296:String;
      
      private var _SafeStr_5613:int;
      
      private var _productCode:String;
      
      private var _SafeStr_4731:int;
      
      private var _SafeStr_5481:String;
      
      private var _placedInRoom:Boolean;
      
      private var _petFigureString:String;
      
      public function _SafeCls_3942()
      {
         super();
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get placedItemId() : int
      {
         return _SafeStr_4731;
      }
      
      public function get placedItemType() : String
      {
         return _SafeStr_5481;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function get petFigureString() : String
      {
         return _petFigureString;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5296 = "";
         _SafeStr_5613 = 0;
         _productCode = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_5296 = param1.readString();
         _SafeStr_5613 = param1.readInteger();
         _productCode = param1.readString();
         _SafeStr_4731 = param1.readInteger();
         _SafeStr_5481 = param1.readString();
         _placedInRoom = param1.readBoolean();
         _petFigureString = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3942 = "_-112"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4731 = "_-ks"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5481 = "_-71x"
 * @identifier _SafeStr_5613 = "_-P2z"
 */
