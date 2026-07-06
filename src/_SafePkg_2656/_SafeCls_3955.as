package _SafePkg_2656
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3955 implements IMessageParser
   {
      
      private var _SafeStr_7659:String;
      
      private var _SafeStr_8133:int;
      
      private var _SafeStr_7848:int;
      
      private var _SafeStr_8032:Boolean;
      
      public function _SafeCls_3955()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7659 = null;
         _SafeStr_8133 = 0;
         _SafeStr_7848 = 0;
         _SafeStr_8032 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7659 = param1.readString();
         _SafeStr_8133 = param1.readInteger();
         _SafeStr_7848 = param1.readInteger();
         _SafeStr_8032 = param1.readBoolean();
         return true;
      }
      
      public function get huntId() : String
      {
         return _SafeStr_7659;
      }
      
      public function get stepsCompleted() : int
      {
         return _SafeStr_8133;
      }
      
      public function get totalSteps() : int
      {
         return _SafeStr_7848;
      }
      
      public function get isCompleted() : Boolean
      {
         return _SafeStr_8032;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3955 = "_-dW"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafeStr_7659 = "_-Ek"
 * @identifier _SafeStr_7848 = "_-Te"
 * @identifier _SafeStr_8032 = "_-m1v"
 * @identifier _SafeStr_8133 = "_-J2N"
 */
