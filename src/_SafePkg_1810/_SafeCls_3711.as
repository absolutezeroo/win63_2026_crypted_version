package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3711 implements IMessageParser
   {
      
      private var _SafeStr_8064:String;
      
      private var _SafeStr_5613:int;
      
      private var _name:String;
      
      private var _description:String;
      
      public function _SafeCls_3711()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8064 = null;
         _SafeStr_5613 = 0;
         _name = null;
         _description = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8064 = param1.readString();
         _SafeStr_5613 = param1.readInteger();
         _name = param1.readString();
         _description = param1.readString();
         return true;
      }
      
      public function get contentType() : String
      {
         return _SafeStr_8064;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _description;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3711 = "_-BM"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_8064 = "_-RD"
 */
