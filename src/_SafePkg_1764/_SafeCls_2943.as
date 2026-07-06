package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2943
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      public function _SafeCls_2943(param1:IMessageDataWrapper)
      {
         super();
         this._SafeStr_4872 = param1.readInteger();
         this._name = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2943 = "_-al"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4872 = "_-fR"
 */
