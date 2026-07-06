package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.motion.Callback;
   import com.sulake.core.window.motion.EaseOut;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.core.window.motion.MoveTo;
   import com.sulake.core.window.motion.Queue;
   import com.sulake.core.window.motion._SafeCls_3405;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   
   public class RoomToolsInfoCtrl extends RoomToolsCtrlBase
   {
      
      private static const MARGIN:int = 12;
      
      private static const TAG_COLOR:uint = 1800619;
      
      private static const TAG_COLOR_HOVER:uint = 4696294;
      
      private var _SafeStr_6408:Array;
      
      private var _SafeStr_5120:Motion;
      
      public function RoomToolsInfoCtrl(param1:RoomToolsWidget, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
         _SafeStr_6408 = [];
      }
      
      public function showRoomInfo(param1:Boolean, param2:String, param3:String, param4:Array) : void
      {
         if(!_window)
         {
            _window = _SafeStr_4549.windowManager.buildFromXML(_assets.getAssetByName("room_tools_info_xml").content as XML) as _SafeCls_1828;
            _window.procedure = onWindowEvent;
            _window.addEventListener("WME_OVER",onWindowEvent);
            _window.addEventListener("WME_OUT",onWindowEvent);
         }
         cancelCurrentMotion();
         clearCollapseTimer();
         _SafeStr_4757 = true;
         updatePosition();
         _window.findChildByName("room_name").caption = param2;
         _window.findChildByName("room_owner").caption = param3;
         if(param4 == null)
         {
            return;
         }
         _SafeStr_6408 = param4;
         _window.findChildByName("tag1_border").visible = param4.length >= 1;
         _window.findChildByName("tag2_border").visible = param4.length >= 2;
         if(param4.length >= 1)
         {
            _window.findChildByName("tag1").caption = "#" + trimTag(param4[0]);
         }
         if(param4.length >= 2)
         {
            _window.findChildByName("tag2").caption = "#" + trimTag(param4[1]);
         }
         setCollapsed(false);
      }
      
      public function updatePosition() : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:int = (_SafeStr_4757 ? -_window.width : 0) + _SafeStr_4549.getRoomToolbarRight() + 12;
         var _loc1_:int = _window.desktop.height - 55 - _window.height;
         var _loc3_:int = _SafeStr_4549.getChatInputY();
         if(_loc3_ < _loc1_ + _window.height)
         {
            _loc1_ = _loc3_ - _window.height - 12;
         }
         _window.position = new Point(_loc2_,_loc1_);
      }
      
      public function hide() : void
      {
         cancelCurrentMotion();
         _SafeStr_4757 = true;
         updatePosition();
         if(_window && _window.visible)
         {
            _window.visible = false;
         }
      }
      
      override public function setCollapsed(param1:Boolean) : void
      {
         if(_SafeStr_4757 == param1)
         {
            return;
         }
         _SafeStr_4757 = param1;
         if(!_SafeStr_4757)
         {
            collapseAfterDelay();
         }
         if(!_window)
         {
            return;
         }
         _window.visible = true;
         var _loc2_:int = (_SafeStr_4757 ? -_window.width : 0) + _SafeStr_4549.getRoomToolbarRight() + 12;
         cancelCurrentMotion();
         if(_SafeStr_4757)
         {
            _SafeStr_5120 = new Queue(new EaseOut(new MoveTo(_window,100,_loc2_,_window.y),1),new Callback(motionComplete));
         }
         else
         {
            _SafeStr_5120 = new Queue(new EaseOut(new MoveTo(_window,100,_loc2_,_window.y),1),new Callback(motionComplete));
         }
         _SafeCls_3405.runMotion(_SafeStr_5120);
      }
      
      public function setToolbarCollapsed(param1:Boolean) : void
      {
         if(!_window)
         {
            return;
         }
         setCollapsed(param1);
         cancelCurrentMotion();
         _SafeStr_5120 = new EaseOut(new MoveTo(_window,100,_SafeStr_4549.getRoomToolbarRight() + 12,_window.y),1);
         _SafeCls_3405.runMotion(_SafeStr_5120);
      }
      
      private function cancelCurrentMotion() : void
      {
         if(_SafeStr_5120 != null)
         {
            _SafeCls_3405.removeMotion(_SafeStr_5120);
            _SafeStr_5120 = null;
         }
      }
      
      private function motionComplete(param1:Motion) : void
      {
         _SafeStr_5120 = null;
         if(_SafeStr_4757 && _window)
         {
            _window.visible = false;
         }
      }
      
      private function trimTag(param1:String) : String
      {
         var _loc2_:String = param1;
         if(_loc2_.length > 16)
         {
            _loc2_ = _loc2_.substr(0,16) + "...";
         }
         return _loc2_;
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:ITextWindow = null;
         var _loc3_:String = null;
         if(param1.type == "WE_PARENT_RESIZED")
         {
            return updatePosition();
         }
         switch(param1.type)
         {
            case "WME_CLICK":
               setCollapsed(true);
               break;
            case "WME_OVER":
               cancelWindowCollapse();
               break;
            case "WME_OUT":
               collapseIfPending();
         }
         if(param1 as WindowMouseEvent == null)
         {
            return;
         }
         if(param2.name == "tag1_region")
         {
            _loc4_ = _window.findChildByName("tag1") as ITextWindow;
            _loc3_ = _SafeStr_6408[0] == null ? "" : _SafeStr_6408[0];
         }
         if(param2.name == "tag2_region")
         {
            _loc4_ = _window.findChildByName("tag2") as ITextWindow;
            _loc3_ = _SafeStr_6408[1] == null ? "" : _SafeStr_6408[1];
         }
         if(_loc4_ != null)
         {
            switch(param1.type)
            {
               case "WME_HOVERING":
               case "WME_OVER":
                  _loc4_.textColor = 4696294;
                  break;
               case "WME_OUT":
                  _loc4_.textColor = 1800619;
                  break;
               case "WME_CLICK":
                  handler.navigator.performTagSearch(_loc3_);
            }
         }
      }
      
      public function get right() : int
      {
         return _window ? _window.width + _window.x : 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3405 = "_-V25"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4757 = "_-Oe"
 * @identifier _SafeStr_5120 = "_-41C"
 * @identifier _SafeStr_6408 = "_-F1q"
 */
