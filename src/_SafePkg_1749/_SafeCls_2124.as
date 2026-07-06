package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2124 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2124(param1:int, param2:int, param3:int, param4:String, param5:Boolean, param6:String, param7:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
         _SafeStr_4556.push(param4);
         _SafeStr_4556.push(param5);
         _SafeStr_4556.push(param6);
         _SafeStr_4556.push(param7);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2124 = "_-nJ"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
