package com.sulake.habbo.friendbar.landingview.widget.elements
{
   public class _SafeCls_4525 extends _SafeCls_4524
   {
      
      public function _SafeCls_4525()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.catalog.openCreditsHabblet();
         landingView.tracking.trackGoogle("landingView","click_credithabblet");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4525 = "_-sp"
 */
