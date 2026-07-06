package com.sulake.habbo.ui.widget.wordquiz
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.WordQuizWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetWordQuizUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPollMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class WordQuizWidget extends RoomWidgetBase
   {
      
      private static const ASSET_NAME_LIKE:String = "wordquiz_like_xml";
      
      private static const ASSET_NAME_DISLIKE:String = "wordquiz_unlike_xml";
      
      private static const SIGN_FADE_IN_TIME:int = 750;
      
      private static const SIGN_FADE_OUT_TIME:int = 750;
      
      private static const UPDATE_FREQUENCY:int = 40;
      
      public static const VALUE_KEY_DISLIKE:String = "0";
      
      public static const VALUE_KEY_LIKE:String = "1";
      
      private var _SafeStr_4550:WordQuizView;
      
      private var _SafeStr_8458:Timer;
      
      private var _SafeStr_5287:Timer;
      
      private var _SafeStr_4959:Timer;
      
      private var _SafeStr_9533:int = 0;
      
      private var _showResultTime:int;
      
      private var _countdown:int = 0;
      
      private var _SafeStr_7761:int;
      
      private var _SafeStr_5003:Dictionary;
      
      private var _SafeStr_10205:int;
      
      private var _showSignCounters:Dictionary = new Dictionary();
      
      private var _answerWindows:Vector.<_SafeCls_1828> = new Vector.<_SafeCls_1828>(0);
      
      private var _SafeStr_6953:Vector.<_SafeCls_1828> = new Vector.<_SafeCls_1828>(0);
      
      private var _SafeStr_7079:Vector.<_SafeCls_1828> = new Vector.<_SafeCls_1828>(0);
      
      private var _SafeStr_7623:Boolean;
      
      public function WordQuizWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85)
      {
         super(handler,param2,param3,param4);
         _SafeStr_4574 = param1;
         _SafeStr_4550 = new WordQuizView(this);
         _showResultTime = handler.container.config.getInteger("poll.word.quiz.answer.bubble.seconds",3) * 1000;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _SafeStr_4550 ? _SafeStr_4550.mainWindow : null;
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWPUW_NEW_QUESTION",newQuestion);
         param1.addEventListener("RWPUW_QUESTION_ANSWERED",answeredQuestion);
         param1.addEventListener("RWPUW_QUESION_FINSIHED",questionFinished);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWPUW_NEW_QUESTION",newQuestion);
         param1.removeEventListener("RWPUW_QUESTION_ANSWERED",answeredQuestion);
         param1.removeEventListener("RWPUW_QUESION_FINSIHED",questionFinished);
         super.unregisterUpdateEvents(param1);
      }
      
      public function get handler() : WordQuizWidgetHandler
      {
         return _SafeStr_4574 as WordQuizWidgetHandler;
      }
      
      override public function dispose() : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc1_:int = 0;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         if(_SafeStr_8458)
         {
            _SafeStr_8458.reset();
            _SafeStr_8458 = null;
         }
         if(_SafeStr_5287)
         {
            _SafeStr_5287.reset();
            _SafeStr_5287 = null;
         }
         if(_SafeStr_4959)
         {
            _SafeStr_4959.reset();
            _SafeStr_4959 = null;
         }
         if(windowManager)
         {
            if(_answerWindows)
            {
               _loc1_ = 0;
               while(_loc1_ < _answerWindows.length)
               {
                  _loc2_ = _answerWindows[_loc1_] as _SafeCls_1828;
                  if(_loc2_)
                  {
                     windowManager.removeWindow(_loc2_.name);
                  }
                  _loc1_++;
               }
            }
            for each(_loc2_ in _SafeStr_6953)
            {
               _loc2_.destroy();
            }
            _SafeStr_6953.length = 0;
            for each(_loc2_ in _SafeStr_7079)
            {
               _loc2_.destroy();
            }
            _SafeStr_7079.length = 0;
         }
         super.dispose();
      }
      
      private function newQuestion(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         _SafeStr_7761 = param1.id;
         _SafeStr_5003 = param1.question;
         _SafeStr_7623 = false;
         _showSignCounters = new Dictionary();
         showNewQuestion(_SafeStr_5003,param1.duration);
      }
      
      private function questionFinished(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         var _loc2_:int = 0;
         clearTimers();
         if(_SafeStr_4550 && _SafeStr_5003 && _SafeStr_5003.id == param1.questionId)
         {
            _SafeStr_4550.displayResults(param1.answerCounts);
         }
         _loc2_ = 0;
         while(_loc2_ < _answerWindows.length)
         {
            poolWindow(_answerWindows[_loc2_].name);
            _loc2_++;
         }
         _answerWindows.length = 0;
      }
      
      private function poolWindow(param1:String) : void
      {
         if(windowManager == null)
         {
            return;
         }
         windowManager.removeWindow(param1);
      }
      
      private function answeredQuestion(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         var _loc7_:_SafeCls_1828 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.updateResults(param1.answerCounts);
         }
         var _loc8_:int = param1.userId;
         var _loc9_:String = param1.value;
         var _loc3_:Vector.<_SafeCls_1828> = _loc9_ == "1" ? _SafeStr_6953 : _SafeStr_7079;
         var _loc4_:String = _loc9_ == "1" ? "wordquiz_like_xml" : "wordquiz_unlike_xml";
         var _loc5_:String = _SafeStr_7761 + "_" + _loc8_ + "_" + _loc4_;
         if(_loc3_.length)
         {
            _loc7_ = _loc3_.pop();
         }
         else
         {
            _loc7_ = windowManager.buildFromXML(assets.getAssetByName(_loc4_).content as XML) as _SafeCls_1828;
         }
         _loc7_.name = _loc5_;
         _answerWindows.push(_loc7_);
         _showSignCounters[_loc5_] = _showResultTime + 750 + 750;
         var _loc6_:Rectangle = getAvatarRect(_loc8_);
         if(_loc6_)
         {
            _loc7_.x = _loc6_.left + 20;
            _loc7_.y = _loc6_.top - 20;
         }
         if(!_SafeStr_4959)
         {
            _SafeStr_4959 = new Timer(40);
            _SafeStr_4959.addEventListener("timer",onLocationTimer);
            _SafeStr_4959.start();
         }
         var _loc2_:_SafeCls_2254 = _loc7_.getChildByName("colored") as _SafeCls_2254;
         if(_loc2_)
         {
            _loc2_.blend = 0;
         }
      }
      
      private function onLocationTimer(param1:TimerEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_1828 = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Rectangle = null;
         _loc3_ = 0;
         while(_loc3_ < _answerWindows.length)
         {
            _loc5_ = _answerWindows[_loc3_];
            if(_loc5_)
            {
               _loc2_ = String(_answerWindows[_loc3_].name).split("_");
               if(_loc2_.length > 1)
               {
                  _loc6_ = int(_loc2_[1]);
                  _loc4_ = getAvatarRect(_loc6_);
                  if(!_loc4_)
                  {
                     poolWindow(_answerWindows[_loc3_].name);
                     return;
                  }
                  _loc5_.x = _loc4_.left + 29;
                  _loc5_.y = _loc4_.top - 11;
                  handleSignWindowVisibility(_loc5_);
               }
            }
            _loc3_++;
         }
      }
      
      private function handleSignWindowVisibility(param1:_SafeCls_1828) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_2254 = param1.getChildByName("colored") as _SafeCls_2254;
         var _loc3_:IRegionWindow = param1.getChildByName("button_like") as IRegionWindow;
         if(_showSignCounters.hasOwnProperty(param1.name) && _loc2_ && _loc3_)
         {
            _loc4_ = int(_showSignCounters[param1.name]);
            _loc4_ = _loc4_ - 40;
            _showSignCounters[param1.name] = _loc4_;
            if(_loc4_ > _showResultTime + 750)
            {
               _loc5_ = 0.1875;
               _loc2_.blend += _loc5_;
               _loc3_.blend = _loc2_.blend;
            }
            else if(_loc4_ > 750)
            {
               _loc2_.blend = 1;
               _loc3_.blend = 1;
            }
            else if(_loc4_ < 750 && _loc4_ > 0)
            {
               _loc5_ = 750 / 40;
               param1.blend -= _loc5_ * 0.01;
               param1.y -= 20 + (70 - param1.blend * 120);
            }
            else if(_loc4_ < 0)
            {
               param1.y -= 20 + (70 - param1.blend * 120);
               poolWindow(param1.name);
            }
         }
      }
      
      private function getAvatarRect(param1:int) : Rectangle
      {
         if(!handler || !handler.container || !handler.container.roomSession || !handler.container.roomEngine)
         {
            return null;
         }
         var _loc3_:int = handler.container.roomSession.roomId;
         var _loc2_:_SafeCls_1826 = handler.container.roomSessionManager.getSession(_loc3_).userDataManager.getUserData(param1);
         if(_loc2_)
         {
            return handler.container.roomEngine.getRoomObjectBoundingRectangle(_loc3_,_loc2_.roomObjectId,100,handler.container.getFirstCanvasId());
         }
         return null;
      }
      
      private function onCountdownDownTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_5287 == null)
         {
            return;
         }
         _countdown = _countdown - 1;
         _SafeStr_4550.updateCounter(String(_countdown));
         if(_countdown == 0)
         {
            clearTimers();
            _SafeStr_4550.removeWindow();
         }
      }
      
      private function showNewQuestion(param1:Dictionary, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_4550.createWindow(0,param1.content);
         _SafeStr_9533 = _SafeStr_9533 + 1;
         _countdown = 4;
         _SafeStr_10205 = param1.id;
         if(param2 > 0)
         {
            _SafeStr_5287 = new Timer(1000);
            _countdown = param2 / 1000;
            _SafeStr_5287.addEventListener("timer",onCountdownDownTimer);
            _SafeStr_5287.start();
            _SafeStr_4959 = new Timer(40);
            _SafeStr_4959.addEventListener("timer",onLocationTimer);
            _SafeStr_4959.start();
            _SafeStr_4550.updateCounter(String(_countdown));
         }
      }
      
      private function clearTimers() : void
      {
         if(_SafeStr_5287)
         {
            _SafeStr_5287.reset();
            _SafeStr_5287 = null;
         }
         if(_SafeStr_4959)
         {
            _SafeStr_4959.reset();
            _SafeStr_4959 = null;
         }
      }
      
      public function sendAnswer(param1:int) : void
      {
         _SafeStr_4550.removeWindow();
         if(_SafeStr_7623)
         {
            return;
         }
         var _loc3_:RoomWidgetPollMessage = new RoomWidgetPollMessage("RWPM_ANSWER",_SafeStr_7761);
         _loc3_.questionId = _SafeStr_5003["id"] as int;
         var _loc2_:Array = [];
         _loc2_.push("" + param1);
         _loc3_.answers = _loc2_;
         messageListener.processWidgetMessage(_loc3_);
         _SafeStr_7623 = true;
         _SafeStr_4550.createWindow(1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4959 = "_-52r"
 * @identifier _SafeStr_5003 = "_-ZU"
 * @identifier _SafeStr_5287 = "_-K22"
 * @identifier _SafeStr_6953 = "_-M1F"
 * @identifier _SafeStr_7079 = "_-42"
 * @identifier _SafeStr_7623 = "_-jR"
 * @identifier _SafeStr_7761 = "_-u1E"
 * @identifier _SafeStr_8458 = "_-I2n"
 * @identifier _SafeStr_9533 = "_-X1X"
 * @identifier _SafeStr_10205 = "_-y1f"
 */
