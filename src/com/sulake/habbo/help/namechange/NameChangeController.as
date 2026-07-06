package com.sulake.habbo.help.namechange
{
   import _SafePkg_1731._SafeCls_2306;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_1869._SafeCls_3035;
   import _SafePkg_1869._SafeCls_1868;
   import _SafePkg_2781._SafeCls_3913;
   import _SafePkg_2781._SafeCls_3569;
   import _SafePkg_1891._SafeCls_1890;
   import _SafePkg_1759._SafeCls_3600;
   import _SafePkg_1759._SafeCls_2167;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.help.HabboHelp;
   import com.sulake.habbo.help.INameChangeUI;
   import com.sulake.habbo.help.enum.HabboHelpTutorialEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class NameChangeController implements INameChangeUI, _SafeCls_47
   {
      
      public static const NAME_CHANGE:String = "TUI_NAME_VIEW";
      
      private var _disposed:Boolean;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_4886:NameChangeView;
      
      private var _ownUserName:String;
      
      private var _SafeStr_8762:int;
      
      public function NameChangeController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2306(onUserNameChange));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3600(onCheckUserNameResult));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2167(onChangeUserNameResult));
      }
      
      public function get help() : HabboHelp
      {
         return _habboHelp;
      }
      
      public function get assets() : _SafeCls_76
      {
         return _habboHelp.assets;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _habboHelp.localization;
      }
      
      public function get myName() : String
      {
         return _ownUserName;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            disposeView();
            if(_habboHelp)
            {
               _habboHelp = null;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showView() : void
      {
         if(_SafeStr_4886 == null || _SafeStr_4886.disposed)
         {
            _SafeStr_4886 = new NameChangeView(this);
         }
         _SafeStr_4886.showMainView();
         prepareForTutorial();
      }
      
      public function buildXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728
      {
         if(_habboHelp.assets == null)
         {
            return null;
         }
         var _loc3_:XmlAsset = XmlAsset(_habboHelp.assets.getAssetByName(param1 + "_xml"));
         if(_loc3_ == null || _habboHelp.windowManager == null)
         {
            return null;
         }
         return _habboHelp.windowManager.buildFromXML(XML(_loc3_.content),param2);
      }
      
      private function disposeWindow(param1:_SafeCls_1884 = null) : void
      {
      }
      
      public function disposeView() : void
      {
         if(_SafeStr_4886 != null)
         {
            _SafeStr_4886.dispose();
            _SafeStr_4886 = null;
         }
         disposeWindow();
      }
      
      public function hideView() : void
      {
         if(_SafeStr_4886 != null)
         {
            _SafeStr_4886.dispose();
            _SafeStr_4886 = null;
         }
      }
      
      public function setRoomSessionStatus(param1:Boolean) : void
      {
         if(param1 == false)
         {
            disposeView();
         }
      }
      
      public function prepareForTutorial() : void
      {
         if(_habboHelp == null || _habboHelp.events == null)
         {
            return;
         }
         _habboHelp.events.dispatchEvent(new HabboHelpTutorialEvent("HHTPNUFWE_AVATAR_TUTORIAL_START"));
      }
      
      public function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:String = param1.type;
         if("WME_CLICK" === _loc3_)
         {
            if(param2.name == "header_button_close")
            {
               disposeView();
            }
         }
      }
      
      public function changeName(param1:String) : void
      {
         disposeWindow();
         _habboHelp.sendMessage(new _SafeCls_3913(param1));
      }
      
      public function checkName(param1:String) : void
      {
         disposeWindow();
         _habboHelp.sendMessage(new _SafeCls_3569(param1));
      }
      
      public function onUserNameChanged(param1:String) : void
      {
         var name:String = param1;
         if(!_habboHelp || !_habboHelp.localization || !_habboHelp.windowManager)
         {
            return;
         }
         _habboHelp.localization.registerParameter("help.tutorial.name.changed","name",name);
         _habboHelp.windowManager.alert("${generic.notice}","${help.tutorial.name.changed}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         });
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_2167) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1868 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.resultCode == _SafeCls_2167._SafeStr_6694)
         {
            onUserNameChanged(_loc2_.name);
            hideView();
         }
         else if(_SafeStr_4886)
         {
            _SafeStr_4886.setNameNotAvailableView(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
         }
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_3600) : void
      {
         if(!param1 || !_SafeStr_4886)
         {
            return;
         }
         var _loc2_:_SafeCls_3035 = param1.getParser();
         if(_loc2_.resultCode == _SafeCls_2167._SafeStr_6694)
         {
            _SafeStr_4886.checkedName = _loc2_.name;
         }
         else
         {
            _SafeStr_4886.setNameNotAvailableView(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = _SafeCls_1924(param1).getParser();
         _SafeStr_8762 = _loc2_.id;
         _ownUserName = _loc2_.name;
      }
      
      private function onUserNameChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1890 = _SafeCls_2306(param1).getParser();
         if(_SafeStr_8762 == _loc2_.webId)
         {
            _ownUserName = _loc2_.newName;
         }
      }
      
      public function get ownUserName() : String
      {
         return _ownUserName;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_8762;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1868 = "_-J1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1890 = "_-D2w"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_2167 = "_-R2Q"
 * @identifier _SafeCls_2306 = "_-V2V"
 * @identifier _SafeCls_3035 = "_-H1K"
 * @identifier _SafeCls_3569 = "_-h1P"
 * @identifier _SafeCls_3600 = "_-K2s"
 * @identifier _SafeCls_3913 = "_-G9"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_2781 = "_-I13"
 * @identifier _SafeStr_4886 = "_-R2S"
 * @identifier _SafeStr_6694 = "_-J1p"
 * @identifier _SafeStr_8762 = "_-jP"
 */
