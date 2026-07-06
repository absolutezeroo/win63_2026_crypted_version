package _SafePkg_3851
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class ObjectIdAndValuePair
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4717:int;
      
      public function ObjectIdAndValuePair(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4841 = param1.readInteger();
         _SafeStr_4717 = param1.readInteger();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4841 = "_-jU"
 */
