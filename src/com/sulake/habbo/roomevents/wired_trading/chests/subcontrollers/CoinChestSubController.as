package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers
{
   import _SafePkg_2417._SafeCls_3395;
   import _SafePkg_2478._SafeCls_3882;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_4438;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_4300;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_2149;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class CoinChestSubController extends AbstractChestSubController
   {
      
      public static const DARK_THEME_CHEST_NAMES:Array = ["wf_storage_coins1"];
      
      private static const CHEST_STATES:_SafeCls_481 = initChestStates();
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_6468:int;
      
      private var _chestState:String;
      
      private var _SafeStr_8551:String;
      
      private var _classNameCache:String;
      
      public function CoinChestSubController(param1:_SafeCls_2149)
      {
         super(param1);
         _SafeStr_4550 = roomEvents.getXmlWindow("coins_chest_contents") as _SafeCls_1828;
         addMessageEvent(new _SafeCls_3882(onCoinsMessage));
         withdrawInput.restrict = "0-9";
         withdrawButton.addEventListener("WME_CLICK",onWithdrawClick);
      }
      
      private static function initChestStates() : _SafeCls_481
      {
         var _loc1_:_SafeCls_481 = new _SafeCls_481();
         _loc1_.add(0,"zero");
         _loc1_.add(1,"low");
         _loc1_.add(20,"medium");
         _loc1_.add(100,"high");
         return _loc1_;
      }
      
      private function onWithdrawClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Number = parseInt(withdrawInput.text);
         if(isNaN(_loc2_))
         {
            return;
         }
         parentController.send(new _SafeCls_3395(viewingChestId,int(_loc2_)));
      }
      
      private function onCoinsMessage(param1:_SafeCls_3882) : void
      {
         var _loc2_:_SafeCls_4438 = param1.getParser();
         var _loc3_:int = _loc2_.chestId;
         if(_loc2_.isUpdate)
         {
            if(parentController.activeChestId != _loc3_)
            {
               return;
            }
            _SafeStr_6468 = _loc2_.coins;
         }
         else
         {
            if(parentController.requestedChestId != _loc3_)
            {
               return;
            }
            _SafeStr_6468 = _loc2_.coins;
            _chestState = CHEST_STATES.getValue(0);
            _classNameCache = null;
            parentController.setOpenStatus(_loc3_,this);
         }
         coinAmountText.text = String(_loc2_.coins);
         balanceContainerList.x = balanceContainerList.parent.width / 2 - balanceContainerList.width / 2;
         _chestState = CHEST_STATES.getValue(0);
         for each(var _loc4_ in CHEST_STATES.getKeys())
         {
            if(_loc2_.coins >= _loc4_)
            {
               _chestState = CHEST_STATES.getValue(_loc4_);
            }
         }
         backgroundImage.assetUri = "wired_chests_images_" + _SafeStr_8551 + "_coins_chest_balance_" + _chestState;
         wrapperView.updateUI();
      }
      
      override public function get type() : int
      {
         return _SafeCls_4300.TYPE_COIN;
      }
      
      override public function get title() : String
      {
         return localize("wiredchests.coin_chest");
      }
      
      override public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      override public function get isEmpty() : Boolean
      {
         return _SafeStr_6468 <= 0;
      }
      
      override public function get itemCount() : int
      {
         return _SafeStr_6468;
      }
      
      override public function clear() : void
      {
         _SafeStr_6468 = 0;
         super.clear();
      }
      
      override public function updateUI() : void
      {
         Util.disableSection(withdrawButton,!canWithdraw || isEmpty);
         _SafeStr_8551 = DARK_THEME_CHEST_NAMES.indexOf(className) != -1 ? "dark" : "light";
         backgroundImage.assetUri = "wired_chests_images_" + _SafeStr_8551 + "_coins_chest_balance_" + _chestState;
      }
      
      public function get className() : String
      {
         if(_classNameCache != null)
         {
            return _classNameCache;
         }
         if(wrapperView.viewingChestFurni == null)
         {
            _classNameCache = "";
            return _classNameCache;
         }
         var _loc2_:int = wrapperView.viewingChestFurni.getModel().getNumber("furniture_type_id");
         var _loc1_:_SafeCls_2302 = parentController.sessionDataManager.getFloorItemData(_loc2_);
         if(_loc1_ == null)
         {
            _classNameCache = "";
            return _classNameCache;
         }
         _classNameCache = _loc1_.className;
         return _classNameCache;
      }
      
      override public function get allowResizing() : Boolean
      {
         return false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4550.dispose();
         _SafeStr_4550 = null;
         super.dispose();
      }
      
      private function get balanceText() : ITextWindow
      {
         return _SafeStr_4550.findChildByName("balance_txt") as ITextWindow;
      }
      
      private function get coinAmountText() : ITextWindow
      {
         return _SafeStr_4550.findChildByName("coins_amount_txt") as ITextWindow;
      }
      
      private function get balanceContainerList() : IItemListWindow
      {
         return _SafeStr_4550.findChildByName("balance_container") as IItemListWindow;
      }
      
      private function get backgroundImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4550.findChildByName("bg_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get withdrawInput() : ITextFieldWindow
      {
         return _SafeStr_4550.findChildByName("withdraw_input") as ITextFieldWindow;
      }
      
      private function get withdrawButton() : _SafeCls_2013
      {
         return _SafeStr_4550.findChildByName("withdraw_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2149 = "_-iI"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3395 = "_-M1y"
 * @identifier _SafeCls_3882 = "_-Lo"
 * @identifier _SafeCls_4300 = "_-31T"
 * @identifier _SafeCls_4438 = "_-u1I"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_6468 = "_-g1P"
 * @identifier _SafeStr_8551 = "_-54"
 */
