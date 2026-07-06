package _SafePkg_2576
{
   import _SafePkg_3851.ObjectIdAndValuePair;
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class VariableInfoAndHolders
   {
      
      private var _SafeStr_5878:WiredVariable;
      
      private var _SafeStr_8788:Vector.<ObjectIdAndValuePair>;
      
      public function VariableInfoAndHolders(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_5878 = new WiredVariable(param1);
         _SafeStr_8788 = new Vector.<ObjectIdAndValuePair>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8788.push(new ObjectIdAndValuePair(param1));
            _loc3_++;
         }
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_5878;
      }
      
      public function get holders() : Vector.<ObjectIdAndValuePair>
      {
         return _SafeStr_8788;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_5878 = "_-Zu"
 * @identifier _SafeStr_8788 = "_-s19"
 */
