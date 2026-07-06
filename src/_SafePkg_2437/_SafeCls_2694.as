package _SafePkg_2437
{
   [SecureSWF(rename="true")]
   public class _SafeCls_2694
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4778:int = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_6311:uint = 0;
      
      private var _SafeStr_4662:Boolean = false;
      
      public function _SafeCls_2694(param1:int)
      {
         super();
         _SafeStr_4872 = param1;
      }
      
      public function setReadOnly() : void
      {
         _SafeStr_4662 = true;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function set type(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4778 = param1;
         }
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         if(!_SafeStr_4662)
         {
            _color = param1;
         }
      }
      
      public function get light() : int
      {
         return _SafeStr_6311;
      }
      
      public function set light(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_6311 = param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2694 = "_-D1h"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafeStr_4662 = "_-C2Y"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6311 = "_-N1q"
 */
