package _SafePkg_1735
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4162
   {
      
      private var _SafeStr_7616:int;
      
      private var _name:String;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_7636:String;
      
      public function _SafeCls_4162(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7616 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_5551 = param1.readString();
         _SafeStr_7636 = param1.readString();
      }
      
      public function dispose() : void
      {
         _SafeStr_7616 = 0;
         _name = "";
         _SafeStr_6012 = 0;
         _SafeStr_5551 = "";
         _SafeStr_7636 = "";
      }
      
      public function get webId() : int
      {
         return _SafeStr_7616;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get owner() : String
      {
         return _SafeStr_7636;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4162 = "_-12I"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7616 = "_-Y1L"
 * @identifier _SafeStr_7636 = "_-B2r"
 */
