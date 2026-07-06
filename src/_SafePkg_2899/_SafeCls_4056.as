package _SafePkg_2899
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4056 implements IMessageParser
   {
      
      private var _SafeStr_8044:int;
      
      private var _SafeStr_8127:int;
      
      private var _SafeStr_7542:int;
      
      private var _SafeStr_7766:int;
      
      private var _SafeStr_7540:int;
      
      public function _SafeCls_4056()
      {
         super();
      }
      
      public function get currentSongId() : int
      {
         return _SafeStr_8044;
      }
      
      public function get currentPosition() : int
      {
         return _SafeStr_8127;
      }
      
      public function get nextSongId() : int
      {
         return _SafeStr_7542;
      }
      
      public function get nextPosition() : int
      {
         return _SafeStr_7766;
      }
      
      public function get syncCount() : int
      {
         return _SafeStr_7540;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8044 = -1;
         _SafeStr_8127 = -1;
         _SafeStr_7542 = -1;
         _SafeStr_7766 = -1;
         _SafeStr_7540 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8044 = param1.readInteger();
         _SafeStr_8127 = param1.readInteger();
         _SafeStr_7542 = param1.readInteger();
         _SafeStr_7766 = param1.readInteger();
         _SafeStr_7540 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4056 = "_-d1W"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_7540 = "_-U1z"
 * @identifier _SafeStr_7542 = "_-M1H"
 * @identifier _SafeStr_7766 = "_-423"
 * @identifier _SafeStr_8044 = "_-P2Z"
 * @identifier _SafeStr_8127 = "_-29"
 */
