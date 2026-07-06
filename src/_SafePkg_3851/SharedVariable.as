package _SafePkg_3851
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SharedVariable
   {
      
      private var _SafeStr_9730:WiredVariable;
      
      private var _SafeStr_6722:int;
      
      private var _roomName:String;
      
      public function SharedVariable(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         _SafeStr_9730 = new WiredVariable(param1);
      }
      
      public function get wiredVariable() : WiredVariable
      {
         return _SafeStr_9730;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_9730 = "_-Ys"
 */
