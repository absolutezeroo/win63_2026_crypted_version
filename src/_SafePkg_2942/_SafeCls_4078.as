package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4078 implements IMessageParser
   {
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_10040:String;
      
      private var _SafeStr_10151:int;
      
      private var _SafeStr_9665:int;
      
      private var _SafeStr_4597:int;
      
      public function _SafeCls_4078()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6628 = param1.readInteger();
         _SafeStr_10040 = param1.readString();
         _SafeStr_10151 = param1.readInteger();
         _SafeStr_9665 = param1.readInteger();
         _SafeStr_4597 = param1.readInteger();
         return true;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get videoId() : String
      {
         return _SafeStr_10040;
      }
      
      public function get startAtSeconds() : int
      {
         return _SafeStr_10151;
      }
      
      public function get endAtSeconds() : int
      {
         return _SafeStr_9665;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4078 = "_-42w"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_9665 = "_-62O"
 * @identifier _SafeStr_10040 = "_-E16"
 * @identifier _SafeStr_10151 = "_-32r"
 */
