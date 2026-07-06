package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_2431;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2169 implements IMessageParser
   {
      
      private var _offer:_SafeCls_2431;
      
      public function _SafeCls_2169()
      {
         super();
      }
      
      public function get offer() : _SafeCls_2431
      {
         return _offer;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _offer = new _SafeCls_2431(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2169 = "_-l1F"
 * @identifier _SafeCls_2431 = "_-71a"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 */
