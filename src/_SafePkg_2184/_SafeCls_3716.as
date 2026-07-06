package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3716 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_6597:String;
      
      private var _SafeStr_4597:int;
      
      public function _SafeCls_3716()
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
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = 0;
         _SafeStr_6597 = "";
         _SafeStr_4597 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_6597 = param1.readString();
         _SafeStr_4597 = 0;
         var _loc2_:Number = parseFloat(_SafeStr_6597);
         if(!isNaN(_loc2_))
         {
            _SafeStr_4597 = int(_SafeStr_6597);
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3716 = "_-HQ"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6597 = "_-N1g"
 */
