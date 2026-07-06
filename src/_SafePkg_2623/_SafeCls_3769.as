package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3769 implements IMessageParser
   {
      
      private var _SafeStr_7925:String;
      
      private var _SafeStr_7852:String;
      
      private var _SafeStr_6082:int;
      
      private var _SafeStr_6600:int;
      
      public function _SafeCls_3769()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7925 = null;
         _SafeStr_7852 = null;
         _SafeStr_6082 = 0;
         _SafeStr_6600 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7925 = param1.readString();
         _SafeStr_7852 = param1.readString();
         _SafeStr_6082 = param1.readInteger();
         _SafeStr_6600 = param1.readInteger();
         return true;
      }
      
      public function get trackId() : String
      {
         return _SafeStr_7925;
      }
      
      public function get taskId() : String
      {
         return _SafeStr_7852;
      }
      
      public function get progressCount() : int
      {
         return _SafeStr_6082;
      }
      
      public function get points() : int
      {
         return _SafeStr_6600;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3769 = "_-P1r"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_6082 = "_-Ip"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_7852 = "_-M2N"
 * @identifier _SafeStr_7925 = "_-ug"
 */
