package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3238 implements IMessageComposer
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_9684:Boolean;
      
      public function _SafeCls_3238(param1:int, param2:Boolean)
      {
         super();
         _SafeStr_7746 = param1;
         _SafeStr_9684 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7746,_SafeStr_9684];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3238 = "_-MD"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_9684 = "_-Z8"
 */
