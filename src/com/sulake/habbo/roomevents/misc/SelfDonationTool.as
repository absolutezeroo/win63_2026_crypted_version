package com.sulake.habbo.roomevents.misc
{
   import _SafePkg_2482.SelfDonationResultMessageEvent;
   import _SafePkg_3706._SafeCls_3705;
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_3987._SafeCls_3986;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_trading.UbuntuPresetManager;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.iid.IIDHabboCommunicationManager;
   
   public class SelfDonationTool extends _SafeCls_50 implements ILinkEventTracker, ISelfDonationTool
   {
      
      private static const ALLOWED_ENVIRONMENT_IDS:Array = ["s1","s2","d63","dev","local"];
      
      private var _communication:_SafeCls_73;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_4640:PresetManager;
      
      private var _SafeStr_4550:SelfDonationToolView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function SelfDonationTool(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _SafeStr_4640 = new UbuntuPresetManager(param1);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         },true)]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new SelfDonationResultMessageEvent(onSelfDonationResult));
         for each(var _loc1_ in _messageEvents)
         {
            addMessageEvent(_loc1_);
         }
      }
      
      public function get linkPattern() : String
      {
         return "selfdonation/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            open();
         }
      }
      
      public function open() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         if(!isSandboxEnvironment)
         {
            return;
         }
         ensureView();
         _SafeStr_4550.showTool();
      }
      
      internal function onDonate(param1:ChestItemType, param2:int) : void
      {
         var _loc3_:String = validate(param1,param2);
         if(_loc3_ != null)
         {
            _roomEvents.windowManager.alert("${wiredfurni.error.title}",_loc3_,0,null);
            return;
         }
         if(_communication == null || _communication.connection == null)
         {
            _roomEvents.windowManager.alert("${wiredfurni.error.title}",localization.getLocalization("selfdonation.no_connection","Connection is not ready yet."),0,null);
            return;
         }
         _communication.connection.send(new _SafeCls_3986(param1.isWallItem,param1.typeId,param1.legacyPosterId,param2));
      }
      
      private function onSelfDonationResult(param1:SelfDonationResultMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc2_:_SafeCls_3705 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_.resultCode)
         {
            case 0:
               _loc3_ = "selfdonation.result.success";
               _loc6_ = "selfdonation.success";
               break;
            case 1:
               _loc3_ = "selfdonation.result.not_allowed";
               _loc6_ = "selfdonation.fail";
               break;
            default:
               _loc3_ = "selfdonation.result.failed";
               _loc6_ = "selfdonation.fail";
         }
         var _loc4_:String = localization.getLocalization(_loc6_,_loc6_);
         var _loc5_:String = localization.getLocalization(_loc3_,_loc3_);
         _roomEvents.windowManager.alert(_loc4_,_loc5_,0,null);
      }
      
      private function validate(param1:ChestItemType, param2:int) : String
      {
         if(!isSandboxEnvironment)
         {
            return sandboxWarningText;
         }
         if(param1 == null)
         {
            return localization.getLocalization("selfdonation.select_item","Select a furniture item first.");
         }
         if(param2 < 1 || param2 > 500)
         {
            return localization.getLocalizationWithParams("selfdonation.invalid_amount","Please enter an amount between 1 and %max%.","max",500);
         }
         var _loc3_:_SafeCls_2302 = getFurnitureData(param1);
         if(_loc3_ == null)
         {
            return localization.getLocalization("selfdonation.invalid_item","This item cannot be donated from the sandbox tool.");
         }
         return null;
      }
      
      private function getFurnitureData(param1:ChestItemType) : _SafeCls_2302
      {
         if(_roomEvents == null || _roomEvents.sessionDataManager == null || param1 == null)
         {
            return null;
         }
         if(param1.isWallItem)
         {
            return _roomEvents.sessionDataManager.getWallItemData(param1.typeId);
         }
         return _roomEvents.sessionDataManager.getFloorItemData(param1.typeId);
      }
      
      private function ensureView() : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new SelfDonationToolView(this,_SafeStr_4640);
         }
      }
      
      private function get sandboxWarningText() : String
      {
         return localization.getLocalization("selfdonation.sandbox_only","Self donation only works in the sandbox environment.");
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      private function get localization() : _SafeCls_85
      {
         return _roomEvents.localization;
      }
      
      public function get isSandboxEnvironment() : Boolean
      {
         var _loc1_:String = getProperty("environment.id");
         return ALLOWED_ENVIRONMENT_IDS.indexOf(_loc1_) != -1;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_4640 = null;
         _roomEvents = null;
         _communication = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(_communication != null)
         {
            _communication.addHabboConnectionMessageEvent(param1);
         }
      }
      
      private function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(_communication != null)
         {
            _communication.removeHabboConnectionMessageEvent(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3705 = "_-Ko"
 * @identifier _SafeCls_3986 = "_-61m"
 * @identifier _SafePkg_2482 = "_-I7"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafePkg_3706 = "_-L2z"
 * @identifier _SafePkg_3987 = "_-o1g"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_5769 = "_-P3"
 */
