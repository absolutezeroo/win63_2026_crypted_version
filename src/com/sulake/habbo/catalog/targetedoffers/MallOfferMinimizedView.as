package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.targetedoffers.data.HabboMallOffer;
   
   public class MallOfferMinimizedView extends OfferView
   {
      
      private static const IMAGE_DEFAULT_URL:String = "targetedoffers/offer_default_icon.png";
      
      private var _SafeStr_9244:HabboMallOffer;
      
      public function MallOfferMinimizedView(param1:OfferController, param2:HabboMallOffer)
      {
         super(param1,null);
         _SafeStr_9244 = param2;
         _window = _SafeCls_1828(_SafeStr_4593.catalog.windowManager.buildFromXML(XML(_SafeStr_4593.catalog.assets.getAssetByName("targeted_offer_minimized_xml").content)));
         var _loc4_:ITextWindow = ITextWindow(_window.findChildByName("txt_title"));
         if(_loc4_)
         {
            _loc4_.text = getLocalization(param2.title);
         }
         var _loc3_:String = (_SafeStr_4593.catalog as _SafeCls_49).getProperty("image.library.url");
         IStaticBitmapWrapperWindow(_window.findChildByName("bmp_icon")).assetUri = _loc3_ + "targetedoffers/offer_default_icon.png";
         _window.procedure = onInput;
         _SafeStr_4593.attachExtension(_window);
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!_SafeStr_4593)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            _SafeStr_4593.maximizeMallOffer(_SafeStr_9244);
            param2.name;
         }
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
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
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_9244 = "_-x1G"
 */
