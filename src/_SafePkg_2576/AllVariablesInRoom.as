package _SafePkg_2576
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class AllVariablesInRoom extends _SafeCls_2575
   {
      
      private var _SafeStr_7856:int;
      
      private var _SafeStr_6990:Array = null;
      
      public function AllVariablesInRoom(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7856 = param1.readInteger();
      }
      
      override public function get variables() : Array
      {
         return _SafeStr_6990;
      }
      
      public function get needsSynchronize() : Boolean
      {
         return _SafeStr_6990 == null;
      }
      
      public function get hash() : int
      {
         return _SafeStr_7856;
      }
      
      public function synchronize(param1:Vector.<WiredVariable>) : void
      {
         _SafeStr_6990 = [];
         for each(var _loc2_ in param1)
         {
            _SafeStr_6990.push(_loc2_);
         }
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
 * @identifier _SafeStr_7856 = "_-Pd"
 */
