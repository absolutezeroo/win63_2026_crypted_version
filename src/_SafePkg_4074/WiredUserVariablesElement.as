package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredUserVariablesElement
   {
      
      private var _SafeStr_8548:int;
      
      private var _SafeStr_9748:int;
      
      private var _SafeStr_8879:String;
      
      private var _SafeStr_9970:WiredVariableStorageParameter;
      
      public function WiredUserVariablesElement(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8548 = param1.readInteger();
         _SafeStr_9748 = param1.readInteger();
         _SafeStr_8879 = param1.readString();
         _SafeStr_9970 = new WiredVariableStorageParameter(param1);
      }
      
      public function get entityType() : int
      {
         return _SafeStr_8548;
      }
      
      public function get entityId() : int
      {
         return _SafeStr_9748;
      }
      
      public function get entityName() : String
      {
         return _SafeStr_8879;
      }
      
      public function get storage() : WiredVariableStorageParameter
      {
         return _SafeStr_9970;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_8548 = "_-J2Y"
 * @identifier _SafeStr_8879 = "_-L2r"
 * @identifier _SafeStr_9748 = "_-a2P"
 * @identifier _SafeStr_9970 = "_-y1C"
 */
