package _SafePkg_1710
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3393 implements _SafeCls_3246
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _selected:Boolean;
      
      public function _SafeCls_3393(param1:IMessageDataWrapper)
      {
         super();
         this._SafeStr_5971 = param1.readInteger();
         this._userName = param1.readString();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3246 = "_-S1U"
 * @identifier _SafeCls_3393 = "_-u1q"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafeStr_5971 = "_-E11"
 */
