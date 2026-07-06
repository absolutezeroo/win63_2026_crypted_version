package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.targetedoffers.data.HabboMallOffer;
   
   public class MallOfferDialogView
   {
      
      private var _SafeStr_4593:OfferController;
      
      private var _window:_SafeCls_1828;
      
      private var _offer:HabboMallOffer;
      
      public function MallOfferDialogView(param1:OfferController, param2:HabboMallOffer)
      {
         var _loc3_:String = null;
         super();
         _SafeStr_4593 = param1;
         _offer = param2;
         _window = _SafeCls_1828(_SafeStr_4593.catalog.windowManager.buildFromXML(XML(_SafeStr_4593.catalog.assets.getAssetByName("targeted_offer_habbomall_xml").content)));
         _SafeCls_2110(_window).title.text = getLocalization(_offer.title);
         ITextWindow(_window.findChildByName("txt_title")).text = getLocalization(_offer.title);
         if(param2.imageUrl && param2.imageUrl.length > 0)
         {
            _loc3_ = (_SafeStr_4593.catalog as _SafeCls_49).getProperty("image.library.url");
            IStaticBitmapWrapperWindow(_window.findChildByName("bmp_illustration")).assetUri = _loc3_ + param2.imageUrl;
         }
         _window.procedure = onInput;
         _window.center();
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!_SafeStr_4593 || !_offer)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "header_button_close":
                  _SafeStr_4593.onHabboMallOfferClosed(_offer);
                  break;
               case "btn_buy":
                  _SafeStr_4593.onHabboMallOfferOpened(_offer);
            }
         }
      }
      
      private function getLocalization(param1:String, param2:String = null) : String
      {
         return _SafeStr_4593.catalog.localization.getLocalization(param1,param2 || param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4593 = "_-Z2z"
 */
