package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_3552;
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class SendMsgsCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static const TOPIC_ID_NOT_SELECTED:int = -999;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5301:int;
      
      private var _targetUserName:String;
      
      private var _SafeStr_7643:_SafeCls_3400;
      
      private var _frame:_SafeCls_2110;
      
      private var _msgSelect:_SafeCls_2308;
      
      private var _SafeStr_5389:ITextFieldWindow;
      
      private var _disposed:Boolean;
      
      private var _placeHolderMessage:Boolean = true;
      
      public function SendMsgsCtrl(param1:ModerationManager, param2:int, param3:String, param4:_SafeCls_3400)
      {
         super();
         _main = param1;
         _SafeStr_5301 = param2;
         _targetUserName = param3;
         _SafeStr_7643 = param4;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_2110(_main.getXmlWindow("send_msgs"));
         _frame.caption = "Msg To: " + _targetUserName;
         _frame.findChildByName("send_message_but").procedure = onSendMessageButton;
         _SafeStr_5389 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _SafeStr_5389.procedure = onInputClick;
         _msgSelect = _SafeCls_2308(_frame.findChildByName("msgTemplatesSelect"));
         prepareMessageSelection(_msgSelect);
         _msgSelect.procedure = onSelectTemplate;
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 2;
      }
      
      public function getId() : String
      {
         return _targetUserName;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
      
      private function prepareMessageSelection(param1:_SafeCls_2308) : void
      {
         _SafeCls_51.log("MSG TEMPLATES: " + _main.initMsg.messageTemplates.length);
         param1.populate(_main.initMsg.messageTemplates);
      }
      
      private function onSelectTemplate(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc3_:String = _main.initMsg.messageTemplates[_msgSelect.selection];
         if(_loc3_ != null)
         {
            _placeHolderMessage = false;
            _SafeStr_5389.text = _loc3_;
         }
      }
      
      private function onSendMessageButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_placeHolderMessage || _SafeStr_5389.text == "")
         {
            _main.windowManager.alert("Alert","You must input a message to the user",0,onAlertClose);
            return;
         }
         _SafeCls_51.log("Sending message...");
         _main.connection.send(new _SafeCls_3552(_SafeStr_5301,_SafeStr_5389.text,-999,_SafeStr_7643 != null ? _SafeStr_7643.issueId : -1));
         this.dispose();
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onInputClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_FOCUSED")
         {
            return;
         }
         if(_placeHolderMessage)
         {
            _SafeStr_5389.text = "";
            _placeHolderMessage = false;
         }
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
         _msgSelect = null;
         _SafeStr_5389 = null;
         _main = null;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3552 = "_-Z1t"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_5301 = "_-vW"
 * @identifier _SafeStr_5389 = "_-wE"
 * @identifier _SafeStr_7643 = "_-Y15"
 */
