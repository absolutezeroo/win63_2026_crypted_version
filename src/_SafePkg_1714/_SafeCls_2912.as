package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_3551;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2912 implements IMessageParser
   {
      
      private var _SafeStr_4667:_SafeCls_3551;
      
      private var _SafeStr_7503:Boolean;
      
      private var _SafeStr_4780:String;
      
      public function _SafeCls_2912()
      {
         super();
      }
      
      public function get root() : _SafeCls_3551
      {
         return _SafeStr_4667;
      }
      
      public function get newAdditionsAvailable() : Boolean
      {
         return _SafeStr_7503;
      }
      
      public function get catalogType() : String
      {
         return _SafeStr_4780;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4667 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4667 = new _SafeCls_3551(param1);
         _SafeStr_7503 = param1.readBoolean();
         _SafeStr_4780 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2912 = "_-P23"
 * @identifier _SafeCls_3551 = "_-7g"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4780 = "_-eT"
 * @identifier _SafeStr_7503 = "_-B2s"
 */
