package com.sulake.habbo.ui.widget.furniture.mysterybox
{
   import _SafePkg_2222._SafeCls_3978;
   import _SafePkg_2222._SafeCls_3997;
   import _SafePkg_2222._SafeCls_3631;
   import _SafePkg_1737._SafeCls_4210;
   import _SafePkg_2599._SafeCls_2598;
   import _SafePkg_2136._SafeCls_3952;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class MysteryBoxOpenDialogView implements _SafeCls_47, _SafeCls_1739
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4549:FurnitureContextMenuWidget;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5216:IRoomObject;
      
      private var _SafeStr_7354:_SafeCls_3631;
      
      private var _SafeStr_7372:_SafeCls_3997;
      
      private var _SafeStr_7019:_SafeCls_3978;
      
      private var _SafeStr_6872:int = -1;
      
      public function MysteryBoxOpenDialogView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_7354 = new _SafeCls_3631(onShowMysteryBoxWait);
         _SafeStr_7372 = new _SafeCls_3997(onCancelMysteryBoxWait);
         _SafeStr_7019 = new _SafeCls_3978(onGotMysteryBoxPrize);
         var _loc2_:IConnection = connection;
         if(_loc2_ != null)
         {
            _loc2_.addMessageEvent(_SafeStr_7354);
            _loc2_.addMessageEvent(_SafeStr_7372);
            _loc2_.addMessageEvent(_SafeStr_7019);
         }
      }
      
      private function onShowMysteryBoxWait(param1:_SafeCls_3631) : void
      {
         showWaitWindow();
      }
      
      private function onCancelMysteryBoxWait(param1:_SafeCls_3997) : void
      {
         closeWindow();
      }
      
      private function onGotMysteryBoxPrize(param1:_SafeCls_3978) : void
      {
         var _loc2_:_SafeCls_4210 = param1.getParser();
         showRewardWindow(_loc2_.contentType,_loc2_.classId);
      }
      
      private function showWaitWindow() : void
      {
         closeWindow();
         var _loc1_:XML = _SafeStr_4549.assets.getAssetByName("mystery_box_open_dialog").content as XML;
         _SafeStr_4929 = _SafeStr_4549.handler.container.windowManager.buildModalDialogFromXML(_loc1_);
         _window = _SafeStr_4929.rootWindow as _SafeCls_1828;
         _window.procedure = waitWindowProcedure;
         var _loc4_:Boolean = _SafeStr_4549.handler.container.isOwnerOfFurniture(_SafeStr_5216);
         var _loc5_:String = _loc4_ ? "mysterybox.dialog.owner." : "mysterybox.dialog.other.";
         _window.caption = "${" + _loc5_ + "title}";
         _window.findChildByName("subtitle_text").caption = "${" + _loc5_ + "subtitle}";
         _window.findChildByName("waiting_text").caption = "${" + _loc5_ + "waiting}";
         _window.findChildByName("cancel_button").caption = "${" + _loc5_ + "cancel}";
         IStaticBitmapWrapperWindow(_window.findChildByName("reward_base")).assetUri = _loc4_ ? "mysterybox_box_base" : "mysterybox_key_base";
         IStaticBitmapWrapperWindow(_window.findChildByName("reward_overlay")).assetUri = _loc4_ ? "mysterybox_box_overlay" : "mysterybox_key_overlay";
         IStaticBitmapWrapperWindow(_window.findChildByName("needed_base")).assetUri = _loc4_ ? "mysterybox_key_base" : "mysterybox_box_base";
         IStaticBitmapWrapperWindow(_window.findChildByName("needed_overlay")).assetUri = _loc4_ ? "mysterybox_key_overlay" : "mysterybox_box_overlay";
         var _loc6_:ISessionDataManager = _SafeStr_4549.handler.container.sessionDataManager;
         var _loc2_:String = _loc4_ ? _loc6_.mysteryBoxColor : _loc6_.mysteryKeyColor;
         if(_loc2_ == null || _loc2_ == "")
         {
            return;
         }
         var _loc3_:uint = uint(MysteryBoxToolbarExtension.KEY_COLORS[_loc2_.toLowerCase()]);
         _window.findChildByName("reward_base").color = _loc3_;
         _window.findChildByName("needed_base").color = _loc3_;
      }
      
      private function waitWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:IConnection = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               closeWindow();
               _loc3_ = connection;
               if(_loc3_ != null)
               {
                  _loc3_.send(new _SafeCls_2598(_SafeStr_4549.handler.container.getFurnitureOwnerId(_SafeStr_5216)));
               }
         }
      }
      
      private function showRewardWindow(param1:String, param2:int) : void
      {
         closeWindow();
         var _loc3_:XML = _SafeStr_4549.assets.getAssetByName("mystery_box_reward").content as XML;
         _SafeStr_4929 = _SafeStr_4549.handler.container.windowManager.buildModalDialogFromXML(_loc3_);
         _window = _SafeStr_4929.rootWindow as _SafeCls_1828;
         _window.procedure = rewardWindowProcedure;
         _SafeStr_6872 = -1;
         var _loc4_:_SafeCls_2163 = null;
         switch(param1)
         {
            case "s":
               _loc4_ = _SafeStr_4549.handler.container.roomEngine.getFurnitureImage(param2,new Vector3d(90,0,0),64,this,0);
               break;
            case "i":
               _loc4_ = _SafeStr_4549.handler.container.roomEngine.getWallItemImage(param2,new Vector3d(90,0,0),64,this,0);
               break;
            case "e":
               rewardBitmap = _SafeStr_4549.handler.container.catalog.getPixelEffectIcon(param2);
               break;
            case "h":
               rewardBitmap = _SafeStr_4549.handler.container.catalog.getSubscriptionProductIcon(param2);
               break;
            default:
               return;
         }
         if(_loc4_ != null)
         {
            if(_loc4_.data != null)
            {
               rewardBitmap = _loc4_.data;
            }
            _SafeStr_6872 = _loc4_.id;
         }
      }
      
      private function set rewardBitmap(param1:BitmapData) : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_2133 = _window.findChildByName("reward_image") as _SafeCls_2133;
         var _loc2_:_SafeCls_1728 = _window.findChildByName("bitmap_container");
         _loc3_.bitmap = param1;
         _loc2_.width = param1.width;
         _loc2_.height = param1.height;
         _loc2_.width++;
      }
      
      private function rewardWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "header_button_close":
            case "close_button":
               closeWindow();
         }
      }
      
      private function closeWindow() : void
      {
         if(_SafeStr_4929 != null && !_SafeStr_4929.disposed)
         {
            _window = null;
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeWindow();
         var _loc1_:IConnection = connection;
         if(_loc1_ != null)
         {
            _loc1_.removeMessageEvent(_SafeStr_7354);
            _loc1_.removeMessageEvent(_SafeStr_7372);
            _loc1_.removeMessageEvent(_SafeStr_7019);
         }
         _SafeStr_7354 = null;
         _SafeStr_7372 = null;
         _SafeStr_7019 = null;
         _SafeStr_5216 = null;
         _SafeStr_4549 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function startOpenFlow(param1:IRoomObject) : void
      {
         _SafeStr_5216 = param1;
         var _loc2_:IConnection = connection;
         if(_loc2_ != null)
         {
            _loc2_.send(new _SafeCls_3952(param1.getId()));
         }
      }
      
      private function get connection() : IConnection
      {
         if(_SafeStr_4549 == null || _SafeStr_4549.handler == null || _SafeStr_4549.handler.container == null)
         {
            return null;
         }
         return _SafeStr_4549.handler.container.connection;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(param1 == _SafeStr_6872)
         {
            _SafeStr_6872 = -1;
            rewardBitmap = param2;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2598 = "_-H1Y"
 * @identifier _SafeCls_3631 = "_-f1z"
 * @identifier _SafeCls_3952 = "_-X2s"
 * @identifier _SafeCls_3978 = "_-CR"
 * @identifier _SafeCls_3997 = "_-R20"
 * @identifier _SafeCls_4210 = "_-B1w"
 * @identifier _SafePkg_1737 = "_-82O"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2222 = "_-21q"
 * @identifier _SafePkg_2599 = "_-Dy"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5216 = "_-r1l"
 * @identifier _SafeStr_6872 = "_-l1Q"
 * @identifier _SafeStr_7019 = "_-bv"
 * @identifier _SafeStr_7354 = "_-92V"
 * @identifier _SafeStr_7372 = "_-C1W"
 */
