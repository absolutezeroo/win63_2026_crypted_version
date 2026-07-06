package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2496 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_2496(param1:String, param2:String, param3:int, param4:int, param5:int, param6:Array)
      {
         var _loc7_:int = 0;
         _SafeStr_4556 = [];
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
         _SafeStr_4556.push(param4);
         _SafeStr_4556.push(param5);
         _SafeStr_4556.push(param6.length);
         _loc7_ = 0;
         while(_loc7_ < param6.length)
         {
            _SafeStr_4556.push(int(param6[_loc7_]));
            _loc7_++;
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2496 = "_-62"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
