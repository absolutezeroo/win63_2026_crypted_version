package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2917 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _text:String = "";
      
      private var _SafeStr_7099:Array;
      
      private var _SafeStr_7582:int = 0;
      
      private var _SafeStr_10067:int = -1;
      
      private var _SafeStr_8201:int = 0;
      
      public function _SafeCls_2917()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get links() : Array
      {
         return _SafeStr_7099;
      }
      
      public function get gesture() : int
      {
         return _SafeStr_7582;
      }
      
      public function get trackingId() : int
      {
         return _SafeStr_10067;
      }
      
      public function get styleId() : int
      {
         return _SafeStr_8201;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = 0;
         _text = "";
         _SafeStr_7582 = 0;
         _SafeStr_7099 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_5971 = param1.readInteger();
         _text = param1.readString();
         _SafeStr_7582 = param1.readInteger();
         _SafeStr_8201 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         if(_loc2_ > 0)
         {
            _SafeStr_7099 = [];
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _SafeStr_7099.push([param1.readString(),param1.readString(),param1.readBoolean()]);
               _loc3_++;
            }
         }
         _SafeStr_10067 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2917 = "_-k10"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7099 = "_-a1v"
 * @identifier _SafeStr_7582 = "_-gl"
 * @identifier _SafeStr_8201 = "_-jf"
 * @identifier _SafeStr_10067 = "_-Q1A"
 */
