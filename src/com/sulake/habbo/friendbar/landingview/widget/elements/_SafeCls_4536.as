package com.sulake.habbo.friendbar.landingview.widget.elements
{
   public class _SafeCls_4536 extends _SafeCls_4524
   {
      
      public function _SafeCls_4536()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.catalog.openClubCenter();
         landingView.tracking.trackGoogle("landingView","click_buyVip");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4536 = "_-dg"
 */
