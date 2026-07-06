package com.sulake.habbo.avatar.torso
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   
   public class TorsoModel extends CategoryBaseModel implements _SafeCls_2660
   {
      
      public function TorsoModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         initCategory("cc");
         initCategory("ch");
         initCategory("ca");
         initCategory("cp");
         _SafeStr_4755 = true;
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new TorsoView(this);
            if(_SafeStr_4550)
            {
               _SafeStr_4550.init();
            }
         }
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
