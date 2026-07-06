package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.addons.levelupper.AbstractLevelUpConfig;
   import com.sulake.habbo.roomevents.wired_setup.addons.levelupper.ExponentialLevelUpper;
   import com.sulake.habbo.roomevents.wired_setup.addons.levelupper.InterpolateLevelUpper;
   import com.sulake.habbo.roomevents.wired_setup.addons.levelupper.LinearLevelUpper;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.applications.SubVariableParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextAreaPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.LevelXpPreviewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.SubVariableCreatorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4387 extends DefaultAddonType implements _SafeCls_64
   {
      
      private static var MODE_MANUAL:int = 0;
      
      private static var MODE_LINEAR:int = 1;
      
      private static var MODE_EXPONENTIAL:int = 2;
      
      private var _modeOptionGroup:RadioGroupPreset;
      
      private var _SafeStr_7475:TextAreaPreset;
      
      private var _SafeStr_6779:NamedNumberInputPreset;
      
      private var _maxLevel1:NamedNumberInputPreset;
      
      private var _SafeStr_6766:NamedNumberInputPreset;
      
      private var _SafeStr_6824:NamedNumberInputPreset;
      
      private var _maxLevel2:NamedNumberInputPreset;
      
      private var _SafeStr_7488:LevelXpPreviewPreset;
      
      private var _SafeStr_7855:SubVariableCreatorPreset;
      
      private var _cachedIntParams:Array;
      
      private var _SafeStr_9304:String;
      
      public function _SafeCls_4387()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.VARIABLE_LEVEL_UP;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc8_:Array = [];
         var _loc7_:RadioButtonParam = new RadioButtonParam(1,loc("wiredfurni.params.levelup." + "mode.1"));
         _SafeStr_6779 = param1.createNamedNumberInput(new NumberInputParam(100,1,100000,35),loc("wiredfurni.params.levelup." + "step_size"));
         _maxLevel1 = param1.createNamedNumberInput(new NumberInputParam(50,2,100000,20),loc("wiredfurni.params.levelup." + "max_level"));
         _loc7_.extra2 = param1.createSimpleListView(true,[_SafeStr_6779,_maxLevel1]);
         var _loc9_:RadioButtonParam = new RadioButtonParam(2,loc("wiredfurni.params.levelup." + "mode.2"));
         _SafeStr_6766 = param1.createNamedNumberInput(new NumberInputParam(100,1,100000,35),loc("wiredfurni.params.levelup." + "first_level_xp"));
         _SafeStr_6824 = param1.createNamedNumberInput(new NumberInputParam(20,1,100000,35),loc("wiredfurni.params.levelup." + "increase_factor"));
         _maxLevel2 = param1.createNamedNumberInput(new NumberInputParam(50,2,100000,20),loc("wiredfurni.params.levelup." + "max_level"));
         _loc9_.extra2 = param1.createSimpleListView(true,[_SafeStr_6766,_SafeStr_6824,_maxLevel2]);
         var _loc6_:RadioButtonParam = new RadioButtonParam(0,loc("wiredfurni.params.levelup." + "mode.0"));
         _SafeStr_7475 = param1.createTextArea(new TextAreaParam(60,-1,-1,30,1000,"",loc("wiredfurni.params.levelup." + "interpolation_placeholder"),"0123456789=\r"));
         _loc6_.extra2 = _SafeStr_7475;
         _loc8_.push(_loc7_);
         _loc8_.push(_loc9_);
         _loc8_.push(_loc6_);
         _modeOptionGroup = param1.createRadioGroup(_loc8_);
         var _loc10_:SectionPreset = param1.createSection(loc("wiredfurni.params.levelup." + "mode"),_modeOptionGroup,SectionParam._SafeStr_5794);
         _SafeStr_7488 = param1.createLevelXpPreview([1,2,3,5,10,20]);
         var _loc11_:SectionPreset = param1.createSection(loc("wiredfurni.params.levelup." + "preview"),_SafeStr_7488,SectionParam.COLLAPSED);
         var _loc4_:Array = [new SubVariableParam(0,"current_level"),new SubVariableParam(1,"current_xp"),new SubVariableParam(2,"progress"),new SubVariableParam(3,"progress_percentage"),new SubVariableParam(4,"xp_required"),new SubVariableParam(5,"xp_remaining"),new SubVariableParam(6,"is_maxed"),new SubVariableParam(7,"max_level")];
         _SafeStr_7855 = param1.createSubVariableCreator("wiredfurni.params.levelup." + "subvariable.",_loc4_);
         var _loc12_:SectionPreset = param1.createSection(loc("wiredfurni.params.create_subvariables"),_SafeStr_7855,SectionParam._SafeStr_5794);
         param3.addElements(_loc10_,_loc11_,_loc12_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc7_:int = param1.getInt(0);
         var _loc2_:int = param1.getInt(1);
         var _loc6_:int = param1.getInt(2);
         var _loc4_:int = param1.getInt(3);
         var _loc3_:int = param1.getInt(4);
         var _loc5_:String = param1.stringParam;
         _SafeStr_7855.mask = _loc7_;
         _modeOptionGroup.selected = _loc2_;
         _SafeStr_7475.reset();
         _maxLevel1.reset();
         _maxLevel2.reset();
         _SafeStr_6779.reset();
         _SafeStr_6766.reset();
         _SafeStr_6824.reset();
         if(_loc2_ == MODE_MANUAL)
         {
            _SafeStr_7475.text = _loc5_;
         }
         else if(_loc2_ == MODE_LINEAR)
         {
            _SafeStr_6779.value = _loc6_;
            _maxLevel1.value = _loc4_;
         }
         else if(_loc2_ == MODE_EXPONENTIAL)
         {
            _SafeStr_6766.value = _loc6_;
            _SafeStr_6824.value = _loc4_;
            _maxLevel2.value = _loc3_;
         }
         roomEvents.context.registerUpdateReceiver(this,0);
      }
      
      override public function onEditEnd() : void
      {
         roomEvents.context.removeUpdateReceiver(this);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc2_:Array = [];
         _loc2_.push(_SafeStr_7855.mask);
         var _loc1_:int = _modeOptionGroup.selected;
         _loc2_.push(_loc1_);
         if(_loc1_ == MODE_LINEAR)
         {
            _loc2_.push(_SafeStr_6779.value);
            _loc2_.push(_maxLevel1.value);
         }
         else if(_loc1_ == MODE_EXPONENTIAL)
         {
            _loc2_.push(_SafeStr_6766.value);
            _loc2_.push(_SafeStr_6824.value);
            _loc2_.push(_maxLevel2.value);
         }
         return _loc2_;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:int = _modeOptionGroup.selected;
         if(_loc1_ == 0)
         {
            return _SafeStr_7475.text;
         }
         return "";
      }
      
      public function update(param1:uint) : void
      {
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc7_:Boolean = false;
         var _loc5_:AbstractLevelUpConfig = null;
         var _loc6_:Array = null;
         if(_SafeStr_7488)
         {
            _loc4_ = readIntParamsFromForm();
            _loc2_ = readStringParamFromForm();
            _loc7_ = _cachedIntParams == null || !Util.compareIntArrays(_cachedIntParams,_loc4_) || _SafeStr_9304 != _loc2_;
            if(_loc7_)
            {
               _loc5_ = simulateLevelUpper();
               _loc6_ = [];
               if(_loc5_ != null)
               {
                  for each(var _loc3_ in _SafeStr_7488.previewLevels)
                  {
                     if(_loc3_ <= 0 || _loc3_ > _loc5_.maxLevel)
                     {
                        break;
                     }
                     _loc6_.push(_loc5_.xpForLevel(_loc3_));
                  }
               }
               _SafeStr_7488.setPreviewXps(_loc6_);
            }
            _cachedIntParams = _loc4_;
            _SafeStr_9304 = _loc2_;
         }
      }
      
      private function simulateLevelUpper() : AbstractLevelUpConfig
      {
         var _loc2_:AbstractLevelUpConfig = null;
         var _loc3_:_SafeCls_481 = null;
         var _loc1_:int = _modeOptionGroup.selected;
         if(_loc1_ == MODE_MANUAL)
         {
            _loc3_ = parseLevelToXpMap();
            if(_loc3_ == null)
            {
               return null;
            }
            _loc2_ = new InterpolateLevelUpper(_loc3_);
         }
         else if(_loc1_ == MODE_LINEAR)
         {
            _loc2_ = new LinearLevelUpper(_SafeStr_6779.value,_maxLevel1.value);
         }
         else if(_loc1_ == MODE_EXPONENTIAL)
         {
            _loc2_ = new ExponentialLevelUpper(_SafeStr_6766.value,_SafeStr_6824.value,_maxLevel2.value);
         }
         return _loc2_;
      }
      
      private function parseLevelToXpMap() : _SafeCls_481
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:String = readStringParamFromForm();
         var _loc3_:_SafeCls_481 = new _SafeCls_481();
         var _loc4_:Array = _loc2_.split("\n");
         var _loc1_:int = 1;
         var _loc8_:int = 0;
         for each(var _loc5_ in _loc4_)
         {
            _loc6_ = _loc5_.split("=",2);
            if(_loc6_.length >= 2)
            {
               try
               {
                  _loc7_ = int(_loc6_[0]);
                  _loc9_ = int(_loc6_[1]);
               }
               catch(e:Error)
               {
                  continue;
               }
               if(_loc7_ <= _loc1_ || _loc9_ <= _loc8_)
               {
                  return null;
               }
               _loc3_.add(_loc7_,_loc9_);
               _loc1_ = _loc7_;
               _loc8_ = _loc9_;
            }
         }
         return _loc3_;
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4387 = "_-R2P"
 * @identifier _SafeStr_5794 = "_-FB"
 * @identifier _SafeStr_6766 = "_-G2N"
 * @identifier _SafeStr_6779 = "_-OP"
 * @identifier _SafeStr_6824 = "_-O1e"
 * @identifier _SafeStr_7475 = "_-6L"
 * @identifier _SafeStr_7488 = "_-B2g"
 * @identifier _SafeStr_7855 = "_-s1C"
 * @identifier _SafeStr_9304 = "_-9S"
 */
