package _SafePkg_2576
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class VariableList extends _SafeCls_2575
   {
      
      private var _SafeStr_6990:Array = [];
      
      public function VariableList(param1:Array)
      {
         super();
         _SafeStr_6990 = param1;
      }
      
      public static function createFromMessage(param1:IMessageDataWrapper) : VariableList
      {
         var _loc5_:int = 0;
         var _loc4_:WiredVariable = null;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new WiredVariable(param1);
            _loc2_.push(_loc4_);
            _loc5_++;
         }
         return new VariableList(_loc2_);
      }
      
      override public function get variables() : Array
      {
         return _SafeStr_6990;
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
 */
