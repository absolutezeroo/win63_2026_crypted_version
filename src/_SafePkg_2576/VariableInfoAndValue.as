package _SafePkg_2576
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class VariableInfoAndValue
   {
      
      private var _SafeStr_5878:WiredVariable;
      
      private var _SafeStr_4717:int;
      
      public function VariableInfoAndValue(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5878 = new WiredVariable(param1);
         _SafeStr_4717 = param1.readInteger();
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_5878;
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
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5878 = "_-Zu"
 */
