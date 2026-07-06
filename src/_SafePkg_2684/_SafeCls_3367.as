package _SafePkg_2684
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3367 implements IMessageComposer
   {
      
      public static const _SafeStr_11275:int = 0;
      
      public static const _SafeStr_11457:int = 1;
      
      public static const _SafeStr_11217:int = 2;
      
      public static const _SafeStr_10631:int = 3;
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3367(param1:String, param2:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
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
 * @identifier _SafeCls_3367 = "_-dO"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_10631 = "_-524"
 * @identifier _SafeStr_11217 = "_-Fh"
 * @identifier _SafeStr_11275 = "_-H2e"
 * @identifier _SafeStr_11457 = "_-P1I"
 */
