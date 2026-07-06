package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2759;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3549 implements IMessageParser
   {
      
      private var _SafeStr_4718:_SafeCls_2759 = null;
      
      public function _SafeCls_3549()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4718 = null;
         return true;
      }
      
      public function get data() : _SafeCls_2759
      {
         var _loc1_:_SafeCls_2759 = _SafeStr_4718;
         if(_loc1_ != null)
         {
            _loc1_.setReadOnly();
         }
         return _loc1_;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4718 = _SafeCls_4408.parseItemData(param1);
         _SafeStr_4718.ownerName = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2759 = "_-ho"
 * @identifier _SafeCls_3549 = "_-P1h"
 * @identifier _SafeCls_4408 = "_-h1z"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4718 = "_-1J"
 */
