package _SafePkg_2231
{
   import _SafePkg_1992._SafeCls_4105;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2799 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_4105;
      
      public function _SafeCls_2799()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_4105(param1);
         return true;
      }
      
      public function get data() : _SafeCls_4105
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2799 = "_-y4"
 * @identifier _SafeCls_4105 = "_-N11"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
