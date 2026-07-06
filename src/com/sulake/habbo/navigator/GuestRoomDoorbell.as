package com.sulake.habbo.navigator
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1960._SafeCls_2631;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.geom.Point;
   
   public class GuestRoomDoorbell
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6743:_SafeCls_2172;
      
      private var _SafeStr_8433:Boolean;
      
      public function GuestRoomDoorbell(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:_SafeCls_2172, param2:Point = null, param3:Boolean = false) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6743 = param1;
         _SafeStr_8433 = param3;
         createWindow();
         if(_window == null)
         {
            return;
         }
         if(param2 != null)
         {
            param2.offset(-_window.width / 2,-_window.height / 2);
            _window.setGlobalPosition(param2);
         }
         _window.visible = true;
         _window.activate();
         var _loc4_:ITextWindow = _window.findChildByName("room_name") as ITextWindow;
         if(_loc4_ != null)
         {
            _loc4_.text = param1.roomName;
         }
         if(_SafeStr_8433)
         {
            setText("info","${navigator.doorbell.waiting}");
            setText("cancel","${navigator.doorbell.button.cancel.entering}");
            showButton("ring",false);
         }
         else
         {
            setText("info","${navigator.doorbell.info}");
            setText("cancel","${generic.cancel}");
            showButton("ring",true);
         }
      }
      
      public function showWaiting() : void
      {
         show(_SafeStr_6743,null,true);
      }
      
      public function showNoAnswer() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = true;
         _window.activate();
         setText("info","${navigator.doorbell.no.answer}");
         showButton("ring",false);
      }
      
      private function showButton(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_2013 = _window.findChildByName(param1) as _SafeCls_2013;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.visible = param2;
      }
      
      private function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         var _loc2_:XmlAsset = _navigator.assets.getAssetByName("doorbell_xml") as XmlAsset;
         _window = _navigator.windowManager.buildFromXML(_loc2_.content as XML,2) as _SafeCls_2110;
         if(_window == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2013 = _window.findChildByName("ring") as _SafeCls_2013;
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",ringDoorbell);
         }
         var _loc3_:_SafeCls_1728 = _window.findChildByName("cancel_region");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",close);
         }
         var _loc1_:_SafeCls_1728 = _window.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",close);
         }
      }
      
      private function setText(param1:String, param2:String) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.caption = param2;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
         }
         _window = null;
         _navigator = null;
         _SafeStr_6743 = null;
      }
      
      private function ringDoorbell(param1:WindowMouseEvent) : void
      {
         _navigator.goToRoom(_SafeStr_6743.flatId,true);
         hide();
      }
      
      private function close(param1:WindowMouseEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_SafeStr_8433 && _navigator != null)
         {
            _navigator.send(new _SafeCls_2631());
         }
         _window.dispose();
         _window = null;
      }
      
      public function hide() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2631 = "_-11Y"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_6743 = "_-El"
 * @identifier _SafeStr_8433 = "_-xu"
 */
