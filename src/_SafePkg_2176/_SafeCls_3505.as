package _SafePkg_2176
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3505 implements IMessageComposer
   {
      
      private var _SafeStr_9030:int;
      
      private var _SafeStr_9293:int;
      
      private var _SafeStr_9611:int;
      
      public function _SafeCls_3505(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_9030 = param1;
         _SafeStr_9293 = param2;
         _SafeStr_9611 = param3;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9030,_SafeStr_9293,_SafeStr_9611];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3505 = "_-ji"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_9030 = "_-l1E"
 * @identifier _SafeStr_9293 = "_-96"
 * @identifier _SafeStr_9611 = "_-Z2o"
 */
