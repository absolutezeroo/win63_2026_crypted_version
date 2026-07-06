package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_2311;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3028 implements IMessageParser
   {
      
      private var _productCode:String;
      
      private var _SafeStr_4946:Array;
      
      public function _SafeCls_3028()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4946 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_4946 = [];
         _productCode = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_4946.push(new _SafeCls_2311(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get products() : Array
      {
         return _SafeStr_4946;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafeCls_3028 = "_-z1d"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4946 = "_-f1H"
 */
