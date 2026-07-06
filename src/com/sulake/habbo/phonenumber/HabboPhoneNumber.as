package com.sulake.habbo.phonenumber
{
   import _SafePkg_3660._SafeCls_3680;
   import _SafePkg_3660._SafeCls_3686;
   import _SafePkg_3660._SafeCls_3659;
   import _SafePkg_2667._SafeCls_2748;
   import _SafePkg_2667._SafeCls_2666;
   import _SafePkg_2667._SafeCls_3067;
   import _SafePkg_2667._SafeCls_2910;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.getTimer;
   
   public class HabboPhoneNumber extends _SafeCls_50
   {
      
      protected var _communicationManager:_SafeCls_73;
      
      protected var _localizationManager:_SafeCls_85;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _toolbar:IHabboToolbar;
      
      protected var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_6192:PhoneNumberCollectView;
      
      private var _SafeStr_5955:PhoneNumberCollectMinimizedView;
      
      private var _SafeStr_6325:VerificationCodeInputView;
      
      private var _SafeStr_6089:VerificationCodeInputMinimizedView;
      
      private var _retryEnableTime:int;
      
      public function HabboPhoneNumber(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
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
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(getBoolean("sms.identity.verification.enabled"))
         {
            _SafeStr_4568 = _communicationManager.connection;
            _SafeStr_4568.addMessageEvent(new _SafeCls_3686(onStateMessage));
            _SafeStr_4568.addMessageEvent(new _SafeCls_3659(onPhoneNumberResultMessage));
            _SafeStr_4568.addMessageEvent(new _SafeCls_3680(onVerificationCodeResultMessage));
         }
      }
      
      public function sendTryPhoneNumber(param1:String, param2:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_2910(param1,param2));
      }
      
      public function sendTryVerificationCode(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         param1 = param1.toUpperCase();
         _SafeStr_4568.send(new _SafeCls_2748(param1));
      }
      
      public function setNeverAgain() : void
      {
         _SafeStr_4568.send(new _SafeCls_2666(2));
         destroyCollectView();
      }
      
      public function setCollectViewMinimized(param1:Boolean) : void
      {
         if(param1)
         {
            destroyCollectView();
            createCollectMinimizedView();
         }
         else
         {
            destroyCollectMinimizedView();
            createCollectView();
         }
      }
      
      public function setVerifyViewMinimized(param1:Boolean) : void
      {
         if(param1)
         {
            destroyVerifyView();
            createVerifyMinimizedView();
         }
         else
         {
            destroyVerifyMinimizedView();
            createVerifyView();
         }
      }
      
      public function requestPhoneNumberCollectionReset() : void
      {
         destroyVerifyView();
         _SafeStr_4568.send(new _SafeCls_3067());
      }
      
      private function onPhoneNumberResultMessage(param1:_SafeCls_3659) : void
      {
         switch(param1.getParser().resultCode - 1)
         {
            case 0:
            case 2:
            case 8:
               destroyCollectView();
               _retryEnableTime = param1.getParser().millisToAllowProcessReset + getTimer();
               createVerifyView();
               break;
            case 1:
               destroyCollectView();
               break;
            case 3:
            case 4:
            case 5:
            case 9:
               if(!_SafeStr_5955 && !_SafeStr_6192)
               {
                  createCollectView();
               }
               else if(_SafeStr_5955)
               {
                  setCollectViewMinimized(false);
               }
               _windowManager.alert("${generic.alert.title}","${phone.number.collect.error." + param1.getParser().resultCode + "}",0,null);
               _SafeStr_6192.handleSubmitFailure(param1.getParser().resultCode);
         }
      }
      
      private function onVerificationCodeResultMessage(param1:_SafeCls_3680) : void
      {
         switch(param1.getParser().resultCode - 2)
         {
            case 0:
            case 1:
               destroyVerifyView();
               break;
            case 2:
               if(!_SafeStr_6089 && !_SafeStr_6325)
               {
                  _retryEnableTime = getTimer() + param1.getParser().millisecondsToAllowProcessReset;
                  createVerifyView();
               }
               else if(_SafeStr_6089)
               {
                  setVerifyViewMinimized(false);
               }
               _SafeStr_6325.handleSubmitFailure(param1.getParser().resultCode);
         }
      }
      
      private function onStateMessage(param1:_SafeCls_3686) : void
      {
         var _loc2_:int = param1.getParser().collectionStatusCode;
         var _loc3_:int = param1.getParser().phoneStatusCode;
         context.configuration.setProperty("phone.collection.status",_loc2_.toString());
         context.configuration.setProperty("phone.verification.status",_loc3_.toString());
         if(_loc2_ == 2)
         {
            return;
         }
         if(_loc2_ == 3 && (_loc3_ == 9 || _loc3_ == 1))
         {
            destroyCollectView();
            if(_loc2_ == 1)
            {
               createVerifyMinimizedView();
            }
            else
            {
               _retryEnableTime = param1.getParser().millisecondsToAllowProcessReset + getTimer();
               createVerifyView();
            }
            return;
         }
         switch(_loc3_)
         {
            case 0:
            case 9:
               createCollectView();
               break;
            case 2:
            case 3:
               destroyCollectView();
               destroyVerifyView();
               break;
            case 4:
            case 5:
            case 6:
               _SafeCls_51.log("INVALID STATE!! Phone number / verify errors should not be handled here!");
         }
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get retryEnableTime() : int
      {
         return _retryEnableTime;
      }
      
      private function createCollectView() : void
      {
         destroyCollectView();
         var _loc2_:String = context.configuration.getProperty("phone.number.preferred.countries");
         var _loc1_:Array = _loc2_.split(",");
         _SafeStr_6192 = new PhoneNumberCollectView(this,_loc1_);
      }
      
      private function createVerifyView() : void
      {
         destroyVerifyView();
         _SafeStr_6325 = new VerificationCodeInputView(this);
      }
      
      private function createCollectMinimizedView() : void
      {
         destroyCollectMinimizedView();
         _SafeStr_5955 = new PhoneNumberCollectMinimizedView(this);
         _toolbar.extensionView.attachExtension("phone_number",_SafeStr_5955.window,12);
      }
      
      private function createVerifyMinimizedView() : void
      {
         destroyVerifyMinimizedView();
         _SafeStr_6089 = new VerificationCodeInputMinimizedView(this);
         _toolbar.extensionView.attachExtension("verification_code",_SafeStr_6089.window,12);
      }
      
      private function destroyCollectView() : void
      {
         if(_SafeStr_6192)
         {
            _SafeStr_6192.dispose();
            _SafeStr_6192 = null;
         }
      }
      
      private function destroyVerifyView() : void
      {
         if(_SafeStr_6325)
         {
            _SafeStr_6325.dispose();
            _SafeStr_6325 = null;
         }
      }
      
      private function destroyCollectMinimizedView() : void
      {
         _toolbar.extensionView.detachExtension("phone_number");
         if(_SafeStr_5955)
         {
            _SafeStr_5955.dispose();
            _SafeStr_5955 = null;
         }
      }
      
      private function destroyVerifyMinimizedView() : void
      {
         _toolbar.extensionView.detachExtension("verification_code");
         if(_SafeStr_6089)
         {
            _SafeStr_6089.dispose();
            _SafeStr_6089 = null;
         }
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
 * @identifier _SafeCls_2666 = "_-S26"
 * @identifier _SafeCls_2748 = "_-9I"
 * @identifier _SafeCls_2910 = "_-rD"
 * @identifier _SafeCls_3067 = "_-qa"
 * @identifier _SafeCls_3659 = "_-kR"
 * @identifier _SafeCls_3680 = "_-7X"
 * @identifier _SafeCls_3686 = "_-W20"
 * @identifier _SafePkg_2667 = "_-A2C"
 * @identifier _SafePkg_3660 = "_-71K"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_5955 = "_-O2k"
 * @identifier _SafeStr_6089 = "_-Gf"
 * @identifier _SafeStr_6192 = "_-e1t"
 * @identifier _SafeStr_6325 = "_-HB"
 */
