package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3506 implements IMessageParser
   {
      
      private var _SafeStr_9992:Boolean;
      
      private var _newFurniDataHash:String;
      
      public function _SafeCls_3506()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9992 = param1.readBoolean();
         if(param1.bytesAvailable)
         {
            _newFurniDataHash = param1.readString();
         }
         return true;
      }
      
      public function get instantlyRefreshCatalogue() : Boolean
      {
         return _SafeStr_9992;
      }
      
      public function get newFurniDataHash() : String
      {
         return _newFurniDataHash;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3506 = "_-e19"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_9992 = "_-o1R"
 */
