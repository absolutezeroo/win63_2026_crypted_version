package _SafePkg_2176
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2802 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_2802(param1:int, param2:String, param3:String, param4:String, param5:String, param6:Boolean, param7:int, param8:int, param9:int, param10:int, param11:int)
      {
         super();
         _SafeStr_4642 = [param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11];
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2802 = "_-zP"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
