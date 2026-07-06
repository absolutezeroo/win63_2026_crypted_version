package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2577
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_5337:_SafeCls_3943;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_8950:int = -1;
      
      public function _SafeCls_2577(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_5337 = new _SafeCls_3943(param1);
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_8950 = param1.readInteger();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_5337.typeId;
      }
      
      public function get paletteId() : int
      {
         return _SafeStr_5337.paletteId;
      }
      
      public function get color() : String
      {
         return _SafeStr_5337.color;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_5337.breedId;
      }
      
      public function get customPartCount() : int
      {
         return _SafeStr_5337.customPartCount;
      }
      
      public function get figureString() : String
      {
         return _SafeStr_5337.figureString;
      }
      
      public function get figureData() : _SafeCls_3943
      {
         return _SafeStr_5337;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5337 = "_-q1r"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_8950 = "_-B0"
 */
