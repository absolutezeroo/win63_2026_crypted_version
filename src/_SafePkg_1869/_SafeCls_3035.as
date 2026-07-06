package _SafePkg_1869
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3035 implements IMessageParser
   {
      
      private var _SafeStr_6204:int = -1;
      
      private var _name:String;
      
      private var _SafeStr_7100:Array;
      
      public function _SafeCls_3035()
      {
         super();
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get nameSuggestions() : Array
      {
         return _SafeStr_7100;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6204 = -1;
         _name = "";
         _SafeStr_7100 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6204 = param1.readInteger();
         _name = param1.readString();
         var _loc2_:int = param1.readInteger();
         _SafeStr_7100 = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7100.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3035 = "_-H1K"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_7100 = "_-h1b"
 */
