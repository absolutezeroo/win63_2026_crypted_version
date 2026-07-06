package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_1789._SafeCls_3896;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   
   public class BuyGuildWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _button:_SafeCls_2013;
      
      public function BuyGuildWidget(param1:_SafeCls_1828)
      {
         super(param1);
         if(_button)
         {
            _button.removeEventListener("WME_CLICK",onButtonClicked);
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _button = window.findChildByName("start_guild_purchase") as _SafeCls_2013;
         _button.addEventListener("WME_CLICK",onButtonClicked);
         return true;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(HabboTracking.getInstance() != null)
         {
            HabboTracking.getInstance().trackGoogle("groupPurchase","catalogBuyClicked");
         }
         page.viewer.catalog.connection.send(new _SafeCls_3896());
         page.viewer.catalog.toggleCatalog("NORMAL");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3896 = "_-qJ"
 * @identifier _SafePkg_1789 = "_-R1j"
 */
