package com.sulake.habbo.communication.demo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ErrorEvent;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.desktop.Clipboard;
   import flash.utils.ByteArray;
   import mx.utils.Base64Encoder;
   
   public class ErrorPopupCtrl extends _SafeCls_50
   {
      
      private var _localizationManager:_SafeCls_85;
      
      private var _windowManager:_SafeCls_63;
      
      private var _sessionData:ISessionDataManager;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _window:_SafeCls_2110;
      
      private var _doNotShowAgain:Boolean = false;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function ErrorPopupCtrl(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      private static function base64encode(param1:String) : String
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUTFBytes(param1);
         var _loc3_:Base64Encoder = new Base64Encoder();
         _loc3_.encodeBytes(_loc2_);
         return _loc3_.toString();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_4929 == null)
         {
            _SafeStr_4929 = _windowManager.buildModalDialogFromXML(XML(XmlAsset(assets.getAssetByName("error_popup")).content));
            _window = _SafeStr_4929.rootWindow as _SafeCls_2110;
            closeButton.addEventListener("WME_CLICK",onWindowCloseClicked);
            okButton.addEventListener("WME_CLICK",onWindowCloseClicked);
            copyButton.addEventListener("WME_CLICK",onCopyClicked);
         }
         _window.activate();
         _window.center();
      }
      
      private function onCopyClicked(param1:WindowMouseEvent) : void
      {
         Clipboard.generalClipboard.clear();
         Clipboard.generalClipboard.setData("air:text",errorInfoContents.text);
      }
      
      private function onWindowCloseClicked(param1:WindowMouseEvent) : void
      {
         _doNotShowAgain = doNotShowCheckbox.isSelected;
         destroyWindow();
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_4929 != null)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      public function onError(param1:ErrorEvent, param2:Boolean) : void
      {
         if(_doNotShowAgain)
         {
            return;
         }
         createWindow();
         var _loc3_:Boolean = param2 && param1.error != null;
         errorInfoBorder.visible = _loc3_;
         closeButton.visible = _loc3_;
         messageText.text = param1.error?.message;
         _window.caption = "Error #" + param1.category;
         if(_loc3_)
         {
            errorInfoContents.text = base64encode(createErrorText(param1));
         }
         _window.height = contentList.height + 56;
      }
      
      public function createErrorText(param1:ErrorEvent) : String
      {
         return "Error ID: " + param1.error.errorID + "\n" + "Critical: " + param1.critical + "\n" + "Message: " + param1.message + "\n" + "User name: " + _sessionData.userName + "\n" + "User id:" + _sessionData.userId + "\n" + "Hotel: " + getProperty("environment.id") + "\n" + "---------------------" + "\n\n" + param1.error.getStackTrace();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         if(_window)
         {
            destroyWindow();
         }
         _windowManager = null;
         _localizationManager = null;
         _doNotShowAgain = false;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get contentList() : IItemListWindow
      {
         return _window.findChildByName("content_list") as IItemListWindow;
      }
      
      public function get messageText() : ITextWindow
      {
         return _window.findChildByName("error_msg_text") as ITextWindow;
      }
      
      public function get errorInfoBorder() : _SafeCls_2254
      {
         return _window.findChildByName("error_info_border") as _SafeCls_2254;
      }
      
      public function get errorInfoContents() : ITextFieldWindow
      {
         return _window.findChildByName("error_info_contents") as ITextFieldWindow;
      }
      
      public function get doNotShowCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("do_not_show_cbx") as _SafeCls_1857;
      }
      
      public function get okButton() : _SafeCls_2013
      {
         return _window.findChildByName("ok_button") as _SafeCls_2013;
      }
      
      public function get copyButton() : _SafeCls_2013
      {
         return _window.findChildByName("copy_button") as _SafeCls_2013;
      }
      
      public function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close") as _SafeCls_1728;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5769 = "_-P3"
 */
