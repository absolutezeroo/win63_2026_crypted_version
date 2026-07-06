package com.sulake.habbo.catalog.club
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.session.product._SafeCls_1908;
   
   public class ClubGiftConfirmationDialog
   {
      
      private var _offer:_SafeCls_1800;
      
      private var _SafeStr_4593:ClubGiftController;
      
      private var _SafeStr_4550:_SafeCls_2110;
      
      public function ClubGiftConfirmationDialog(param1:ClubGiftController, param2:_SafeCls_1800)
      {
         super();
         _offer = param2;
         _SafeStr_4593 = param1;
         showConfirmation();
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         _offer = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         if(!_offer || !_SafeStr_4593)
         {
            return;
         }
         _SafeStr_4550 = createWindow("club_gift_confirmation") as _SafeCls_2110;
         if(!_SafeStr_4550)
         {
            return;
         }
         _SafeStr_4550.procedure = windowEventHandler;
         _SafeStr_4550.center();
         var _loc2_:ITextWindow = _SafeStr_4550.findChildByName("item_name") as ITextWindow;
         if(_loc2_)
         {
            _loc2_.text = getProductName();
         }
         var _loc1_:_SafeCls_1828 = _SafeStr_4550.findChildByName("image_border") as _SafeCls_1828;
         if(!_loc1_)
         {
            return;
         }
         if(!_offer.productContainer)
         {
            return;
         }
         _offer.productContainer.view = _loc1_;
         _offer.productContainer.initProductIcon(_SafeStr_4593.roomEngine);
      }
      
      private function getProductName() : String
      {
         var _loc1_:_SafeCls_1908 = null;
         if(_offer && _offer.product)
         {
            _loc1_ = _offer.product.productData;
            if(_loc1_)
            {
               return _loc1_.name;
            }
         }
         return "";
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!param1 || !param2 || !_SafeStr_4593 || !_offer)
         {
            return;
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "select_button":
               _SafeStr_4593.confirmSelection(_offer.localizationId);
               break;
            case "header_button_close":
            case "cancel_button":
               _SafeStr_4593.closeConfirmation();
         }
      }
      
      private function createWindow(param1:String) : _SafeCls_1728
      {
         if(!_SafeStr_4593 || !_SafeStr_4593.assets || !_SafeStr_4593.windowManager)
         {
            return null;
         }
         var _loc3_:XmlAsset = _SafeStr_4593.assets.getAssetByName(param1) as XmlAsset;
         if(!_loc3_ || !_loc3_.content)
         {
            return null;
         }
         var _loc2_:XML = _loc3_.content as XML;
         if(!_loc2_)
         {
            return null;
         }
         return _SafeStr_4593.windowManager.buildFromXML(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 */
