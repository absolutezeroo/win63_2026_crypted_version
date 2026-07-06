package com.sulake.habbo.friendbar.popup
{
   import _SafePkg_1976._SafeCls_2409;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.friendbar._SafeCls_2268;
   import com.sulake.habbo.friendbar.view.AbstractView;
   import com.sulake.iid.IIDHabboCommunicationManager;
   
   public class HabboEpicPopupView extends AbstractView implements _SafeCls_2268
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _activeFrame:_SafeCls_1828;
      
      public function HabboEpicPopupView(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         })]);
      }
      
      override public function dispose() : void
      {
         if(_activeFrame != null)
         {
            _activeFrame.dispose();
            _activeFrame = null;
         }
         super.dispose();
      }
      
      override protected function initComponent() : void
      {
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2409(onEpicPopupMessageEvent));
      }
      
      private function onEpicPopupMessageEvent(param1:_SafeCls_2409) : void
      {
         showPopup(param1.getParser().imageUri);
      }
      
      public function showPopup(param1:String) : void
      {
         if(_activeFrame != null)
         {
            _activeFrame.dispose();
         }
         _activeFrame = _windowManager.buildFromXML(assets.getAssetByName("epic_popup_frame_xml").content as XML) as _SafeCls_1828;
         IStaticBitmapWrapperWindow(_activeFrame.findChildByName("content_static_bitmap")).assetUri = param1;
         _activeFrame.procedure = windowProc;
         _activeFrame.center();
      }
      
      private function windowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_activeFrame != null && param1.type == "WME_CLICK")
         {
            switch(param1.target.name)
            {
               case "close_button":
               case "header_button_close":
                  _activeFrame.dispose();
                  _activeFrame = null;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2268 = "_-xT"
 * @identifier _SafeCls_2409 = "_-F2A"
 * @identifier _SafePkg_1976 = "_-E5"
 */
