package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_3834;
   import _SafePkg_2384._SafeCls_3481;
   import _SafePkg_2384._SafeCls_2494;
   import _SafePkg_2384._SafeCls_2569;
   import _SafePkg_2384._SafeCls_3552;
   import _SafePkg_2384._SafeCls_3959;
   import _SafePkg_2384._SafeCls_3651;
   import _SafePkg_2231._SafeCls_3400;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_3685;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.utils.StringUtil;
   
   public class ModActionCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var _SafeStr_4849:Array;
      
      private static var _SafeStr_7209:_SafeCls_481;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5301:int;
      
      private var _targetUserName:String;
      
      private var _SafeStr_7643:_SafeCls_3400;
      
      private var _frame:_SafeCls_2110;
      
      private var _topicDropdown:_SafeCls_2308;
      
      private var _SafeStr_7296:Array;
      
      private var _actionTypeDropdown:_SafeCls_2308;
      
      private var _SafeStr_5389:ITextFieldWindow;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6849:UserInfoCtrl;
      
      public function ModActionCtrl(param1:ModerationManager, param2:int, param3:String, param4:_SafeCls_3400, param5:UserInfoCtrl)
      {
         super();
         _main = param1;
         _SafeStr_5301 = param2;
         _targetUserName = param3;
         _SafeStr_7643 = param4;
         _SafeStr_6849 = param5;
         if(_SafeStr_4849 == null)
         {
            _SafeStr_4849 = [];
            _SafeStr_4849.push(new ModActionDefinition(1,"Alert",1,1,0));
            _SafeStr_4849.push(new ModActionDefinition(2,"Mute 1h",2,2,0));
            _SafeStr_4849.push(new ModActionDefinition(3,"Ban 18h",3,3,0));
            _SafeStr_4849.push(new ModActionDefinition(4,"Ban 7 days",3,4,0));
            _SafeStr_4849.push(new ModActionDefinition(5,"Ban 30 days (step 1)",3,5,0));
            _SafeStr_4849.push(new ModActionDefinition(7,"Ban 30 days (step 2)",3,7,0));
            _SafeStr_4849.push(new ModActionDefinition(6,"Ban 100 years",3,6,0));
            _SafeStr_4849.push(new ModActionDefinition(106,"Ban avatar-only 100 years",3,6,0));
            _SafeStr_4849.push(new ModActionDefinition(101,"Kick",4,0,0));
            _SafeStr_4849.push(new ModActionDefinition(102,"Lock trade 1 week",5,0,168));
            _SafeStr_4849.push(new ModActionDefinition(104,"Lock trade permanent",5,0,876000));
            _SafeStr_4849.push(new ModActionDefinition(105,"Message",6,0,0));
         }
         _main.issueManager.addModActionView(_SafeStr_5301,this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_2110(_main.getXmlWindow("modact_summary"));
         _frame.caption = "Mod action on: " + _targetUserName;
         _frame.findChildByName("custom_sanction_button").procedure = onCustomSanctionButton;
         _SafeStr_5389 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _frame.findChildByName("default_sanction_button").procedure = onDefaultSanctionButton;
         _frame.findChildByName("default_sanction_button").disable();
         initializeTopicToSanctionTypeMapping();
         initializeTopicDropdown();
         initializeActionTypeDropdown();
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 7;
      }
      
      public function getId() : String
      {
         return _targetUserName;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
      
      private function logEvent(param1:String, param2:String = "") : void
      {
         if(_SafeStr_6849 != null)
         {
            _SafeStr_6849.logEvent(param1,param2);
         }
      }
      
      private function trackAction(param1:String) : void
      {
         if(_SafeStr_6849 != null && !_SafeStr_6849.disposed)
         {
            _SafeStr_6849.trackAction("modAction_" + param1);
         }
      }
      
      private function initializeTopicToSanctionTypeMapping() : void
      {
         var _loc2_:String = null;
         var _loc6_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         if(_SafeStr_7209 == null)
         {
            _SafeStr_7209 = new _SafeCls_481();
            _loc2_ = _main.getProperty("cfh.topic_id.to.sanction_type_id");
            if(_loc2_ != null)
            {
               _loc6_ = _loc2_.split(",");
               _loc3_ = 0;
               while(_loc3_ < _loc6_.length)
               {
                  _loc4_ = _loc6_[_loc3_].split("=");
                  if(_loc4_.length == 2)
                  {
                     _loc1_ = parseInt(String(_loc4_[0]));
                     _loc5_ = parseInt(String(_loc4_[1]));
                     _SafeStr_7209.add(_loc1_,_loc5_);
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      private function initializeTopicDropdown() : void
      {
         _topicDropdown = _SafeCls_2308(_frame.findChildByName("cfh_topics"));
         _topicDropdown.addEventListener("WE_SELECTED",refreshSanctionDataForSelectedTopic);
         _SafeStr_7296 = [];
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         for each(var _loc4_ in _main.issueManager.getCfhTopics())
         {
            for each(var _loc3_ in _loc4_.topics)
            {
               _loc1_[_loc2_] = "${help.cfh.topic." + _loc3_.id + "}";
               _SafeStr_7296[_loc2_] = _loc3_.id;
               _loc2_++;
            }
         }
         _topicDropdown.populate(_loc1_);
      }
      
      private function refreshSanctionDataForSelectedTopic(param1:_SafeCls_1884) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = _topicDropdown.selection;
         var _loc2_:int = int(_SafeStr_7296[_loc5_]);
         var _loc3_:int = _SafeStr_7209.getValue(_loc2_);
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_7209.getValue(0);
         }
         if(_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < _SafeStr_4849.length)
            {
               if(_SafeStr_4849[_loc4_].actionId == _loc3_)
               {
                  _actionTypeDropdown.selection = _loc4_;
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _actionTypeDropdown.selection = -1;
         }
         _main.issueManager.requestSanctionDataForAccount(_SafeStr_5301,_loc2_);
      }
      
      public function showDefaultSanction(param1:int, param2:String) : void
      {
         if(_frame == null || param1 != _SafeStr_5301)
         {
            return;
         }
         var _loc3_:ITextWindow = _frame.findChildByName("default_sanction_label") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = param2;
         }
         _frame.findChildByName("default_sanction_button").enable();
      }
      
      private function initializeActionTypeDropdown() : void
      {
         _actionTypeDropdown = _SafeCls_2308(_frame.findChildByName("sanction_type"));
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_4849)
         {
            _loc1_.push(_loc2_.name);
         }
         _actionTypeDropdown.populate(_loc1_);
      }
      
      private function onDefaultSanctionButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_topicDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a topic.",0,onAlertClose);
            return;
         }
         _SafeCls_51.log("Giving default sanction...");
         trackAction("defaultAction");
         logEvent("action.default");
         var _loc3_:int = int(_SafeStr_7296[_topicDropdown.selection]);
         _main.connection.send(new _SafeCls_2494(_SafeStr_5301,_loc3_,_SafeStr_5389.text,getIssueId()));
         dispose();
      }
      
      private function onCustomSanctionButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc6_:Boolean = false;
         var _loc3_:int = 0;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_topicDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a topic.",0,onAlertClose);
            return;
         }
         if(_actionTypeDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a sanction.",0,onAlertClose);
            return;
         }
         var _loc4_:int = int(_SafeStr_7296[_topicDropdown.selection]);
         var _loc5_:ModActionDefinition;
         switch((_loc5_ = _SafeStr_4849[_actionTypeDropdown.selection]).actionType - 1)
         {
            case 0:
               if(!_main.initMsg.alertPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("sendCaution");
               _main.connection.send(new _SafeCls_3481(_SafeStr_5301,_SafeStr_5389.text,_loc4_,getIssueId()));
               break;
            case 1:
               trackAction("mute");
               _main.connection.send(new _SafeCls_2569(_SafeStr_5301,_SafeStr_5389.text,_loc4_,getIssueId()));
               break;
            case 2:
               if(!_main.initMsg.banPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("ban");
               _loc6_ = _loc5_.actionId == 106;
               _main.connection.send(new _SafeCls_3959(_SafeStr_5301,_SafeStr_5389.text,_loc4_,_loc5_.sanctionTypeId,_loc6_,getIssueId()));
               break;
            case 3:
               if(!_main.initMsg.kickPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("kick");
               _main.connection.send(new _SafeCls_3834(_SafeStr_5301,_SafeStr_5389.text,_loc4_,getIssueId()));
               break;
            case 4:
               trackAction("trading_lock");
               _loc3_ = _loc5_.actionLengthHours * 60;
               _main.connection.send(new _SafeCls_3651(_SafeStr_5301,_SafeStr_5389.text,_loc3_,_loc4_,getIssueId()));
               break;
            case 5:
               if(StringUtil.isEmpty(_SafeStr_5389.text))
               {
                  _main.windowManager.alert("Alert","Please write a message to user.",0,onAlertClose);
                  return;
               }
               trackAction("sendCaution");
               _main.connection.send(new _SafeCls_3552(_SafeStr_5301,_SafeStr_5389.text,_loc4_,getIssueId()));
         }
         logEvent("action.custom","unknown");
         dispose();
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("close");
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _topicDropdown = null;
         _SafeStr_5389 = null;
         _main.issueManager.removeModActionView(_SafeStr_5301);
         _main = null;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
      
      private function getIssueId() : int
      {
         return _SafeStr_7643 != null ? _SafeStr_7643.issueId : -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2494 = "_-I1c"
 * @identifier _SafeCls_2569 = "_-Y2f"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3481 = "_-5a"
 * @identifier _SafeCls_3552 = "_-Z1t"
 * @identifier _SafeCls_3651 = "_-hJ"
 * @identifier _SafeCls_3685 = "_-g5"
 * @identifier _SafeCls_3834 = "_-52k"
 * @identifier _SafeCls_3959 = "_-cf"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4849 = "_-yE"
 * @identifier _SafeStr_5301 = "_-vW"
 * @identifier _SafeStr_5389 = "_-wE"
 * @identifier _SafeStr_6849 = "_-dQ"
 * @identifier _SafeStr_7209 = "_-KF"
 * @identifier _SafeStr_7296 = "_-X2S"
 * @identifier _SafeStr_7643 = "_-Y15"
 */
