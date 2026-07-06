package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_4309;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2647 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2647(param1:Function)
      {
         super(param1,_SafeCls_4309);
      }
      
      public function get offer() : _SafeCls_1923
      {
         return _SafeCls_4309(parser).offerData;
      }
      
      public function get pageId() : int
      {
         return _SafeCls_4309(parser).pageId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_2647 = "_-r1A"
 * @identifier _SafeCls_4309 = "_-917"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 */
