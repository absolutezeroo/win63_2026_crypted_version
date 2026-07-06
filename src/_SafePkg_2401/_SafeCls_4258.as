package _SafePkg_2401
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4258
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4556:String;
      
      public function _SafeCls_4258(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_4556 = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get data() : String
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4258 = "_-22x"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4872 = "_-fR"
 */
