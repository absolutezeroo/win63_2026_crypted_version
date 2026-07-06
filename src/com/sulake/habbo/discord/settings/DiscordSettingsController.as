package com.sulake.habbo.discord.settings
{
   import _SafePkg_2989._SafeCls_2988;
   import _SafePkg_2989._SafeCls_3638;
   import _SafePkg_1917.DiscordPreferences;
   import _SafePkg_2939._SafeCls_2938;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.discord.HabboDiscordManager;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.utils.setTimeout;
   
   public class DiscordSettingsController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_1921
   {
      
      private static const _SafeStr_10799:int = 5000;
      
      private static const PREFERENCES_UNINITIALIZED:DiscordPreferences = new DiscordPreferences(0,false,false,false,false);
      
      private static const PREFERENCES_DEFAULT:DiscordPreferences = new DiscordPreferences(0,true,true,true,true);
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _SafeStr_4571:HabboDiscordManager;
      
      private var _SafeStr_4550:DiscordSettingsView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _preferences:DiscordPreferences = null;
      
      private var _SafeStr_5324:DiscordPreferences = null;
      
      private var _SafeStr_7683:Boolean;
      
      private var _checkedForPopup:Boolean;
      
      private var _SafeStr_8568:Boolean;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function DiscordSettingsController(param1:HabboDiscordManager, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _SafeStr_4571 = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_2938(onDiscordPreferences));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      private function onDiscordPreferences(param1:_SafeCls_2938) : void
      {
         _preferences = param1.preferences;
         _SafeStr_5324 = _preferences;
         if(_SafeStr_5324.version == 0)
         {
            _SafeStr_5324 = PREFERENCES_DEFAULT;
         }
         maybeShowPopup();
         _SafeStr_4571.tryUpdatePresence(true,true);
      }
      
      private function maybeShowPopup() : void
      {
         if(_checkedForPopup || _SafeStr_5324 == null || !_SafeStr_7683)
         {
            return;
         }
         _checkedForPopup = true;
         if(_SafeStr_5324.version >= preferenceGlobalVersion || _SafeStr_8568)
         {
            return;
         }
         setTimeout(function():void
         {
            if(!_SafeStr_8568)
            {
               showView();
            }
         },5000);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboConfigurationManager(),null,true)]);
      }
      
      public function onDiscordConnected() : void
      {
         _SafeStr_7683 = true;
         maybeShowPopup();
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         _communicationManager.connection.send(new _SafeCls_2988());
      }
      
      public function get linkPattern() : String
      {
         return "discord/settings/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 3)
         {
            return;
         }
         if(_loc2_[2] == "open")
         {
            showView();
         }
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function showView() : void
      {
         if(_SafeStr_5324 == null)
         {
            _SafeCls_51.log("Attempted to open DiscordSettingsView but didn\'t have preferences available");
            return;
         }
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new DiscordSettingsView(this,_windowManager);
         }
         _SafeStr_4550.initialize(_SafeStr_5324);
         _SafeStr_4550.show();
         _SafeStr_8568 = true;
      }
      
      public function hideView() : void
      {
         if(_SafeStr_4550 && _SafeStr_4550.isShowing())
         {
            _SafeStr_4550.hide();
         }
      }
      
      public function get preferenceGlobalVersion() : int
      {
         return getInteger("discord_activity.settings.version",1);
      }
      
      public function updatePreferences(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean) : void
      {
         _preferences = new DiscordPreferences(preferenceGlobalVersion,param1,param2,param3,param4);
         _SafeStr_5324 = _preferences;
         _communicationManager.connection.send(new _SafeCls_3638(preferenceGlobalVersion,param1,param2,param3,param4));
         _SafeStr_4571.tryUpdatePresence(true,true);
      }
      
      public function get preferences() : DiscordPreferences
      {
         if(_preferences == null)
         {
            return PREFERENCES_UNINITIALIZED;
         }
         return _preferences;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _windowManager = null;
         _localization = null;
         _SafeStr_4571 = null;
         _SafeStr_5324 = null;
         _preferences = null;
         _SafeStr_7683 = false;
         _checkedForPopup = false;
         context.removeLinkEventTracker(this);
         super.dispose();
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1921 = "_-vu"
 * @identifier _SafeCls_2938 = "_-G1z"
 * @identifier _SafeCls_2988 = "_-C10"
 * @identifier _SafeCls_3638 = "_-is"
 * @identifier _SafePkg_1917 = "_-lu"
 * @identifier _SafePkg_2939 = "_-n1q"
 * @identifier _SafePkg_2989 = "_-TZ"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_5324 = "_-S2T"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7683 = "_-p1i"
 * @identifier _SafeStr_8568 = "_-e1A"
 * @identifier _SafeStr_10799 = "_-oD"
 */
