package com.sulake.habbo.communication.demo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.*;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.communication.login.ILoginViewer;
   import com.sulake.habbo.communication.login._SafeCls_79;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1883 extends EventDispatcherWrapper implements ILoginViewer
   {
      
      public static const INIT_LOGIN:String = "INIT_LOGIN";
      
      public static const AVATAR_SELECTED:String = "AVATAR_SELECTED";
      
      public static const ENVIRONMENT_SELECTED:String = "ENVIRONMENT_SELECTED";
      
      private var _SafeStr_6388:_SafeCls_49;
      
      private var _SafeStr_8765:_SafeCls_63;
      
      private var _SafeStr_8693:_SafeCls_76;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_9666:Boolean = false;
      
      public var name:String = "";
      
      public var password:String = "";
      
      private var _defaultPropertyValues:Dictionary;
      
      private var _SafeStr_9716:_SafeCls_1728;
      
      private var _SafeStr_5604:_SafeCls_2013;
      
      private var _SafeStr_5225:ITextFieldWindow;
      
      private var _SafeStr_5908:ITextFieldWindow;
      
      private var _SafeStr_5084:_SafeCls_2717;
      
      private var _SafeStr_7521:int;
      
      private var _SafeStr_6662:Vector.<AvatarData>;
      
      private var _SafeStr_9848:AvatarData;
      
      public function _SafeCls_1883(param1:_SafeCls_49, param2:_SafeCls_76, param3:_SafeCls_63)
      {
         super();
         _SafeStr_6388 = param1;
         _SafeStr_8693 = param2;
         _SafeStr_8765 = param3;
         _defaultPropertyValues = new Dictionary();
         _SafeStr_4929 = getModalXmlWindow("login_window",_SafeStr_8693,_SafeStr_8765,"");
         _window = _SafeStr_4929.rootWindow as _SafeCls_1828;
         createWindow();
      }
      
      public static function getModalXmlWindow(param1:String, param2:_SafeCls_76, param3:_SafeCls_63, param4:String = "_xml") : IModalDialog
      {
         var _loc7_:_SafeCls_1742 = null;
         var _loc5_:XmlAsset = null;
         var _loc6_:IModalDialog = null;
         try
         {
            _loc7_ = param2.getAssetByName(param1 + param4);
            _loc5_ = XmlAsset(_loc7_);
            _loc6_ = param3.buildModalDialogFromXML(XML(_loc5_.content));
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("Communication","Failed to build modal window " + param1 + "_xml, " + _loc7_ + "!");
            throw e;
         }
         return _loc6_;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_7521;
      }
      
      public function get selectedAccount() : AvatarData
      {
         return _SafeStr_9848;
      }
      
      public function get selectedEnvironment() : String
      {
         return _SafeStr_5084.selectedEnvironment;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_4929)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
         if(_SafeStr_5084)
         {
            _SafeStr_5084.removeEventListener("ENVIRONMENT_SELECTED_EVENT",onEnvironmentSelected);
            _SafeStr_5084.dispose();
            _SafeStr_5084 = null;
         }
         _defaultPropertyValues = null;
      }
      
      public function closeLoginWindow() : void
      {
         if(_SafeStr_4929)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      public function get useWebApi() : Boolean
      {
         var _loc1_:ISelectableWindow = _window.findChildByName("useTicket") as ISelectableWindow;
         if(_loc1_ != null)
         {
            return _loc1_.isSelected;
         }
         return false;
      }
      
      public function get useExistingSession() : Boolean
      {
         return false;
      }
      
      private function createWindow() : void
      {
         _window.center();
         _window.caption += " (air)";
         _window.findChildByName("useExistingSession").disable();
         _window.findChildByName("useExistingSession").blend = 0.5;
         _SafeStr_5604 = _window.findChildByName("login_btn") as _SafeCls_2013;
         _SafeStr_5225 = _window.findChildByName("name_field") as ITextFieldWindow;
         _SafeStr_5908 = _window.findChildByName("pwd_field") as ITextFieldWindow;
         var _loc3_:String = CommunicationUtils.readSOLString("environment");
         _SafeStr_5604.addEventListener("WME_CLICK",windowEventProcessor);
         _SafeStr_5604.caption = _loc3_ == null ? "Select environment above" : "Initializing (" + _loc3_ + ")";
         _SafeStr_5604.disable();
         if(_SafeStr_5225 != null)
         {
            _SafeStr_5225.textBackground = true;
            _SafeStr_5225.textBackgroundColor = 16777215;
            _SafeStr_5225.text = CommunicationUtils.readSOLString("login");
            _SafeStr_5225.focus();
            _SafeStr_5225.setSelection(_SafeStr_5225.text.length,_SafeStr_5225.text.length);
            _SafeStr_5225.addEventListener("WKE_KEY_UP",windowEventProcessor);
         }
         if(_SafeStr_5908 != null)
         {
            _SafeStr_5908.textBackground = true;
            _SafeStr_5908.textBackgroundColor = 16777215;
            _SafeStr_5908.text = CommunicationUtils.restorePassword();
            _SafeStr_5908.addEventListener("WKE_KEY_UP",windowEventProcessor);
         }
         var _loc2_:ISelectableWindow = _window.findChildByName("useTicket") as ISelectableWindow;
         _loc2_.addEventListener("WME_CLICK",windowEventProcessorCheckbox);
         if(_loc2_)
         {
            _loc2_.select();
         }
         var _loc1_:ISelectableWindow = _window.findChildByName("useExistingSession") as ISelectableWindow;
         if(_loc1_)
         {
            _loc1_.unselect();
         }
         if(_SafeStr_6388.getBoolean("try.existing.session"))
         {
            _SafeStr_9666 = true;
            _window.visible = false;
            windowEventProcessor(_SafeCls_1884.allocate("WE_OK",_window,null,false));
         }
         var _loc4_:IItemListWindow = _window.findChildByName("list") as IItemListWindow;
         _SafeStr_9716 = _loc4_.removeListItemAt(0);
         _SafeStr_5084 = new _SafeCls_2717(_window.findChildByName("environment_list") as _SafeCls_2568,_SafeStr_6388,_SafeStr_8765,_SafeStr_8693);
         _SafeStr_5084.addEventListener("ENVIRONMENT_SELECTED_EVENT",onEnvironmentSelected);
      }
      
      private function onEnvironmentSelected(param1:Event = null) : void
      {
         dispatchEvent(new Event("ENVIRONMENT_SELECTED"));
         _SafeStr_5604.disable();
         _SafeStr_5604.caption = "Initializing (" + _SafeStr_5084.selectedEnvironment + ")";
         showInfoMessage("Initializing Web Api connection to (" + _SafeStr_5084.getEnvironmentName(_SafeStr_5084.selectedEnvironment) + ")");
      }
      
      public function populateUserList(param1:_SafeCls_481) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc4_:int = 0;
         var _loc5_:IItemListWindow = _window.findChildByName("list") as IItemListWindow;
         if(!_loc5_)
         {
            return;
         }
         _window.findChildByName("users_info").visible = false;
         var _loc2_:_SafeCls_1728 = _SafeStr_9716.clone();
         _loc2_.procedure = listEventHandler;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = _loc2_.clone();
            _loc3_.id = param1.getKey(_loc4_);
            _loc3_.caption = param1.getWithIndex(_loc4_);
            _loc5_.addListItem(_loc3_);
            _loc4_++;
         }
         _loc2_.dispose();
      }
      
      public function displayResults(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.findChildByName("text002") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.text = param1;
         }
      }
      
      private function handleKeyUp(param1:WindowKeyboardEvent) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc4_:String = null;
         var _loc5_:ITextFieldWindow = null;
         var _loc2_:ITextFieldWindow = null;
         var _loc7_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc7_.ctrlKey)
         {
            _loc3_ = _loc7_.keyCode - 49;
            if(_loc3_ >= 0 && _loc3_ < 10)
            {
               _loc6_ = _SafeStr_6388.getProperty("login.user." + _loc3_ + ".name");
               _loc4_ = _SafeStr_6388.getProperty("login.user." + _loc3_ + ".pass");
               _loc5_ = _window.findChildByName("name_field") as ITextFieldWindow;
               _loc2_ = _window.findChildByName("pwd_field") as ITextFieldWindow;
               if(_loc6_ != "")
               {
                  _loc5_.caption = _loc6_;
               }
               if(_loc4_ != "")
               {
                  _loc2_.caption = _loc4_;
               }
               _loc5_.setSelection(_loc5_.text.length,_loc5_.text.length);
               if(_loc7_.cancelable)
               {
                  _loc7_.preventDefault();
                  _loc7_.preventWindowOperation();
               }
               param1.stopImmediatePropagation();
               param1.stopPropagation();
            }
         }
      }
      
      private function windowEventProcessor(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
         if(param1.type == "WKE_KEY_UP")
         {
            handleKeyUp(param1 as WindowKeyboardEvent);
            if((param1 as WindowKeyboardEvent).keyCode != 13)
            {
               return;
            }
         }
         if(_SafeStr_5225 != null)
         {
            name = _SafeStr_5225.text;
         }
         if(_SafeStr_5908 != null)
         {
            password = _SafeStr_5908.text;
         }
         CommunicationUtils.writeSOLProperty("login",name);
         dispatchEvent(new Event("INIT_LOGIN"));
         _SafeStr_5604.disable();
      }
      
      private function windowEventProcessorCheckbox(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
         _SafeStr_5604.enable();
      }
      
      private function listEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(useWebApi)
         {
            _SafeStr_9848 = _SafeStr_6662[param2.id];
         }
         else
         {
            _SafeStr_7521 = _SafeStr_6662[param2.id].id;
         }
         dispatchEvent(new Event("AVATAR_SELECTED"));
      }
      
      public function showError(param1:int, param2:int, param3:String) : void
      {
         _window.findChildByName("users_info").caption = "Received error: " + param1 + " regarding message: " + param2;
      }
      
      private function showErrorMessage(param1:String) : void
      {
         _window.findChildByName("users_info").caption = "Error:\n\n" + param1;
      }
      
      private function showInfoMessage(param1:String) : void
      {
         _window.findChildByName("users_info").caption = param1;
      }
      
      public function showLoginScreen() : void
      {
      }
      
      public function showRegistrationError(param1:Object) : void
      {
         showErrorMessage("Registration error");
      }
      
      public function showInvalidLoginError(param1:Object) : void
      {
         showErrorMessage("Invalid login");
      }
      
      public function nameCheckResponse(param1:Object, param2:Boolean) : void
      {
      }
      
      public function showCaptchaError() : void
      {
         showErrorMessage("Captcha required, please add your IP to Housekeeping property to avoid this.");
      }
      
      public function showAccountError(param1:Object) : void
      {
         showErrorMessage("Error with account during login");
      }
      
      public function showLoadingScreen() : void
      {
         dispose();
      }
      
      public function saveLooksError(param1:Object) : void
      {
         showErrorMessage("Save looks error ");
      }
      
      public function showTOS() : void
      {
         showErrorMessage("Web-api wants to show Terms of Service");
      }
      
      public function environmentReady() : void
      {
         _SafeStr_5604.enable();
         _SafeStr_5604.caption = "Login (" + _SafeStr_5084.selectedEnvironment + ")";
         showInfoMessage("Web Api connection is established for (" + _SafeStr_5084.getEnvironmentName(_SafeStr_5084.selectedEnvironment) + "). Ready to connect.");
      }
      
      public function populateCharacterList(param1:Vector.<AvatarData>) : void
      {
         var _loc3_:AvatarData = null;
         _SafeStr_6662 = param1;
         var _loc6_:String = CommunicationUtils.readSOLString("useruniqueid");
         var _loc2_:_SafeCls_481 = new _SafeCls_481();
         var _loc4_:int = 0;
         for each(var _loc5_ in param1)
         {
            if(_loc5_.uniqueId == _loc6_)
            {
               _loc3_ = _loc5_;
            }
            _loc2_[_loc4_] = _loc5_.name;
            _loc4_++;
         }
         populateUserList(_loc2_);
      }
      
      public function showSelectAvatar(param1:Object) : void
      {
      }
      
      public function showPromoHabbos(param1:XML) : void
      {
      }
      
      public function showSelectRoom() : void
      {
      }
      
      public function showDisconnectedWithText(param1:int) : void
      {
         showErrorMessage("Hotel is closed");
      }
      
      public function showDisconnected(param1:int, param2:String) : void
      {
         showErrorMessage("Disconnected reason: " + param2 + " (" + param1 + ")");
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return _SafeStr_6388 ? _SafeStr_6388.getProperty(param1,param2) : "";
      }
      
      public function createCaptchaView() : _SafeCls_79
      {
         return undefined;
      }
      
      public function captchaReady() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_79 = "_-I2w"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1883 = "_-Z2i"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2568 = "_-I2q"
 * @identifier _SafeCls_2717 = "_-82B"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5084 = "_-91E"
 * @identifier _SafeStr_5225 = "_-S2b"
 * @identifier _SafeStr_5604 = "_-Q2m"
 * @identifier _SafeStr_5908 = "_-bI"
 * @identifier _SafeStr_6388 = "_-62i"
 * @identifier _SafeStr_6662 = "_-bh"
 * @identifier _SafeStr_7521 = "_-x1q"
 * @identifier _SafeStr_8693 = "_-71h"
 * @identifier _SafeStr_8765 = "_-il"
 * @identifier _SafeStr_9666 = "_-2T"
 * @identifier _SafeStr_9716 = "_-A1m"
 * @identifier _SafeStr_9848 = "_-Z3"
 */
