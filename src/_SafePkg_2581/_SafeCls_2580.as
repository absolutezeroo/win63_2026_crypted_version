package _SafePkg_2581
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2580 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_2580(param1:String, param2:int = -1, param3:int = -1, param4:int = -1, param5:int = -1, param6:int = -1, param7:int = -1)
      {
         super();
         if(param2 == -1 && param3 == -1 && param4 == -1 && param5 == -1 && param6 == -1)
         {
            _SafeStr_4642 = [param1];
         }
         else if(param7 == -1)
         {
            _SafeStr_4642 = [param1,param2,param3,param4,param5,param6];
         }
         else
         {
            _SafeStr_4642 = [param1,param2,param3,param4,param5,param6,param7];
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2580 = "_-yc"
 * @identifier _SafePkg_2581 = "_-Rv"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
