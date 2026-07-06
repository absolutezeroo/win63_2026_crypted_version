package _SafePkg_2008
{
   [SecureSWF(rename="true")]
   public class _SafeCls_4419
   {
      
      private var _SafeStr_8580:int;
      
      private var _SafeStr_8517:int;
      
      public function _SafeCls_4419()
      {
         super();
      }
      
      public function getCopy() : _SafeCls_4419
      {
         var _loc1_:_SafeCls_4419 = new _SafeCls_4419();
         _loc1_._SafeStr_8580 = this._SafeStr_8580;
         _loc1_._SafeStr_8517 = this._SafeStr_8517;
         return _loc1_;
      }
      
      public function set pos(param1:int) : void
      {
         this._SafeStr_8580 = param1;
      }
      
      public function set imgId(param1:int) : void
      {
         this._SafeStr_8517 = param1;
      }
      
      public function get pos() : int
      {
         return _SafeStr_8580;
      }
      
      public function get imgId() : int
      {
         return _SafeStr_8517;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4419 = "_-s9"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_8517 = "_-V6"
 * @identifier _SafeStr_8580 = "_-h1l"
 */
