package _SafePkg_4205
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class ModifyCustomFilterResultMessageEventParser implements IMessageParser
   {
      
      private var _SafeStr_5699:int;
      
      private var _SafeStr_8955:String;
      
      public function ModifyCustomFilterResultMessageEventParser()
      {
         super();
         _SafeStr_5699 = -1;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         _SafeStr_8955 = param1.readString();
         return true;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function get word() : String
      {
         return _SafeStr_8955;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4205 = "_-02q"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8955 = "_-Ix"
 */
