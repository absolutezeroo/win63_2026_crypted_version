package _SafePkg_2576
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SharedGlobalPlaceholder
   {
      
      private var _SafeStr_6722:int;
      
      private var _roomName:String;
      
      private var _placeholderName:String;
      
      public function SharedGlobalPlaceholder(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         _placeholderName = param1.readString();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get placeholderName() : String
      {
         return _placeholderName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafeStr_6722 = "_-eY"
 */
