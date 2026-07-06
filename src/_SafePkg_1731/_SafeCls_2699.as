package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2699
   {
      
      private var _SafeStr_4872:int;
      
      private var _color:uint;
      
      public function _SafeCls_2699(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _color = parseInt(param1.readString(),16);
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get red() : int
      {
         return _color >> 16 & 0xFF;
      }
      
      public function get green() : int
      {
         return _color >> 8 & 0xFF;
      }
      
      public function get blue() : int
      {
         return _color >> 0 & 0xFF;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2699 = "_-Q2D"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4872 = "_-fR"
 */
