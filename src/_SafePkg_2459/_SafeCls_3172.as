package _SafePkg_2459
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3172 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_3172(param1:int, param2:int, param3:Array)
      {
         var _loc4_:int = 0;
         super();
         _SafeStr_4556 = [param1,param2];
         _SafeStr_4556.push(param3.length);
         _loc4_ = 0;
         while(_loc4_ < param3.length)
         {
            _SafeStr_4556.push(String(param3[_loc4_]));
            _loc4_++;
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
 * @identifier _SafeCls_3172 = "_-K2E"
 * @identifier _SafePkg_2459 = "_-Lc"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
