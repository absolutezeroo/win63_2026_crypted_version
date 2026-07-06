package _SafePkg_2576
{
   import _SafePkg_3851.SharedVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SharedVariableList extends _SafeCls_2575
   {
      
      private var _SafeStr_8732:Array;
      
      private var _SafeStr_6990:Array;
      
      public function SharedVariableList(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc3_:SharedVariable = null;
         _SafeStr_8732 = [];
         _SafeStr_6990 = [];
         super();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new SharedVariable(param1);
            _SafeStr_8732.push(_loc3_);
            _SafeStr_6990.push(_loc3_.wiredVariable);
            _loc4_++;
         }
      }
      
      override public function get variables() : Array
      {
         return _SafeStr_6990;
      }
      
      public function get sharedVariables() : Array
      {
         return _SafeStr_8732;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2575 = "_-WJ"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_6990 = "_-y1n"
 * @identifier _SafeStr_8732 = "_-tu"
 */
