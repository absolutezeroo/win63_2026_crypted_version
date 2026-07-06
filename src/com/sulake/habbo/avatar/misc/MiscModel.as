package com.sulake.habbo.avatar.misc
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   
   public class MiscModel extends CategoryBaseModel implements _SafeCls_2660
   {
      
      public function MiscModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         initCategory("pt");
         initCategory("mc");
         ensureEmptyCategory("pt");
         ensureEmptyCategory("mc");
         _SafeStr_4755 = true;
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new MiscView(this);
            if(_SafeStr_4550)
            {
               _SafeStr_4550.init();
            }
         }
      }
      
      private function ensureEmptyCategory(param1:String) : void
      {
         if(!_categories || _categories[param1] != null)
         {
            return;
         }
         _categories[param1] = new CategoryData([],[]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4755 = "_-827"
 */
