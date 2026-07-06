package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2565 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_6597:String;
      
      public function _SafeCls_2565()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get itemData() : String
      {
         return _SafeStr_6597;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = 0;
         _SafeStr_6597 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:String = param1.readString();
         _SafeStr_4872 = int(_loc2_);
         _SafeStr_6597 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2565 = "_-Zl"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6597 = "_-N1g"
 */
