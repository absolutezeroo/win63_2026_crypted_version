package _SafePkg_4205
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class GetCustomFilterResultMessageEventParser implements IMessageParser
   {
      
      private var _SafeStr_7148:Array = null;
      
      public function GetCustomFilterResultMessageEventParser()
      {
         super();
         _SafeStr_7148 = [];
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7148 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7148.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get words() : Array
      {
         return _SafeStr_7148.slice();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4205 = "_-02q"
 * @identifier _SafeStr_7148 = "_-22Q"
 */
