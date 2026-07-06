package com.sulake.habbo.ui.widget.infostand
{
   import _SafePkg_2136._SafeCls_3108;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniActionMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class InfoStandRentableBotView
   {
      
      private static const STATUS_BAR_WIDTH:int = 162;
      
      private static const STATUS_BAR_HEIGHT:int = 16;
      
      private static const ITEM_SPACER:int = 5;
      
      private static const STATUS_BAR_HIGHLIGHT_HEIGHT:int = 4;
      
      private static const STATUS_BAR_BORDER_COLOR:uint = 14342874;
      
      private static const STATUS_BAR_BG_COLOR:uint = 3815994;
      
      private static const STATUS_BAR_EXPIRE_HIGHLIGHT_COLOR:uint = 2085362;
      
      private static const STATUS_BAR_EXPIRE_CONTENT_COLOR:uint = 39616;
      
      private static const FIELD_NAME:String = "name_text";
      
      private static const FIELD_DESCRIPTION:String = "description_text";
      
      private static const FIELD_HAND_ITEM:String = "handitem_text";
      
      private static const FIELD_OWNER:String = "owner_text";
      
      private static const FIELD_EXPIRE_TIME:String = "expire_time_left";
      
      private static const FIELD_EXPIRE_HEADER:String = "expire_time_info";
      
      private static const _SafeStr_11045:String = "handitem_spacer";
      
      private static const BUTTONS_MAX_WIDTH:int = 250;
      
      private static const BUTTON_HEIGHT:int = 25;
      
      private static const BUTTON_MARGIN:int = 5;
      
      private var _catalog:IHabboCatalog;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _SafeStr_4549:InfoStandWidget;
      
      private var _window:IItemListWindow;
      
      private var _SafeStr_4558:_SafeCls_2254;
      
      private var _buttonsContainer:_SafeCls_1828;
      
      private var _SafeStr_4641:IItemListWindow;
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_8538:int;
      
      private var _disposed:Boolean;
      
      public function InfoStandRentableBotView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super();
         _SafeStr_4549 = param1;
         _catalog = param3;
         _habboTracking = HabboTracking.getInstance();
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         _catalog = null;
         _habboTracking = null;
         _SafeStr_4558 = null;
         _buttonsContainer = null;
         _SafeStr_4641 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         _disposed = true;
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      private function updateWindow() : void
      {
         if(_SafeStr_4641 == null || _SafeStr_4558 == null || _buttonsContainer == null)
         {
            return;
         }
         _buttonsContainer.width = _buttonsContainer.width;
         _buttonsContainer.visible = _buttonsContainer.width > 0;
         _SafeStr_4641.height = _SafeStr_4641.scrollableRegion.height;
         _SafeStr_4558.height = _SafeStr_4641.height + 20;
         _window.width = Math.max(_SafeStr_4558.width,_buttonsContainer.width);
         _window.height = _window.scrollableRegion.height;
         if(_SafeStr_4558.width < _buttonsContainer.width)
         {
            _SafeStr_4558.x = _window.width - _SafeStr_4558.width;
            _buttonsContainer.x = 0;
         }
         else
         {
            _buttonsContainer.x = _window.width - _buttonsContainer.width;
            _SafeStr_4558.x = 0;
         }
         _SafeStr_4549.refreshContainer();
      }
      
      public function update(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         _SafeStr_6226 = param1.webID;
         _SafeStr_8538 = param1.userRoomId;
         setFieldText("name_text",true,param1.name);
         setFieldText("description_text",true,param1.motto);
         if(param1.ownerId > -1)
         {
            _SafeStr_4549.localizations.registerParameter("infostand.text.botowner","name",param1.ownerName);
            setFieldText("owner_text",true,_SafeStr_4549.localizations.getLocalization("infostand.text.botowner"));
         }
         else
         {
            setFieldText("owner_text",false,"");
         }
         var _loc5_:IRoomSession = _SafeStr_4549.handler.container.roomSession;
         var _loc3_:Boolean = _loc5_ != null && _loc5_.playTestMode;
         updateRentExpireField();
         setCarryItem(param1.carryItem);
         var _loc2_:Array = param1.badges;
         setBadge(_loc2_ && _loc2_.length > 0 ? _loc2_[0] : null);
         setFigure(param1.figure);
         var _loc4_:Boolean = param1.ownerId > -1 && (param1.amIOwner || param1.amIAnyRoomController);
         var _loc6_:Boolean = param1.ownerId > -1 && (!_loc3_ && (param1.myRoomControllerLevel >= 1 || param1.amIOwner || param1.amIAnyRoomController));
         showButton("whisper",false);
         showButton("ignore",false);
         showButton("unignore",false);
         showButton("move",_loc6_);
         showButton("rotate",_loc6_);
         showButton("pick",_loc4_);
         updateWindow();
      }
      
      private function updateRentExpireField() : void
      {
         setFieldText("expire_time_left",false,"N/A");
         setFieldText("expire_time_info",false,"");
      }
      
      public function setCarryItem(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc6_:ITextWindow = _SafeStr_4641.getListItemByName("handitem_text") as ITextWindow;
         var _loc3_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("handitem_spacer") as _SafeCls_1828;
         if(_loc6_ == null || _loc3_ == null)
         {
            return;
         }
         if(param1 > 0 && param1 < 999999)
         {
            _loc2_ = _SafeStr_4549.localizations.getLocalization("handitem" + param1,"handitem" + param1);
            _SafeStr_4549.localizations.registerParameter("infostand.text.handitem","item",_loc2_);
         }
         _loc6_.height = _loc6_.textHeight + 5;
         var _loc4_:Boolean = Boolean(_loc6_.visible);
         var _loc5_:Boolean = param1 > 0 && param1 < 999999;
         _loc6_.visible = _loc5_;
         _loc3_.visible = _loc5_;
         if(_loc5_ != _loc4_)
         {
            _SafeStr_4641.arrangeListItems();
         }
         updateWindow();
      }
      
      private function createPercentageBar(param1:int, param2:int, param3:uint, param4:uint) : BitmapData
      {
         param2 = Math.max(param2,1);
         param1 = Math.max(param1,0);
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc10_:Number = param1 / param2;
         var _loc7_:BitmapData = new BitmapData(162,16,false);
         _loc7_.fillRect(new Rectangle(0,0,_loc7_.width,_loc7_.height),14342874);
         var _loc8_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2);
         _loc7_.fillRect(_loc8_,3815994);
         var _loc6_:Rectangle = new Rectangle(1,1 + 4,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2 - 4);
         _loc6_.width = _loc10_ * _loc6_.width;
         _loc7_.fillRect(_loc6_,param3);
         var _loc5_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,4);
         _loc5_.width = _loc10_ * _loc5_.width;
         _loc7_.fillRect(_loc5_,param4);
         return _loc7_;
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc5_:XmlAsset = _SafeStr_4549.assets.getAssetByName("rentable_bot_view") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc5_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         if(_SafeStr_4558 != null)
         {
            _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_4549.mainContainer.addChild(_window);
         var _loc4_:_SafeCls_1728 = _SafeStr_4558.findChildByTag("close");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onClose);
         }
         _buttonsContainer = _window.getListItemByName("button_list") as _SafeCls_1828;
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc3_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON",_loc3_,-1);
         for each(var _loc2_ in _loc3_)
         {
            _loc2_.addEventListener("WME_CLICK",onButtonClicked);
         }
         for each(var _loc6_ in _loc3_)
         {
            if(_loc6_.parent)
            {
               _loc6_.parent.width = _loc6_.width;
            }
            _loc6_.addEventListener("WE_RESIZED",onButtonResized);
         }
      }
      
      private function setFieldText(param1:String, param2:Boolean, param3:String) : void
      {
         var _loc5_:_SafeCls_1828 = null;
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc4_:ITextWindow = _SafeStr_4641.getListItemByName(param1) as ITextWindow;
         if(_loc4_ == null)
         {
            _loc5_ = _SafeStr_4641.getListItemByName("description_container") as _SafeCls_1828;
            if(_loc5_ == null)
            {
               return;
            }
            _loc4_ = _loc5_.findChildByName(param1) as ITextWindow;
            if(!_loc4_)
            {
               return;
            }
         }
         _loc4_.text = param3;
         _loc4_.visible = param2;
      }
      
      private function setFigure(param1:String) : void
      {
         var _loc2_:_SafeCls_2592 = _SafeCls_2270(_SafeStr_4558.findChildByName("avatar_image")).widget as _SafeCls_2592;
         _loc2_.figure = param1;
      }
      
      private function setBadge(param1:String) : void
      {
         var _loc2_:_SafeCls_2654 = _SafeCls_2270(_SafeStr_4558.findChildByName("badge")).widget as _SafeCls_2654;
         _loc2_.badgeId = param1;
      }
      
      protected function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:RoomWidgetMessage = null;
         switch(param1.target.name)
         {
            case "move":
               _loc2_ = new RoomWidgetFurniActionMessage("RWFAM_MOVE",_SafeStr_8538,100);
               break;
            case "rotate":
               _loc2_ = new RoomWidgetFurniActionMessage("RWFUAM_ROTATE",_SafeStr_8538,100);
               break;
            case "pick":
               _SafeStr_4549.handler.container.connection.send(new _SafeCls_3108(_SafeStr_6226));
         }
         if(_loc2_ != null)
         {
            _SafeStr_4549.messageListener.processWidgetMessage(_loc2_);
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.close();
      }
      
      protected function showButton(param1:String, param2:Boolean) : void
      {
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _buttonsContainer.getChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
            arrangeButtons();
         }
      }
      
      protected function onButtonResized(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1728 = param1.window.parent;
         if(_loc2_ && _loc2_.tags.indexOf("CMD_BUTTON_REGION") > -1)
         {
            _loc2_.width = param1.window.width;
         }
      }
      
      private function arrangeButtons() : void
      {
         _buttonsContainer.width = 250;
         var _loc2_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON_REGION",_loc2_,-1);
         _loc2_ = _loc2_.reverse();
         var _loc1_:int = 250;
         var _loc3_:int = 0;
         for each(var _loc4_ in _loc2_)
         {
            if(_loc4_.visible)
            {
               if(_loc1_ - _loc4_.width < 0)
               {
                  _loc1_ = 250;
                  _loc3_ += 25 + 5;
               }
               _loc4_.x = _loc1_ - _loc4_.width;
               _loc4_.y = _loc3_;
               _loc1_ = _loc4_.x - 5;
            }
         }
         _buttonsContainer.height = _loc3_ + 25;
         updateWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3108 = "_-O2e"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4641 = "_-42t"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_8538 = "_-UH"
 * @identifier _SafeStr_11045 = "_-AP"
 */
