package com.sulake.habbo.help
{
   import _SafePkg_1872._SafeCls_2671;
   import _SafePkg_1872._SafeCls_3577;
   import _SafePkg_1843._SafeCls_3354;
   import _SafePkg_1843._SafeCls_3036;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2728;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_3737;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class HabboWayQuizController implements _SafeCls_47
   {
      
      private static const HABBO_WAY_QUIZ_CODE:String = "HabboWay1";
      
      private static const SAFETY_QUIZ_CODE:String = "SafetyQuiz1";
      
      private static const PAGE_QUESTION:int = 1;
      
      private static const PAGE_SUCCESS:int = 2;
      
      private static const PAGE_FAILURE:int = 3;
      
      private static const PAGE_ANALYSIS:int = 4;
      
      private var _disposed:Boolean;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_7208:_SafeCls_1828;
      
      private var _SafeStr_5358:ISelectorListWindow;
      
      private var _SafeStr_6224:ISelectableWindow;
      
      private var _SafeStr_5491:IItemListWindow;
      
      private var _SafeStr_6242:_SafeCls_1728;
      
      private var _quizCode:String;
      
      private var _SafeStr_6805:Array;
      
      private var _SafeStr_6874:Array;
      
      private var _answerOrders:Array;
      
      private var _questionIdsForWrongAnswers:Array;
      
      private var _SafeStr_5420:int;
      
      public function HabboWayQuizController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3354(onQuizData));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3036(onQuizResults));
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_7208 = null;
            _SafeStr_5358 = null;
            if(_SafeStr_6224 != null)
            {
               _SafeStr_6224.dispose();
               _SafeStr_6224 = null;
            }
            _SafeStr_5491 = null;
            if(_SafeStr_6242 != null)
            {
               _SafeStr_6242.dispose();
               _SafeStr_6242 = null;
            }
            closeWindow();
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showHabboWayQuiz() : void
      {
         _habboHelp.sendMessage(new _SafeCls_2671("HabboWay1"));
      }
      
      public function showSafetyQuiz() : void
      {
         _habboHelp.sendMessage(new _SafeCls_2671("SafetyQuiz1"));
      }
      
      private function onQuizData(param1:_SafeCls_3354) : void
      {
         var _loc2_:_SafeCls_2728 = param1.getParser();
         _habboHelp.closeHabboWay();
         _habboHelp.closeSafetyBooklet();
         showWindow(_loc2_.quizCode,_loc2_.questionIds);
      }
      
      private function onQuizResults(param1:_SafeCls_3036) : void
      {
         var _loc2_:_SafeCls_3737 = param1.getParser();
         _questionIdsForWrongAnswers = _loc2_.questionIdsForWrongAnswers;
         if(_questionIdsForWrongAnswers.length == 0)
         {
            showPage(2);
         }
         else
         {
            showPage(3);
         }
      }
      
      private function showWindow(param1:String, param2:Array) : void
      {
         closeWindow();
         _SafeStr_4929 = _habboHelp.getModalXmlWindow("habbo_way_quiz");
         _window = _SafeCls_1828(_SafeStr_4929.rootWindow);
         _window.procedure = onWindowEvent;
         _SafeStr_7208 = _SafeCls_1828(_window.findChildByName("question_pane"));
         _SafeStr_5358 = ISelectorListWindow(_SafeStr_7208.findChildByName("answer_list"));
         _SafeStr_6224 = _SafeStr_5358.getSelectableAt(0);
         _SafeStr_5358.removeSelectable(_SafeStr_6224);
         _SafeStr_5491 = IItemListWindow(_window.findChildByName("analysis_pane"));
         _SafeStr_6242 = _SafeStr_5491.getListItemAt(0);
         _SafeStr_5491.removeListItems();
         _SafeStr_5491.spacing = 4;
         _quizCode = param1;
         _SafeStr_6805 = param2;
         _SafeStr_6874 = new Array(questionCount);
         _answerOrders = new Array(questionCount);
         setCurrentQuestion(0);
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(IItemListWindow(_SafeStr_6242).getListItemByName("explanation_container"));
         switch(_quizCode)
         {
            case "HabboWay1":
               IStaticBitmapWrapperWindow(_window.findChildByName("question_illustration")).assetUri = "${image.library.url}habboway/quiz_question.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("indicator_image")).assetUri = "help_habboway_dove_on";
               IStaticBitmapWrapperWindow(_window.findChildByName("success_illustration")).assetUri = "${image.library.url}habboway/quiz_success.png";
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("explanation_illustration")).assetUri = "help_habboway_dove_quizz";
               break;
            case "SafetyQuiz1":
               IStaticBitmapWrapperWindow(_window.findChildByName("question_illustration")).assetUri = "${image.library.url}safetyquiz/question_illustration.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("indicator_image")).assetUri = "${image.library.url}safetyquiz/safety_on.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("failure_illustration")).assetUri = "${image.library.url}safetyquiz/result_failure.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("success_illustration")).assetUri = "${image.library.url}safetyquiz/result_success.png";
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("explanation_illustration")).assetUri = "${image.library.url}safetyquiz/safety_on.png";
         }
         showPage(1);
      }
      
      private function closeWindow() : void
      {
         _window = null;
         if(_SafeStr_4929 != null)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      private function showPage(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:IItemListWindow = null;
         var _loc6_:String = null;
         var _loc9_:String = null;
         _window.findChildByName("question_pane").visible = param1 == 1;
         _window.findChildByName("success_pane").visible = param1 == 2;
         _window.findChildByName("failure_pane").visible = param1 == 3;
         _SafeStr_5491.visible = param1 == 4;
         _window.findChildByName("prev_next_buttons").visible = param1 == 1;
         _window.findChildByName("failure_buttons").visible = param1 == 3;
         _window.findChildByName("exit_button_container").visible = param1 == 2 || param1 == 4;
         var _loc3_:_SafeCls_1728 = _window.findChildByName("top_indicator");
         var _loc7_:_SafeCls_1728 = _window.findChildByName("indicator_image");
         switch(param1 - 1)
         {
            case 0:
               _window.caption = getFullLocalizationKey("question.title");
               _loc7_.visible = true;
               _loc3_.visible = true;
               _loc3_.caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("question.page"),"","current_page",1,"page_count",questionCount.toString());
               _loc3_.caption = getFullLocalizationKey("question.page");
               break;
            case 1:
               _window.caption = getFullLocalizationKey("success.title");
               _window.findChildByName("failure_advice").caption = getFullLocalizationKey("failure.advice");
               _window.findChildByName("success_results").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("success.results"),"","question_count",questionCount.toString());
               _loc7_.visible = false;
               _loc3_.visible = false;
               _loc3_.caption = "";
               break;
            case 2:
               _loc5_ = _SafeStr_6805.length - _questionIdsForWrongAnswers.length;
               _window.caption = getFullLocalizationKey("failure.title");
               _window.findChildByName("failure_advice").caption = getFullLocalizationKey("failure.advice");
               _window.findChildByName("failure_results").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("failure.results"),"","correct_count",_loc5_.toString(),"total_count",questionCount.toString());
               _loc7_.visible = false;
               _loc3_.visible = false;
               _loc3_.caption = "";
               break;
            case 3:
               _window.caption = getFullLocalizationKey("analysis.title");
               _loc7_.visible = true;
               _loc3_.visible = true;
               _loc3_.caption = getFullLocalizationKey("analysis.top");
               for each(var _loc4_ in _questionIdsForWrongAnswers)
               {
                  _loc2_ = int(_SafeStr_6874[_SafeStr_6805.indexOf(_loc4_)]);
                  _loc8_ = IItemListWindow(_SafeStr_6242.clone());
                  _loc6_ = "${quiz." + _quizCode + ".";
                  _loc9_ = "." + _loc4_ + "." + _loc2_ + "}";
                  _loc8_.getListItemByName("question").caption = _loc6_ + "question." + _loc4_ + "}";
                  _SafeCls_1828(_loc8_.getListItemByName("answer_container")).findChildByName("answer").caption = _loc6_ + "answer" + _loc9_;
                  _SafeCls_1828(_loc8_.getListItemByName("explanation_container")).findChildByName("explanation").caption = _loc6_ + "explanation" + _loc9_;
                  _SafeStr_5491.addListItem(_loc8_);
               }
               IItemListWindow(_SafeStr_5491.getListItemAt(_SafeStr_5491.numListItems - 1)).getListItemByName("separator").dispose();
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_disposed || _window == null || param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2 is ISelectableWindow)
         {
            _SafeStr_6874[_SafeStr_5420] = int(param2.name);
            _window.findChildByName("next_dimmer").visible = false;
         }
         else
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "exit_button":
                  closeWindow();
                  break;
               case "prev_button":
                  setCurrentQuestion(_SafeStr_5420 - 1);
                  break;
               case "next_button":
                  setCurrentQuestion(_SafeStr_5420 + 1);
                  break;
               case "review_button":
                  showPage(4);
            }
         }
      }
      
      private function setCurrentQuestion(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc6_:ISelectableWindow = null;
         var _loc7_:int = 0;
         var _loc5_:ISelectableWindow = null;
         var _loc9_:ISelectableWindow = null;
         if(param1 >= questionCount)
         {
            _habboHelp.sendMessage(new _SafeCls_3577(_quizCode,_SafeStr_6874));
         }
         else if(param1 >= 0)
         {
            _SafeStr_5420 = param1;
            _window.findChildByName("prev_dimmer").visible = param1 <= 0;
            _window.findChildByName("next_dimmer").visible = _SafeStr_6874[_SafeStr_5420] == null;
            _window.findChildByName("top_indicator").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("question.page"),"","current_page",String(param1 + 1),"page_count",questionCount.toString());
            while(_SafeStr_5358.numSelectables > 0)
            {
               _SafeStr_5358.removeSelectable(_SafeStr_5358.getSelectableAt(0)).dispose();
            }
            _loc3_ = int(_SafeStr_6805[_SafeStr_5420]);
            _loc10_ = [];
            _SafeStr_7208.findChildByName("question").caption = "${quiz." + _quizCode + ".question." + _loc3_ + "}";
            _loc2_ = 0;
            while(true)
            {
               _loc4_ = _habboHelp.localization.getLocalization("quiz." + _quizCode + ".answer." + _loc3_ + "." + _loc2_,"");
               if(_loc4_.length <= 0)
               {
                  break;
               }
               _loc6_ = ISelectableWindow(_SafeStr_6224.clone());
               _loc6_.caption = _loc4_;
               _loc6_.name = _loc2_.toString();
               _loc10_.push(_loc6_);
               _loc2_++;
            }
            if(_answerOrders[_SafeStr_5420] == null)
            {
               _answerOrders[_SafeStr_5420] = [];
               _loc7_ = 0;
               while(_loc7_ < _loc2_)
               {
                  _loc5_ = _loc10_.splice(int(Math.random() * _loc10_.length),1)[0];
                  _SafeStr_5358.addSelectable(_loc5_);
                  _answerOrders[_SafeStr_5420].push(int(_loc5_.name));
                  _loc7_++;
               }
            }
            else
            {
               for each(var _loc8_ in _answerOrders[_SafeStr_5420])
               {
                  _SafeStr_5358.addSelectable(_loc10_[_loc8_]);
               }
            }
            _loc9_ = _SafeStr_5358.getSelectableByName(String(_SafeStr_6874[_SafeStr_5420]));
            if(_loc9_ != null)
            {
               _loc9_.select();
            }
         }
      }
      
      private function get questionCount() : int
      {
         return _SafeStr_6805 != null ? _SafeStr_6805.length : 0;
      }
      
      private function getFullLocalizationKey(param1:String) : String
      {
         return "${" + getRawLocalizationKey(param1) + "}";
      }
      
      private function getRawLocalizationKey(param1:String) : String
      {
         var _loc2_:String = _quizCode;
         if("HabboWay1" !== _loc2_)
         {
            return "quiz." + _quizCode + "." + param1;
         }
         return "habbo.way.quiz." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2671 = "_-816"
 * @identifier _SafeCls_2728 = "_-W2o"
 * @identifier _SafeCls_3036 = "_-w1N"
 * @identifier _SafeCls_3354 = "_-FM"
 * @identifier _SafeCls_3577 = "_-LH"
 * @identifier _SafeCls_3737 = "_-f1c"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5358 = "_-11O"
 * @identifier _SafeStr_5420 = "_-O2N"
 * @identifier _SafeStr_5491 = "_-x1t"
 * @identifier _SafeStr_6224 = "_-o0"
 * @identifier _SafeStr_6242 = "_-kX"
 * @identifier _SafeStr_6805 = "_-mr"
 * @identifier _SafeStr_6874 = "_-11I"
 * @identifier _SafeStr_7208 = "_-r1L"
 */
