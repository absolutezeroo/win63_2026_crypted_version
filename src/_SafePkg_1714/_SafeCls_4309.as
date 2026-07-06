package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_1923;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4309 implements IMessageParser
   {
      
      private var _SafeStr_7494:int;
      
      private var _SafeStr_7963:_SafeCls_1923;
      
      public function _SafeCls_4309()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7494 = -1;
         _SafeStr_7963 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7494 = param1.readInteger();
         _SafeStr_7963 = new _SafeCls_1923(param1);
         return true;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get offerData() : _SafeCls_1923
      {
         return _SafeStr_7963;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_4309 = "_-917"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_7963 = "_-gH"
 */
