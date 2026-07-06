package com.sulake.habbo.ui.widget.furniture.video
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_3484;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import com.vimeo.api.VimeoPlayer;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class VimeoDisplayWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_11228:String = "9a106b76302cbce891b714afdc6a0c93";
      
      private var _SafeStr_4735:VimeoPlayer;
      
      private var _window:_SafeCls_1828;
      
      private var _roomObject:IRoomObject;
      
      public function VimeoDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85)
      {
         super(param1,param2,param3,param4);
         ownHandler.widget = this;
      }
      
      private function get ownHandler() : _SafeCls_3484
      {
         return _SafeStr_4574 as _SafeCls_3484;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _window;
      }
      
      public function show(param1:IRoomObject, param2:Boolean, param3:int) : void
      {
         _roomObject = param1;
         createWindow(param2,param3);
         _window.visible = true;
      }
      
      private function createWindow(param1:Boolean, param2:int) : void
      {
         if(_window != null)
         {
            return;
         }
         _window = windowManager.buildFromXML(XML(assets.getAssetByName("vimeo_viewer_xml").content)) as _SafeCls_1828;
         _window.findChildByName("video_id_editor").visible = param1;
         _window.findChildByName("video_wrapper").visible = param2 > 0;
         _window.procedure = windowProcedure;
         _window.center();
         var _loc3_:_SafeCls_1729 = _SafeCls_1729(_window.findChildByName("video_wrapper"));
         _SafeStr_4735 = new VimeoPlayer("9a106b76302cbce891b714afdc6a0c93",param2,_loc3_.width,_loc3_.height);
         _loc3_.setDisplayObject(_SafeStr_4735);
         _SafeStr_4735.addEventListener("mouseUp",onVideoMouseEvent);
         _SafeStr_4735.addEventListener("mouseMove",onVideoMouseEvent);
      }
      
      private function onVideoMouseEvent(param1:MouseEvent) : void
      {
         if(_window != null)
         {
            DisplayObject(param1.target).stage.dispatchEvent(param1);
         }
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         switch(param1.type)
         {
            case "WME_CLICK":
               var _loc4_:String = param2.name;
               if("header_button_close" !== _loc4_)
               {
                  break;
               }
               hide(_roomObject);
               break;
            case "WE_RESIZE":
               _loc4_ = param2.name;
               if("video_wrapper" !== _loc4_)
               {
                  break;
               }
               if(_SafeStr_4735 != null)
               {
                  _SafeStr_4735.setSize(param2.width,param2.height);
               }
               break;
            case "WKE_KEY_DOWN":
               if(WindowKeyboardEvent(param1).charCode == 13)
               {
                  _loc3_ = int(_window.findChildByName("video_id").caption);
                  ownHandler.setVideo(_roomObject,_loc3_);
                  _window.findChildByName("video_wrapper").visible = _loc3_ > 0;
                  _SafeStr_4735.loadVideo(_loc3_);
               }
         }
      }
      
      public function hide(param1:IRoomObject) : void
      {
         if(_roomObject != param1)
         {
            return;
         }
         if(_SafeStr_4735 != null)
         {
            _SafeStr_4735.destroy();
            _SafeStr_4735 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _roomObject = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3484 = "_-Wt"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4735 = "_-3l"
 * @identifier _SafeStr_11228 = "_-d12"
 */
