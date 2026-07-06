package com.sulake.habbo.catalog.earnings
{
   import _SafePkg_3468._SafeCls_3776;
   import _SafePkg_3468._SafeCls_3503;
   import _SafePkg_3468._SafeCls_3467;
   import _SafePkg_3664._SafeCls_3778;
   import _SafePkg_3664._SafeCls_3912;
   import _SafePkg_3664._SafeCls_3663;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class EarningsController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_1750
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _notifications:_SafeCls_180;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_4550:EarningsView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_8899:Boolean = true;
      
      private var _SafeStr_5992:Boolean = false;
      
      public function EarningsController(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_3663(onIncomeRewardStatusMessageEvent));
         addMessageEvent(new _SafeCls_3778(onIncomeRewardClaimResponseMessageEvent));
         addMessageEvent(new _SafeCls_3912(onIncomeRewardNotificationMessageEvent));
         context.addLinkEventTracker(this);
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function onIncomeRewardStatusMessageEvent(param1:_SafeCls_3663) : void
      {
         var _loc3_:_SafeCls_3503 = param1.getParser();
         if(_SafeStr_4550 && !_SafeStr_4550.disposed)
         {
            _SafeStr_4550.onIncomeRewardDataReceived(_loc3_.data);
         }
         if(_SafeStr_8899)
         {
            _SafeStr_8899 = false;
            for each(var _loc2_ in _loc3_.data)
            {
               if(_loc2_.rewardType != 0 && _loc2_.amount > 0)
               {
                  _SafeStr_5992 = true;
                  break;
               }
            }
            if(_SafeStr_5992)
            {
               _toolbar.refreshPurseAreaIndicators();
            }
         }
      }
      
      private function onIncomeRewardClaimResponseMessageEvent(param1:_SafeCls_3778) : void
      {
         var _loc2_:_SafeCls_3467 = null;
         if(_SafeStr_4550 && !_SafeStr_4550.disposed)
         {
            _loc2_ = param1.getParser();
            _SafeStr_4550.onIncomeRewardClaimResponse(_loc2_.rewardCategory,_loc2_.result);
         }
      }
      
      private function onIncomeRewardNotificationMessageEvent(param1:_SafeCls_3912) : void
      {
         _notifications.addItem("${notification.earning.new}","earning",null,"habboUI/open/vault");
         if(_SafeStr_4550)
         {
            _sessionDataManager.getIncomeRewardStatus();
         }
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            _SafeStr_5992 = true;
            _toolbar.refreshPurseAreaIndicators();
         }
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function openCatalogue() : void
      {
         context.createLinkEvent("catalog/open");
      }
      
      public function get linkPattern() : String
      {
         return "habboUI/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 3)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            var _loc3_:* = _loc2_[2];
            if("vault" === _loc3_)
            {
               showEarnings();
            }
         }
      }
      
      public function withdrawVaultCredits() : void
      {
         _sessionDataManager.withdrawCreditVault();
      }
      
      public function claimReward(param1:int) : void
      {
         _sessionDataManager.claimReward(param1);
      }
      
      private function showEarnings() : void
      {
         if(_SafeStr_5992)
         {
            _SafeStr_5992 = false;
            _toolbar.refreshPurseAreaIndicators();
         }
         _sessionDataManager.getIncomeRewardStatus();
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            _SafeStr_4550 = new EarningsView(this,_windowManager);
         }
      }
      
      public function get showingIndicator() : Boolean
      {
         return _SafeStr_5992;
      }
      
      public function removeView() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      override public function dispose() : void
      {
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         removeView();
         _messageEvents = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_1750 = "_-R1k"
 * @identifier _SafeCls_3467 = "_-f1Y"
 * @identifier _SafeCls_3503 = "_-c1z"
 * @identifier _SafeCls_3663 = "_-v1Y"
 * @identifier _SafeCls_3776 = "_-U19"
 * @identifier _SafeCls_3778 = "_-T2V"
 * @identifier _SafeCls_3912 = "_-t1Y"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafePkg_3664 = "_-Or"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5992 = "_-C1r"
 * @identifier _SafeStr_8899 = "_-5I"
 */
