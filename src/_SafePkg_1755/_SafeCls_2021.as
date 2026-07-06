package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_2033;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2021 implements IMessageParser
   {
      
      private var _SafeStr_10220:_SafeCls_2033;
      
      public function _SafeCls_2021()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10220 = new _SafeCls_2033(param1);
         return true;
      }
      
      public function get req() : _SafeCls_2033
      {
         return this._SafeStr_10220;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2021 = "_-b1i"
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_10220 = "_-V1H"
 */
