package _SafePkg_2942
{
   import _SafePkg_2184.AreaHideMessageData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3760 implements IMessageParser
   {
      
      private var _SafeStr_7991:AreaHideMessageData;
      
      public function _SafeCls_3760()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7991 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7991 = new AreaHideMessageData(param1);
         return true;
      }
      
      public function get areaHideMessageData() : AreaHideMessageData
      {
         return _SafeStr_7991;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3760 = "_-T2P"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_7991 = "_-tx"
 */
