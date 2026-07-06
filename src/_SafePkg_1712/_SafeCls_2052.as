package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2052 implements IMessageComposer
   {
      
      private var _SafeStr_5626:Array;
      
      public function _SafeCls_2052(param1:String)
      {
         super();
         _SafeStr_5626 = [];
         _SafeStr_5626.push(param1);
         _SafeStr_5626.push(getTimer());
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2052 = "_-jz"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_5626 = "_-oI"
 */
