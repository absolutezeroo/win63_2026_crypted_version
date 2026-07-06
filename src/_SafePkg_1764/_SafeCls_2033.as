package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2033
   {
      
      private var _SafeStr_7451:int;
      
      private var _requesterName:String;
      
      private var _SafeStr_9582:int;
      
      private var _figureString:String;
      
      public function _SafeCls_2033(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7451 = param1.readInteger();
         _requesterName = param1.readString();
         _figureString = param1.readString();
         _SafeStr_9582 = _SafeStr_7451;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_7451;
      }
      
      public function get requesterName() : String
      {
         return _requesterName;
      }
      
      public function get requesterUserId() : int
      {
         return _SafeStr_9582;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_7451 = "_-uW"
 * @identifier _SafeStr_9582 = "_-B1D"
 */
