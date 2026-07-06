package _SafePkg_2899
{
   import _SafePkg_2389._SafeCls_2388;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4161 implements IMessageParser
   {
      
      private var _entry:_SafeCls_2388;
      
      public function _SafeCls_4161()
      {
         super();
      }
      
      public function get entry() : _SafeCls_2388
      {
         return _entry;
      }
      
      public function flush() : Boolean
      {
         _entry = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc5_:int = param1.readInteger();
         var _loc4_:int = param1.readInteger();
         var _loc2_:String = param1.readString();
         var _loc3_:String = param1.readString();
         _entry = new _SafeCls_2388(_loc5_,_loc4_,_loc2_,_loc3_);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2388 = "_-nb"
 * @identifier _SafeCls_4161 = "_-dF"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 */
