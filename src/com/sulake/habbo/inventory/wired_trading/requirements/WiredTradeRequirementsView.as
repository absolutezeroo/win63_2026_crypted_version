package com.sulake.habbo.inventory.wired_trading.requirements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules._SafeCls_4486;
   import com.sulake.habbo.inventory.wired_trading.WiredTradingModel;
   import com.sulake.habbo.inventory.wired_trading.requirements.offerings.OfferingRequirementsView;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class WiredTradeRequirementsView implements _SafeCls_47
   {
      
      private static var MIN_BORDER_HEIGHT:int = 80;
      
      private static var BORDER_TOP_BOTTOM_OFFSET:int = 18;
      
      private static var MINIMALIZED_BORDER_WIDTH:int = 122;
      
      private static var NORMAL_BORDER_WIDTH:int = 180;
      
      private static var _SafeStr_7888:Vector.<OfferingRequirementsView> = new Vector.<OfferingRequirementsView>(0);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4570:WiredTradeRequirementsModel;
      
      private var _bubble:_SafeCls_3721;
      
      private var _offeringsTemplate:_SafeCls_1828;
      
      private var _SafeStr_4727:TradeRequirement;
      
      private var _SafeStr_5126:OfferingRequirementsView;
      
      private var _SafeStr_4950:OfferingRequirementsView;
      
      private var _offeringBorderMargins:int;
      
      private var _transitionTimer:Timer;
      
      public function WiredTradeRequirementsView(param1:WiredTradeRequirementsModel)
      {
         super();
         _SafeStr_4570 = param1;
         claimRequirementsBubble();
         requirementsButton.addEventListener("WME_CLICK",onRequirementsClicked);
         _offeringsTemplate = youGiveContainer.getChildByName("offering_requirements_template") as _SafeCls_1828;
         initializeStretchingWithParent(_offeringsTemplate,false);
         _offeringBorderMargins = _offeringsTemplate.height - _offeringsTemplate.findChildByName("requirements_definition").height;
         (_offeringsTemplate.parent as _SafeCls_1828).removeChild(_offeringsTemplate);
      }
      
      private static function claimRequirementView(param1:_SafeCls_1828) : OfferingRequirementsView
      {
         var _loc2_:OfferingRequirementsView = null;
         if(_SafeStr_7888.length > 0)
         {
            _loc2_ = _SafeStr_7888.pop();
         }
         else
         {
            _loc2_ = new OfferingRequirementsView(param1);
         }
         return _loc2_;
      }
      
      private static function releaseRequirementView(param1:OfferingRequirementsView) : void
      {
         param1.recycle();
         _SafeStr_7888.push(param1);
      }
      
      private static function easeInOutCubic(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 / param4;
         var _loc6_:Number = -(_loc5_ * 1.75 - 0.7) * (_loc5_ * 1.75 - 0.7) + 1;
         return param2 + param3 * _loc6_;
      }
      
      private function claimRequirementsBubble() : void
      {
         var _loc1_:_SafeCls_1828 = tradingModel.getWindowContainer();
         _bubble = _loc1_.findChildByName("trade_requirements_bubble") as _SafeCls_3721;
         _bubble.visible = false;
         recenter();
      }
      
      private function onRequirementsClicked(param1:WindowMouseEvent) : void
      {
         toggleVisibility();
      }
      
      private function toggleVisibility() : void
      {
         _bubble.visible = !_bubble.visible;
      }
      
      private function get requirementsButton() : IRegionWindow
      {
         return _SafeStr_4570.tradingModel.tradingView.requirementsButton;
      }
      
      private function recenter() : void
      {
         var _loc1_:IRegionWindow = requirementsButton;
         _bubble.x = _loc1_.x + _loc1_.width + 4;
         _bubble.y = _loc1_.y + _loc1_.height / 2 - _bubble.height / 2;
      }
      
      private function clear() : void
      {
         if(_SafeStr_5126 != null)
         {
            youGiveContainer.removeChild(_SafeStr_5126.window);
            releaseRequirementView(_SafeStr_5126);
            _SafeStr_5126 = null;
         }
         if(_SafeStr_4950 != null)
         {
            youGetContainer.removeChild(_SafeStr_4950.window);
            releaseRequirementView(_SafeStr_4950);
            _SafeStr_4950 = null;
         }
         _SafeStr_4727 = null;
      }
      
      public function requirementsUpdated(param1:TradeRequirement, param2:Boolean) : void
      {
         var _loc5_:* = undefined;
         clear();
         _SafeStr_4727 = param1;
         var _loc4_:Boolean = param1.isPaymentOnly();
         var _loc3_:String = _SafeStr_4570.tradingModel.tradeTypeLocalization;
         bubbleTitle.text = localization.getLocalizationWithParams("inventory.wired_trading.requirements.title","","type",_loc3_);
         var _loc6_:Boolean = !_loc4_ || _SafeStr_4727.youGetText != null && _SafeStr_4727.youGetText.length > 0;
         offeringContainersSeparator.visible = _loc6_;
         youGetContainer.visible = _loc6_;
         _SafeStr_5126 = claimRequirementView(_offeringsTemplate);
         _SafeStr_5126.initialize(_SafeStr_4570,param1.type,_SafeStr_4727.rules?.youGiveRule,null,OfferingRequirementsView.TYPE_GIVE);
         youGiveContainer.addChild(_SafeStr_5126.window);
         initializeStretchingWithParent(_SafeStr_5126.window);
         if(_loc6_)
         {
            _loc5_ = new Vector.<TradeRequirementRule>();
            if(_SafeStr_4727.rules != null && _SafeStr_4727.rules.youGetRule != null)
            {
               _loc5_.push(_SafeStr_4727.rules.youGetRule);
            }
            _SafeStr_4950 = claimRequirementView(_offeringsTemplate);
            _SafeStr_4950.initialize(_SafeStr_4570,param1.type,_loc5_,_SafeStr_4727.youGetText,OfferingRequirementsView.TYPE_RECEIVE);
            youGetContainer.addChild(_SafeStr_4950.window);
            initializeStretchingWithParent(_SafeStr_4950.window);
         }
         requirementsStateUpdated();
         disclaimerTextHtml.visible = _loc4_ && _loc6_;
         if(disclaimerTextHtml.visible)
         {
            disclaimerTextHtml.text = localization.getLocalizationWithParams("inventory.wired_trading.requirements.receive_text_disclaimer","","you_get_name",localization.getLocalization("inventory.wired_trading.requirements.receiving"));
            resizeHtml(disclaimerTextHtml);
         }
         _bubble.visible = param2;
      }
      
      private function resizeRequirementContainers() : void
      {
         var _loc1_:int = NORMAL_BORDER_WIDTH;
         if(youGiveContainer.visible && Boolean(youGetContainer.visible) && _SafeStr_5126 != null && _SafeStr_4950 != null && _SafeStr_5126.canMinimalizeWidth && _SafeStr_4950.canMinimalizeWidth)
         {
            _loc1_ = MINIMALIZED_BORDER_WIDTH;
         }
         youGiveContainer.width = _loc1_;
         youGetContainer.width = _loc1_;
         var _loc2_:int = _SafeStr_5126.minBorderHeight;
         if(_SafeStr_4950 != null && _SafeStr_4950.minBorderHeight > _loc2_)
         {
            _loc2_ = _SafeStr_4950.minBorderHeight;
         }
         _loc2_ += 2 * BORDER_TOP_BOTTOM_OFFSET;
         if(_loc2_ < MIN_BORDER_HEIGHT)
         {
            _loc2_ = MIN_BORDER_HEIGHT;
         }
         offeringContainersSeparator.height = _loc2_;
         _loc2_ += _offeringBorderMargins;
         youGiveContainer.height = _loc2_;
         youGetContainer.height = _loc2_;
         _SafeStr_5126.centerActiveElement();
         if(_SafeStr_4950 != null)
         {
            _SafeStr_4950.centerActiveElement();
         }
      }
      
      public function requirementsStateUpdated() : void
      {
         var _loc3_:String = null;
         if(_SafeStr_4727 == null)
         {
            return;
         }
         var _loc2_:Boolean = tradingModel.canAccept;
         var _loc1_:int = tradingModel.extra;
         if(_SafeStr_4727.rules != null && _SafeStr_4727.rules.type == _SafeCls_4486._SafeStr_10226)
         {
            requirementsMetHtml.text = localization.getLocalizationWithParams("inventory.wired_trading.requirements.indicator.multi","","times",_SafeStr_4727.rules.multiplier,"amount",_loc1_);
         }
         else if(_loc2_)
         {
            if(_SafeStr_4727.rules != null && _SafeStr_4727.rules.type == _SafeCls_4486._SafeStr_8654 && _loc1_ > 1)
            {
               requirementsMetHtml.text = localization.getLocalizationWithParams("inventory.wired_trading.requirements.indicator.met_numbered","","amount",_loc1_);
            }
            else
            {
               requirementsMetHtml.text = localization.getLocalization("inventory.wired_trading.requirements.indicator.met");
            }
         }
         else
         {
            requirementsMetHtml.text = localization.getLocalization("inventory.wired_trading.requirements.indicator.not_met");
         }
         resizeHtml(requirementsMetHtml);
         requirementsMetIcon.assetUri = _loc2_ ? "common_check_mark" : "common_cross_mark";
         additionalTextHtml.visible = false;
         if(_SafeStr_4727.rules != null && _SafeStr_4727.rules.type == _SafeCls_4486._SafeStr_8654)
         {
            additionalTextHtml.visible = true;
            _loc3_ = _SafeStr_4727.isPaymentOnly() ? "inventory.wired_trading.requirements.auto_mode_hint_payment" : "inventory.wired_trading.requirements.auto_mode_hint_trade";
            additionalTextHtml.text = localization.getLocalizationWithParams(_loc3_,"","amount",_SafeStr_4727.rules.autoMultiplierMax);
            resizeHtml(additionalTextHtml);
         }
         resizeRequirementContainers();
         recenter();
      }
      
      private function resizeHtml(param1:_SafeCls_2117) : void
      {
         param1.height = param1.numLines * 15 + 2;
      }
      
      private function initializeStretchingWithParent(param1:_SafeCls_1828, param2:Boolean = true) : void
      {
         if(param2)
         {
            param1.width = param1.parent.width;
            param1.height = param1.parent.height;
         }
         param1.setParamFlag(128,param2);
         param1.setParamFlag(2048,param2);
      }
      
      public function get tradingModel() : WiredTradingModel
      {
         return _SafeStr_4570.tradingModel;
      }
      
      private function get localization() : _SafeCls_85
      {
         return tradingModel.localization;
      }
      
      public function highlightRefresh() : void
      {
         highlight();
      }
      
      private function highlight() : void
      {
         var border:_SafeCls_2254;
         var transitionDuration:Number;
         var delay:int;
         var steps:int;
         var minValue:Number;
         var maxValue:Number;
         var updateValue:* = function(param1:TimerEvent):void
         {
            var _loc2_:Number = easeInOutCubic(_transitionTimer.currentCount,minValue,maxValue - minValue,steps);
            border.blend = _loc2_;
         };
         var onTimerComplete:* = function(param1:TimerEvent):void
         {
            border.visible = false;
         };
         if(_transitionTimer != null && _transitionTimer.running)
         {
            _transitionTimer.stop();
         }
         border = highlightBorder;
         transitionDuration = 500;
         delay = 16;
         steps = transitionDuration / delay;
         minValue = 0;
         maxValue = 0.35;
         border.visible = true;
         border.blend = 0;
         if(_transitionTimer != null)
         {
            _transitionTimer.reset();
         }
         else
         {
            _transitionTimer = new Timer(delay,steps);
            _transitionTimer.addEventListener("timer",updateValue);
            _transitionTimer.addEventListener("timerComplete",onTimerComplete);
         }
         _transitionTimer.start();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clear();
         if(_transitionTimer != null)
         {
            _transitionTimer.reset();
            _transitionTimer = null;
         }
         youGiveContainer.addChild(_offeringsTemplate);
         _offeringsTemplate = null;
         _bubble = null;
         _SafeStr_4570 = null;
         _SafeStr_4727 = null;
         _offeringBorderMargins = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get bubbleTitle() : ITextWindow
      {
         return _bubble.findChildByName("bubble_title") as ITextWindow;
      }
      
      public function get highlightBorder() : _SafeCls_2254
      {
         return _bubble.findChildByName("highlight_border") as _SafeCls_2254;
      }
      
      public function get youGiveContainer() : _SafeCls_1828
      {
         return _bubble.findChildByName("you_give_container") as _SafeCls_1828;
      }
      
      public function get offeringContainersSeparator() : _SafeCls_2270
      {
         return _bubble.findChildByName("offering_containers_separator") as _SafeCls_2270;
      }
      
      public function get youGetContainer() : _SafeCls_1828
      {
         return _bubble.findChildByName("you_get_container") as _SafeCls_1828;
      }
      
      public function get requirementsMetContainer() : _SafeCls_1828
      {
         return _bubble.findChildByName("requirements_met_container") as _SafeCls_1828;
      }
      
      public function get requirementsMetHtml() : _SafeCls_2117
      {
         return _bubble.findChildByName("req_met_text") as _SafeCls_2117;
      }
      
      public function get requirementsMetIcon() : IStaticBitmapWrapperWindow
      {
         return _bubble.findChildByName("req_met_icon") as IStaticBitmapWrapperWindow;
      }
      
      public function get additionalTextHtml() : _SafeCls_2117
      {
         return _bubble.findChildByName("additional_text") as _SafeCls_2117;
      }
      
      public function get disclaimerTextHtml() : _SafeCls_2117
      {
         return _bubble.findChildByName("disclaimer_text") as _SafeCls_2117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeCls_4486 = "_-e7"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4727 = "_-xa"
 * @identifier _SafeStr_4950 = "_-S1Z"
 * @identifier _SafeStr_5126 = "_-Q2H"
 * @identifier _SafeStr_7888 = "_-Is"
 * @identifier _SafeStr_8654 = "_-514"
 * @identifier _SafeStr_10226 = "_-P5"
 */
