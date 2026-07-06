package com.sulake.habbo.ui.widget.friendrequest
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FriendRequestDialog
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4549:FriendRequestWidget;
      
      private var _SafeStr_7451:int;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_4722:Boolean = false;
      
      private var _SafeStr_8236:Boolean = false;
      
      private var _SafeStr_7974:Boolean = false;
      
      public function FriendRequestDialog(param1:FriendRequestWidget, param2:int, param3:int, param4:String)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_7451 = param2;
         _SafeStr_5971 = param3;
         _userName = param4;
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
      }
      
      private function addMouseClickListener(param1:_SafeCls_1728, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.setParamFlag(1,true);
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function createWindow() : void
      {
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         var _loc3_:XmlAsset = _SafeStr_4549.assets.getAssetByName("instant_friend_request") as XmlAsset;
         if(!_loc3_)
         {
            return;
         }
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc3_.content as XML,0) as _SafeCls_1828;
         if(!_window)
         {
            return;
         }
         _window.addEventListener("WE_DEACTIVATED",onDeactivated);
         var _loc6_:IRegionWindow = _window.findChildByName("profile_region") as IRegionWindow;
         if(_loc6_)
         {
            _loc6_.procedure = onProfile;
            _loc6_.toolTipCaption = _SafeStr_4549.localizations.getLocalization("infostand.profile.link.tooltip","");
            _loc6_.toolTipDelay = 100;
         }
         var _loc4_:ITextWindow = _window.findChildByName("text") as ITextWindow;
         if(_loc4_)
         {
            _loc4_.text = _SafeStr_4549.localizations.registerParameter("widget.friendrequest.from","username",_userName);
         }
         var _loc7_:_SafeCls_1728 = _window.findChildByName("accept_button");
         addMouseClickListener(_loc7_,onAccept);
         var _loc5_:_SafeCls_1728 = _window.findChildByName("decline_button");
         addMouseClickListener(_loc5_,onDecline);
         var _loc2_:_SafeCls_1728 = _window.findChildByName("close_button");
         addMouseClickListener(_loc2_,onClose);
         var _loc1_:IIconWindow = _window.findChildByName("profile_icon") as IIconWindow;
         _loc1_.procedure = onProfileIcon;
         _window.procedure = windowEventHandler;
         _window.visible = false;
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!param1)
         {
            return;
         }
         switch(param1.type)
         {
            case "WME_OVER":
               _SafeStr_4722 = true;
               break;
            case "WME_OUT":
               _SafeStr_4722 = false;
               break;
            case "WME_DOWN":
               _SafeStr_8236 = true;
               break;
            case "WME_UP":
            case "WME_UP_OUTSIDE":
               _SafeStr_8236 = false;
         }
      }
      
      public function setImageAsset(param1:_SafeCls_2133, param2:String) : void
      {
         if(!param1 || !_SafeStr_4549 || !_SafeStr_4549.assets)
         {
            return;
         }
         var _loc4_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName(param2) as BitmapDataAsset;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:BitmapData = _loc4_.content as BitmapData;
         if(!_loc3_)
         {
            return;
         }
         if(param1.bitmap)
         {
            param1.bitmap.dispose();
         }
         param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         param1.bitmap.draw(_loc3_);
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function show() : void
      {
         if(_window != null)
         {
            _window.visible = true;
            _window.activate();
         }
      }
      
      public function set targetRect(param1:Rectangle) : void
      {
         var _loc4_:Point = null;
         if(!param1)
         {
            _SafeStr_4549.ignoreRequest(_SafeStr_7451);
            return;
         }
         if(_SafeStr_4722 || _SafeStr_8236)
         {
            return;
         }
         var _loc2_:Boolean = true;
         if(!_window)
         {
            createWindow();
            _loc2_ = false;
         }
         if(!_window)
         {
            return;
         }
         var _loc5_:Point = new Point(param1.left + param1.width / 2 - _window.width / 2,param1.top - _window.height + 10);
         var _loc3_:Number = Point.distance(_window.position,_loc5_);
         if(_loc2_ && _loc3_ > 5)
         {
            _loc4_ = Point.interpolate(_window.position,_loc5_,0.5);
            _window.x = _loc4_.x;
            _window.y = _loc4_.y;
         }
         else
         {
            _window.x = _loc5_.x;
            _window.y = _loc5_.y;
         }
         if(!_window.visible)
         {
            show();
         }
         if(_SafeStr_7974)
         {
            show();
            _SafeStr_7974 = false;
         }
      }
      
      private function onDeactivated(param1:_SafeCls_1884) : void
      {
         _SafeStr_7974 = true;
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4549 != null)
         {
            _SafeStr_4549.ignoreRequest(_SafeStr_7451);
         }
      }
      
      private function onAccept(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4549 != null)
         {
            _SafeStr_4549.acceptRequest(_SafeStr_7451);
         }
      }
      
      private function onDecline(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4549 != null)
         {
            _SafeStr_4549.declineRequest(_SafeStr_7451);
         }
      }
      
      private function onProfile(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:ITextWindow = null;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4549.showProfile(_SafeStr_5971,"instantFriendRequest_name");
         }
         if(param1.type == "WME_OVER")
         {
            _loc3_ = _window.findChildByName("text") as ITextWindow;
            _loc3_.underline = true;
         }
         if(param1.type == "WME_OUT")
         {
            _loc3_ = _window.findChildByName("text") as ITextWindow;
            _loc3_.underline = false;
         }
      }
      
      private function onProfileIcon(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:IIconWindow = null;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4549.showProfile(_SafeStr_5971,"instantFriendRequest_icon");
         }
         if(param1.type == "WME_OVER")
         {
            _loc3_ = _window.findChildByName("profile_icon") as IIconWindow;
            _loc3_.style = 22;
            _loc3_.invalidate();
         }
         if(param1.type == "WME_OUT")
         {
            _loc3_ = _window.findChildByName("profile_icon") as IIconWindow;
            _loc3_.style = 21;
            _loc3_.invalidate();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4722 = "_-qg"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7451 = "_-uW"
 * @identifier _SafeStr_7974 = "_-U2d"
 * @identifier _SafeStr_8236 = "_-It"
 */
