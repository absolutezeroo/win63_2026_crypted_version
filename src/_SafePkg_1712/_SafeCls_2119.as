package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2119 implements IMessageComposer
   {
      
      private var _SafeStr_9591:int;
      
      private var _SafeStr_9682:String;
      
      private var _SafeStr_10059:String;
      
      public function _SafeCls_2119(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_9591 = param1;
         _SafeStr_9682 = param2;
         _SafeStr_10059 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9591,_SafeStr_9682,_SafeStr_10059];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2119 = "_-w1k"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_9591 = "_-mz"
 * @identifier _SafeStr_9682 = "_-TC"
 * @identifier _SafeStr_10059 = "_-A2V"
 */
