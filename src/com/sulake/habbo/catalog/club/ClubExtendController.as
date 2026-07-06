package com.sulake.habbo.catalog.club
{
   import _SafePkg_1714._SafeCls_3770;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1716._SafeCls_1998;
   import _SafePkg_1716._SafeCls_3494;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class ClubExtendController
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_4602:ClubExtendConfirmationDialog;
      
      private var _offer:_SafeCls_3494;
      
      private var _disposed:Boolean = false;
      
      public function ClubExtendController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeConfirmation();
         _offer = null;
         _catalog = null;
         _disposed = true;
      }
      
      public function onOffer(param1:_SafeCls_1998) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_3770 = param1.getParser();
         _offer = _loc2_.offer();
         showConfirmation();
         if(_catalog.connection)
         {
            if(_offer.vip)
            {
               _catalog.connection.send(new _SafeCls_2175("Catalog","dialog_show","vip.membership.extension.purchase"));
            }
            else
            {
               _catalog.connection.send(new _SafeCls_2175("Catalog","dialog_show","basic.membership.extension.purchase"));
            }
         }
      }
      
      public function closeConfirmation() : void
      {
         if(_SafeStr_4602)
         {
            _SafeStr_4602.dispose();
            _SafeStr_4602 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         closeConfirmation();
         _SafeStr_4602 = new ClubExtendConfirmationDialog(this,_offer);
         _SafeStr_4602.showConfirmation();
      }
      
      public function confirmSelection() : void
      {
         if(!_catalog || !_catalog.connection || !_offer)
         {
            return;
         }
         if(_catalog.getPurse().credits < _offer.priceCredits)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         if(_offer.vip)
         {
            _catalog.purchaseVipMembershipExtension(_offer.offerId);
         }
         else
         {
            _catalog.purchaseBasicMembershipExtension(_offer.offerId);
         }
         closeConfirmation();
      }
      
      public function get windowManager() : _SafeCls_63
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.windowManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.localization;
      }
      
      public function get assets() : _SafeCls_76
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.assets;
      }
      
      public function get config() : _SafeCls_49
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1998 = "_-12S"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_3494 = "_-Y1s"
 * @identifier _SafeCls_3770 = "_-uz"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4602 = "_-R1R"
 */
