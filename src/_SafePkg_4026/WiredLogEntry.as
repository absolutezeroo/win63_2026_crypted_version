package _SafePkg_4026
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredLogEntry
   {
      
      private var _SafeStr_4872:Number;
      
      private var _SafeStr_9827:int;
      
      private var _SafeStr_9440:int;
      
      private var _SafeStr_9899:String;
      
      private var _SafeStr_7929:Number;
      
      private var _SafeStr_9915:String;
      
      public function WiredLogEntry(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readLong();
         _SafeStr_9827 = param1.readByte();
         _SafeStr_9440 = param1.readByte();
         _SafeStr_9899 = param1.readString();
         _SafeStr_7929 = param1.readLong();
         _SafeStr_9915 = param1.readString();
      }
      
      public function get id() : Number
      {
         return _SafeStr_4872;
      }
      
      public function get logLevel() : int
      {
         return _SafeStr_9827;
      }
      
      public function get logSource() : int
      {
         return _SafeStr_9440;
      }
      
      public function get logMessage() : String
      {
         return _SafeStr_9899;
      }
      
      public function get timestamp() : Number
      {
         return _SafeStr_7929;
      }
      
      public function get timestampStr() : String
      {
         return _SafeStr_9915;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4026 = "_-Am"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7929 = "_-U2S"
 * @identifier _SafeStr_9440 = "_-J15"
 * @identifier _SafeStr_9827 = "_-b1S"
 * @identifier _SafeStr_9899 = "_-b1l"
 * @identifier _SafeStr_9915 = "_-N28"
 */
