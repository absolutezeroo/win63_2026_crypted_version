package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class HabboNotificationItemView implements _SafeCls_64
   {
      
      public static const MAX_HEIGHT:int = 70;
      
      public static const SIDE_MARGIN:int = 5;
      
      private static const MOVE_DURATION_MS:int = 220;
      
      private static const STATE_IDLE:int = 0;
      
      private static const STATE_FADE_IN:int = 1;
      
      private static const STATE_DISPLAY:int = 2;
      
      private static const STATE_FADE_OUT:int = 3;
      
      private static const STATE_SWIPE_OUT:int = 4;
      
      private var _SafeStr_4683:_SafeCls_85;
      
      private var _window:_SafeCls_1728;
      
      private var _SafeStr_4718:HabboNotificationItem;
      
      private var _hovering:Boolean = false;
      
      private var _styleConfig:_SafeCls_481;
      
      private var _viewConfig:_SafeCls_481;
      
      private var _SafeStr_6572:uint;
      
      private var _SafeStr_6485:uint;
      
      private var _SafeStr_6756:uint;
      
      private var _SafeStr_7331:uint;
      
      private var _margin:int;
      
      private var _targetMargin:int;
      
      private var _SafeStr_5600:Number;
      
      private var _resizeMargin:int;
      
      private var _SafeStr_8487:int;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9720:int;
      
      private var _toggleButtonCallback:Function = null;
      
      private var _SafeStr_6353:Boolean = false;
      
      public function HabboNotificationItemView(param1:_SafeCls_85, param2:_SafeCls_1742, param3:_SafeCls_63, param4:_SafeCls_481, param5:_SafeCls_481, param6:HabboNotificationItem)
      {
         super();
         _SafeStr_4683 = param1;
         _styleConfig = param4;
         _viewConfig = param5;
         var _loc7_:XmlAsset = param2 as XmlAsset;
         if(_loc7_ == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc7_.content as XML,1);
         _window.tags.push("notificationview");
         _window.context.getDesktopWindow().addEventListener("WE_RESIZED",onRoomViewResized);
         _window.procedure = onWindowEvent;
         _window.blend = 0;
         _window.visible = false;
         var _loc8_:ITextWindow = _SafeCls_1828(_window).findChildByTag("notification_text") as ITextWindow;
         if(_loc8_ != null)
         {
            _resizeMargin = _window.height - _loc8_.bottom;
         }
         else
         {
            _resizeMargin = 15;
         }
         _SafeStr_8487 = _window.height;
         _margin = 4;
         _targetMargin = _margin;
         _SafeStr_5600 = 0;
         _SafeStr_4597 = 0;
         if(param6.style.styleName == "nft_opening")
         {
            showNftOpeningNotification(param6);
         }
         else if(param6.style.styleName == "treasure_hunt")
         {
            showTreasureHuntNotification(param6);
         }
         else if(param6.style.styleName == "wired")
         {
            showWiredNotification(param6);
         }
         else
         {
            showNormalNotification(param6);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_4597 == 0;
      }
      
      public function get readyOrFading() : Boolean
      {
         return _SafeStr_4597 == 0 || _SafeStr_4597 == 3;
      }
      
      public function get verticalPosition() : int
      {
         return _margin;
      }
      
      public function get notificationId() : String
      {
         if(_SafeStr_4718 == null)
         {
            return null;
         }
         return _SafeStr_4718.notificationId;
      }
      
      public function get content() : String
      {
         return _SafeStr_4718?.content;
      }
      
      public function get styleName() : String
      {
         return _SafeStr_4718 == null || _SafeStr_4718.style == null ? null : _SafeStr_4718.style.styleName;
      }
      
      private function showTreasureHuntNotification(param1:HabboNotificationItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         _window.findChildByName("treasure_hunt_image").visible = param1.style.icon == null;
         showNormalNotification(param1);
      }
      
      private function showWiredNotification(param1:HabboNotificationItem) : void
      {
         var _loc2_:_SafeCls_2013 = null;
         if(param1 == null)
         {
            return;
         }
         if("toggle_callback" in param1.style.extraData)
         {
            _toggleButtonCallback = param1.style.extraData["toggle_callback"];
            _loc2_ = _window.findChildByTag("button") as _SafeCls_2013;
            _SafeStr_6353 = false;
            _loc2_.caption = "${notification.stop}";
            _loc2_.visible = true;
            _loc2_.addEventListener("WME_CLICK",onToggleButtonClicked);
         }
         showNormalNotification(param1);
      }
      
      private function onToggleButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4597 != 2)
         {
            return;
         }
         var _loc2_:_SafeCls_2013 = _window.findChildByTag("button") as _SafeCls_2013;
         if(_SafeStr_6353)
         {
            _SafeStr_6353 = false;
            _loc2_.caption = "${notification.stop}";
         }
         else
         {
            _SafeStr_6353 = true;
            _loc2_.caption = "${notification.resume}";
         }
         _toggleButtonCallback(_SafeStr_6353);
      }
      
      private function showNftOpeningNotification(param1:HabboNotificationItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc6_:String = param1.content;
         setNotificationText(_loc6_);
         var _loc2_:IProductDisplayInfo = param1.style.extraData["product"];
         var _loc7_:String = param1.style.extraData["rarity"];
         var _loc5_:uint = uint(param1.style.extraData["rarity_color"]);
         var _loc3_:_SafeCls_3194 = (_window.findChildByName("icon_widget") as _SafeCls_2270).widget as _SafeCls_3194;
         _loc3_.productInfo = _loc2_;
         var _loc4_:_SafeCls_2013 = _window.findChildByName("rarity_text") as _SafeCls_2013;
         _loc4_.caption = _SafeStr_4683.getLocalization("collectibles.item.rarity") + ": " + _loc7_;
         _loc4_.color = _loc5_;
         _SafeStr_4718 = param1;
         reposition();
         startFadeIn();
      }
      
      private function showNormalNotification(param1:HabboNotificationItem) : void
      {
         var _loc2_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:String = param1.content;
         setNotificationText(_loc3_);
         if(param1.style.iconAssetUri == null)
         {
            _loc2_ = param1.style.icon;
            setNotificationIcon(_loc2_);
         }
         else
         {
            IStaticBitmapWrapperWindow(_SafeCls_1828(_window).findChildByTag("notification_icon_static")).assetUri = param1.style.iconAssetUri;
         }
         _SafeStr_4718 = param1;
         reposition();
         startFadeIn();
      }
      
      public function replaceIcon(param1:BadgeImageReadyEvent) : void
      {
         if(param1.badgeId != _SafeStr_4718.style.iconSrc)
         {
            return;
         }
         if(param1.badgeImage != null)
         {
            setNotificationIcon(param1.badgeImage);
         }
      }
      
      private function get displayTime() : int
      {
         if("time_display" in _SafeStr_4718.style.extraData)
         {
            return _SafeStr_4718.style.extraData["time_display"];
         }
         return int(_viewConfig["time_display"]);
      }
      
      public function get staysVisible() : Boolean
      {
         return _SafeStr_4718 != null && _SafeStr_4718.style != null && _SafeStr_4718.style.extraData != null && "stay" in _SafeStr_4718.style.extraData;
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         animatePosition(param1);
         switch(_SafeStr_4597)
         {
            case 1:
               _SafeStr_6572 += param1;
               _loc3_ = _SafeStr_6572 / Number(_viewConfig["time_fade_in"]);
               if(_SafeStr_6572 > int(_viewConfig["time_fade_in"]))
               {
                  startDisplay();
               }
               adjustBlend(_loc3_);
               break;
            case 2:
               _SafeStr_7331 += param1;
               if(_SafeStr_7331 > displayTime && !_hovering && !staysVisible)
               {
                  startFadeOut();
               }
               break;
            case 3:
               _SafeStr_6485 += param1;
               _loc4_ = 1 - _SafeStr_6485 / Number(_viewConfig["time_fade_out"]);
               adjustBlend(_loc4_);
               if(_SafeStr_6485 > int(_viewConfig["time_fade_out"]))
               {
                  startIdling();
               }
               break;
            case 4:
               _SafeStr_6756 += param1;
               _loc2_ = _SafeStr_6756 / Number(_viewConfig["time_swipe_out"]);
               adjustSwipeOut(_loc2_);
               if(_SafeStr_6756 > int(_viewConfig["time_swipe_out"]))
               {
                  startIdling();
               }
         }
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_4718 != null)
         {
            _SafeStr_4718.dispose();
            _SafeStr_4718 = null;
         }
      }
      
      private function setNotificationText(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeCls_1828(_window).findChildByTag("notification_text") as ITextWindow;
         if(_loc2_ == null || param1 == null)
         {
            return;
         }
         if(_viewConfig.hasKey("height"))
         {
            _window.height = 0;
            _loc2_.text = param1;
            _loc2_.height = _loc2_.textHeight + _resizeMargin;
            if(_window.height < _SafeStr_8487)
            {
               _window.height = _SafeStr_8487;
            }
         }
         else
         {
            _loc2_.text = param1;
         }
      }
      
      private function setNotificationIcon(param1:BitmapData) : void
      {
         var _loc6_:BitmapData = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_2133 = _SafeCls_1828(_window).findChildByTag("notification_icon") as _SafeCls_2133;
         if(_loc4_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            _loc4_.bitmap = null;
            return;
         }
         if(param1.width < _loc4_.width && param1.height < _loc4_.height)
         {
            _loc6_ = new BitmapData(_loc4_.width,_loc4_.height,true,0);
            _loc2_ = (_loc4_.width - param1.width) / 2;
            _loc3_ = (_loc4_.height - param1.height) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(_loc2_,_loc3_));
         }
         else if(param1.width < param1.height)
         {
            _loc6_ = new BitmapData(param1.height,param1.height,true,0);
            _loc5_ = (param1.height - param1.width) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(_loc5_,0));
         }
         else if(param1.width > param1.height)
         {
            _loc6_ = new BitmapData(param1.width,param1.width,true,0);
            _loc5_ = (param1.width - param1.height) / 2;
            _loc6_.copyPixels(param1,param1.rect,new Point(0,_loc5_));
         }
         else
         {
            _loc6_ = new BitmapData(param1.width,param1.height);
            _loc6_.copyPixels(param1,param1.rect,new Point(0,0));
         }
         _loc4_.bitmap = _loc6_;
      }
      
      private function startFadeIn() : void
      {
         _SafeStr_6572 = 0;
         _SafeStr_4597 = 1;
         _window.visible = true;
      }
      
      private function startFadeOut() : void
      {
         _SafeStr_6485 = 0;
         _SafeStr_4597 = 3;
      }
      
      public function remove() : void
      {
         if(_window == null || _SafeStr_4597 == 0 || _SafeStr_4597 == 3)
         {
            return;
         }
         _hovering = false;
         startFadeOut();
      }
      
      private function startSwipeOut() : void
      {
         _SafeStr_6756 = 0;
         _SafeStr_4597 = 4;
      }
      
      private function startDisplay() : void
      {
         _SafeStr_7331 = 0;
         _SafeStr_4597 = 2;
      }
      
      private function startIdling() : void
      {
         _SafeStr_4597 = 0;
         _window.visible = false;
      }
      
      public function reposition(param1:int = -1) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1829 = _window.context.getDesktopWindow();
         if(_loc2_ == null)
         {
            return;
         }
         if(param1 != -1)
         {
            _margin = param1;
            _targetMargin = param1;
         }
         _window.x = _loc2_.width - _window.width - 5;
         _window.y = _margin;
         _SafeStr_9720 = _window.x;
      }
      
      public function setVerticalTarget(param1:int) : void
      {
         _targetMargin = param1;
      }
      
      public function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK" && param1.target.tags.indexOf("slide_notification_away") != -1)
         {
            if(!staysVisible)
            {
               startSwipeOut();
            }
            return;
         }
         if(param1.type == "WME_OVER")
         {
            _hovering = true;
         }
         else if(param1.type == "WME_OUT")
         {
            _hovering = false;
         }
         else if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_4718 != null)
            {
               _SafeStr_4718.ExecuteUiLinks();
               if(!staysVisible)
               {
                  startFadeOut();
               }
            }
         }
      }
      
      private function onRoomViewResized(param1:_SafeCls_1884) : void
      {
         reposition();
      }
      
      private function adjustBlend(param1:Number) : void
      {
         _SafeStr_5600 = param1;
         if(_SafeStr_5600 > 1)
         {
            _SafeStr_5600 = 1;
         }
         if(_SafeStr_5600 < 0)
         {
            _SafeStr_5600 = 0;
         }
         _window.blend = _SafeStr_5600;
      }
      
      private function adjustSwipeOut(param1:Number) : void
      {
         _window.x = _SafeStr_9720 + param1 * _viewConfig["distance_swipe_out"];
      }
      
      private function animatePosition(param1:uint) : void
      {
         if(_window == null || _margin == _targetMargin)
         {
            return;
         }
         var _loc3_:int = _targetMargin - _margin;
         var _loc4_:Number = param1 / 220;
         if(_loc4_ > 1)
         {
            _loc4_ = 1;
         }
         var _loc2_:Number = 1 - (1 - _loc4_) * (1 - _loc4_);
         var _loc5_:int = Math.round(_loc3_ * _loc2_);
         if(_loc5_ == 0)
         {
            _loc5_ = _loc3_ > 0 ? 1 : -1;
         }
         if(Math.abs(_loc5_) >= Math.abs(_loc3_))
         {
            _margin = _targetMargin;
         }
         else
         {
            _margin += _loc5_;
         }
         _window.y = _margin;
      }
      
      public function get height() : int
      {
         if(_viewConfig.hasKey("height"))
         {
            return int(_viewConfig["height"]);
         }
         return _window.height;
      }
      
      public function get item() : HabboNotificationItem
      {
         return _SafeStr_4718;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_6353 = "_-r1u"
 * @identifier _SafeStr_6485 = "_-r1o"
 * @identifier _SafeStr_6572 = "_-W1w"
 * @identifier _SafeStr_6756 = "_-pk"
 * @identifier _SafeStr_7331 = "_-Fg"
 * @identifier _SafeStr_8487 = "_-02u"
 * @identifier _SafeStr_9720 = "_-EV"
 */
