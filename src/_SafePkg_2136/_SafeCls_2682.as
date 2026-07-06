package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2682 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2682(param1:int, param2:int, param3:String)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param3);
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2682 = "_-T2F"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
