package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_3494;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3770 implements IMessageParser
   {
      
      private var _offer:_SafeCls_3494;
      
      public function _SafeCls_3770()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _offer = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _offer = new _SafeCls_3494(param1);
         return true;
      }
      
      public function offer() : _SafeCls_3494
      {
         return _offer;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3494 = "_-Y1s"
 * @identifier _SafeCls_3770 = "_-uz"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 */
