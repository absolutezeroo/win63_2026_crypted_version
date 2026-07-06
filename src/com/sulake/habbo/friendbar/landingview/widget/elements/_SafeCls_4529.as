package com.sulake.habbo.friendbar.landingview.widget.elements
{
   public class _SafeCls_4529 extends _SafeCls_4524
   {
      
      public function _SafeCls_4529()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.questEngine.reenableRoomCompetitionWindow();
         landingView.navigator.goToHomeRoom();
         landingView.tracking.trackGoogle("landingView","click_gotohomeroom");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4529 = "_-Cp"
 */
