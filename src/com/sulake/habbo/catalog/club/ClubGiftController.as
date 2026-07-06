package com.sulake.habbo.catalog.club
{
   import _SafePkg_1749._SafeCls_2457;
   import _SafePkg_1749._SafeCls_2713;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.catalog.viewer.widgets.ClubGiftWidget;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class ClubGiftController
   {
      
      private var _SafeStr_4549:ClubGiftWidget;
      
      private var _SafeStr_9366:int;
      
      private var _SafeStr_7456:int;
      
      private var _offers:Array;
      
      private var _SafeStr_6457:_SafeCls_481;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_4602:ClubGiftConfirmationDialog;
      
      public function ClubGiftController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         _catalog = null;
         if(_SafeStr_4602)
         {
            _SafeStr_4602.dispose();
            _SafeStr_4602 = null;
         }
      }
      
      public function set widget(param1:ClubGiftWidget) : void
      {
         _SafeStr_4549 = param1;
         _catalog.connection.send(new _SafeCls_2457());
      }
      
      public function get daysUntilNextGift() : int
      {
         return _SafeStr_9366;
      }
      
      public function get giftsAvailable() : int
      {
         return _SafeStr_7456;
      }
      
      public function setInfo(param1:int, param2:int, param3:Array, param4:_SafeCls_481) : void
      {
         _SafeStr_9366 = param1;
         _SafeStr_7456 = param2;
         _offers = param3;
         _SafeStr_6457 = param4;
         if(_SafeStr_4549)
         {
            _SafeStr_4549.update();
         }
      }
      
      public function selectGift(param1:_SafeCls_1800) : void
      {
         closeConfirmation();
         _SafeStr_4602 = new ClubGiftConfirmationDialog(this,param1);
      }
      
      public function confirmSelection(param1:String) : void
      {
         if(!param1 || !_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_2713(param1));
         _SafeStr_7456 = _SafeStr_7456 - 1;
         _SafeStr_4549.update();
         closeConfirmation();
      }
      
      public function closeConfirmation() : void
      {
         if(_SafeStr_4602)
         {
            _SafeStr_4602.dispose();
            _SafeStr_4602 = null;
         }
      }
      
      public function getOffers() : Array
      {
         return _offers;
      }
      
      public function getGiftData() : _SafeCls_481
      {
         return _SafeStr_6457;
      }
      
      public function get hasClub() : Boolean
      {
         if(!_catalog || !_catalog.getPurse())
         {
            return false;
         }
         return _catalog.getPurse().clubDays > 0;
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
      
      public function get roomEngine() : IRoomEngine
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.roomEngine;
      }
      
      public function getProductData(param1:String) : _SafeCls_1908
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.getProductData(param1);
      }
      
      public function get purse() : _SafeCls_2006
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.getPurse();
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2457 = "_-22A"
 * @identifier _SafeCls_2713 = "_-c1c"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4602 = "_-R1R"
 * @identifier _SafeStr_6457 = "_-B1G"
 * @identifier _SafeStr_7456 = "_-J2I"
 * @identifier _SafeStr_9366 = "_-d1T"
 */
