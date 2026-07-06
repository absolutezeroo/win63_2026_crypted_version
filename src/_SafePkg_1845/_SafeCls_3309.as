package _SafePkg_1845
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3309
   {
      
      private var _searchCode:String;
      
      private var _SafeStr_9259:Vector.<_SafeCls_2049>;
      
      public function _SafeCls_3309(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_9259 = new Vector.<_SafeCls_2049>(0);
         super();
         _searchCode = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            quickLinks.push(new _SafeCls_2049(param1));
            _loc3_++;
         }
      }
      
      public function get searchCode() : String
      {
         return _searchCode;
      }
      
      public function get quickLinks() : Vector.<_SafeCls_2049>
      {
         return _SafeStr_9259;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2049 = "_-YH"
 * @identifier _SafeCls_3309 = "_-ci"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_9259 = "_-sC"
 */
