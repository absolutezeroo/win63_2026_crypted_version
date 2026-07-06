package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.ButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TradeRuleListEditorPreset extends WiredUIPreset
   {
      
      public static const MAX_RULES:int = 3;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_4988:Vector.<TradeRuleEditorPreset>;
      
      private var _SafeStr_6472:ButtonPreset;
      
      private var _SafeStr_7310:Function;
      
      private var _SafeStr_7275:Function;
      
      public function TradeRuleListEditorPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Function, param5:Function)
      {
         super(param1,param2,param3);
         _SafeStr_7310 = param4;
         _SafeStr_7275 = param5;
         _SafeStr_4652 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_4652.spacing = param3.genericVerticalSpacing;
         _SafeStr_6472 = param2.createButton("${wiredcontracts.payment_add_more}",onAddMore);
         _SafeStr_4988 = new Vector.<TradeRuleEditorPreset>();
         _SafeStr_4652.addListItem(_SafeStr_6472.window);
         refreshAddMoreVisibility();
      }
      
      public function set rules(param1:Vector.<TradeRequirementRule>) : void
      {
         var _loc2_:TradeRuleEditorPreset = null;
         removeAllRules();
         if(param1.length == 0)
         {
            param1 = new Vector.<TradeRequirementRule>();
            param1.push(new TradeRequirementRule(new Vector.<TradeRequirementNode>()));
         }
         var _loc3_:int = 1;
         for each(var _loc4_ in param1)
         {
            _loc2_ = _SafeStr_4640.createRuleEditorPreset("-",_SafeStr_7310,_SafeStr_7275,_loc3_ == 1 ? null : onRuleRemoved);
            _loc2_.rule = _loc4_.deepCopy();
            _SafeStr_4988.push(_loc2_);
            _SafeStr_4652.addListItemAt(_loc2_.window,_SafeStr_4652.numListItems - 1);
            _loc2_.resizeToWidth(_SafeStr_4652.width);
            _loc3_ += 1;
         }
         fixNames();
         refreshAddMoreVisibility();
      }
      
      public function finalizeRules() : Vector.<TradeRequirementRule>
      {
         var _loc1_:TradeRequirementRule = null;
         var _loc2_:Vector.<TradeRequirementRule> = new Vector.<TradeRequirementRule>();
         for each(var _loc3_ in _SafeStr_4988)
         {
            _loc1_ = _loc3_.finalizeRule();
            if(_loc1_.nodes.length > 0)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      private function onAddMore() : void
      {
         var _loc3_:int = _SafeStr_4652.numListItems;
         var _loc2_:TradeRequirementRule = new TradeRequirementRule(new Vector.<TradeRequirementNode>());
         var _loc1_:TradeRuleEditorPreset = _SafeStr_4640.createRuleEditorPreset("",_SafeStr_7310,_SafeStr_7275,_loc3_ == 1 ? null : onRuleRemoved);
         _loc1_.rule = _loc2_;
         _SafeStr_4988.push(_loc1_);
         _SafeStr_4652.addListItemAt(_loc1_.window,_loc3_ - 1);
         _loc1_.resizeToWidth(_SafeStr_4652.width);
         fixNames();
         refreshAddMoreVisibility();
      }
      
      private function refreshAddMoreVisibility() : void
      {
         _SafeStr_6472.disabled = _SafeStr_4988.length >= 3;
      }
      
      private function onRuleRemoved(param1:TradeRuleEditorPreset) : void
      {
         var _loc2_:int = _SafeStr_4988.indexOf(param1);
         if(_loc2_ == -1)
         {
            return;
         }
         _SafeStr_4652.removeListItemAt(_loc2_);
         _SafeStr_4988.removeAt(_loc2_);
         param1.dispose();
         fixNames();
         refreshAddMoreVisibility();
      }
      
      private function removeAllRules() : void
      {
         while(_SafeStr_4652.numListItems > 1)
         {
            _SafeStr_4652.removeListItemAt(0);
         }
         for each(var _loc1_ in _SafeStr_4988)
         {
            _loc1_.dispose();
         }
         _SafeStr_4988 = new Vector.<TradeRuleEditorPreset>();
         refreshAddMoreVisibility();
      }
      
      private function fixNames() : void
      {
         var _loc3_:String = null;
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_4988)
         {
            _loc1_++;
            _loc3_ = localizations.getLocalizationWithParams("wiredcontracts.payment_rule","","i",_loc1_);
            _loc2_.updateTitle(_loc3_);
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_4652;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4652.width = param1;
         for each(var _loc2_ in _SafeStr_4988)
         {
            _loc2_.resizeToWidth(param1);
         }
         _SafeStr_6472.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_4988)
         {
            _loc1_.push(_loc2_);
         }
         _loc1_.push(_SafeStr_6472);
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_4988 = null;
         _SafeStr_6472 = null;
         _SafeStr_7310 = null;
         _SafeStr_7275 = null;
         _SafeStr_4652.dispose();
         _SafeStr_4652 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4988 = "_-X1q"
 * @identifier _SafeStr_6472 = "_-PP"
 * @identifier _SafeStr_7275 = "_-KV"
 * @identifier _SafeStr_7310 = "_-Y1v"
 */
