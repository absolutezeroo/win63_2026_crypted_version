package com.sulake.habbo.ui.widget.loadingbar
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetLoadingBarUpdateEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   
   public class LoadingBarWidget extends RoomWidgetBase
   {
      
      private var _window:_SafeCls_2254;
      
      private var _config:_SafeCls_49;
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_8292:String = "";
      
      private var _SafeStr_8513:Sprite = null;
      
      public function LoadingBarWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_49)
      {
         super(param1,param2,param3,param4);
         _config = param5;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_8513 != null)
         {
            _SafeStr_8513.removeEventListener("click",clickHandler);
            _SafeStr_8513 = null;
         }
         if(_SafeStr_4582 != null)
         {
            _SafeStr_4582.dispose();
            _SafeStr_4582 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _config = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWLBUE_SHOW_LOADING_BAR",onShowLoadingBar);
         param1.addEventListener("RWLBUW_HIDE_LOADING_BAR",onHideLoadingBar);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWLBUE_SHOW_LOADING_BAR",onShowLoadingBar);
         param1.removeEventListener("RWLBUW_HIDE_LOADING_BAR",onShowLoadingBar);
         param1.removeEventListener("RWLBUW_HIDE_LOADING_BAR",onHideLoadingBar);
      }
      
      private function onShowLoadingBar(param1:RoomWidgetLoadingBarUpdateEvent) : void
      {
         if(param1 == null || param1.type != "RWLBUE_SHOW_LOADING_BAR")
         {
            return;
         }
         if(!createWindow())
         {
            return;
         }
         _window.visible = true;
         _window.center();
      }
      
      private function onHideLoadingBar(param1:RoomWidgetLoadingBarUpdateEvent) : void
      {
         if(param1 == null || param1.type != "RWLBUW_HIDE_LOADING_BAR")
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function createWindow() : Boolean
      {
         var _loc4_:int = 0;
         if(_window != null)
         {
            return true;
         }
         var _loc2_:XmlAsset = assets.getAssetByName("room_loading_bar") as XmlAsset;
         if(_loc2_ == null)
         {
            return false;
         }
         _window = windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_2254;
         if(_window == null)
         {
            return false;
         }
         _window.visible = false;
         var _loc3_:IRegionWindow = _window.findChildByName("region") as IRegionWindow;
         if(_loc3_ != null)
         {
         }
         var _loc1_:_SafeCls_1729 = _window.findChildByName("image") as _SafeCls_1729;
         if(_loc1_ != null)
         {
            _loc4_ = int(_loc1_.height);
            _window.scale(0,-_loc4_);
         }
         return true;
      }
      
      private function clickHandler(param1:Event) : void
      {
         if(_SafeStr_8292 != "")
         {
            HabboWebTools.openWebPage(_SafeStr_8292);
         }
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
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_8292 = "_-Iu"
 * @identifier _SafeStr_8513 = "_-H10"
 */
