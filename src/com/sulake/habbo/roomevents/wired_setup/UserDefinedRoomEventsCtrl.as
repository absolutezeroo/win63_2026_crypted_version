package com.sulake.habbo.roomevents.wired_setup
{
   import _SafePkg_1731._SafeCls_1876;
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2576.AllVariablesInRoom;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.*;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.InputSourcesConf;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.SelectorDefinition;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2727;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3528;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3026;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3390;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3155;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2449;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.UpdateSelectorMessageComposer;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_3197;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_3118;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_3344;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_2484;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_3053;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_2689;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.WiredVariablesSynchronizer;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionType;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionTypes;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes._SafeCls_3593;
   import com.sulake.habbo.roomevents.wired_setup.addons.AddonTypes;
   import com.sulake.habbo.roomevents.wired_setup.conditions.ConditionTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.selectors.SelectorTypes;
   import com.sulake.habbo.roomevents.wired_setup.triggerconfs.TriggerConfs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.AdvancedSettingsWrapperPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FooterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.HeaderPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.InputSourceSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.IlluminaWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.UbuntuWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterBlueWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterGreenWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.VolterYellowWiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.roomevents.wired_setup.variables.VariableTypes;
   import com.sulake.habbo.roomevents.wired_setup.variables._SafeCls_3688;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.utils.Dictionary;
   
   public class UserDefinedRoomEventsCtrl implements _SafeCls_2147
   {
      
      public static const STYLE_DEFAULT:String = "illumina";
      
      public static const UPDATE_MODE_NORMAL:int = 0;
      
      public static const _SafeStr_10545:int = 1;
      
      public static const UPDATE_MODE_SAVE_INTO_OTHER:int = 2;
      
      public static const STYLE_OPTIONS:Array = ["illumina","volter"];
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_9267:TriggerConfs = new TriggerConfs();
      
      private var _actionTypes:ActionTypes = new ActionTypes();
      
      private var _conditionTypes:ConditionTypes = new ConditionTypes();
      
      private var _addonTypes:AddonTypes = new AddonTypes();
      
      private var _selectorTypes:SelectorTypes = new SelectorTypes();
      
      private var _variableTypes:VariableTypes = new VariableTypes();
      
      private var _SafeStr_6372:Boolean = false;
      
      private var _SafeStr_5819:int = 1;
      
      private var _stuffs1:Dictionary = new Dictionary();
      
      private var _stuffs2:Dictionary = new Dictionary();
      
      private var _SafeStr_4552:_SafeCls_2448;
      
      private var _SafeStr_4580:_SafeCls_2869;
      
      private var _SafeStr_5372:RoomObjectHighLighter;
      
      private var _SafeStr_9888:Boolean = false;
      
      private var _variablesCallback:Function = null;
      
      private var _wiredStyles:_SafeCls_481;
      
      private var _SafeStr_6166:WiredStyle;
      
      private var _SafeStr_7072:WiredStyle;
      
      private var _SafeStr_4640:PresetManager;
      
      private var _configurationCache:Dictionary = new Dictionary();
      
      private var _SafeStr_8055:Dictionary = new Dictionary();
      
      private var _updateMode:int = 0;
      
      private var _SafeStr_8633:int = -2147483648;
      
      private var _SafeStr_9370:int = -2147483648;
      
      private var _frame:FramePreset;
      
      private var _headerPreset:HeaderPreset;
      
      private var _SafeStr_5048:CheckboxGroupPreset;
      
      private var _SafeStr_6390:SectionPreset;
      
      private var _SafeStr_5354:SliderSection;
      
      private var _initialWidth:int;
      
      private var _SafeStr_5845:AdvancedSettingsWrapperPreset;
      
      private var _SafeStr_5080:RadioGroupPreset;
      
      private var _SafeStr_4793:Vector.<InputSourceSection>;
      
      private var _SafeStr_6152:FooterPreset;
      
      public function UserDefinedRoomEventsCtrl(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_5372 = new RoomObjectHighLighter(param1);
         _SafeStr_4640 = new PresetManager(param1);
         _wiredStyles = new _SafeCls_481();
         _wiredStyles.add("volter",new VolterWiredStyle(param1));
         _wiredStyles.add("illumina",new IlluminaWiredStyle(param1));
         _wiredStyles.add("volter_yellow",new VolterYellowWiredStyle(param1));
         _wiredStyles.add("volter_blue",new VolterBlueWiredStyle(param1));
         _wiredStyles.add("volter_green",new VolterGreenWiredStyle(param1));
         _wiredStyles.add("ubuntu",new UbuntuWiredStyle(param1));
         _SafeStr_7072 = _wiredStyles["illumina"];
         _SafeStr_6166 = _wiredStyles.getValue("volter");
      }
      
      public function stuffAdded(param1:int) : void
      {
         if(activeStuffsDictionary[param1])
         {
            _SafeStr_5372.show(param1,_SafeStr_6372,_SafeStr_5819);
         }
      }
      
      public function stuffSelected(param1:int) : void
      {
         if(_frame == null || _SafeStr_4552 == null)
         {
            return;
         }
         if(_frame.isCopyingIntoMode)
         {
            return;
         }
         if(!isStuffSelectionMode() || !_SafeStr_4552.allowWallFurni && param1 < 0)
         {
            return;
         }
         if(activeStuffsDictionary[param1])
         {
            delete activeStuffsDictionary[param1];
            _SafeStr_5372.hide(param1,_SafeStr_6372,_SafeStr_5819);
         }
         else if(activeStuffsArray.length < _SafeStr_4552.furniLimit)
         {
            activeStuffsDictionary[param1] = true;
            _SafeStr_5372.show(param1,_SafeStr_6372,_SafeStr_5819);
         }
         onStuffsChanged();
      }
      
      private function isStuffSelectionMode() : Boolean
      {
         return _SafeStr_4552 && (_SafeStr_4552.inputSourcesConf.allowFurniSelection() || _SafeStr_4580.forceFurniSelection);
      }
      
      public function get hidePickFurniInstructions() : Boolean
      {
         if(_SafeStr_4552 == null)
         {
            return false;
         }
         if(_SafeStr_4580.forceHidePickFurniInstructions)
         {
            return true;
         }
         return !_SafeStr_4552.inputSourcesConf.isFurniSelectionDefault() && !_SafeStr_4580.forceFurniSelection;
      }
      
      private function resolveHolder() : _SafeCls_2661
      {
         return resolveHolderFor(_SafeStr_4552);
      }
      
      private function resolveHolderFor(param1:_SafeCls_2448) : _SafeCls_2661
      {
         if(param1 as _SafeCls_2449 != null)
         {
            return _SafeStr_9267;
         }
         if(param1 as _SafeCls_3528 != null)
         {
            return _actionTypes;
         }
         if(param1 as _SafeCls_3155 != null)
         {
            return _conditionTypes;
         }
         if(param1 as _SafeCls_2727 != null)
         {
            return _addonTypes;
         }
         if(param1 as SelectorDefinition != null)
         {
            return _selectorTypes;
         }
         if(param1 as _SafeCls_3390 != null)
         {
            return _variableTypes;
         }
         return null;
      }
      
      private function determineActiveWiredStyle() : WiredStyle
      {
         var _loc1_:String = null;
         if(_SafeStr_4552 == null || _SafeStr_4580 == null)
         {
            return _wiredStyles["volter"];
         }
         var _loc2_:_SafeCls_2302 = _roomEvents.sessionDataManager.getFloorItemData(_SafeStr_4552.stuffTypeId);
         if(_loc2_ != null)
         {
            _loc1_ = _loc2_.className;
            if(_loc1_ == "wf_ltdproto_act_toggle_state")
            {
               return _wiredStyles.getValue("volter_yellow");
            }
            if(_loc1_ == "wf_proto_trg_at_given_time")
            {
               return _wiredStyles.getValue("volter_blue");
            }
            if(_loc1_ == "wf_proto_cnd_trggrer_on_frn")
            {
               return _wiredStyles.getValue("volter_green");
            }
         }
         return _SafeStr_7072;
      }
      
      public function getStyleByName(param1:String) : WiredStyle
      {
         return _wiredStyles[param1];
      }
      
      private function getCacheKey(param1:_SafeCls_2661, param2:_SafeCls_2448) : String
      {
         return param1.getKey() + "-" + _SafeStr_6166.name + "-" + param1.getElementByCode(param2.code).code;
      }
      
      private function loadFromCache(param1:_SafeCls_2661, param2:_SafeCls_2448) : Boolean
      {
         var _loc3_:WiredConfigurationCache = null;
         var _loc4_:String = getCacheKey(param1,param2);
         if(_loc4_ in _configurationCache)
         {
            _loc3_ = _configurationCache[_loc4_];
            _frame = _loc3_.frame;
            _headerPreset = _loc3_.headerPreset;
            _SafeStr_5048 = _loc3_.selectorOptionsPreset;
            _SafeStr_6390 = _loc3_.furniPicksSectionPreset;
            _SafeStr_5354 = _loc3_.delayPreset;
            _SafeStr_5845 = _loc3_.advancedSettingsWrapperPreset;
            _SafeStr_5080 = _loc3_.conditionQuantifierOptions;
            _SafeStr_4793 = _loc3_.inputSourcePresets;
            _SafeStr_6152 = _loc3_.footerPreset;
            _initialWidth = _loc3_.initialWidth;
            return true;
         }
         return false;
      }
      
      private function storeInCache(param1:_SafeCls_2661, param2:_SafeCls_2448) : void
      {
         var _loc4_:String = getCacheKey(param1,param2);
         var _loc3_:WiredConfigurationCache = new WiredConfigurationCache(_frame,_headerPreset,_SafeStr_5048,_SafeStr_6390,_SafeStr_5354,_SafeStr_5845,_SafeStr_5080,_SafeStr_4793,_SafeStr_6152,_initialWidth);
         _configurationCache[_loc4_] = _loc3_;
      }
      
      private function createWindow() : Boolean
      {
         if(this._frame != null)
         {
            return false;
         }
         var _loc2_:_SafeCls_2661 = resolveHolder();
         if(_loc2_ == null || _SafeStr_4552 == null || _SafeStr_4580 == null)
         {
            return false;
         }
         if(useCache && loadFromCache(_loc2_,_SafeStr_4552))
         {
            showFrame();
            return true;
         }
         var _loc1_:WiredUIBuilder = new WiredUIBuilder(_SafeStr_4640,close,_loc2_.getKey(),_SafeStr_4580.code,isResizeEnabled);
         createHeader(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         createInputs(_SafeStr_4552,_loc2_,_SafeStr_4580,false,_loc1_);
         createSelectorOptions(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         createFurniPicks(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         createDelaySection(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         createAdvancedSections(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         createFooter(_SafeStr_4552,_loc2_,_SafeStr_4580,_loc1_);
         _loc1_.build(_SafeStr_4580.widthModifier,_SafeStr_4580.allowScrolling);
         _frame = _loc1_.frame;
         _initialWidth = _loc1_.initialWidth;
         _SafeStr_4580.onInit(_roomEvents);
         showFrame();
         if(useCache)
         {
            storeInCache(_loc2_,_SafeStr_4552);
         }
         return true;
      }
      
      public function resizeFrame() : void
      {
         _frame.resizeToWidth(_SafeStr_4580.widthModifier * _initialWidth);
      }
      
      private function showFrame() : void
      {
         var _loc1_:_SafeCls_1829 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.addChild(_frame.window);
         }
         _frame.window.center();
         _frame.window.activate();
      }
      
      private function hideFrame() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_frame != null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_frame.window);
            }
         }
      }
      
      private function createHeader(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         var _loc6_:int = 0;
         if(param3.hasStateSnapshot)
         {
            _loc6_ = 1;
         }
         var _loc5_:_SafeCls_3688 = param3 as _SafeCls_3688;
         if(_roomEvents.wiredMenu.isEnabled && _loc5_ != null)
         {
            _loc6_ = 2;
         }
         if(param3 instanceof _SafeCls_3593)
         {
            _loc6_ = 3;
         }
         _headerPreset = _SafeStr_4640.createHeaderPreset(getElementName(_SafeStr_4552.stuffTypeId),param2,_loc6_,applySnapshot,viewVariableInMenu,viewLogs);
         param4.addElements(_headerPreset);
      }
      
      private function createInputs(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:Boolean, param5:WiredUIBuilder) : void
      {
         var _loc6_:int = param3.inputMode;
         if(_loc6_ == DefaultElement.INPUTS_TYPE_UI_BUILDER)
         {
            param3.setRoomEvents(_roomEvents);
            param3.buildInputs(_SafeStr_4640,_SafeStr_6166,param5);
         }
      }
      
      private function createSelectorOptions(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         var _loc6_:SelectorDefinition = param1 as SelectorDefinition;
         var _loc5_:Boolean = _loc6_ != null;
         if(!_loc5_)
         {
            return;
         }
         _SafeStr_5048 = _SafeStr_4640.createCheckboxGroup([new CheckboxOptionParam("${wiredfurni.params.selector_option.0}"),new CheckboxOptionParam("${wiredfurni.params.selector_option.1}")]);
         var _loc7_:SectionPreset = _SafeStr_4640.createSection("${wiredfurni.params.selector_options_selector}",_SafeStr_5048);
         param4.addElements(_loc7_);
      }
      
      private function createFurniPicks(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         if(!isStuffSelectionMode() || hidePickFurniInstructions)
         {
            return;
         }
         var _loc5_:TextParam = new TextParam(1,false);
         _loc5_.textColor = _SafeStr_6166.softTextColor;
         _SafeStr_6390 = _SafeStr_4640.createSection("${wiredfurni.pickfurnis.caption}",_SafeStr_4640.createText("${wiredfurni.pickfurnis.desc}",_loc5_));
         param4.addElements(_SafeStr_6390);
      }
      
      private function createDelaySection(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         var _loc6_:_SafeCls_3528 = param1 as _SafeCls_3528;
         var _loc5_:ActionType = param3 as ActionType;
         if(_loc6_ == null || _loc5_ == null || !_loc5_.allowDelaying)
         {
            return;
         }
         _SafeStr_5354 = _SafeStr_4640.createSliderSection("wiredfurni.params.delay","seconds",SliderSection.CONVERTER_PULSES,0,20,1,false);
         param4.addElements(_SafeStr_5354);
      }
      
      private function getQuantifierKey(param1:_SafeCls_3155) : String
      {
         var _loc2_:int = param1.quantifierType;
         var _loc4_:String = _loc2_ == _SafeCls_3026._SafeStr_10389 ? "furni" : (_loc2_ == _SafeCls_3026._SafeStr_10374 ? "users" : (_loc2_ == _SafeCls_3026._SafeStr_10433 ? "variables" : ""));
         _loc4_ = _loc4_ + (param1.isInvert ? ".neg." : ".");
         return "wiredfurni.params.quantifier." + _loc4_;
      }
      
      private function createAdvancedSections(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         var _loc6_:* = null;
         var _loc15_:String = null;
         var _loc11_:SectionPreset = null;
         var _loc7_:InputSourcesConf = param1.inputSourcesConf;
         var _loc5_:Boolean = _loc7_.amountFurniSelections > 0;
         var _loc14_:Boolean = _loc7_.amountUserSelections > 0;
         var _loc12_:_SafeCls_3155 = param1 as _SafeCls_3155;
         var _loc9_:Boolean = _loc12_ != null && _loc12_.quantifierType != _SafeCls_3026._SafeStr_10247;
         var _loc13_:Boolean = param1.advancedMode && (_loc5_ || _loc14_ || _loc9_);
         if(!_loc13_)
         {
            return;
         }
         var _loc8_:Array = [];
         if(_loc9_)
         {
            _loc15_ = getQuantifierKey(_loc12_);
            _SafeStr_5080 = _SafeStr_4640.createRadioGroup([new RadioButtonParam(0,"${" + _loc15_ + 0 + "}"),new RadioButtonParam(1,"${" + _loc15_ + 1 + "}")]);
            _loc11_ = _SafeStr_4640.createSection("${wiredfurni.params.quantifier_selection}",_SafeStr_5080);
            _loc8_.push(_loc11_);
         }
         createAdvancedInputSources(param1,param2,param3);
         for each(_loc6_ in _SafeStr_4793)
         {
            _loc8_.push(_loc6_);
         }
         var _loc10_:Boolean = param3.advancedAlwaysVisible();
         _SafeStr_5845 = _SafeStr_4640.createAdvancedSettingsWrapperPreset(_loc8_,_loc10_);
         param4.addElements(_SafeStr_5845);
      }
      
      private function createAdvancedInputSources(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869) : void
      {
         var _loc9_:int = 0;
         var _loc10_:InputSourceSection = null;
         var _loc11_:String = null;
         var _loc5_:InputSourcesConf = param1.inputSourcesConf;
         _SafeStr_4793 = new Vector.<InputSourceSection>();
         var _loc7_:Array = param3.mergedSelections();
         var _loc4_:Array = [];
         var _loc6_:Array = [];
         for each(var _loc8_ in _loc7_)
         {
            _loc4_.push(_loc8_[0]);
            _loc6_.push(_loc8_[1]);
         }
         _loc9_ = 0;
         while(_loc9_ < _loc5_.amountFurniSelections)
         {
            if(_loc4_.indexOf(_loc9_) == -1)
            {
               _loc11_ = "${" + param3.furniSelectionTitle(_loc9_) + "}";
               _loc10_ = _SafeStr_4640.createInputSourceSection(_loc11_,WiredInputSourcePicker._SafeStr_4603,_loc9_,null,false,param1.inputSourcesConf.isDualFurniPickingMode());
               _SafeStr_4793.push(_loc10_);
            }
            _loc9_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc5_.amountUserSelections)
         {
            if(_loc6_.indexOf(_loc9_) == -1)
            {
               _loc11_ = "${" + param3.userSelectionTitle(_loc9_) + "}";
               _loc10_ = _SafeStr_4640.createInputSourceSection(_loc11_,WiredInputSourcePicker.USER_SOURCE,_loc9_);
               _SafeStr_4793.push(_loc10_);
            }
            _loc9_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc11_ = "${" + param3.mergedSelectionTitle(_loc9_) + "}";
            _loc10_ = _SafeStr_4640.createInputSourceSection(_loc11_,WiredInputSourcePicker.MERGED_SOURCE,_loc9_,param3.mergedSourceOptions(_loc9_),param3.hasCustomTypePicker(_loc9_),param1.inputSourcesConf.isDualFurniPickingMode());
            _SafeStr_4793.push(_loc10_);
            _loc9_++;
         }
      }
      
      private function createFooter(param1:_SafeCls_2448, param2:_SafeCls_2661, param3:_SafeCls_2869, param4:WiredUIBuilder) : void
      {
         _SafeStr_6152 = _SafeStr_4640.createFooterPreset(save,close);
         param4.addElements(_SafeStr_6152);
      }
      
      private function fixQuantifierNames() : void
      {
         var _loc1_:_SafeCls_3155 = null;
         var _loc2_:String = null;
         if(_SafeStr_5080 != null)
         {
            _loc1_ = _SafeStr_4552 as _SafeCls_3155;
            if(_loc1_ == null)
            {
               return;
            }
            _loc2_ = getQuantifierKey(_loc1_);
            _SafeStr_5080._SafeStr_4547(0).text = "${" + _loc2_ + 0 + "}";
            _SafeStr_5080._SafeStr_4547(1).text = "${" + _loc2_ + 1 + "}";
         }
      }
      
      private function onEditStartUpdateCommonUI() : void
      {
         _headerPreset.updateName(getElementName(_SafeStr_4552.stuffTypeId));
         var _loc1_:SelectorDefinition = _SafeStr_4552 as SelectorDefinition;
         if(_SafeStr_5048 != null && _loc1_ != null)
         {
            _SafeStr_5048._SafeStr_4547(0).selected = _loc1_.isFilter;
            _SafeStr_5048._SafeStr_4547(1).selected = _loc1_.isInvert;
         }
         var _loc3_:_SafeCls_3688 = _SafeStr_4580 as _SafeCls_3688;
         if(_loc3_ != null && _roomEvents.wiredMenu.isEnabled)
         {
            _headerPreset.buttonVisible = _loc3_.initialVariableName.length > 0;
         }
         onStuffsChanged();
         var _loc4_:_SafeCls_3528 = _SafeStr_4552 as _SafeCls_3528;
         if(_SafeStr_5354 != null && _loc4_ != null)
         {
            _SafeStr_5354.value = _loc4_.delayInPulses;
         }
         var _loc2_:Boolean = _SafeStr_4552.advancedMode && (isUsingAdvancedSettings || _SafeStr_4580.advancedAlwaysVisible());
         if(_SafeStr_5845 != null)
         {
            _SafeStr_5845.expanded = _loc2_;
         }
         var _loc6_:_SafeCls_3155 = _SafeStr_4552 as _SafeCls_3155;
         if(_loc6_ != null && _loc6_.quantifierType != _SafeCls_3026._SafeStr_10247 && _SafeStr_5080 != null)
         {
            _SafeStr_5080.selected = _loc6_.quantifierCode;
            fixQuantifierNames();
         }
         if(_SafeStr_4793 != null)
         {
            for each(var _loc5_ in _SafeStr_4793)
            {
               _loc5_.refresh(_SafeStr_4552,_SafeStr_4580);
               if(_loc5_.baseSourceType == WiredInputSourcePicker.MERGED_SOURCE)
               {
                  _loc5_.sourceType = _SafeStr_4580.getMergedType(_loc5_.id);
               }
            }
         }
         _SafeStr_6152.saveButtonDisabled = !_roomEvents.wiredMenu.hasWritePermission;
         _frame.refreshForNewTriggerable();
      }
      
      private function get activeStuffsDictionary() : Dictionary
      {
         if(!_SafeStr_6372 || _SafeStr_5819 == 1)
         {
            return _stuffs1;
         }
         return _stuffs2;
      }
      
      private function get activeStuffsArray() : Array
      {
         if(!_SafeStr_6372 || _SafeStr_5819 == 1)
         {
            return getStuffIds();
         }
         return getStuffIds2();
      }
      
      public function set activeFurniPicks(param1:int) : void
      {
         _SafeStr_5819 = param1;
         if(_SafeStr_4793 != null)
         {
            for each(var _loc2_ in _SafeStr_4793)
            {
               _loc2_.activeFurniPicksChanged();
            }
         }
      }
      
      public function get activeFurniPicks() : int
      {
         return _SafeStr_5819;
      }
      
      private function hideFurniHighlights() : void
      {
         _SafeStr_5372.hideAll(_stuffs1,true,1);
         _SafeStr_5372.hideAll(_stuffs2,true,2);
      }
      
      public function close() : void
      {
         if(_SafeStr_4552 != null)
         {
            _SafeStr_5372.unhighlightActiveWired(_SafeStr_4552.id);
            _SafeStr_4580.onEditEnd();
            _SafeStr_4552 = null;
            _SafeStr_4580 = null;
         }
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         if(_frame)
         {
            savePosition();
            hideFrame();
            _headerPreset = null;
            _SafeStr_5048 = null;
            _SafeStr_6390 = null;
            _SafeStr_5354 = null;
            _SafeStr_6152 = null;
            _SafeStr_5080 = null;
            _SafeStr_5845 = null;
            _SafeStr_4793 = null;
            _initialWidth = -1;
            if(!useCache)
            {
               _frame.dispose();
            }
            _frame = null;
         }
         if(_variablesCallback != null)
         {
            _roomEvents.variablesSynchronizer.removeListener(_variablesCallback);
            _variablesCallback = null;
         }
      }
      
      private function synchronizeTriggerable(param1:_SafeCls_2448) : Boolean
      {
         var synchronizer:WiredVariablesSynchronizer;
         var updated:_SafeCls_2448 = param1;
         var variablesList:AllVariablesInRoom = updated.wiredContext.roomVariablesList;
         if(variablesList != null && variablesList.needsSynchronize)
         {
            synchronizer = _roomEvents.variablesSynchronizer;
            if(_variablesCallback != null)
            {
               synchronizer.removeListener(_variablesCallback);
            }
            _variablesCallback = function(param1:Vector.<WiredVariable>):void
            {
               _variablesCallback = null;
               updated.wiredContext.roomVariablesList.synchronize(param1);
               prepareForUpdate(updated);
            };
            synchronizer.getAllVariables(_variablesCallback,true,variablesList.hash);
            return true;
         }
         return false;
      }
      
      private function savePosition() : void
      {
         if(_frame == null)
         {
            return;
         }
         _SafeStr_8633 = _frame.window.x;
         _SafeStr_9370 = _frame.window.y;
      }
      
      private function restorePositionAndActivate() : void
      {
         if(_frame == null)
         {
            return;
         }
         if(_SafeStr_8633 == -2147483648)
         {
            _frame.window.center();
         }
         else
         {
            _frame.window.x = _SafeStr_8633;
            _frame.window.y = _SafeStr_9370;
         }
         _frame.window.activate();
      }
      
      public function prepareForUpdate(param1:_SafeCls_2448) : void
      {
         var _loc4_:_SafeCls_2661 = null;
         var _loc6_:_SafeCls_2869 = null;
         var _loc3_:Object = null;
         if(_frame != null && _SafeStr_4580 != null && _frame.isCopyingIntoMode)
         {
            _loc4_ = resolveHolderFor(param1);
            _loc6_ = _loc4_.getElementByCode(param1.code);
            if(_loc6_ == _SafeStr_4580)
            {
               update(2,param1.id);
            }
            else
            {
               _loc3_ = {};
               _loc3_["time_display"] = 2500;
               _roomEvents.notifications.addItem("${notification.wired.pasted_into_fail}","wired",null,null,_loc3_);
            }
            return;
         }
         if(synchronizeTriggerable(param1))
         {
            return;
         }
         if(_frame)
         {
            close();
         }
         _SafeStr_4552 = param1;
         _SafeStr_6372 = param1.inputSourcesConf.isDualFurniPickingMode();
         _SafeStr_5819 = 1;
         _SafeStr_4580 = resolveHolder().getElementByCode(_SafeStr_4552.code);
         _SafeStr_6166 = determineActiveWiredStyle();
         if(!createWindow())
         {
            _SafeStr_4552 = null;
            _SafeStr_4580 = null;
            return;
         }
         _SafeCls_51.log("Received: " + _SafeStr_4552 + ", " + param1.code);
         _SafeStr_5372.highlightActiveWired(_SafeStr_4552.id);
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         for each(var _loc2_ in _SafeStr_4552.stuffIds)
         {
            _stuffs1[_loc2_] = true;
         }
         for each(var _loc5_ in _SafeStr_4552.stuffIds2)
         {
            _stuffs2[_loc5_] = true;
         }
         _SafeStr_4580.onEditStart(_SafeStr_4552);
         if(_SafeStr_6372)
         {
            _SafeStr_5372.showAll(_stuffs1,true,1);
            _SafeStr_5372.showAll(_stuffs2,true,2);
         }
         else
         {
            _SafeStr_5372.showAll(_stuffs1,false,0);
         }
         onEditStartUpdateCommonUI();
         _SafeStr_4580.onEditInitialized();
         restorePositionAndActivate();
      }
      
      public function get isUsingAdvancedSettings() : Boolean
      {
         return _SafeStr_4552 && (_SafeStr_4552.usingCustomInputSources || _SafeStr_4580.usingCustomAdvancedSettings);
      }
      
      public function stuffRemoved(param1:int) : void
      {
         if(_frame == null || _SafeStr_4552 == null)
         {
            return;
         }
         if(_SafeStr_4552.id == param1)
         {
            close();
            return;
         }
         var _loc2_:Boolean = false;
         if(_stuffs1[param1])
         {
            delete _stuffs1[param1];
            _loc2_ = true;
         }
         if(_stuffs2[param1])
         {
            delete _stuffs2[param1];
            _loc2_ = true;
         }
         if(_loc2_)
         {
            onStuffsChanged();
         }
      }
      
      public function clearStuffPicks() : void
      {
         hideFurniHighlights();
         _stuffs1 = new Dictionary();
         _stuffs2 = new Dictionary();
         onStuffsChanged();
      }
      
      public function resetToDefault() : void
      {
         var _loc2_:int = 0;
         savePosition();
         _SafeStr_4552.intParams = _SafeStr_4552.defaultIntParams.concat();
         _SafeStr_4552.stringParam = "";
         var _loc5_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_4552.variableIds)
         {
            _loc5_.push(0);
            _loc2_ += 1;
         }
         _SafeStr_4552.variableIds = _loc5_;
         _SafeStr_4552.stuffIds = [];
         _SafeStr_4552.stuffIds2 = [];
         _SafeStr_4552.furniSourceTypes = _SafeStr_4552.inputSourcesConf.defaultFurniSources.concat();
         _SafeStr_4552.userSourceTypes = _SafeStr_4552.inputSourcesConf.defaultUserSources.concat();
         var _loc3_:_SafeCls_3528 = _SafeStr_4552 as _SafeCls_3528;
         var _loc1_:_SafeCls_3155 = _SafeStr_4552 as _SafeCls_3155;
         var _loc4_:SelectorDefinition = _SafeStr_4552 as SelectorDefinition;
         if(_loc3_ != null)
         {
            _loc3_.delayInPulses = 0;
         }
         if(_loc1_ != null)
         {
            _loc1_.quantifierCode = 0;
         }
         if(_loc4_ != null)
         {
            _loc4_.isFilter = false;
            _loc4_.isInvert = false;
         }
         prepareForUpdate(_SafeStr_4552);
         restorePositionAndActivate();
      }
      
      public function createClipboardCopy() : void
      {
         var _loc2_:_SafeCls_2661 = resolveHolder();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc2_.getKey() + "-" + _SafeStr_4580.code;
         var _loc3_:ClipboardWiredEntry = new ClipboardWiredEntry(_SafeStr_4580.readIntParamsFromForm(),_SafeStr_4580.readStringParamFromForm(),_SafeStr_4580.readVariableIdsFromForm(),getStuffIds(),getStuffIds2(),_SafeStr_4552.furniSourceTypes.concat(),_SafeStr_4552.userSourceTypes.concat());
         if(_SafeStr_4552 is _SafeCls_3528)
         {
            _loc3_.delayInPulses = getActionDelay();
         }
         if(_SafeStr_4552 is _SafeCls_3155)
         {
            _loc3_.quantifierCode = resolveQuantifier();
         }
         if(_SafeStr_4552 is SelectorDefinition)
         {
            _loc3_.isFilter = isSelectorFilter();
            _loc3_.isInvert = isSelectorInvert();
         }
         _SafeStr_8055[_loc4_] = _loc3_;
         _frame.updateButtonDisabledStates();
         var _loc1_:Object = {};
         _loc1_["time_display"] = 2500;
         _roomEvents.notifications.addItem("${notification.wired.copied}","wired",null,null,_loc1_);
      }
      
      public function pasteFromClipboard() : void
      {
         var _loc3_:_SafeCls_2661 = resolveHolder();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc6_:String = _loc3_.getKey() + "-" + _SafeStr_4580.code;
         var _loc5_:ClipboardWiredEntry = _SafeStr_8055[_loc6_];
         if(_loc5_ == null)
         {
            return;
         }
         savePosition();
         _SafeStr_4552.intParams = _loc5_.intParams.concat();
         _SafeStr_4552.stringParam = _loc5_.stringParam.concat();
         _SafeStr_4552.variableIds = _loc5_.variableIds.concat();
         _SafeStr_4552.stuffIds = _loc5_.stuffIds.concat();
         _SafeStr_4552.stuffIds2 = _loc5_.stuffIds2.concat();
         _SafeStr_4552.furniSourceTypes = _loc5_.furniSourceTypes.concat();
         _SafeStr_4552.userSourceTypes = _loc5_.userSourceTypes.concat();
         var _loc2_:_SafeCls_3528 = _SafeStr_4552 as _SafeCls_3528;
         var _loc1_:_SafeCls_3155 = _SafeStr_4552 as _SafeCls_3155;
         var _loc4_:SelectorDefinition = _SafeStr_4552 as SelectorDefinition;
         if(_loc2_ != null)
         {
            _loc2_.delayInPulses = _loc5_.delayInPulses;
         }
         if(_loc1_ != null)
         {
            _loc1_.quantifierCode = _loc5_.quantifierCode;
         }
         if(_loc4_ != null)
         {
            _loc4_.isFilter = _loc5_.isFilter;
            _loc4_.isInvert = _loc5_.isInvert;
         }
         prepareForUpdate(_SafeStr_4552);
         restorePositionAndActivate();
      }
      
      public function hasCurrentElementInClipboard() : Boolean
      {
         var _loc1_:String = resolveHolder().getKey() + "-" + _SafeStr_4580.code;
         return _loc1_ in _SafeStr_8055;
      }
      
      private function onStuffsChanged() : void
      {
         if(_SafeStr_4552 == null || _frame == null)
         {
            return;
         }
         var _loc3_:int = int(this.getStuffIds().length);
         var _loc1_:int = _SafeStr_4552.furniLimit;
         _roomEvents.localization.registerParameter("wiredfurni.pickfurnis.caption","count","" + _loc3_);
         _roomEvents.localization.registerParameter("wiredfurni.pickfurnis.caption","limit","" + _loc1_);
         if(_SafeStr_4793 != null)
         {
            for each(var _loc2_ in _SafeStr_4793)
            {
               _loc2_.refresh(_SafeStr_4552,_SafeStr_4580);
            }
         }
         _frame.updateButtonDisabledStates();
      }
      
      private function save() : void
      {
         var _loc1_:Object = null;
         if(_SafeStr_4552 == null || _frame == null)
         {
            return;
         }
         if(_SafeStr_4552 as SelectorDefinition != null && isSelectorInvert() && !isSelectorFilter())
         {
            _roomEvents.windowManager.confirm("${wiredfurni.danger.1.change.confirm.title}","${wiredfurni.danger.1.change.confirm.body}",0,confirmCallback);
         }
         else if(!isOwner(_SafeStr_4552.id) && !_SafeStr_9888)
         {
            _roomEvents.windowManager.confirm("${wiredfurni.nonowner.change.confirm.title}","${wiredfurni.nonowner.change.confirm.body}",0,confirmCallback);
         }
         else
         {
            _loc1_ = _SafeStr_4580.requireConfirmation;
            if(_loc1_ != null)
            {
               _roomEvents.windowManager.confirm(_loc1_.title,_loc1_.body,0,confirmCallback);
            }
            else
            {
               update();
            }
         }
      }
      
      private function isSelectorFilter() : Boolean
      {
         return _SafeStr_5048 != null && _SafeStr_5048._SafeStr_4547(0).selected;
      }
      
      private function isSelectorInvert() : Boolean
      {
         return _SafeStr_5048 != null && _SafeStr_5048._SafeStr_4547(1).selected;
      }
      
      private function isEditing() : Boolean
      {
         return _SafeStr_4580 != null && _SafeStr_4552 != null && _frame != null;
      }
      
      private function confirmCallback(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_9888 = true;
            if(isEditing())
            {
               update();
            }
         }
      }
      
      public function onSaveFailure() : void
      {
         if(_updateMode == 1)
         {
            _updateMode = 0;
         }
      }
      
      public function onSaveSuccess() : void
      {
         var _loc1_:Object = {};
         _loc1_["time_display"] = 2500;
         if(_updateMode == 0)
         {
            close();
         }
         else if(_updateMode == 1)
         {
            _roomEvents.notifications.addItem("${notification.wired.saved}","wired",null,null,_loc1_);
         }
         else if(_updateMode == 2)
         {
            _roomEvents.notifications.addItem("${notification.wired.pasted_into}","wired",null,null,_loc1_);
         }
         _updateMode = 0;
      }
      
      public function update(param1:int = 0, param2:int = -1) : void
      {
         var _loc3_:String = _SafeStr_4580.validate();
         if(_loc3_ != null)
         {
            _roomEvents.windowManager.alert("${wiredfurni.error.title}",_loc3_,0,null);
            return;
         }
         _updateMode = param1;
         if(param2 == -1)
         {
            param2 = _SafeStr_4552.id;
         }
         if(_SafeStr_4552 as _SafeCls_2449 != null)
         {
            _roomEvents.send(new _SafeCls_2484(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_4552 as _SafeCls_3528 != null)
         {
            _roomEvents.send(new _SafeCls_2689(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),getActionDelay(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_4552 as _SafeCls_3155 != null)
         {
            _roomEvents.send(new _SafeCls_3197(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveQuantifier(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_4552 as _SafeCls_2727 != null)
         {
            _roomEvents.send(new _SafeCls_3344(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_4552 as SelectorDefinition != null)
         {
            _roomEvents.send(new UpdateSelectorMessageComposer(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFilterField(),resolveInverseField(),resolveFurniSources(),resolveUserSources()));
         }
         else if(_SafeStr_4552 as _SafeCls_3390 != null)
         {
            _roomEvents.send(new _SafeCls_3053(param2,resolveIntParams(),resolveVariableIds(),resolveStringParam(),getStuffIds(),getStuffIds2(),resolveFurniSources(),resolveUserSources()));
         }
      }
      
      public function getActionDelay() : int
      {
         if(_SafeStr_5354 == null)
         {
            return 0;
         }
         return _SafeStr_5354.value;
      }
      
      private function applySnapshot() : void
      {
         _roomEvents.send(new _SafeCls_3118(_SafeStr_4552.id));
      }
      
      private function viewVariableInMenu() : void
      {
         var _loc1_:_SafeCls_3688 = _SafeStr_4580 as _SafeCls_3688;
         if(_loc1_ == null || _loc1_.initialVariableName.length == 0)
         {
            return;
         }
         _roomEvents.context.createLinkEvent("wiredmenu/open/variable_overview/" + _loc1_.initialVariableName);
      }
      
      private function viewLogs() : void
      {
         _roomEvents.context.createLinkEvent("wiredmenu/logs");
      }
      
      private function resolveIntParams() : Array
      {
         return _SafeStr_4580.readIntParamsFromForm();
      }
      
      private function resolveVariableIds() : Array
      {
         return _SafeStr_4580.readVariableIdsFromForm();
      }
      
      private function resolveStringParam() : String
      {
         return _SafeStr_4580.readStringParamFromForm();
      }
      
      private function resolveFurniSources() : Array
      {
         return _SafeStr_4552.furniSourceTypes;
      }
      
      private function resolveUserSources() : Array
      {
         return _SafeStr_4552.userSourceTypes;
      }
      
      public function getStuffIds() : Array
      {
         var _loc2_:Array = [];
         for(var _loc1_ in _stuffs1)
         {
            _loc2_.push(int(_loc1_));
         }
         return _loc2_;
      }
      
      public function getStuffIds2() : Array
      {
         var _loc1_:Array = [];
         for(var _loc2_ in _stuffs2)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      public function resolveQuantifier() : int
      {
         if(_SafeStr_5080 == null)
         {
            return 0;
         }
         return _SafeStr_5080.selected;
      }
      
      public function resolveFilterField() : Boolean
      {
         return isSelectorFilter();
      }
      
      public function resolveInverseField() : Boolean
      {
         return isSelectorInvert();
      }
      
      private function getElementName(param1:int) : String
      {
         var _loc2_:_SafeCls_2302 = _roomEvents.sessionDataManager.getFloorItemData(param1);
         if(_loc2_ == null)
         {
            _SafeCls_51.log("COULD NOT FIND FURNIDATA FOR " + param1);
            return "NAME: " + param1;
         }
         return _loc2_.localizedName;
      }
      
      private function isOwner(param1:int) : Boolean
      {
         var _loc4_:IRoomObject = _roomEvents.roomEngine.getRoomObject(_roomEvents.roomId,param1,10);
         if(_loc4_ == null)
         {
            return false;
         }
         var _loc3_:IRoomObjectModel = _loc4_.getModel();
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Number = _loc4_.getModel().getNumber("furniture_owner_id");
         return _loc2_ == _roomEvents.sessionDataManager.userId;
      }
      
      public function onGuildMemberships(param1:_SafeCls_1876) : void
      {
         if(_SafeStr_4580 != null)
         {
            _SafeStr_4580.onGuildMemberships(param1);
         }
      }
      
      public function updateSourceContainer(param1:int, param2:int) : void
      {
         if(_SafeStr_4793 != null)
         {
            for each(var _loc3_ in _SafeStr_4793)
            {
               if(_loc3_.baseSourceType == param1 && _loc3_.id == param2)
               {
                  _loc3_.refresh(_SafeStr_4552,_SafeStr_4580);
               }
            }
         }
      }
      
      public function setMergedSourceType(param1:int, param2:int) : void
      {
         if(_SafeStr_4793 != null)
         {
            for each(var _loc3_ in _SafeStr_4793)
            {
               if(_loc3_.id == param1 && _loc3_.baseSourceType == WiredInputSourcePicker.MERGED_SOURCE)
               {
                  _loc3_.sourceType = param2;
               }
            }
         }
      }
      
      public function get wiredStyle() : WiredStyle
      {
         return _SafeStr_6166;
      }
      
      public function setPreferredWiredStyleByName(param1:String) : void
      {
         if(param1 == _SafeStr_7072.name)
         {
            return;
         }
         var _loc2_:WiredStyle = _wiredStyles[param1];
         if(_loc2_ == null)
         {
            return;
         }
         clearCache();
         _SafeStr_7072 = _loc2_;
      }
      
      public function get presetManager() : PresetManager
      {
         return _SafeStr_4640;
      }
      
      private function get isResizeEnabled() : Boolean
      {
         return false;
      }
      
      private function get useCache() : Boolean
      {
         return true;
      }
      
      public function clearCache() : void
      {
         close();
         for each(var _loc1_ in _configurationCache)
         {
            _loc1_.frame.dispose();
         }
         _configurationCache = new Dictionary();
      }
      
      public function hasUIOpen() : Boolean
      {
         return _SafeStr_4552 != null && _SafeStr_4580 != null && _frame != null && _frame.window.parent != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1876 = "_-x5"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2147 = "_-u1o"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2449 = "_-xe"
 * @identifier _SafeCls_2484 = "_-Wm"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2689 = "_-r1g"
 * @identifier _SafeCls_2727 = "_-Ap"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_3026 = "_-Y2H"
 * @identifier _SafeCls_3053 = "_-b26"
 * @identifier _SafeCls_3118 = "_-31y"
 * @identifier _SafeCls_3155 = "_-ss"
 * @identifier _SafeCls_3197 = "_-31W"
 * @identifier _SafeCls_3344 = "_-S2q"
 * @identifier _SafeCls_3390 = "_-l1i"
 * @identifier _SafeCls_3528 = "_-B2N"
 * @identifier _SafeCls_3593 = "_-P1k"
 * @identifier _SafeCls_3688 = "_-821"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4552 = "_-DA"
 * @identifier _SafeStr_4580 = "_-G2B"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4793 = "_-L23"
 * @identifier _SafeStr_5048 = "_-x1Z"
 * @identifier _SafeStr_5080 = "_-62k"
 * @identifier _SafeStr_5354 = "_-L2m"
 * @identifier _SafeStr_5372 = "_-8q"
 * @identifier _SafeStr_5819 = "_-6P"
 * @identifier _SafeStr_5845 = "_-g2"
 * @identifier _SafeStr_6152 = "_-c1A"
 * @identifier _SafeStr_6166 = "_-A2"
 * @identifier _SafeStr_6372 = "_-a23"
 * @identifier _SafeStr_6390 = "_-B1O"
 * @identifier _SafeStr_7072 = "_-01n"
 * @identifier _SafeStr_8055 = "_-5X"
 * @identifier _SafeStr_8633 = "_-B2Q"
 * @identifier _SafeStr_9267 = "_-z1X"
 * @identifier _SafeStr_9370 = "_-Z1p"
 * @identifier _SafeStr_9888 = "_-71E"
 * @identifier _SafeStr_10247 = "_-7J"
 * @identifier _SafeStr_10374 = "_-C1s"
 * @identifier _SafeStr_10389 = "_-b18"
 * @identifier _SafeStr_10433 = "_-N2t"
 * @identifier _SafeStr_10545 = "_-j1k"
 */
