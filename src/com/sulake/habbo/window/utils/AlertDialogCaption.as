package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.utils._SafeCls_2674;
   
   public class AlertDialogCaption implements _SafeCls_2674
   {
      
      private var _text:String;
      
      private var _SafeStr_7747:String;
      
      private var _SafeStr_5208:Boolean;
      
      public function AlertDialogCaption(param1:String, param2:String, param3:Boolean)
      {
         super();
         _text = param1;
         _SafeStr_7747 = param2;
         _SafeStr_5208 = param3;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function get toolTip() : String
      {
         return _SafeStr_7747;
      }
      
      public function set toolTip(param1:String) : void
      {
         _SafeStr_7747 = param1;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _SafeStr_5208 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2674 = "_-ar"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_7747 = "_-yO"
 */
