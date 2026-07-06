package _SafePkg_1814
{
   import _SafePkg_1845._SafeCls_2049;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2204 implements IMessageParser
   {
      
      private var _savedSearches:Vector.<_SafeCls_2049>;
      
      public function _SafeCls_2204()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _savedSearches = new Vector.<_SafeCls_2049>(0);
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _savedSearches.push(new _SafeCls_2049(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get savedSearches() : Vector.<_SafeCls_2049>
      {
         return _savedSearches;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2049 = "_-YH"
 * @identifier _SafeCls_2204 = "_-EX"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 */
