package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2808;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2444 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_2808;
      
      public function _SafeCls_2444()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function get data() : _SafeCls_2808
      {
         var _loc1_:_SafeCls_2808 = _SafeStr_4556;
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
         _SafeStr_4556 = _SafeCls_4400.parseObjectData(param1);
         _SafeStr_4556.ownerName = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2444 = "_-C1v"
 * @identifier _SafeCls_2808 = "_-B1n"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
