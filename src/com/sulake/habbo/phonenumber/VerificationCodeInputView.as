package com.sulake.habbo.phonenumber
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class VerificationCodeInputView
   {
      
      private static const INPUT_MAX_CHARS:int = 10;
      
      private var _SafeStr_4617:HabboPhoneNumber;
      
      private var _window:_SafeCls_2110;
      
      private var _inputTextNeedsClearing:Boolean = true;
      
      private var _SafeStr_5348:Timer;
      
      public function VerificationCodeInputView(param1:HabboPhoneNumber)
      {
         super();
         _SafeStr_4617 = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5348)
         {
            _SafeStr_5348.reset();
            _SafeStr_5348 = null;
         }
         _SafeStr_4617 = null;
      }
      
      public function handleSubmitFailure(param1:int) : void
      {
         _SafeStr_4617.windowManager.alert("${generic.alert.title}","${phone.number.verify.error." + param1 + "}",0,null);
         ITextFieldWindow(_window.findChildByName("verification_code_input")).textColor = 16711680;
         _window.findChildByName("verification_code_input").enable();
         _inputTextNeedsClearing = true;
      }
      
      private function createWindow() : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeCls_2110(_SafeStr_4617.windowManager.buildFromXML(XML(_SafeStr_4617.assets.getAssetByName("phonenumber_verify_xml").content)));
         _window.center();
         if(_window.findChildByName("wait_link"))
         {
            _window.findChildByName("wait_link").procedure = onInputButtons;
         }
         _window.findChildByName("ok_button").procedure = onInputButtons;
         if(_window.findChildByName("header_button_close"))
         {
            _window.findChildByName("header_button_close").visible = false;
         }
         _window.findChildByName("verification_code_input").procedure = onInputButtons;
         _window.findChildByName("did_not_receive_code_link").procedure = onInputButtons;
         _window.findChildByName("ok_button").disable();
         _window.findChildByName("verification_code_input").enable();
         if(_SafeStr_4617.retryEnableTime - getTimer() <= 0)
         {
            showRetry();
         }
         else
         {
            showWaitForRetry();
         }
         ITextFieldWindow(_window.findChildByName("verification_code_input")).maxChars = 10;
         _inputTextNeedsClearing = true;
      }
      
      private function onInputButtons(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
            case "wait_link":
               _SafeStr_4617.setVerifyViewMinimized(true);
               break;
            case "did_not_receive_code_link":
               _SafeStr_4617.requestPhoneNumberCollectionReset();
               break;
            case "ok_button":
               _SafeStr_4617.sendTryVerificationCode(_window.findChildByName("verification_code_input").caption);
               _window.findChildByName("ok_button").disable();
               _window.findChildByName("verification_code_input").disable();
               break;
            case "verification_code_input":
               if(_inputTextNeedsClearing)
               {
                  _window.findChildByName("verification_code_input").caption = "";
                  _inputTextNeedsClearing = false;
               }
               _window.findChildByName("ok_button").enable();
               ITextFieldWindow(_window.findChildByName("verification_code_input")).textColor = 0;
         }
      }
      
      public function showRetry() : void
      {
         _window.findChildByName("did_not_receive_code_link").visible = true;
         _window.findChildByName("retry_wait_label").visible = false;
      }
      
      public function showWaitForRetry(param1:int = 0) : void
      {
         _window.findChildByName("did_not_receive_code_link").visible = false;
         _window.findChildByName("retry_wait_label").visible = true;
         onWaitTimer();
         _SafeStr_5348 = new Timer(1000);
         _SafeStr_5348.addEventListener("timer",onWaitTimer);
         _SafeStr_5348.start();
      }
      
      private function onWaitTimer(param1:TimerEvent = null) : void
      {
         var _loc3_:String = _SafeStr_4617.localizationManager.getLocalization("phone.number.verify.wait.remaining","");
         var _loc2_:int = Math.max(0,(_SafeStr_4617.retryEnableTime - getTimer()) / 1000);
         _loc3_ = _loc3_.replace("{0}",_loc2_);
         (_window.findChildByName("retry_wait_label") as ILabelWindow).text = _loc3_;
         if(_loc2_ == 0)
         {
            if(_SafeStr_5348)
            {
               _SafeStr_5348.stop();
            }
            _SafeStr_5348 = null;
            showRetry();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5348 = "_-31q"
 */
